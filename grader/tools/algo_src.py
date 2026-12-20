#!/usr/bin/env python3
"""สร้าง problems/src/aNN.txt (โจทย์วิชา Algorithm) + ตรวจ output ของเฉลยด้วย oracle ที่เขียนแยกใน Python
  python3 tools/algo_src.py          -> เขียนไฟล์ problems/src/a0N.txt
  python3 tools/algo_src.py --verify -> เทียบ problems/data.json กับ oracle (รันหลัง npm run build)
"""
import json, os, random, sys
from collections import deque

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
SRC = os.path.join(ROOT, 'problems', 'src')
R = random.Random(2024)
P = {}          # module -> [problem]


def prob(mod, no, title, statement, ref, samples, tests, oracle, hint='', opts=''):
    P.setdefault(mod, []).append(dict(no=no, title=title, statement=statement, ref=ref.strip('\n'),
                                      samples=samples, tests=tests, oracle=oracle, hint=hint, opts=opts))


def lines(*a):
    return '\n'.join(str(x) for x in a) + '\n'

# ---------------------------------------------------------------- a01 ค้นหาและเรียงลำดับ
def o_bs(inp):
    t = inp.split(); n = int(t[0]); a = list(map(int, t[1:1+n])); q = int(t[1+n]); out = []
    for x in map(int, t[2+n:2+n+q]):
        out.append(str(a.index(x)+1) if x in a else '-1')
    return '\n'.join(out)
def gen_bs(n, q, seed):
    r = random.Random(seed); a = sorted(r.sample(range(1, 10**6), n)); qs = [r.choice(a) if r.random() < .5 else r.randint(1, 10**6) for _ in range(q)]
    return lines(n, ' '.join(map(str, a)), q, ' '.join(map(str, qs)))
prob('a01', '1', 'ค้นหาเลขประจำตัวนักศึกษา (Binary Search)',
"""ระบบทะเบียนเก็บเลขประจำตัวนักศึกษาที่ "เรียงจากน้อยไปมาก" และไม่ซ้ำกันไว้ n ค่า
มีคำถาม q ข้อ แต่ละข้อถามว่าเลขประจำตัว x อยู่ลำดับที่เท่าไร (นับจาก 1) ถ้าไม่มีให้ตอบ -1

Input: บรรทัดแรก n  /  บรรทัดที่สอง n จำนวนเรียงกัน  /  บรรทัดที่สาม q  /  บรรทัดที่สี่ q จำนวน (ค่าที่ถาม)
Output: ตอบทีละบรรทัดต่อคำถาม
(1 <= n, q <= 100000) — ถ้าไล่หาทีละตัวจะช้าเกินไป ลองแบ่งครึ่งช่วงค้นหา""",
r"""
#include <stdio.h>
int a[100005];
int main(void){int n,q;scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d",&a[i]);scanf("%d",&q);
 while(q--){int x;scanf("%d",&x);int lo=0,hi=n-1,r=-1;
  while(lo<=hi){int m=lo+(hi-lo)/2;if(a[m]==x){r=m+1;break;}if(a[m]<x)lo=m+1;else hi=m-1;}
  printf("%d\n",r);}
 return 0;}""",
 [("5\n10 20 30 40 50\n3\n30 5 50\n", "3\n-1\n5")],
 [lines(1, 7, 2, '7 8'), gen_bs(50, 60, 1), gen_bs(2000, 500, 2)], o_bs,
 hint='เก็บ lo, hi ไว้ แล้วดูค่ากลาง mid: ถ้าน้อยกว่า x ทิ้งครึ่งซ้าย มากกว่าทิ้งครึ่งขวา ทำซ้ำจน lo > hi')

def o_two(inp):
    t = inp.split(); n = int(t[0]); a = list(map(int, t[1:1+n])); tg = int(t[1+n])
    for i in range(n):
        for j in range(i+1, n):
            if a[i]+a[j] == tg: return f'{i+1} {j+1}'
    return 'NO'
def gen_two(n, seed, hit):
    r = random.Random(seed); a = sorted(r.sample(range(1, 5000), n))
    if hit: i, j = sorted(r.sample(range(n), 2)); tg = a[i]+a[j]
    else: tg = 1
    return lines(n, ' '.join(map(str, a)), tg)
prob('a01', '2', 'ซื้อของสองชิ้นให้พอดีงบ (Two Pointers)',
"""ร้านค้ามีสินค้า n ชิ้น ราคา "เรียงจากน้อยไปมาก" และไม่ซ้ำกัน ต้องการเลือก 2 ชิ้นที่ราคารวมเท่ากับงบ T พอดี
แสดงลำดับ (นับจาก 1) ของสินค้าสองชิ้น i j (i < j) ถ้ามีหลายคู่ให้แสดงคู่ที่ i น้อยที่สุด ถ้าไม่มีให้แสดง NO

Input: บรรทัดแรก n  /  บรรทัดที่สอง ราคา n ค่า  /  บรรทัดที่สาม T      (2 <= n <= 100000)""",
r"""
#include <stdio.h>
int a[100005];
int main(void){int n,t;scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d",&a[i]);scanf("%d",&t);
 int lo=0,hi=n-1;
 while(lo<hi){int s=a[lo]+a[hi];if(s==t){printf("%d %d\n",lo+1,hi+1);return 0;}if(s<t)lo++;else hi--;}
 puts("NO");return 0;}""",
 [("6\n120 250 300 450 600 900\n750\n", "3 4")],
 [lines(2, '1 2', 3), lines(2, '1 2', 4), gen_two(40, 3, True), gen_two(300, 4, True), gen_two(100, 5, False)], o_two,
 hint='วางตัวชี้ซ้ายที่ตัวน้อยสุด ขวาที่ตัวมากสุด: ถ้าผลรวมน้อยไปขยับซ้ายขึ้น มากไปขยับขวาลง')

def o_pre(inp):
    t = list(map(int, inp.split())); n = t[0]; a = t[1:1+n]; q = t[1+n]; out = []
    for k in range(q):
        l, r = t[2+n+2*k], t[3+n+2*k]; out.append(str(sum(a[l-1:r])))
    return '\n'.join(out)
def gen_pre(n, q, seed):
    r = random.Random(seed); a = [r.randint(0, 10**6) for _ in range(n)]; qs = []
    for _ in range(q):
        l = r.randint(1, n); rr = r.randint(l, n); qs.append(f'{l} {rr}')
    return lines(n, ' '.join(map(str, a)), q, '\n'.join(qs)).replace('\n\n', '\n')
prob('a01', '3', 'ยอดขายรวมของช่วงวัน (Prefix Sum)',
"""ร้านค้าบันทึกยอดขายรายวัน n วัน ผู้จัดการถามยอดขายรวมระหว่างวันที่ l ถึงวันที่ r (นับจาก 1 รวมทั้งสองวัน) จำนวน q คำถาม

Input: บรรทัดแรก n  /  บรรทัดที่สอง ยอดขาย n ค่า  /  บรรทัดที่สาม q  /  อีก q บรรทัด แต่ละบรรทัดคือ l r
Output: ผลรวมของแต่ละคำถามบรรทัดละค่า (ค่าอาจเกิน int ให้ใช้ long long)  (1 <= n, q <= 100000)""",
r"""
#include <stdio.h>
long long p[100005];
int main(void){int n,q;scanf("%d",&n);for(int i=1;i<=n;i++){long long x;scanf("%lld",&x);p[i]=p[i-1]+x;}
 scanf("%d",&q);while(q--){int l,r;scanf("%d %d",&l,&r);printf("%lld\n",p[r]-p[l-1]);}return 0;}""",
 [("5\n3 1 4 1 5\n3\n1 5\n2 4\n3 3\n", "14\n6\n4")],
 [lines(1, 0, 1, '1 1'), gen_pre(30, 20, 6), gen_pre(5000, 3000, 7)], o_pre,
 hint='สร้างอาร์เรย์ p ที่ p[i] = ยอดรวมตั้งแต่วันที่ 1 ถึง i แล้วตอบแต่ละคำถามด้วย p[r] - p[l-1]')

def o_rank(inp):
    t = list(map(int, inp.split())); a = sorted(t[1:1+t[0]], reverse=True)
    return '\n'.join(f'{x} {a.index(x)+1}' for x in a)
def gen_rank(n, hi, seed):
    r = random.Random(seed); return lines(n, ' '.join(str(r.randint(0, hi)) for _ in range(n)))
prob('a01', '4', 'จัดอันดับคะแนนสอบ (Insertion Sort + Rank)',
"""ครูต้องการประกาศผลสอบเรียงจากคะแนนมากไปน้อย พร้อมอันดับ โดยคนที่คะแนนเท่ากันได้อันดับเดียวกัน
และอันดับถัดไปจะข้ามตามจำนวนคนที่เสมอกัน (เช่น 95 95 80 80 60 -> อันดับ 1 1 3 3 5)

Input: บรรทัดแรก n  /  บรรทัดที่สอง คะแนน n ค่า (0..100)     (1 <= n <= 1000)
Output: n บรรทัด แต่ละบรรทัดคือ "คะแนน อันดับ" เรียงจากมากไปน้อย""",
r"""
#include <stdio.h>
int a[1005];
int main(void){int n;scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d",&a[i]);
 for(int i=1;i<n;i++){int k=a[i],j=i-1;while(j>=0&&a[j]<k){a[j+1]=a[j];j--;}a[j+1]=k;}
 for(int i=0;i<n;i++){int r=i;while(r>0&&a[r-1]==a[i])r--;printf("%d %d\n",a[i],r+1);}
 return 0;}""",
 [("5\n80 95 80 60 95\n", "95 1\n95 1\n80 3\n80 3\n60 5")],
 [lines(1, 50), gen_rank(30, 10, 8), gen_rank(500, 100, 9)], o_rank,
 hint='เรียงจากมากไปน้อยก่อน แล้วอันดับของตัวที่ i = ตำแหน่งแรกที่พบคะแนนเดียวกัน + 1')

def o_inv(inp):
    t = list(map(int, inp.split())); a = t[1:1+t[0]]
    return str(sum(1 for i in range(len(a)) for j in range(i+1, len(a)) if a[i] > a[j]))
def gen_inv(n, seed):
    r = random.Random(seed); return lines(n, ' '.join(str(r.randint(1, 10**5)) for _ in range(n)))
prob('a01', '5', 'ความขัดแย้งของการจัดอันดับ (นับ Inversion)',
"""นักเรียนสองคนจัดอันดับภาพยนตร์ n เรื่อง ได้ลำดับ a1..an ต้องการวัดว่าอันดับ "สลับกัน" มากแค่ไหน
นับจำนวนคู่ (i, j) ที่ i < j แต่ ai > aj

Input: บรรทัดแรก n  /  บรรทัดที่สอง จำนวน n ค่า      (1 <= n <= 3000)
Output: จำนวนคู่ที่สลับกัน (ใช้ long long ได้ถ้าไม่แน่ใจ)

หมายเหตุ: ทำแบบ O(n^2) ก็ผ่านโจทย์นี้ แต่ลองคิดวิธี O(n log n) ด้วย Merge Sort ดู""",
r"""
#include <stdio.h>
int a[3005];
int main(void){int n;scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d",&a[i]);
 long long c=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(a[i]>a[j])c++;
 printf("%lld\n",c);return 0;}""",
 [("5\n2 4 1 3 5\n", "3")],
 [lines(1, 5), lines(4, '4 3 2 1'), gen_inv(40, 10), gen_inv(3000, 11)], o_inv,
 hint='นับตรง ๆ ด้วยลูปซ้อนสองชั้น หรือใช้ merge sort แล้วนับตอนที่ตัวจากฝั่งขวาถูกเลือกก่อนตัวฝั่งซ้าย')

# ---------------------------------------------------------------- a02 เรียกซ้ำ / แบ่งแยกเอาชนะ / backtracking
def o_pow(inp):
    a, b, m = map(int, inp.split()); return str(pow(a, b, m))
prob('a02', '1', 'รหัสผ่านยกกำลัง (Fast Power)',
"""ระบบเข้ารหัสต้องคำนวณ a^b mod m เมื่อ b ใหญ่มาก (สูงสุด 10^18) จึงวนคูณ b รอบไม่ได้
ใช้การยกกำลังแบบแบ่งครึ่ง: a^b = (a^(b/2))^2 (และคูณ a อีกครั้งถ้า b เป็นเลขคี่)

Input: a b m (1 <= a <= 10^9, 0 <= b <= 10^18, 1 <= m <= 10^9+7)
Output: ค่าของ a^b mod m""",
r"""
#include <stdio.h>
long long mp(long long a,long long b,long long m){
 if(b==0)return 1%m;
 long long h=mp(a,b/2,m);h=h*h%m;
 if(b&1)h=h*(a%m)%m;
 return h;}
int main(void){long long a,b,m;scanf("%lld %lld %lld",&a,&b,&m);printf("%lld\n",mp(a,b,m));return 0;}""",
 [("2 10 1000\n", "24")],
 ['7 0 13\n', '5 1 1\n', '3 200 1000000007\n', '123456789 987654321987654321 1000000007\n', '2 1000000000000000000 998244353\n'], o_pow,
 hint='ฟังก์ชัน power(a,b): ถ้า b=0 คืน 1, คำนวณ h = power(a,b/2) แล้ว h*h (mod m) และคูณ a ถ้า b เป็นเลขคี่ — อย่าลืม long long',
 opts='timeout=2')

def o_hanoi(inp):
    n = int(inp); mv = []
    def h(k, a, c, b):
        if k == 0: return
        h(k-1, a, b, c); mv.append(f'{a} {c}'); h(k-1, b, c, a)
    h(n, 'A', 'C', 'B'); return '\n'.join([str(len(mv))]+mv)
prob('a02', '2', 'หอคอยฮานอย (Recursion)',
"""มีแท่ง A B C และแผ่นดิสก์ n แผ่นขนาดไม่เท่ากันซ้อนอยู่ที่แท่ง A (เล็กอยู่บน) ต้องย้ายทั้งหมดไปแท่ง C
ย้ายได้ทีละ 1 แผ่น และห้ามวางแผ่นใหญ่ทับแผ่นเล็ก  แสดงจำนวนครั้งที่ย้ายน้อยที่สุด แล้วแสดงวิธีย้ายทีละขั้น
(บรรทัดละ "จาก ไป") โดยให้ใช้ลำดับของ recursion มาตรฐาน: ย้าย n-1 แผ่นไป B, ย้ายแผ่นล่างสุดไป C, ย้าย n-1 แผ่นจาก B ไป C

Input: n (1 <= n <= 10)""",
r"""
#include <stdio.h>
void hanoi(int n,char a,char c,char b){if(n==0)return;hanoi(n-1,a,b,c);printf("%c %c\n",a,c);hanoi(n-1,b,c,a);}
int main(void){int n;scanf("%d",&n);printf("%d\n",(1<<n)-1);hanoi(n,'A','C','B');return 0;}""",
 [("3\n", "7\nA C\nA B\nC B\nA C\nB A\nB C\nA C")],
 ['1\n', '2\n', '4\n', '6\n'], o_hanoi,
 hint='hanoi(n, จาก, ไป, ใช้พัก): เรียกตัวเองด้วย n-1 สองครั้ง คั่นด้วยการพิมพ์การย้ายแผ่นล่างสุด')

def o_msort(inp):
    t = list(map(int, inp.split())); return ' '.join(map(str, sorted(t[1:1+t[0]])))
def gen_ms(n, seed):
    r = random.Random(seed); return lines(n, ' '.join(str(r.randint(-10**6, 10**6)) for _ in range(n)))
prob('a02', '3', 'เรียงเวลาวิ่งด้วย Merge Sort',
"""นักวิ่ง n คนบันทึกเวลา (วินาที, อาจเป็นค่าลบได้ในกรณีทดสอบ) ให้เรียงจากน้อยไปมาก
โจทย์นี้ต้องการฝึก Merge Sort: แบ่งครึ่ง เรียงแต่ละครึ่ง แล้วรวมสองครึ่งที่เรียงแล้วเข้าด้วยกัน

Input: บรรทัดแรก n  /  บรรทัดที่สอง ค่า n จำนวน       (1 <= n <= 5000)
Output: ค่าทั้งหมดเรียงจากน้อยไปมาก คั่นด้วยช่องว่างในบรรทัดเดียว""",
r"""
#include <stdio.h>
int a[5005],t[5005];
void ms(int l,int r){if(r-l<2)return;int m=(l+r)/2;ms(l,m);ms(m,r);int i=l,j=m,k=l;
 while(i<m&&j<r)t[k++]=a[i]<=a[j]?a[i++]:a[j++];while(i<m)t[k++]=a[i++];while(j<r)t[k++]=a[j++];
 for(k=l;k<r;k++)a[k]=t[k];}
int main(void){int n;scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d",&a[i]);ms(0,n);
 for(int i=0;i<n;i++)printf("%d%c",a[i],i+1<n?' ':'\n');return 0;}""",
 [("6\n5 2 9 1 5 6\n", "1 2 5 5 6 9")],
 [lines(1, 3), gen_ms(20, 12), gen_ms(1000, 13), gen_ms(5000, 14)], o_msort,
 hint='merge(l,m,r): ใช้ตัวชี้สองตัวเลือกตัวที่น้อยกว่าใส่อาร์เรย์ชั่วคราว (ใช้ <= เพื่อให้เสถียร) แล้วคัดลอกกลับ')

def o_sub(inp):
    t = list(map(int, inp.split())); n = t[0]; a = t[1:1+n]; k = t[1+n]; c = 0
    for m in range(1, 1 << n):
        if sum(a[i] for i in range(n) if m >> i & 1) == k: c += 1
    return str(c)
def gen_sub(n, k, seed):
    r = random.Random(seed); return lines(n, ' '.join(str(r.randint(1, 20)) for _ in range(n)), k)
prob('a02', '4', 'เลือกของขวัญให้พอดีงบ (Backtracking)',
"""มีของขวัญ n ชิ้น ราคา a1..an ต้องการเลือก "อย่างน้อย 1 ชิ้น" ให้ราคารวมเท่ากับ K พอดี
นับว่ามีกี่วิธีที่เลือกได้ (วิธีต่างกันถ้าเลือกชิ้นต่างกัน แม้ราคาจะเท่ากัน)

Input: บรรทัดแรก n  /  บรรทัดที่สอง ราคา n ค่า (เป็นจำนวนเต็มบวก)  /  บรรทัดที่สาม K      (1 <= n <= 20)
Output: จำนวนวิธี""",
r"""
#include <stdio.h>
int n,a[25],k;long long cnt;
void go(int i,int sum,int took){if(i==n){if(took&&sum==k)cnt++;return;}go(i+1,sum,took);go(i+1,sum+a[i],1);}
int main(void){scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d",&a[i]);scanf("%d",&k);go(0,0,0);printf("%lld\n",cnt);return 0;}""",
 [("4\n1 2 3 4\n5\n", "2")],
 [lines(1, 5, 5), lines(1, 5, 6), gen_sub(10, 30, 15), gen_sub(18, 60, 16), lines(3, '2 2 2', 4)], o_sub,
 hint='แต่ละชิ้นมี 2 ทางเลือก: เลือก/ไม่เลือก เรียก go(i+1) สองแบบ แล้วนับเมื่อครบทุกชิ้นและผลรวมเท่า K (อย่านับกรณีไม่เลือกเลย)')

def o_q(inp):
    return str({1: 1, 2: 0, 3: 0, 4: 2, 5: 10, 6: 4, 7: 40, 8: 92, 9: 352}[int(inp)])
prob('a02', '5', 'จัดที่นั่งราชินี (N-Queens)',
"""วางราชินี n ตัวบนกระดาน n x n ให้ไม่มีตัวใดกินกันได้ (ไม่อยู่แถว คอลัมน์ หรือแนวทแยงเดียวกัน)
นับว่ามีวิธีวางทั้งหมดกี่แบบ

Input: n (1 <= n <= 9)""",
r"""
#include <stdio.h>
int n;long long cnt;
void go(int r,int c,int d1,int d2){if(r==n){cnt++;return;}
 for(int j=0;j<n;j++){int a=1<<j,b=1<<(r+j),d=1<<(r-j+n);
  if((c&a)||(d1&b)||(d2&d))continue;go(r+1,c|a,d1|b,d2|d);}}
int main(void){scanf("%d",&n);go(0,0,0,0);printf("%lld\n",cnt);return 0;}""",
 [("4\n", "2"), ("6\n", "4")],
 ['1\n', '2\n', '5\n', '8\n', '9\n'], o_q,
 hint='วางทีละแถว ลองทุกคอลัมน์ที่ไม่ชนคอลัมน์/แนวทแยงของตัวที่วางไปแล้ว ถ้าวางครบทุกแถวนับ 1 แล้วถอยกลับ (backtrack)')

# ---------------------------------------------------------------- a03 Greedy
DEN = [1000, 500, 100, 50, 20, 10, 5, 2, 1]
def o_coin(inp):
    x = int(inp); out = []; tot = 0
    for d in DEN:
        c = x // d; x -= c*d
        if c: out.append(f'{d} {c}'); tot += c
    return '\n'.join([str(tot)]+out)
prob('a03', '1', 'ทอนเงินให้เหรียญน้อยที่สุด (Greedy)',
"""ตู้ทอนเงินมีธนบัตร/เหรียญชนิด 1000, 500, 100, 50, 20, 10, 5, 2, 1 บาท (จำนวนไม่จำกัด)
ต้องทอนเงิน X บาทโดยใช้จำนวนชิ้นรวมน้อยที่สุด  แสดงจำนวนชิ้นรวม แล้วแสดงชนิดที่ใช้ (เฉพาะที่ใช้) "ชนิด จำนวน" เรียงจากมากไปน้อย

Input: X (1 <= X <= 1000000000)""",
r"""
#include <stdio.h>
int main(void){long long x;scanf("%lld",&x);int d[]={1000,500,100,50,20,10,5,2,1};long long c[9],t=0;
 for(int i=0;i<9;i++){c[i]=x/d[i];x%=d[i];t+=c[i];}
 printf("%lld\n",t);for(int i=0;i<9;i++)if(c[i])printf("%d %lld\n",d[i],c[i]);return 0;}""",
 [("1789\n", "10\n1000 1\n500 1\n100 2\n50 1\n20 1\n10 1\n5 1\n2 2")],
 ['1\n', '1000\n', '999\n', '123456789\n', '4\n'], o_coin,
 hint='เริ่มจากชนิดใหญ่สุดก่อน หยิบให้ได้มากที่สุดแล้วเอาเศษไปทำต่อชนิดถัดไป (ใช้ / และ %)')

def o_act(inp):
    t = list(map(int, inp.split())); n = t[0]; iv = sorted((t[2+2*i], t[1+2*i]) for i in range(n)); last = -1; c = 0
    for e, s in iv:
        if s >= last: c += 1; last = e
    return str(c)
def gen_act(n, seed):
    r = random.Random(seed); rows = []
    for _ in range(n):
        s = r.randint(0, 200); rows.append(f'{s} {s+r.randint(1, 30)}')
    return lines(n, '\n'.join(rows)).replace('\n\n', '\n')
prob('a03', '2', 'จัดตารางห้องประชุม (Interval Scheduling)',
"""ห้องประชุมห้องเดียวมีคำขอใช้ n ครั้ง แต่ละครั้งเริ่ม s จบ e ต้องการอนุมัติให้ได้ "จำนวนการประชุมมากที่สุด" โดยไม่ซ้อนเวลากัน
(การประชุมที่จบเวลา e กับอีกอันที่เริ่มเวลา e พอดี ถือว่าไม่ซ้อน)

Input: บรรทัดแรก n  /  อีก n บรรทัด แต่ละบรรทัด s e (s < e)       (1 <= n <= 1000)
Output: จำนวนการประชุมสูงสุด""",
r"""
#include <stdio.h>
int s[1005],e[1005];
int main(void){int n;scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d %d",&s[i],&e[i]);
 for(int i=1;i<n;i++){int a=s[i],b=e[i],j=i-1;while(j>=0&&e[j]>b){s[j+1]=s[j];e[j+1]=e[j];j--;}s[j+1]=a;e[j+1]=b;}
 int last=-1,c=0;for(int i=0;i<n;i++)if(s[i]>=last){c++;last=e[i];}
 printf("%d\n",c);return 0;}""",
 [("11\n1 4\n3 5\n0 6\n5 7\n3 9\n5 9\n6 10\n8 11\n8 12\n2 14\n12 16\n", "4")],
 [lines(1, '0 5'), lines(3, '0 5\n5 10\n10 15').replace('\n\n', '\n'), gen_act(25, 17), gen_act(500, 18)], o_act,
 hint='เรียงตาม "เวลาจบ" น้อยไปมาก แล้วไล่เลือกการประชุมที่เริ่มไม่ก่อนเวลาจบของอันที่เลือกล่าสุด')

def o_rope(inp):
    import heapq
    t = list(map(int, inp.split())); h = t[1:1+t[0]]; heapq.heapify(h); c = 0
    while len(h) > 1:
        a = heapq.heappop(h); b = heapq.heappop(h); c += a+b; heapq.heappush(h, a+b)
    return str(c)
prob('a03', '3', 'ต่อเชือกให้เสียแรงน้อยที่สุด',
"""มีเชือก n เส้น ยาว a1..an การต่อเชือกสองเส้นยาว x กับ y จะเสียแรงเท่ากับ x+y และได้เชือกยาว x+y
ต้องการต่อให้เหลือเส้นเดียวโดยเสียแรงรวมน้อยที่สุด (เลือกต่อสองเส้น "สั้นที่สุด" ก่อนเสมอ)

Input: บรรทัดแรก n  /  บรรทัดที่สอง ความยาว n ค่า       (1 <= n <= 1000, ความยาว <= 10000)
Output: แรงรวมน้อยที่สุด (ถ้า n=1 คือ 0)""",
r"""
#include <stdio.h>
long long a[1005];
int main(void){int n;scanf("%d",&n);for(int i=0;i<n;i++)scanf("%lld",&a[i]);long long cost=0;
 while(n>1){int x=0;for(int i=1;i<n;i++)if(a[i]<a[x])x=i;long long u=a[x];a[x]=a[--n];
  int y=0;for(int i=1;i<n;i++)if(a[i]<a[y])y=i;long long v=a[y];cost+=u+v;a[y]=u+v;}
 printf("%lld\n",cost);return 0;}""",
 [("4\n4 3 2 6\n", "29")],
 [lines(1, 9), lines(2, '5 5'), gen_ms(10, 19).replace('-', '').replace(lines(10, '').strip(), '10') if False else lines(6, '1 1 1 1 1 1'), lines(8, '10 3 8 1 12 7 5 9')], o_rope,
 hint='ทุกรอบหาเส้นที่สั้นที่สุดสองเส้น รวมเป็นเส้นเดียว สะสมต้นทุน ทำจนเหลือเส้นเดียว')

def o_sjf(inp):
    t = sorted(map(int, inp.split()[1:])); w = 0; s = 0
    for x in t: w += s; s += x
    return str(w)
prob('a03', '4', 'คิวซ่อมคอมพิวเตอร์ (Shortest Job First)',
"""ร้านซ่อมมีงาน n งาน ใช้เวลา t1..tn นาที ช่างทำได้ทีละงาน ลูกค้าแต่ละคนต้อง "รอ" ตั้งแต่เปิดร้านจนกว่างานของตนเองจะเริ่ม
ต้องการจัดลำดับงานให้ผลรวมเวลารอของทุกคนน้อยที่สุด  แสดงผลรวมนั้น

Input: บรรทัดแรก n  /  บรรทัดที่สอง เวลา n ค่า       (1 <= n <= 1000)
Output: ผลรวมเวลารอน้อยที่สุด""",
r"""
#include <stdio.h>
int main(void){int n;scanf("%d",&n);int a[1005];for(int i=0;i<n;i++)scanf("%d",&a[i]);
 for(int i=1;i<n;i++){int k=a[i],j=i-1;while(j>=0&&a[j]>k){a[j+1]=a[j];j--;}a[j+1]=k;}
 long long w=0,s=0;for(int i=0;i<n;i++){w+=s;s+=a[i];}printf("%lld\n",w);return 0;}""",
 [("4\n6 8 7 3\n", "28")],
 [lines(1, 5), lines(3, '5 5 5'), gen_inv(50, 20).replace('\n', '\n', 1), gen_inv(1000, 21)], o_sjf,
 hint='ทำงานสั้นก่อน: เรียงเวลาจากน้อยไปมาก แล้วเวลารอของงานที่ i = ผลรวมของงานก่อนหน้า')

# ---------------------------------------------------------------- a04 Dynamic Programming
def o_stairs(inp):
    n = int(inp); a, b = 1, 1
    for _ in range(n): a, b = b, (a+b) % (10**9+7)
    return str(a % (10**9+7))
prob('a04', '1', 'ขึ้นบันไดได้กี่วิธี (DP เบื้องต้น)',
"""บันไดมี n ขั้น ก้าวทีละ 1 หรือ 2 ขั้น ขึ้นไปถึงขั้นบนสุดได้กี่วิธี (ตอบเป็นเศษของ 1000000007)
คิดว่า วิธีขึ้นถึงขั้น i = วิธีขึ้นถึงขั้น i-1 + วิธีขึ้นถึงขั้น i-2

Input: n (1 <= n <= 100000)""",
r"""
#include <stdio.h>
int main(void){int n;scanf("%d",&n);long long a=1,b=1,M=1000000007;for(int i=0;i<n;i++){long long c=(a+b)%M;a=b;b=c;}printf("%lld\n",a%M);return 0;}""",
 [("5\n", "8")],
 ['1\n', '2\n', '10\n', '50\n', '100000\n'], o_stairs,
 hint='ให้ f[0]=1, f[1]=1 และ f[i]=f[i-1]+f[i-2] (mod 1000000007) ใช้แค่ตัวแปรสองตัวก็พอ')

def o_mc(inp):
    t = list(map(int, inp.split())); k = t[0]; c = t[1:1+k]; x = t[1+k]; INF = 10**9; d = [0]+[INF]*x
    for i in range(1, x+1):
        for v in c:
            if v <= i: d[i] = min(d[i], d[i-v]+1)
    return str(d[x] if d[x] < INF else -1)
prob('a04', '2', 'ทอนเหรียญเมื่อ Greedy ใช้ไม่ได้ (Coin Change DP)',
"""ประเทศหนึ่งมีเหรียญ k ชนิด (มูลค่าไม่จำเป็นต้องแบบไทย เช่น 1, 3, 4) ต้องการทอนเงิน X ด้วยเหรียญจำนวนน้อยที่สุด
ถ้าทอนไม่ได้ให้แสดง -1  (เช่น เหรียญ 1,3,4 ทอน 6 ได้ 2 เหรียญ คือ 3+3 แต่ Greedy จะได้ 4+1+1 = 3 เหรียญ)

Input: บรรทัดแรก k  /  บรรทัดที่สอง มูลค่าเหรียญ k ค่า  /  บรรทัดที่สาม X      (1 <= k <= 20, 1 <= X <= 10000)""",
r"""
#include <stdio.h>
int c[25],d[10005];
int main(void){int k,x;scanf("%d",&k);for(int i=0;i<k;i++)scanf("%d",&c[i]);scanf("%d",&x);
 d[0]=0;for(int i=1;i<=x;i++){d[i]=1000000000;for(int j=0;j<k;j++)if(c[j]<=i&&d[i-c[j]]+1<d[i])d[i]=d[i-c[j]]+1;}
 printf("%d\n",d[x]>=1000000000?-1:d[x]);return 0;}""",
 [("3\n1 3 4\n6\n", "2"), ("1\n2\n3\n", "-1")],
 [lines(1, 1, 1), lines(3, '5 7 11', 23), lines(4, '2 5 10 25', 9999), lines(2, '6 9', 15)], o_mc,
 hint='d[i] = จำนวนเหรียญน้อยสุดที่ทอน i ได้ = 1 + min(d[i - เหรียญ]) ของทุกเหรียญที่ไม่เกิน i  เริ่มที่ d[0]=0')

def o_knap(inp):
    t = list(map(int, inp.split())); n, W = t[0], t[1]; d = [0]*(W+1)
    for i in range(n):
        w, v = t[2+2*i], t[3+2*i]
        for j in range(W, w-1, -1): d[j] = max(d[j], d[j-w]+v)
    return str(d[W])
def gen_knap(n, W, seed):
    r = random.Random(seed); return lines(n, W, '\n'.join(f'{r.randint(1, 30)} {r.randint(1, 100)}' for _ in range(n))).replace('\n\n', '\n').replace(f'{n}\n{W}', f'{n} {W}', 1)
prob('a04', '3', 'จัดกระเป๋าเดินทาง (0/1 Knapsack)',
"""กระเป๋ารับน้ำหนักได้ไม่เกิน W กก. มีของ n ชิ้น แต่ละชิ้นหนัก wi กก. คุณค่า vi หยิบได้ชิ้นละไม่เกิน 1 ครั้ง
เลือกของให้ "คุณค่ารวมมากที่สุด" โดยน้ำหนักรวมไม่เกิน W

Input: บรรทัดแรก n W  /  อีก n บรรทัด แต่ละบรรทัด wi vi      (1 <= n <= 100, 1 <= W <= 1000)
Output: คุณค่ารวมสูงสุด""",
r"""
#include <stdio.h>
int d[1005];
int main(void){int n,W;scanf("%d %d",&n,&W);
 for(int i=0;i<n;i++){int w,v;scanf("%d %d",&w,&v);for(int j=W;j>=w;j--)if(d[j-w]+v>d[j])d[j]=d[j-w]+v;}
 printf("%d\n",d[W]);return 0;}""",
 [("4 7\n1 1\n3 4\n4 5\n5 7\n", "9")],
 ['1 5\n6 100\n', '1 5\n5 100\n', gen_knap(10, 30, 22), gen_knap(60, 400, 23), gen_knap(100, 1000, 24)], o_knap,
 hint='d[j] = คุณค่าสูงสุดเมื่อน้ำหนักไม่เกิน j  ใส่ของทีละชิ้น วน j จาก W ลงมาถึง w (วนย้อนกลับเพื่อไม่ใช้ของชิ้นเดิมซ้ำ)')

def o_lcs(inp):
    a, b = inp.split(); d = [[0]*(len(b)+1) for _ in range(len(a)+1)]
    for i in range(1, len(a)+1):
        for j in range(1, len(b)+1):
            d[i][j] = d[i-1][j-1]+1 if a[i-1] == b[j-1] else max(d[i-1][j], d[i][j-1])
    return str(d[len(a)][len(b)])
def gen_str(n, seed, alpha='ACGT'):
    r = random.Random(seed); return ''.join(r.choice(alpha) for _ in range(n))
prob('a04', '4', 'เทียบความคล้ายของเอกสาร (LCS)',
"""เปรียบเทียบสตริงสองเส้น A และ B (ไม่มีช่องว่าง) หา "ความยาวของลำดับย่อยร่วมที่ยาวที่สุด" (ตัดตัวอักษรบางตัวทิ้งได้แต่ห้ามสลับลำดับ)
เช่น ABCBDAB กับ BDCABA มี LCS ยาว 4 (เช่น BCBA)

Input: บรรทัดแรก A  /  บรรทัดที่สอง B      (ยาวไม่เกิน 1000)""",
r"""
#include <stdio.h>
#include <string.h>
char a[1005],b[1005];int d[1005][1005];
int main(void){scanf("%s %s",a,b);int n=strlen(a),m=strlen(b);
 for(int i=1;i<=n;i++)for(int j=1;j<=m;j++)
  d[i][j]=a[i-1]==b[j-1]?d[i-1][j-1]+1:(d[i-1][j]>d[i][j-1]?d[i-1][j]:d[i][j-1]);
 printf("%d\n",d[n][m]);return 0;}""",
 [("ABCBDAB\nBDCABA\n", "4")],
 ['A\nA\n', 'A\nB\n', 'ABC\nCBA\n', f'{gen_str(40, 25)}\n{gen_str(35, 26)}\n', f'{gen_str(1000, 27)}\n{gen_str(1000, 28)}\n'], o_lcs,
 hint='d[i][j] = LCS ของ A ตัวแรก i ตัว กับ B ตัวแรก j ตัว: ถ้าตัวอักษรตรงกัน = d[i-1][j-1]+1 ไม่ตรงก็ max(d[i-1][j], d[i][j-1])')

def o_grid(inp):
    t = list(map(int, inp.split())); r, c = t[0], t[1]; g = [t[2+i*c:2+(i+1)*c] for i in range(r)]
    for i in range(r):
        for j in range(c):
            best = max([g[i-1][j]] if i else [0]) if False else None
            up = g[i-1][j] if i else None; left = g[i][j-1] if j else None
            if up is None and left is None: continue
            g[i][j] += max(x for x in (up, left) if x is not None)
    return str(g[r-1][c-1])
def gen_grid(r, c, seed):
    rr = random.Random(seed); return lines(f'{r} {c}', '\n'.join(' '.join(str(rr.randint(0, 99)) for _ in range(c)) for _ in range(r))).replace('\n\n', '\n')
prob('a04', '5', 'เก็บเหรียญในเกมกระดาน (Grid DP)',
"""ตัวละครเริ่มที่มุมบนซ้ายของกระดาน r x c แต่ละช่องมีเหรียญ g[i][j] เหรียญ เดินได้เฉพาะ "ไปทางขวา" หรือ "ลงล่าง" ทีละช่อง จนถึงมุมล่างขวา
เก็บเหรียญในทุกช่องที่เดินผ่าน (รวมช่องแรกและช่องสุดท้าย) ได้มากที่สุดกี่เหรียญ

Input: บรรทัดแรก r c  /  อีก r บรรทัด แต่ละบรรทัด c ค่า      (1 <= r, c <= 100)""",
r"""
#include <stdio.h>
int g[105][105];
int main(void){int r,c;scanf("%d %d",&r,&c);for(int i=0;i<r;i++)for(int j=0;j<c;j++)scanf("%d",&g[i][j]);
 for(int i=0;i<r;i++)for(int j=0;j<c;j++){int b=-1;if(i&&g[i-1][j]>b)b=g[i-1][j];if(j&&g[i][j-1]>b)b=g[i][j-1];if(b>=0)g[i][j]+=b;}
 printf("%d\n",g[r-1][c-1]);return 0;}""",
 [("3 3\n1 3 1\n1 5 1\n4 2 1\n", "12")],
 ['1 1\n7\n', '1 4\n1 2 3 4\n', '4 1\n1\n2\n3\n4\n', gen_grid(8, 6, 29), gen_grid(100, 100, 30)], o_grid,
 hint='ช่อง (i,j) มาได้จากบนหรือซ้าย: best[i][j] = g[i][j] + max(best[i-1][j], best[i][j-1]) ระวังแถวแรกและคอลัมน์แรก')

# ---------------------------------------------------------------- a05 กราฟ
def o_maze(inp):
    t = inp.split(); r, c = int(t[0]), int(t[1]); g = t[2:2+r]; s = e = None
    for i in range(r):
        for j in range(c):
            if g[i][j] == 'S': s = (i, j)
            if g[i][j] == 'E': e = (i, j)
    d = {s: 0}; q = deque([s])
    while q:
        x, y = q.popleft()
        for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            a, b = x+dx, y+dy
            if 0 <= a < r and 0 <= b < c and g[a][b] != '#' and (a, b) not in d: d[(a, b)] = d[(x, y)]+1; q.append((a, b))
    return str(d.get(e, -1))
def gen_maze(r, c, seed, p=.25):
    rr = random.Random(seed); g = [['#' if rr.random() < p else '.' for _ in range(c)] for _ in range(r)]
    g[0][0] = 'S'; g[r-1][c-1] = 'E'; return lines(f'{r} {c}', '\n'.join(''.join(x) for x in g)).replace('\n\n', '\n')
prob('a05', '1', 'หาทางออกเขาวงกต (BFS)',
"""เขาวงกตเป็นตาราง r x c: '.' = ทางเดิน, '#' = กำแพง, 'S' = จุดเริ่ม, 'E' = ทางออก (มีอย่างละ 1 ช่อง)
เดินได้ขึ้น ลง ซ้าย ขวา ทีละช่อง (ไม่ทะลุกำแพง) แสดงจำนวนก้าวน้อยที่สุดจาก S ไป E ถ้าไปไม่ได้แสดง -1

Input: บรรทัดแรก r c  /  อีก r บรรทัด เป็นสตริงยาว c ตัวอักษรไม่มีช่องว่าง      (1 <= r, c <= 100)""",
r"""
#include <stdio.h>
char g[105][105];int d[105][105],qx[10005],qy[10005];
int main(void){int r,c;scanf("%d %d",&r,&c);int sx=0,sy=0,ex=0,ey=0;
 for(int i=0;i<r;i++){scanf("%s",g[i]);for(int j=0;j<c;j++){d[i][j]=-1;if(g[i][j]=='S'){sx=i;sy=j;}if(g[i][j]=='E'){ex=i;ey=j;}}}
 int h=0,t=0;qx[t]=sx;qy[t++]=sy;d[sx][sy]=0;int dx[]={1,-1,0,0},dy[]={0,0,1,-1};
 while(h<t){int x=qx[h],y=qy[h++];for(int k=0;k<4;k++){int a=x+dx[k],b=y+dy[k];
  if(a<0||b<0||a>=r||b>=c||g[a][b]=='#'||d[a][b]>=0)continue;d[a][b]=d[x][y]+1;qx[t]=a;qy[t++]=b;}}
 printf("%d\n",d[ex][ey]);return 0;}""",
 [("3 4\nS.#.\n..#.\n...E\n", "5")],
 ['1 2\nSE\n', '1 3\nS#E\n', gen_maze(8, 10, 31), gen_maze(30, 30, 32), gen_maze(100, 100, 33, .3)], o_maze,
 hint='ใช้คิว: ใส่ S ระยะ 0 แล้วดึงออกมาขยายไปสี่ทิศที่ยังไม่เคยเยี่ยมและไม่ใช่กำแพง ระยะ +1 ตอบระยะของ E')

def o_isl(inp):
    t = inp.split(); r, c = int(t[0]), int(t[1]); g = [list(x) for x in t[2:2+r]]; n = 0
    def f(i, j):
        st = [(i, j)]
        while st:
            x, y = st.pop()
            if 0 <= x < r and 0 <= y < c and g[x][y] == '1':
                g[x][y] = '0'; st += [(x+1, y), (x-1, y), (x, y+1), (x, y-1)]
    for i in range(r):
        for j in range(c):
            if g[i][j] == '1': n += 1; f(i, j)
    return str(n)
def gen_isl(r, c, seed, p=.4):
    rr = random.Random(seed); return lines(f'{r} {c}', '\n'.join(''.join('1' if rr.random() < p else '0' for _ in range(c)) for _ in range(r))).replace('\n\n', '\n')
prob('a05', '2', 'นับเกาะจากภาพถ่ายดาวเทียม (DFS / Flood Fill)',
"""ภาพถ่ายดาวเทียมเป็นตาราง r x c: '1' = แผ่นดิน, '0' = น้ำ  แผ่นดินที่ติดกันทางขึ้น ลง ซ้าย ขวา ถือเป็นเกาะเดียวกัน (ทแยงไม่นับ)
นับจำนวนเกาะ

Input: บรรทัดแรก r c  /  อีก r บรรทัด สตริง 0/1 ยาว c ตัว      (1 <= r, c <= 50)""",
r"""
#include <stdio.h>
char g[55][55];int r,c;
void dfs(int i,int j){if(i<0||j<0||i>=r||j>=c||g[i][j]!='1')return;g[i][j]='0';dfs(i+1,j);dfs(i-1,j);dfs(i,j+1);dfs(i,j-1);}
int main(void){scanf("%d %d",&r,&c);for(int i=0;i<r;i++)scanf("%s",g[i]);int n=0;
 for(int i=0;i<r;i++)for(int j=0;j<c;j++)if(g[i][j]=='1'){n++;dfs(i,j);}
 printf("%d\n",n);return 0;}""",
 [("4 5\n11000\n11000\n00100\n00011\n", "3")],
 ['1 1\n0\n', '1 1\n1\n', '2 2\n10\n01\n', gen_isl(10, 12, 34), gen_isl(50, 50, 35)], o_isl,
 hint='พบ 1 ที่ไหน นับเกาะเพิ่ม 1 แล้วเรียก DFS ระบายช่องที่ติดกันให้เป็น 0 ทั้งหมด จะได้ไม่นับซ้ำ')

def o_uf(inp):
    t = list(map(int, inp.split())); n, m = t[0], t[1]; p = list(range(n+1))
    def f(x):
        while p[x] != x: p[x] = p[p[x]]; x = p[x]
        return x
    for i in range(m): p[f(t[2+2*i])] = f(t[3+2*i])
    from collections import Counter
    cnt = Counter(f(i) for i in range(1, n+1)); return f'{len(cnt)} {max(cnt.values())}'
def gen_uf(n, m, seed):
    r = random.Random(seed); return lines(f'{n} {m}', '\n'.join(f'{r.randint(1, n)} {r.randint(1, n)}' for _ in range(m))).replace('\n\n', '\n')
prob('a05', '3', 'กลุ่มเพื่อนในเครือข่ายสังคม (Union-Find)',
"""มีผู้ใช้ n คน (หมายเลข 1..n) และคู่เพื่อน m คู่ ความเป็นเพื่อนต่อทอดได้ (เพื่อนของเพื่อนอยู่กลุ่มเดียวกัน)
แสดง "จำนวนกลุ่ม" และ "ขนาดของกลุ่มที่ใหญ่ที่สุด" คั่นด้วยช่องว่าง

Input: บรรทัดแรก n m  /  อีก m บรรทัด แต่ละบรรทัดคือ a b      (1 <= n <= 100000, 0 <= m <= 100000)""",
r"""
#include <stdio.h>
int p[100005],sz[100005];
int f(int x){while(p[x]!=x){p[x]=p[p[x]];x=p[x];}return x;}
int main(void){int n,m;scanf("%d %d",&n,&m);for(int i=1;i<=n;i++){p[i]=i;sz[i]=1;}
 while(m--){int a,b;scanf("%d %d",&a,&b);a=f(a);b=f(b);if(a!=b){p[a]=b;sz[b]+=sz[a];}}
 int g=0,mx=0;for(int i=1;i<=n;i++)if(f(i)==i){g++;if(sz[i]>mx)mx=sz[i];}
 printf("%d %d\n",g,mx);return 0;}""",
 [("6 3\n1 2\n2 3\n4 5\n", "3 3")],
 ['1 0\n', '3 0\n', '4 3\n1 2\n2 3\n3 1\n', gen_uf(30, 20, 36), gen_uf(5000, 4000, 37)], o_uf,
 hint='ให้ทุกคนเป็นหัวหน้าของตัวเองก่อน เจอคู่เพื่อน a b ก็เอาหัวหน้ากลุ่มของทั้งสองมารวมกัน; ตอนท้ายนับจำนวนหัวหน้าและขนาดกลุ่ม')

def o_topo(inp):
    t = list(map(int, inp.split())); n, m = t[0], t[1]; adj = [[] for _ in range(n+1)]; deg = [0]*(n+1)
    for i in range(m): a, b = t[2+2*i], t[3+2*i]; adj[a].append(b); deg[b] += 1
    out = []; done = [False]*(n+1)
    for _ in range(n):
        x = next((i for i in range(1, n+1) if not done[i] and deg[i] == 0), None)
        if x is None: return 'IMPOSSIBLE'
        done[x] = True; out.append(x)
        for y in adj[x]: deg[y] -= 1
    return ' '.join(map(str, out))
def gen_dag(n, m, seed, cyc=False):
    r = random.Random(seed); perm = list(range(1, n+1)); r.shuffle(perm); rows = set()
    while len(rows) < m:
        i, j = sorted(r.sample(range(n), 2)); rows.add((perm[i], perm[j]))
    rows = sorted(rows)
    if cyc and rows: rows.append((rows[0][1], rows[0][0]))
    return lines(f'{n} {len(rows)}', '\n'.join(f'{a} {b}' for a, b in rows)).replace('\n\n', '\n')
prob('a05', '4', 'ลำดับการลงทะเบียนวิชา (Topological Sort)',
"""มีวิชา n วิชา (หมายเลข 1..n) และเงื่อนไข m ข้อ "a b" หมายถึงต้องเรียนวิชา a ก่อนวิชา b
จัดลำดับเรียนทุกวิชาให้ครบตามเงื่อนไข ถ้ามีหลายแบบให้เลือก "ลำดับที่หมายเลขน้อยที่สุดก่อน" ทุกขั้น
(ทุกครั้งเลือกวิชาที่เรียนได้แล้วและมีหมายเลขน้อยสุด) ถ้าเป็นไปไม่ได้ (เงื่อนไขวนเป็นรอบ) แสดง IMPOSSIBLE

Input: บรรทัดแรก n m  /  อีก m บรรทัด แต่ละบรรทัดคือ a b      (1 <= n <= 500, 0 <= m <= 5000)
Output: หมายเลขวิชาตามลำดับ คั่นด้วยช่องว่างบรรทัดเดียว""",
r"""
#include <stdio.h>
int adj[505][505],deg[505],done[505];
int main(void){int n,m;scanf("%d %d",&n,&m);while(m--){int a,b;scanf("%d %d",&a,&b);if(!adj[a][b]){adj[a][b]=1;deg[b]++;}}
 int out[505];for(int k=0;k<n;k++){int x=0;for(int i=1;i<=n;i++)if(!done[i]&&deg[i]==0){x=i;break;}
  if(!x){puts("IMPOSSIBLE");return 0;}done[x]=1;out[k]=x;for(int y=1;y<=n;y++)if(adj[x][y])deg[y]--;}
 for(int k=0;k<n;k++)printf("%d%c",out[k],k+1<n?' ':'\n');return 0;}""",
 [("5 4\n1 2\n1 3\n3 4\n2 4\n", "1 2 3 4 5")],
 ['1 0\n', '2 2\n1 2\n2 1\n', '3 2\n3 2\n2 1\n', gen_dag(15, 20, 38), gen_dag(60, 150, 39), gen_dag(30, 40, 40, True)], o_topo,
 hint='นับ "จำนวนวิชาที่ต้องเรียนก่อน" (in-degree) ของแต่ละวิชา เลือกวิชาที่เป็น 0 และหมายเลขน้อยสุด เรียนแล้วลด in-degree ของวิชาที่ตามมา')

def o_dij(inp):
    import heapq
    t = list(map(int, inp.split())); n, m = t[0], t[1]; adj = [[] for _ in range(n+1)]
    for i in range(m):
        a, b, w = t[2+3*i:5+3*i]; adj[a].append((b, w)); adj[b].append((a, w))
    d = [-1]*(n+1); h = [(0, 1)]; best = {}
    while h:
        c, x = heapq.heappop(h)
        if d[x] != -1: continue
        d[x] = c
        for y, w in adj[x]:
            if d[y] == -1: heapq.heappush(h, (c+w, y))
    return ' '.join(map(str, d[1:]))
def gen_gr(n, m, seed):
    r = random.Random(seed); rows = []
    for _ in range(m): rows.append(f'{r.randint(1, n)} {r.randint(1, n)} {r.randint(1, 50)}')
    return lines(f'{n} {m}', '\n'.join(rows)).replace('\n\n', '\n')
prob('a05', '5', 'เส้นทางที่ใช้เวลาน้อยที่สุด (Dijkstra)',
"""เมือง n เมือง (หมายเลข 1..n) มีถนนสองทาง m เส้น แต่ละเส้นเชื่อมเมือง a กับ b ใช้เวลา w นาที (w > 0)
เริ่มจากเมือง 1 แสดงเวลาน้อยที่สุดที่ไปถึงเมือง 1, 2, ..., n ตามลำดับ (เมืองที่ไปไม่ถึงแสดง -1)

Input: บรรทัดแรก n m  /  อีก m บรรทัด a b w      (1 <= n <= 1000, 0 <= m <= 5000, w <= 1000)
Output: ค่า n ค่าคั่นด้วยช่องว่างในบรรทัดเดียว""",
r"""
#include <stdio.h>
#define INF 1000000000
int w[1005][1005],d[1005],vis[1005];
int main(void){int n,m;scanf("%d %d",&n,&m);for(int i=1;i<=n;i++)for(int j=1;j<=n;j++)w[i][j]=INF;
 while(m--){int a,b,c;scanf("%d %d %d",&a,&b,&c);if(c<w[a][b]){w[a][b]=c;w[b][a]=c;}}
 for(int i=1;i<=n;i++)d[i]=INF;d[1]=0;
 for(int k=0;k<n;k++){int x=0;for(int i=1;i<=n;i++)if(!vis[i]&&(!x||d[i]<d[x]))x=i;if(!x||d[x]==INF)break;vis[x]=1;
  for(int y=1;y<=n;y++)if(w[x][y]<INF&&d[x]+w[x][y]<d[y])d[y]=d[x]+w[x][y];}
 for(int i=1;i<=n;i++)printf("%d%c",d[i]==INF?-1:d[i],i<n?' ':'\n');return 0;}""",
 [("5 6\n1 2 4\n1 3 1\n3 2 2\n2 4 5\n3 4 8\n4 5 3\n", "0 3 1 8 11")],
 ['1 0\n', '3 1\n1 2 5\n', gen_gr(12, 20, 41), gen_gr(100, 300, 42), gen_gr(1000, 5000, 43)], o_dij,
 hint='เก็บระยะ d[] เริ่ม d[1]=0 แล้วทุกรอบเลือกเมืองที่ยังไม่ปิดและ d น้อยสุด ปิดมัน แล้วลองลด d ของเพื่อนบ้านด้วย d[x]+w')

# ---------------------------------------------------------------- a06 โครงสร้างข้อมูล
def o_br(inp):
    t = inp.split()[1:]; out = []
    for s in t:
        st = []; ok = True
        for ch in s:
            if ch in '([{': st.append(ch)
            else:
                if not st or '([{'.index(st.pop()) != ')]}'.index(ch): ok = False; break
        out.append('YES' if ok and not st else 'NO')
    return '\n'.join(out)
def gen_br(seed, n):
    r = random.Random(seed); out = []
    for _ in range(n):
        k = r.randint(1, 8); s = ''; st = []
        for _ in range(k * 2):
            if st and r.random() < .5: s += ')]}'['([{'.index(st.pop())]
            else: ch = r.choice('([{'); st.append(ch); s += ch
        if r.random() < .5: s += ''.join(')]}'['([{'.index(c)] for c in reversed(st))
        out.append(s)
    return lines(n, '\n'.join(out)).replace('\n\n', '\n')
prob('a06', '1', 'ตรวจวงเล็บในโค้ด (Stack)',
"""คอมไพเลอร์ต้องตรวจว่าวงเล็บ ( ) [ ] { } ในโปรแกรมปิดครบและถูกคู่หรือไม่ เช่น {[()]} ถูกต้อง แต่ ([)] ผิด
มีสตริงทดสอบ T ข้อ แต่ละข้อตอบ YES (ถูกต้อง) หรือ NO

Input: บรรทัดแรก T  /  อีก T บรรทัด แต่ละบรรทัดเป็นสตริงของ ( ) [ ] { } ไม่มีช่องว่าง ยาว 1..100000""",
r"""
#include <stdio.h>
#include <string.h>
char s[100005],st[100005];
int main(void){int T;scanf("%d",&T);while(T--){scanf("%s",s);int top=0,ok=1;
 for(int i=0;s[i]&&ok;i++){char c=s[i];if(c=='('||c=='['||c=='{')st[top++]=c;
  else{if(!top){ok=0;break;}char o=st[--top];if((c==')'&&o!='(')||(c==']'&&o!='[')||(c=='}'&&o!='{'))ok=0;}}
 puts(ok&&!top?"YES":"NO");}return 0;}""",
 [("3\n{[()]}\n([)]\n((\n", "YES\nNO\nNO")],
 [lines(1, ')'), lines(2, '()\n)('), gen_br(44, 15), gen_br(45, 40)], o_br,
 hint='เจอเปิดวงเล็บให้ push ลง stack เจอปิดให้ pop ออกมาเทียบว่าเป็นคู่กันไหม; จบแล้ว stack ต้องว่าง')

def o_jos(inp):
    n, k = map(int, inp.split()); q = deque(range(1, n+1))
    while len(q) > 1:
        q.rotate(-(k-1)); q.popleft()
    return str(q[0])
prob('a06', '2', 'เกมส่งผ้าพันคอ (Queue / Josephus)',
"""เด็ก n คน (หมายเลข 1..n) นั่งเป็นวงกลม เริ่มนับจากคนที่ 1 นับ 1, 2, ..., k คนที่นับได้ k จะออกจากวง แล้วเริ่มนับ 1 ใหม่จากคนถัดไป
ทำต่อจนเหลือคนสุดท้าย แสดงหมายเลขของคนสุดท้าย

Input: n k      (1 <= n <= 100000, 1 <= k <= 20)""",
r"""
#include <stdio.h>
int q[2000005];
int main(void){int n,k;scanf("%d %d",&n,&k);int h=0,t=0;for(int i=1;i<=n;i++)q[t++]=i;
 int sz=n;while(sz>1){for(int i=0;i<k-1;i++){q[t++]=q[h++];}h++;sz--;}
 printf("%d\n",q[h]);return 0;}""",
 [("7 3\n", "4")],
 ['1 5\n', '5 1\n', '10 2\n', '41 3\n', '100000 20\n'], o_jos,
 hint='ใช้คิว: ดึงคนหน้าสุดไปต่อท้ายแถว k-1 ครั้ง แล้วดึงคนถัดไปออกจากวงทิ้ง ทำซ้ำจนเหลือคนเดียว')

def o_ng(inp):
    t = list(map(int, inp.split())); a = t[1:1+t[0]]; res = [-1]*len(a); st = []
    for i, x in enumerate(a):
        while st and a[st[-1]] < x: res[st.pop()] = x
        st.append(i)
    return ' '.join(map(str, res))
prob('a06', '3', 'วันที่ราคาหุ้นสูงกว่าวันนี้ (Monotonic Stack)',
"""ราคาหุ้นรายวัน n วัน สำหรับแต่ละวัน i ให้หา "ราคาของวันถัดไปวันแรกที่ราคาสูงกว่าวันที่ i" ถ้าไม่มีให้แสดง -1

Input: บรรทัดแรก n  /  บรรทัดที่สอง ราคา n ค่า      (1 <= n <= 100000)
Output: ค่า n ค่าคั่นด้วยช่องว่างบรรทัดเดียว""",
r"""
#include <stdio.h>
int a[100005],r[100005],st[100005];
int main(void){int n;scanf("%d",&n);for(int i=0;i<n;i++){scanf("%d",&a[i]);r[i]=-1;}
 int top=0;for(int i=0;i<n;i++){while(top&&a[st[top-1]]<a[i])r[st[--top]]=a[i];st[top++]=i;}
 for(int i=0;i<n;i++)printf("%d%c",r[i],i+1<n?' ':'\n');return 0;}""",
 [("4\n4 5 2 25\n", "5 25 25 -1")],
 [lines(1, 9), lines(5, '5 4 3 2 1'), lines(5, '1 2 3 4 5'), gen_inv(40, 46), gen_inv(3000, 47)], o_ng,
 hint='เก็บ stack ของวันที่ยังรอคำตอบ (ราคาลดหลั่น) เจอราคาใหม่สูงกว่า ให้ pop ทุกวันที่ราคาต่ำกว่าแล้วตอบด้วยราคานี้')

def o_kth(inp):
    import heapq
    t = list(map(int, inp.split())); n, k = t[0], t[1]; h = []; out = []
    for x in t[2:2+n]:
        heapq.heappush(h, x)
        if len(h) > k: heapq.heappop(h)
        out.append(str(h[0]) if len(h) == k else '-1')
    return ' '.join(out)
def gen_kth(n, k, seed):
    r = random.Random(seed); return lines(f'{n} {k}', ' '.join(str(r.randint(0, 10**6)) for _ in range(n)))
prob('a06', '4', 'อันดับ k ของคะแนนสด (Heap)',
"""คะแนนผู้เล่นเข้ามาทีละค่า (ทั้งหมด n ค่า) หลังรับคะแนนแต่ละค่า ให้แสดง "คะแนนที่มากเป็นอันดับ k" ของคะแนนที่ได้รับมาทั้งหมดจนถึงตอนนั้น
(นับค่าซ้ำเป็นคนละอัน) ถ้ายังมีคะแนนไม่ถึง k ค่าให้แสดง -1

Input: บรรทัดแรก n k  /  บรรทัดที่สอง คะแนน n ค่า      (1 <= k <= n <= 100000)
Output: n ค่าคั่นด้วยช่องว่างบรรทัดเดียว
คำใบ้: เก็บเฉพาะ k ค่าที่มากที่สุดไว้ใน min-heap ขนาด k จะได้ค่าบนสุดคือคำตอบ""",
r"""
#include <stdio.h>
int h[100005],sz;
void up(int i){while(i>0){int p=(i-1)/2;if(h[p]<=h[i])break;int t=h[p];h[p]=h[i];h[i]=t;i=p;}}
void down(int i){for(;;){int l=2*i+1,r=l+1,m=i;if(l<sz&&h[l]<h[m])m=l;if(r<sz&&h[r]<h[m])m=r;if(m==i)break;int t=h[m];h[m]=h[i];h[i]=t;i=m;}}
int main(void){int n,k;scanf("%d %d",&n,&k);
 for(int i=0;i<n;i++){int x;scanf("%d",&x);
  if(sz<k){h[sz]=x;up(sz++);}else if(x>h[0]){h[0]=x;down(0);}
  printf("%d%c",sz==k?h[0]:-1,i+1<n?' ':'\n');}
 return 0;}""",
 [("6 3\n4 5 8 2 9 1\n", "-1 -1 4 4 5 5")],
 [lines('1 1', 7), lines('3 3', '5 5 5').replace('\n\n', '\n'), gen_kth(30, 5, 48), gen_kth(5000, 100, 49)], o_kth,
 hint='min-heap ขนาด k เก็บ k ค่าที่ใหญ่สุด ค่าที่ root คือค่าที่น้อยสุดในกลุ่มนั้น = อันดับ k; ค่าใหม่ที่ใหญ่กว่า root ให้แทนที่ root แล้ว sift down')

# ---------------------------------------------------------------- เขียนไฟล์
def block(p):
    s = f"##### {p['no']}\n=== title\n{p['title']}\n=== statement\n{p['statement']}\n"
    opts = p['opts'].strip()
    if opts: s += f"=== options\n{opts}\n"
    if p['hint']: s += f"=== hint\n{p['hint']}\n"
    s += f"=== ref\n{p['ref']}\n"
    for inp, out in p['samples']:
        s += f"=== sample\n{inp.rstrip()}\n---\n{out.strip()}\n"
    for t in p['tests']:
        s += f"=== test\n{t.rstrip()}\n"
    return s

def main():
    if '--verify' in sys.argv:
        data = {p['id']: p for p in json.load(open(os.path.join(ROOT, 'problems', 'data.json')))}
        bad = 0; n = 0
        for mod, ps in P.items():
            for p in ps:
                d = data.get(f"{mod}-{p['no']}")
                if not d: print('ไม่พบใน data.json:', mod, p['no']); bad += 1; continue
                for t in d['tests']:
                    n += 1
                    want = p['oracle'](t['input']).split(); got = t['output'].split()
                    if want != got:
                        bad += 1; print('ไม่ตรง oracle:', d['id'], repr(t['input'][:60]), 'oracle', want[:6], 'ref', got[:6])
        print(f'ตรวจ {n} test case กับ oracle: ' + ('ผ่านทั้งหมด' if not bad else f'ผิด {bad}')); sys.exit(1 if bad else 0)
    for mod, ps in P.items():
        open(os.path.join(SRC, f'{mod}.txt'), 'w', encoding='utf-8').write('\n'.join(block(p) for p in ps))
    print('เขียน', ', '.join(f'{m}.txt({len(ps)})' for m, ps in P.items()))

main()
