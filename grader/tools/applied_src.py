#!/usr/bin/env python3
"""โจทย์ประยุกต์วิชา Structured Programming (C) แบ่งระดับ easy/medium/hard -> problems/src/pNN.txt
  python3 tools/applied_src.py            เขียนไฟล์
  python3 tools/applied_src.py --verify   เทียบ problems/data.json กับ oracle ภาษา Python (หลัง npm run build)
"""
import json, os, random, sys, string

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
SRC = os.path.join(ROOT, 'problems', 'src')
P = {}
TOPICS = {}   # โมดูล -> (ชื่อหัวข้อ, ไอคอน)

def prob(mod, no, level, title, statement, ref, samples, tests, oracle, hint='', opts=''):
    o = f'level={level}\n' + opts.strip()
    P.setdefault(mod, []).append(dict(no=no, title=title, statement=statement, ref=ref.strip('\n'), samples=samples,
                                      tests=tests, oracle=oracle, hint=hint, opts=o.strip()))

def L(*a):
    """รวมบรรทัด input: แต่ละอาร์กิวเมนต์เป็น 1 บรรทัด (list -> คั่นด้วยช่องว่าง)"""
    return '\n'.join(' '.join(map(str, x)) if isinstance(x, (list, tuple)) else str(x) for x in a) + '\n'

def rnd(seed): return random.Random(seed)
def ints(r, n, lo, hi): return [r.randint(lo, hi) for _ in range(n)]

# =================================================================== p01 เงื่อนไขและการคำนวณ
TOPICS['p01'] = ('เงื่อนไขและการคำนวณ', '🧮', '#2563eb')
def o_grade(i):
    s = int(i); return 'A' if s >= 80 else 'B' if s >= 70 else 'C' if s >= 60 else 'D' if s >= 50 else 'F'
prob('p01', '1', 'easy', 'ตัดเกรดจากคะแนน',
"""ครูตัดเกรดตามคะแนนเต็ม 100: 80 ขึ้นไป = A, 70-79 = B, 60-69 = C, 50-59 = D, ต่ำกว่า 50 = F
รับคะแนน (จำนวนเต็ม 0-100) แล้วแสดงเกรด""",
r"""
#include <stdio.h>
int main(void){int s;scanf("%d",&s);
 if(s>=80)puts("A");else if(s>=70)puts("B");else if(s>=60)puts("C");else if(s>=50)puts("D");else puts("F");
 return 0;}""",
 [("85\n", "A")], [L(x) for x in (0, 49, 50, 59, 60, 69, 70, 79, 80, 100)], o_grade,
 hint='เช็กจากเกณฑ์สูงไปต่ำด้วย if ... else if ตามลำดับ')

def o_leap(i):
    y = int(i) - 543; return 'YES' if (y % 4 == 0 and y % 100 != 0) or y % 400 == 0 else 'NO'
prob('p01', '2', 'easy', 'ปีอธิกสุรทิน (พ.ศ.)',
"""ปีที่มี 29 กุมภาพันธ์ เรียกปีอธิกสุรทิน: หารด้วย 4 ลงตัว แต่ถ้าหารด้วย 100 ลงตัวต้องหารด้วย 400 ลงตัวด้วย
รับปี พ.ศ. (แปลงเป็น ค.ศ. โดยลบ 543) แล้วตอบ YES ถ้าเป็นปีอธิกสุรทิน ไม่ใช่ตอบ NO""",
r"""
#include <stdio.h>
int main(void){int y;scanf("%d",&y);y-=543;puts((y%4==0&&y%100!=0)||y%400==0?"YES":"NO");return 0;}""",
 [("2567\n", "YES"), ("2565\n", "NO")], [L(x) for x in (2543, 2443, 2500, 2400 + 143, 2644, 2569)], o_leap,
 hint='ลบ 543 ก่อน แล้วใช้เงื่อนไข (y%4==0 && y%100!=0) || y%400==0')

def o_disc(i):
    t = int(i); pct = 10 if t >= 1000 else 5 if t >= 500 else 0; c = t * (100 - pct)
    return f'{c // 100}.{c % 100:02d}'
prob('p01', '3', 'easy', 'ส่วนลดตามยอดซื้อ',
"""ร้านค้าให้ส่วนลดตามยอดซื้อ: ตั้งแต่ 1000 บาท ลด 10%, ตั้งแต่ 500 บาท ลด 5%, น้อยกว่านั้นไม่ลด
รับยอดซื้อ (บาท จำนวนเต็ม) แสดงยอดที่ต้องจ่ายเป็นทศนิยม 2 ตำแหน่ง""",
r"""
#include <stdio.h>
int main(void){int t;scanf("%d",&t);int p=t>=1000?10:t>=500?5:0;long long c=(long long)t*(100-p);printf("%lld.%02lld\n",c/100,c%100);return 0;}""",
 [("1200\n", "1080.00"), ("499\n", "499.00")], [L(x) for x in (1, 500, 999, 1000, 12345, 777)], o_disc,
 hint='คำนวณเป็นสตางค์ (จำนวนเต็ม) = ยอด*(100-เปอร์เซ็นต์) แล้วแยกบาท/สตางค์ด้วย / และ %')

def o_elec(i):
    u = int(i); t = 40; a = u
    for cap, rate in ((100, 3), (100, 4), (200, 5)):
        k = min(a, cap); t += k * rate; a -= k
    return str(t + a * 6)
prob('p01', '4', 'medium', 'ค่าไฟฟ้าอัตราก้าวหน้า',
"""ค่าไฟคิดแบบขั้นบันได: 100 หน่วยแรก หน่วยละ 3 บาท, 100 หน่วยถัดไป (101-200) หน่วยละ 4 บาท, 200 หน่วยถัดไป (201-400) หน่วยละ 5 บาท,
ส่วนที่เกิน 400 หน่วยละ 6 บาท และมีค่าบริการคงที่ 40 บาท  รับจำนวนหน่วยที่ใช้ แสดงค่าไฟรวม (บาท)""",
r"""
#include <stdio.h>
int main(void){int u;scanf("%d",&u);int cap[]={100,100,200},rate[]={3,4,5};long long t=40;
 for(int i=0;i<3;i++){int k=u<cap[i]?u:cap[i];t+=(long long)k*rate[i];u-=k;}
 t+=(long long)u*6;printf("%lld\n",t);return 0;}""",
 [("250\n", "990")], [L(x) for x in (0, 1, 100, 101, 200, 201, 400, 401, 1000)], o_elec,
 hint='ไล่ทีละขั้น: หยิบหน่วยที่เหลือไม่เกินขนาดขั้นนั้น คูณอัตรา แล้วหักออกจากหน่วยที่เหลือ')

def o_tax(i):
    n = int(i); cents = 0; lo = 0
    for hi, p in ((150000, 0), (300000, 5), (500000, 10), (750000, 15), (10**18, 20)):
        if n > lo: cents += (min(n, hi) - lo) * p
        lo = hi
    return f'{cents // 100}.{cents % 100:02d}'
prob('p01', '5', 'medium', 'คำนวณภาษีเงินได้ขั้นบันได',
"""เงินได้สุทธิต่อปีคิดภาษีเป็นขั้น: 0-150,000 ได้รับยกเว้น; ส่วน 150,001-300,000 เสีย 5%; 300,001-500,000 เสีย 10%; 500,001-750,000 เสีย 15%; เกิน 750,000 เสีย 20%
(คิดเฉพาะ "ส่วนที่ตกในขั้นนั้น") รับเงินได้สุทธิ (บาท จำนวนเต็ม) แสดงภาษีเป็นทศนิยม 2 ตำแหน่ง""",
r"""
#include <stdio.h>
int main(void){long long n;scanf("%lld",&n);long long hi[]={150000,300000,500000,750000,4000000000000000000LL},p[]={0,5,10,15,20},lo=0,c=0;
 for(int i=0;i<5;i++){if(n>lo){long long top=n<hi[i]?n:hi[i];c+=(top-lo)*p[i];}lo=hi[i];}
 printf("%lld.%02lld\n",c/100,c%100);return 0;}""",
 [("600000\n", "42500.00")], [L(x) for x in (0, 150000, 150001, 300000, 500000, 750000, 750001, 2000000)], o_tax,
 hint='แต่ละขั้นมีช่วง [lo, hi]: ส่วนที่ตกในขั้น = min(เงินได้, hi) - lo (ถ้าเงินได้ > lo) แล้วคูณเปอร์เซ็นต์ (เก็บเป็นสตางค์เพื่อไม่ใช้ทศนิยม)')

def o_next(i):
    d, m, y = map(int, i.split())
    leap = (y % 4 == 0 and y % 100 != 0) or y % 400 == 0
    dim = [31, 29 if leap else 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]
    if y < 1 or m < 1 or m > 12 or d < 1 or d > dim[m-1]: return 'INVALID'
    d += 1
    if d > dim[m-1]: d = 1; m += 1
    if m > 12: m = 1; y += 1
    return f'{d} {m} {y}'
prob('p01', '6', 'hard', 'วันถัดไปของปฏิทิน',
"""รับวันที่ "วัน เดือน ปี (ค.ศ.)" ตรวจว่าเป็นวันที่มีอยู่จริงหรือไม่ (คำนึงถึงจำนวนวันของแต่ละเดือนและปีอธิกสุรทิน)
ถ้าไม่มีอยู่จริงแสดง INVALID ถ้าถูกต้อง แสดงวันถัดไปในรูปแบบ "วัน เดือน ปี" (ข้ามเดือน/ข้ามปีให้ถูกต้อง)""",
r"""
#include <stdio.h>
int leap(int y){return (y%4==0&&y%100!=0)||y%400==0;}
int main(void){int d,m,y;scanf("%d %d %d",&d,&m,&y);int dim[]={31,28,31,30,31,30,31,31,30,31,30,31};dim[1]=leap(y)?29:28;
 if(y<1||m<1||m>12||d<1||d>dim[m-1]){puts("INVALID");return 0;}
 if(++d>dim[m-1]){d=1;if(++m>12){m=1;y++;}}
 printf("%d %d %d\n",d,m,y);return 0;}""",
 [("28 2 2024\n", "29 2 2024"), ("31 12 2023\n", "1 1 2024"), ("29 2 2023\n", "INVALID")],
 [L('29 2 2024'), L('29 2 1900'), L('28 2 1900'), L('30 4 2021'), L('31 4 2021'), L('0 5 2020'), L('15 13 2020'), L('31 1 2020'), L('1 1 1')], o_next,
 hint='เก็บจำนวนวันของแต่ละเดือนในอาร์เรย์ แล้วแก้ช่องกุมภาพันธ์เป็น 29 เมื่อเป็นปีอธิกสุรทิน ตรวจ d ก่อน แล้วค่อยบวก 1 พร้อมล้นเดือน/ปี')

def o_tri(i):
    a, b, c = sorted(map(int, i.split()))
    if a <= 0 or a + b <= c: return 'NOT A TRIANGLE'
    t = 'EQUILATERAL' if a == c else 'ISOSCELES' if a == b or b == c else 'SCALENE'
    return t + (' RIGHT' if a*a + b*b == c*c else '')
prob('p01', '7', 'hard', 'จำแนกชนิดสามเหลี่ยม',
"""รับความยาวสามด้าน a b c (จำนวนเต็ม) ตรวจว่าประกอบเป็นสามเหลี่ยมได้หรือไม่ (ทุกด้านต้อง > 0 และผลรวมสองด้านสั้นต้อง "มากกว่า" ด้านที่ยาวที่สุด)
ถ้าไม่ได้แสดง NOT A TRIANGLE  ถ้าได้ ให้แสดงชนิด EQUILATERAL (ด้านเท่ากันหมด) / ISOSCELES (เท่ากันสองด้าน) / SCALENE (ไม่เท่ากันเลย)
และถ้าเป็นสามเหลี่ยมมุมฉากให้ต่อท้ายด้วย " RIGHT" (เช่น SCALENE RIGHT)""",
r"""
#include <stdio.h>
int main(void){long long x[3];scanf("%lld %lld %lld",&x[0],&x[1],&x[2]);
 for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)if(x[j]<x[i]){long long t=x[i];x[i]=x[j];x[j]=t;}
 if(x[0]<=0||x[0]+x[1]<=x[2]){puts("NOT A TRIANGLE");return 0;}
 printf("%s",x[0]==x[2]?"EQUILATERAL":(x[0]==x[1]||x[1]==x[2])?"ISOSCELES":"SCALENE");
 if(x[0]*x[0]+x[1]*x[1]==x[2]*x[2])printf(" RIGHT");putchar('\n');return 0;}""",
 [("3 4 5\n", "SCALENE RIGHT"), ("2 2 2\n", "EQUILATERAL")],
 [L(x) for x in ('1 2 3', '0 5 5', '5 5 8', '5 12 13', '2 3 4', '7 7 7', '1000000 1000000 1000000', '-1 2 2', '6 10 8', '1 1 1414')], o_tri,
 hint='เรียงสามด้านจากน้อยไปมากก่อน จะเช็กได้ง่าย: x0+x1>x2 และมุมฉากเมื่อ x0²+x1²==x2²')

# =================================================================== p02 ลูปและลวดลาย
TOPICS['p02'] = ('ลูปและลวดลาย', '🔁', '#7c3aed')
def o_mult(i):
    n = int(i); return '\n'.join(f'{n} x {k} = {n*k}' for k in range(1, 13))
prob('p02', '1', 'easy', 'ตารางสูตรคูณแม่ n',
"""รับ n แสดงสูตรคูณแม่ n ตั้งแต่ตัวคูณ 1 ถึง 12 ในรูปแบบ "n x i = ผลคูณ" บรรทัดละหนึ่งสมการ""",
r"""
#include <stdio.h>
int main(void){int n;scanf("%d",&n);for(int i=1;i<=12;i++)printf("%d x %d = %d\n",n,i,n*i);return 0;}""",
 [("3\n", "\n".join(f"3 x {k} = {3*k}" for k in range(1, 13)))], [L(x) for x in (1, 7, 12, 99, 0)], o_mult)

def o_dsum(i):
    n = i.strip(); return f'{sum(map(int, n))} {len(n)}'
prob('p02', '2', 'easy', 'ผลรวมหลักของเลข',
"""รับจำนวนเต็มไม่ติดลบ n (ไม่เกิน 18 หลัก) แสดง "ผลรวมของทุกหลัก" และ "จำนวนหลัก" คั่นด้วยช่องว่าง เช่น 90210 -> 12 5""",
r"""
#include <stdio.h>
int main(void){long long n;scanf("%lld",&n);int s=0,c=0;do{s+=n%10;c++;n/=10;}while(n>0);printf("%d %d\n",s,c);return 0;}""",
 [("90210\n", "12 5")], [L(x) for x in (0, 7, 100, 123456789, 999999999999999999, 1000000000000000000 - 7)], o_dsum,
 hint='ใช้ n%10 ได้หลักสุดท้าย และ n/=10 ตัดหลักทิ้ง ทำซ้ำจน n เป็น 0 (ระวังกรณี n=0 ก็มี 1 หลัก)')

def o_eo(i):
    t = list(map(int, i.split())); t = t[:t.index(0)]
    return f'{sum(1 for x in t if x % 2 == 0)} {sum(1 for x in t if x % 2)} {sum(t)}'
prob('p02', '3', 'easy', 'นับเลขคู่เลขคี่จนกว่าจะเจอ 0',
"""รับจำนวนเต็มไปเรื่อย ๆ (อาจติดลบได้) จนกว่าจะพบ 0 (0 ไม่นับรวม) แสดง "จำนวนเลขคู่ จำนวนเลขคี่ ผลรวมทั้งหมด" คั่นด้วยช่องว่าง""",
r"""
#include <stdio.h>
int main(void){int x,e=0,o=0;long long s=0;while(scanf("%d",&x)==1&&x!=0){if(x%2==0)e++;else o++;s+=x;}printf("%d %d %lld\n",e,o,s);return 0;}""",
 [("4 7 -3 10 0\n", "2 2 18")], ['0\n', '1 0\n', '2 4 6 8 0 99\n', '-1 -2 -3 -4 -5 0\n', '1000000000 1000000000 3 0\n'], o_eo,
 hint='ใช้ while ที่อ่านค่าแล้วเช็กว่าเป็น 0 หรือไม่; ติดลบคู่/คี่: x%2==0 ใช้ได้ (ห้ามเช็ก x%2==1 เพราะ -3%2 = -1)')

def primes(a, b):
    return [n for n in range(max(a, 2), b + 1) if all(n % d for d in range(2, int(n**.5) + 1))]
def o_pr(i):
    a, b = map(int, i.split()); p = primes(a, b)
    return str(len(p)) + ('\n' + ' '.join(map(str, p)) if p else '')
prob('p02', '4', 'medium', 'จำนวนเฉพาะในช่วง',
"""รับ a b (1 <= a <= b <= 100000) แสดงจำนวนของจำนวนเฉพาะในช่วง [a, b] ในบรรทัดแรก
ถ้ามีอย่างน้อย 1 ตัว ให้แสดงจำนวนเฉพาะเหล่านั้นเรียงจากน้อยไปมาก คั่นด้วยช่องว่างในบรรทัดที่สอง (ถ้าไม่มี ไม่ต้องแสดงบรรทัดที่สอง)""",
r"""
#include <stdio.h>
int ok(int n){if(n<2)return 0;for(int d=2;(long long)d*d<=n;d++)if(n%d==0)return 0;return 1;}
int main(void){int a,b,c=0;scanf("%d %d",&a,&b);for(int n=a;n<=b;n++)c+=ok(n);printf("%d\n",c);
 if(c){int f=1;for(int n=a;n<=b;n++)if(ok(n)){printf(f?"%d":" %d",n);f=0;}putchar('\n');}return 0;}""",
 [("10 30\n", "6\n11 13 17 19 23 29")], ['1 1\n', '14 16\n', '1 100\n', '2 2\n', '99900 100000\n', '90 96\n'], o_pr,
 hint='เขียนฟังก์ชันตรวจจำนวนเฉพาะ (ลองหารถึง √n) แล้ววนนับ จากนั้นวนพิมพ์อีกรอบ — 1 ไม่ใช่จำนวนเฉพาะ')

def o_dia(i):
    n = int(i); rows = []
    for k in range(1, 2*n):
        w = k if k <= n else 2*n - k
        rows.append(' ' * (n - w) + '*' * (2*w - 1))
    return '\n'.join(rows)
prob('p02', '5', 'medium', 'ลวดลายเพชร',
"""รับ n แสดงรูปเพชรสูง 2n-1 บรรทัด: บรรทัดที่ 1 มี 1 ดาว เพิ่มทีละ 2 ดาวจนบรรทัดที่ n มี 2n-1 ดาว แล้วลดลงกลับเป็น 1 ดาว
จัดกึ่งกลางด้วยช่องว่างทางซ้าย (ไม่ต้องมีช่องว่างทางขวา)""",
r"""
#include <stdio.h>
int main(void){int n;scanf("%d",&n);for(int k=1;k<2*n;k++){int w=k<=n?k:2*n-k;for(int i=0;i<n-w;i++)putchar(' ');for(int i=0;i<2*w-1;i++)putchar('*');putchar('\n');}return 0;}""",
 [("3\n", "  *\n ***\n*****\n ***\n  *")], [L(x) for x in (1, 2, 5, 8, 12)], o_dia,
 hint='บรรทัดที่ k ใช้ w = k ถ้า k<=n ไม่งั้น 2n-k แล้วพิมพ์ช่องว่าง n-w ตัว ตามด้วยดาว 2w-1 ตัว')

def o_cal(i):
    d, s = map(int, i.split()); out = ['Su Mo Tu We Th Fr Sa']; row = ['  '] * s
    for day in range(1, d + 1):
        row.append(f'{day:2d}')
        if len(row) == 7: out.append(' '.join(row)); row = []
    if row: out.append(' '.join(row))
    return '\n'.join(out)
prob('p02', '6', 'hard', 'พิมพ์ปฏิทินรายเดือน',
"""รับ "จำนวนวันของเดือน (28-31)" และ "วันของสัปดาห์ที่เป็นวันที่ 1" (0=อาทิตย์, 1=จันทร์, ..., 6=เสาร์)
พิมพ์ปฏิทิน: บรรทัดแรก "Su Mo Tu We Th Fr Sa" จากนั้นแต่ละสัปดาห์หนึ่งบรรทัด ทุกช่องกว้าง 2 ตัวอักษร (เลขชิดขวา) คั่นด้วยช่องว่าง 1 ตัว
ช่องที่ว่างให้เป็นช่องว่าง 2 ตัว (ช่องว่างท้ายบรรทัดไม่มีผลต่อการตรวจ)""",
r"""
#include <stdio.h>
int main(void){int d,s;scanf("%d %d",&d,&s);puts("Su Mo Tu We Th Fr Sa");int col=0;
 for(int i=0;i<s;i++){printf(col?"   ":"  ");col++;}
 for(int k=1;k<=d;k++){printf(col?" %2d":"%2d",k);if(++col==7){putchar('\n');col=0;}}
 if(col)putchar('\n');return 0;}""",
 [("30 3\n", "Su Mo Tu We Th Fr Sa\n          1  2  3  4\n 5  6  7  8  9 10 11\n12 13 14 15 16 17 18\n19 20 21 22 23 24 25\n26 27 28 29 30")],
 ['28 0\n', '31 6\n', '30 5\n', '29 1\n', '31 0\n'], o_cal,
 hint='นับคอลัมน์ col (0-6): ก่อนวันที่ 1 พิมพ์ช่องว่างเท่ากับวันเริ่ม; ครบ 7 ช่องให้ขึ้นบรรทัดใหม่')

def check_digit(s12):
    t = sum(int(c) * (13 - i) for i, c in enumerate(s12)); return (11 - t % 11) % 10
def o_thai(i):
    s = i.strip(); return 'VALID' if len(s) == 13 and s.isdigit() and check_digit(s[:12]) == int(s[12]) else 'INVALID'
def gen_id(seed, good):
    r = rnd(seed); s = ''.join(str(r.randint(0, 9)) for _ in range(12)); c = check_digit(s)
    return L(s + str(c if good else (c + r.randint(1, 9)) % 10))
prob('p02', '7', 'hard', 'ตรวจเลขบัตรประชาชน 13 หลัก',
"""เลขบัตรประชาชนมี 13 หลัก หลักสุดท้ายเป็น check digit คำนวณจาก 12 หลักแรก: นำหลักที่ 1..12 คูณด้วย 13, 12, ..., 2 ตามลำดับ แล้วรวมกัน = S
check digit = (11 - (S mod 11)) mod 10  รับเลขบัตร (สตริงไม่มีช่องว่าง) ตอบ VALID ถ้ามี 13 หลักและ check digit ถูกต้อง ไม่เช่นนั้น INVALID""",
r"""
#include <stdio.h>
#include <string.h>
int main(void){char s[64];scanf("%63s",s);if(strlen(s)!=13){puts("INVALID");return 0;}
 int t=0;for(int i=0;i<12;i++)t+=(s[i]-'0')*(13-i);int c=(11-t%11)%10;puts(c==s[12]-'0'?"VALID":"INVALID");return 0;}""",
 [("1101700230678\n", "VALID")],
 [gen_id(1, True), gen_id(2, True), gen_id(3, False), gen_id(4, True), gen_id(5, False), L('1234567890123'), L('0000000000000')], o_thai,
 hint="ใช้สตริง char s[]; ตัวเลขของอักขระ = s[i]-'0'; หลักที่ i (เริ่ม 0) คูณด้วย 13-i")

# =================================================================== p03 อาร์เรย์
TOPICS['p03'] = ('อาร์เรย์ 1 มิติ', '📊', '#059669')
def toks(i): return list(map(int, i.split()))
def o_mma(i):
    t = toks(i); a = t[1:1+t[0]]; return f'{max(a)} {min(a)} {sum(a)/len(a):.2f}'
def arr(seed, n, lo, hi): r = rnd(seed); return L(n, ints(r, n, lo, hi))
prob('p03', '1', 'easy', 'สรุปยอดขายรายวัน (มากสุด น้อยสุด เฉลี่ย)',
"""ร้านบันทึกยอดขาย n วัน (จำนวนเต็ม) แสดง "ยอดสูงสุด ยอดต่ำสุด ค่าเฉลี่ย" (ค่าเฉลี่ยทศนิยม 2 ตำแหน่ง) คั่นด้วยช่องว่าง
Input: บรรทัดแรก n  /  บรรทัดที่สอง ยอดขาย n ค่า      (1 <= n <= 1000)""",
r"""
#include <stdio.h>
int main(void){int n,a[1005];scanf("%d",&n);long long s=0;int mx,mn;for(int i=0;i<n;i++){scanf("%d",&a[i]);s+=a[i];if(i==0||a[i]>mx)mx=a[i];if(i==0||a[i]<mn)mn=a[i];}
 printf("%d %d %.2f\n",mx,mn,(double)s/n);return 0;}""",
 [("5\n100 250 80 90 300\n", "300 80 164.00")], [L(1, 5), arr(1, 10, -50, 50), arr(2, 100, 0, 10000), L(3, '7 7 7')], o_mma, opts='compare=float')

def o_rev(i): t = toks(i); return ' '.join(map(str, t[1:1+t[0]][::-1]))
prob('p03', '2', 'easy', 'กลับลำดับรายชื่อคิว',
"""รับจำนวนเต็ม n ตัว แล้วแสดงค่าทั้งหมดในลำดับกลับด้านจากท้ายมาหน้า คั่นด้วยช่องว่าง (n <= 1000)""",
r"""
#include <stdio.h>
int main(void){int n,a[1005];scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d",&a[i]);for(int i=n-1;i>=0;i--)printf("%d%c",a[i],i?' ':'\n');return 0;}""",
 [("4\n1 2 3 4\n", "4 3 2 1")], [L(1, 9), arr(3, 20, -9, 9), arr(4, 500, 0, 99)], o_rev)

def o_pf(i):
    t = toks(i); a = t[1:1+t[0]]; return f'{sum(1 for x in a if x >= 50)} {sum(1 for x in a if x < 50)}'
prob('p03', '3', 'easy', 'นับนักเรียนสอบผ่าน-ตก',
"""มีคะแนนสอบของนักเรียน n คน (0-100) คะแนน 50 ขึ้นไปถือว่าผ่าน แสดง "จำนวนคนผ่าน จำนวนคนไม่ผ่าน" คั่นด้วยช่องว่าง (n <= 1000)""",
r"""
#include <stdio.h>
int main(void){int n,p=0,f=0;scanf("%d",&n);for(int i=0;i<n;i++){int x;scanf("%d",&x);if(x>=50)p++;else f++;}printf("%d %d\n",p,f);return 0;}""",
 [("5\n80 45 50 49 100\n", "3 2")], [L(1, 0), L(1, 50), L(1, 49), arr(5, 100, 0, 100), arr(6, 1000, 0, 100)], o_pf)

def o_hot(i):
    t = toks(i); a = t[1:1+t[0]]; s = sum(a); n = len(a); return str(sum(1 for x in a if x * n > s))
prob('p03', '4', 'medium', 'วันที่ร้อนกว่าค่าเฉลี่ย',
"""บันทึกอุณหภูมิ n วัน นับจำนวนวันที่อุณหภูมิ "สูงกว่าค่าเฉลี่ย" ของทั้งช่วง (มากกว่าเท่านั้น ไม่รวมเท่ากับ)
แนะนำให้เปรียบเทียบด้วยจำนวนเต็ม (x*n > ผลรวม) เพื่อเลี่ยงปัญหาทศนิยม  Input: n แล้วตามด้วยอุณหภูมิ n ค่า (จำนวนเต็ม, n <= 1000)""",
r"""
#include <stdio.h>
int main(void){int n,a[1005];scanf("%d",&n);long long s=0;for(int i=0;i<n;i++){scanf("%d",&a[i]);s+=a[i];}
 int c=0;for(int i=0;i<n;i++)if((long long)a[i]*n>s)c++;printf("%d\n",c);return 0;}""",
 [("5\n30 32 35 28 31\n", "2")], [L(1, 30), L(4, '5 5 5 5'), arr(7, 30, 20, 40), arr(8, 1000, -20, 45), L(3, '-1 -2 -3')], o_hot,
 hint='หาผลรวมก่อน แล้ววนนับตัวที่ a[i]*n > ผลรวม (ใช้ long long)')

def o_uniq(i):
    t = toks(i); seen = []; 
    for x in t[1:1+t[0]]:
        if x not in seen: seen.append(x)
    return ' '.join(map(str, seen))
prob('p03', '5', 'medium', 'ลบรหัสสินค้าที่ซ้ำ',
"""รับรหัสสินค้า n ค่า (อาจซ้ำ) แสดงเฉพาะรหัสที่ไม่ซ้ำ โดยเก็บตัวที่พบ "ครั้งแรก" และคงลำดับเดิม  (n <= 1000)""",
r"""
#include <stdio.h>
int main(void){int n,a[1005],m=0;scanf("%d",&n);for(int i=0;i<n;i++){int x,d=0;scanf("%d",&x);for(int j=0;j<m;j++)if(a[j]==x){d=1;break;}if(!d)a[m++]=x;}
 for(int i=0;i<m;i++)printf("%d%c",a[i],i+1<m?' ':'\n');return 0;}""",
 [("7\n3 1 3 2 1 5 2\n", "3 1 2 5")], [L(1, 5), L(5, '4 4 4 4 4'), arr(9, 30, 1, 10), arr(10, 800, 0, 500)], o_uniq,
 hint='เก็บค่าที่ไม่ซ้ำในอาร์เรย์ใหม่ ก่อนเพิ่มทุกครั้งให้วนเช็กว่ามีอยู่แล้วหรือยัง')

def o_rot(i):
    t = toks(i); n, k = t[0], t[1]; a = t[2:2+n]; k %= n; return ' '.join(map(str, a[-k:] + a[:-k] if k else a))
def rot_case(seed, n, k): r = rnd(seed); return L(f'{n} {k}', ints(r, n, 1, 99))
prob('p03', '6', 'hard', 'หมุนตู้ล็อกเกอร์',
"""มีป้ายเลข n ใบเรียงเป็นแถว หมุน "ไปทางขวา" k ครั้ง (ใบสุดท้ายย้ายไปหน้าสุดทีละใบ) แสดงลำดับป้ายหลังหมุน
Input: บรรทัดแรก n k  /  บรรทัดที่สอง ป้าย n ค่า   (1 <= n <= 1000, 0 <= k <= 10^9 — วนทีละครั้งจะช้าเกินไป)""",
r"""
#include <stdio.h>
int main(void){int n;long long k;int a[1005],b[1005];scanf("%d %lld",&n,&k);for(int i=0;i<n;i++)scanf("%d",&a[i]);
 k%=n;for(int i=0;i<n;i++)b[(i+k)%n]=a[i];for(int i=0;i<n;i++)printf("%d%c",b[i],i+1<n?' ':'\n');return 0;}""",
 [("5 2\n1 2 3 4 5\n", "4 5 1 2 3")], [L('1 1000000000', [7]), rot_case(11, 6, 0), rot_case(12, 6, 6), rot_case(13, 10, 3), rot_case(14, 500, 999999999), rot_case(15, 1000, 1000000000)], o_rot,
 hint='หมุน k ครั้ง = หมุน k % n ครั้ง; ตำแหน่งใหม่ของ a[i] คือ (i + k) % n')

def o_kad(i):
    t = toks(i); a = t[1:1+t[0]]; best = cur = a[0]
    for x in a[1:]: cur = max(x, cur + x); best = max(best, cur)
    return str(best)
prob('p03', '7', 'hard', 'ช่วงเวลากำไรต่อเนื่องสูงสุด',
"""ร้านบันทึกกำไร/ขาดทุนรายวัน n วัน (ติดลบคือขาดทุน) ต้องเลือกช่วงวันที่ "ต่อเนื่องกัน" อย่างน้อย 1 วัน ให้ผลรวมกำไรมากที่สุด แสดงผลรวมนั้น
Input: n แล้วตามด้วยกำไรรายวัน n ค่า (n <= 1000, ค่าอยู่ในช่วง ±10000)""",
r"""
#include <stdio.h>
int main(void){int n,a[1005];scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d",&a[i]);
 long long best=a[0],cur=a[0];for(int i=1;i<n;i++){cur=cur+a[i]>a[i]?cur+a[i]:a[i];if(cur>best)best=cur;}printf("%lld\n",best);return 0;}""",
 [("8\n-2 1 -3 4 -1 2 1 -5\n", "6")], [L(1, -5), L(3, '-3 -1 -2'), arr(16, 20, -10, 10), arr(17, 1000, -10000, 10000), L(4, '5 -9 6 4')], o_kad,
 hint='เดินผ่านทีละวัน เก็บ cur = ผลรวมของช่วงที่จบที่วันนี้ = max(วันนี้, cur+วันนี้) และจำค่ามากสุดที่เคยเจอ')

def o_mode(i):
    t = toks(i); a = t[1:1+t[0]]; best = max(((a.count(x), -x) for x in set(a))); return f'{-best[1]} {best[0]}'
prob('p03', '8', 'hard', 'คะแนนที่พบบ่อยที่สุด (ฐานนิยม)',
"""รับค่า n ค่า แสดง "ค่าที่ปรากฏบ่อยที่สุด" และ "จำนวนครั้งที่ปรากฏ" คั่นด้วยช่องว่าง ถ้ามีหลายค่าปรากฏบ่อยเท่ากัน ให้เลือกค่าที่ "น้อยที่สุด"
(n <= 1000, ค่าอยู่ในช่วง ±1000000)""",
r"""
#include <stdio.h>
int main(void){int n,a[1005];scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d",&a[i]);int bv=0,bc=0;
 for(int i=0;i<n;i++){int c=0;for(int j=0;j<n;j++)if(a[j]==a[i])c++;if(c>bc||(c==bc&&a[i]<bv)){bc=c;bv=a[i];}}
 printf("%d %d\n",bv,bc);return 0;}""",
 [("7\n5 3 5 3 9 5 3\n", "3 3")], [L(1, 4), L(4, '1 2 3 4'), L(6, '-1 -1 2 2 -3 -3'), arr(18, 50, 1, 8), arr(19, 1000, -1000000, 1000000), arr(20, 1000, 0, 5)], o_mode,
 hint='สำหรับแต่ละตัวนับความถี่ด้วยลูปซ้อน แล้วอัปเดตคำตอบเมื่อความถี่มากกว่า หรือเท่ากันแต่ค่าน้อยกว่า')

# =================================================================== p04 สตริง
TOPICS['p04'] = ('สตริงและตัวอักษร', '🔤', '#d97706')
def o_vow(i):
    s = i.rstrip('\n'); v = sum(c.lower() in 'aeiou' for c in s if c.isalpha()); a = sum(c.isalpha() for c in s); return f'{v} {a - v}'
prob('p04', '1', 'easy', 'นับสระและพยัญชนะ',
"""รับประโยคภาษาอังกฤษ 1 บรรทัด (มีช่องว่างและเครื่องหมายได้ ยาวไม่เกิน 200 ตัวอักษร) นับ "จำนวนสระ (a e i o u ไม่สนตัวพิมพ์)" และ "จำนวนพยัญชนะ"
นับเฉพาะตัวอักษร A-Z a-z เท่านั้น แสดงสองค่านี้คั่นด้วยช่องว่าง""",
r"""
#include <stdio.h>
#include <ctype.h>
int main(void){char s[300];fgets(s,sizeof s,stdin);int v=0,c=0;
 for(int i=0;s[i];i++){if(!isalpha((unsigned char)s[i]))continue;char l=tolower(s[i]);if(l=='a'||l=='e'||l=='i'||l=='o'||l=='u')v++;else c++;}
 printf("%d %d\n",v,c);return 0;}""",
 [("Hello World\n", "3 7")], ['A\n', 'rhythm\n', 'Programming in C is FUN!!! 123\n', 'AEIOU aeiou xyz\n', '12345 ... ???\n'], o_vow)

def o_pal(i): s = i.strip().lower(); return 'YES' if s == s[::-1] else 'NO'
prob('p04', '2', 'easy', 'ตรวจคำพาลินโดรม',
"""รับคำ 1 คำ (ตัวอักษรอังกฤษ ไม่มีช่องว่าง) ตรวจว่าอ่านจากหน้าไปหลังและหลังไปหน้าได้เหมือนกันหรือไม่ โดยไม่สนตัวพิมพ์เล็กใหญ่ ตอบ YES หรือ NO""",
r"""
#include <stdio.h>
#include <string.h>
#include <ctype.h>
int main(void){char s[300];scanf("%299s",s);int n=strlen(s),ok=1;for(int i=0;i<n/2;i++)if(tolower(s[i])!=tolower(s[n-1-i]))ok=0;puts(ok?"YES":"NO");return 0;}""",
 [("Level\n", "YES"), ("Hello\n", "NO")], ['a\n', 'ab\n', 'Racecar\n', 'abcdeedcba\n', 'abcdefedcba\n', 'AbBa\n'], o_pal)

def o_wc(i): return str(len(i.split()))
prob('p04', '3', 'easy', 'นับจำนวนคำในประโยค',
"""รับประโยค 1 บรรทัด (ยาวไม่เกิน 300 ตัวอักษร) นับจำนวนคำ โดย "คำ" คือกลุ่มตัวอักษรที่ไม่ใช่ช่องว่างติดกัน (อาจมีช่องว่างซ้ำหลายตัว หรือขึ้นต้น/ลงท้ายด้วยช่องว่าง)""",
r"""
#include <stdio.h>
int main(void){char s[400];fgets(s,sizeof s,stdin);int w=0,in=0;for(int i=0;s[i];i++){int sp=s[i]==' '||s[i]=='\n'||s[i]=='\t'||s[i]=='\r';if(!sp&&!in)w++;in=!sp;}printf("%d\n",w);return 0;}""",
 [("I love C programming\n", "4")], ['hello\n', '   many    spaces   here   \n', 'a b c d e f g h i j\n', ' \n', 'one,two three.\n'], o_wc,
 hint='ใช้ตัวแปร in = กำลังอยู่ในคำหรือไม่ เจอตัวอักษรที่ไม่ใช่ช่องว่างขณะ in==0 คือเริ่มคำใหม่')

def o_caesar(i):
    k, s = i.split('\n', 1); k = int(k) % 26; out = []
    for c in s.rstrip('\n'):
        if c.isupper(): out.append(chr((ord(c) - 65 + k) % 26 + 65))
        elif c.islower(): out.append(chr((ord(c) - 97 + k) % 26 + 97))
        else: out.append(c)
    return ''.join(out)
prob('p04', '4', 'medium', 'เข้ารหัสซีซาร์',
"""เข้ารหัสข้อความโดยเลื่อนตัวอักษรไปข้างหน้า k ตำแหน่ง (วนจาก z กลับ a) คงตัวพิมพ์เล็ก/ใหญ่เดิม ส่วนอักขระอื่น (ช่องว่าง ตัวเลข เครื่องหมาย) ไม่เปลี่ยน
Input: บรรทัดแรก k (0 <= k <= 1000)  /  บรรทัดที่สอง ข้อความ (ยาวไม่เกิน 200 ตัวอักษร)""",
r"""
#include <stdio.h>
int main(void){int k;char s[300];scanf("%d ",&k);fgets(s,sizeof s,stdin);k%=26;
 for(int i=0;s[i]&&s[i]!='\n';i++){char c=s[i];if(c>='A'&&c<='Z')c='A'+(c-'A'+k)%26;else if(c>='a'&&c<='z')c='a'+(c-'a'+k)%26;putchar(c);}putchar('\n');return 0;}""",
 [("3\nHello, World!\n", "Khoor, Zruog!")], ['0\nabc XYZ\n', '26\nSame text 123\n', '13\nThe Quick Brown Fox\n', '1000\nZebra zone!\n', '25\nabcxyz\n'], o_caesar,
 hint='ลบ \'a\' หรือ \'A\' ได้ตำแหน่ง 0-25 บวก k แล้ว mod 26 บวกกลับ; อย่าลืม k%=26')

def o_freq(i):
    s = i.lower(); return '\n'.join(f'{c} {s.count(c)}' for c in string.ascii_lowercase if s.count(c))
prob('p04', '5', 'medium', 'ความถี่ของตัวอักษร',
"""รับประโยค 1 บรรทัด นับจำนวนครั้งของตัวอักษร a-z แต่ละตัว (ไม่สนตัวพิมพ์เล็กใหญ่) แสดงเฉพาะตัวที่ปรากฏอย่างน้อย 1 ครั้ง
เรียงตามตัวอักษร a ถึง z บรรทัดละ "ตัวอักษร จำนวน\"""",
r"""
#include <stdio.h>
#include <ctype.h>
int main(void){char s[400];fgets(s,sizeof s,stdin);int c[26]={0};for(int i=0;s[i];i++)if(isalpha((unsigned char)s[i]))c[tolower(s[i])-'a']++;
 for(int i=0;i<26;i++)if(c[i])printf("%c %d\n",'a'+i,c[i]);return 0;}""",
 [("Banana\n", "a 3\nb 1\nn 2")], ['a\n', 'Hello World\n', 'zzzZZZ aaa\n', 'The quick brown fox jumps over the lazy dog\n', 'AaBbCc 123\n'], o_freq,
 hint='ใช้อาร์เรย์นับ 26 ช่อง index = ตัวพิมพ์เล็ก - \'a\'')

def o_rle(i):
    s = i.strip(); out = []; k = 0
    while k < len(s):
        j = k
        while j < len(s) and s[j] == s[k]: j += 1
        out.append(f'{s[k]}{j-k}'); k = j
    return ''.join(out)
def gen_rle(seed, n): r = rnd(seed); return L(''.join(r.choice('aab') * r.randint(1, 14) for _ in range(n)))
prob('p04', '6', 'hard', 'บีบอัดข้อความแบบ Run-Length',
"""บีบอัดสตริงโดยแทนตัวอักษรที่ซ้ำติดกันด้วย "ตัวอักษร ตามด้วยจำนวนครั้ง" เช่น aaabccdddd -> a3b1c2d4 (ตัวที่ไม่ซ้ำก็ต้องมี 1 กำกับ)
Input: สตริงไม่มีช่องว่างยาวไม่เกิน 1000 ตัว  Output: สตริงที่บีบอัดแล้ว (จำนวนครั้งอาจมากกว่า 9 ได้)""",
r"""
#include <stdio.h>
#include <string.h>
int main(void){char s[1100];scanf("%1099s",s);int n=strlen(s);for(int i=0;i<n;){int j=i;while(j<n&&s[j]==s[i])j++;printf("%c%d",s[i],j-i);i=j;}putchar('\n');return 0;}""",
 [("aaabccdddd\n", "a3b1c2d4")], ['a\n', 'aaaaaaaaaaaa\n', 'abcabc\n', gen_rle(21, 5), gen_rle(22, 60), 'zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz\n'], o_rle,
 hint='นับความยาวของกลุ่มตัวอักษรเดียวกันที่ติดกัน พิมพ์ตัวอักษรตามด้วยจำนวน แล้วข้ามไปกลุ่มถัดไป')

def o_words(i):
    return ' '.join(w[:1].upper() + w[1:].lower() for w in reversed(i.split()))
prob('p04', '7', 'hard', 'กลับลำดับคำและจัดตัวพิมพ์',
"""รับประโยค 1 บรรทัด (ยาวไม่เกิน 300 ตัวอักษร) แสดง "คำทั้งหมดในลำดับกลับ" คั่นด้วยช่องว่างเดียว และปรับแต่ละคำให้ตัวแรกเป็นตัวพิมพ์ใหญ่ ตัวที่เหลือเป็นตัวพิมพ์เล็ก
(ในอินพุตอาจมีช่องว่างซ้ำหรือช่องว่างหน้า/หลังประโยค)""",
r"""
#include <stdio.h>
#include <string.h>
#include <ctype.h>
int main(void){char s[400];fgets(s,sizeof s,stdin);char *w[200];int n=0;
 for(char *p=strtok(s," \t\r\n");p;p=strtok(NULL," \t\r\n"))w[n++]=p;
 for(int i=n-1;i>=0;i--){for(int j=0;w[i][j];j++)putchar(j?tolower((unsigned char)w[i][j]):toupper((unsigned char)w[i][j]));putchar(i?' ':'\n');}
 if(n==0)putchar('\n');return 0;}""",
 [("hello BIG world\n", "World Big Hello")], ['one\n', '  many   spaces   here  \n', 'a b c\n', 'PYTHON is not C\n', 'The Quick Brown Fox Jumps\n'], o_words,
 hint='ตัดคำด้วย strtok เก็บตัวชี้ไว้ในอาร์เรย์ แล้ววนพิมพ์จากท้ายมาหน้า พิมพ์ตัวแรกด้วย toupper ที่เหลือ tolower')

def o_pw(i):
    s = i.rstrip('\n'); bad = []
    if len(s) < 8: bad.append(1)
    if not any(c.isupper() for c in s): bad.append(2)
    if not any(c.islower() for c in s): bad.append(3)
    if not any(c.isdigit() for c in s): bad.append(4)
    if not any(c in '!@#$%' for c in s): bad.append(5)
    if ' ' in s: bad.append(6)
    return ' '.join(map(str, bad)) if bad else 'OK'
prob('p04', '8', 'hard', 'ตรวจความแข็งแรงของรหัสผ่าน',
"""รหัสผ่านที่ดีต้องผ่านกฎ 6 ข้อ: (1) ยาวอย่างน้อย 8 ตัว (2) มีตัวพิมพ์ใหญ่ (3) มีตัวพิมพ์เล็ก (4) มีตัวเลข (5) มีสัญลักษณ์อย่างน้อยหนึ่งตัวจาก ! @ # $ % (6) ไม่มีช่องว่าง
รับรหัสผ่าน 1 บรรทัด (อาจมีช่องว่าง ยาวไม่เกิน 100) ถ้าผ่านทุกข้อแสดง OK ไม่เช่นนั้นแสดงหมายเลขข้อที่ "ไม่ผ่าน" เรียงจากน้อยไปมาก คั่นด้วยช่องว่าง""",
r"""
#include <stdio.h>
#include <string.h>
#include <ctype.h>
int main(void){char s[200];fgets(s,sizeof s,stdin);s[strcspn(s,"\n")]=0;int n=strlen(s),up=0,lo=0,di=0,sy=0,sp=0;
 for(int i=0;i<n;i++){unsigned char c=s[i];if(isupper(c))up=1;if(islower(c))lo=1;if(isdigit(c))di=1;if(strchr("!@#$%",c))sy=1;if(c==' ')sp=1;}
 int bad[6]={n<8,!up,!lo,!di,!sy,sp},any=0;for(int i=0;i<6;i++)if(bad[i]){printf(any?" %d":"%d",i+1);any=1;}
 puts(any?"":"OK");return 0;}""",
 [("Passw0rd!\n", "OK"), ("abc\n", "1 2 4 5")], ['Abcdef1!\n', 'abcdefgh\n', 'ABCDEFGH1\n', 'Ab1! x\n', 'Strong#Pass99\n', 'My Pass 1!\n', 'short\n'], o_pw,
 hint="ใช้ธงจริง/เท็จ 5 ตัว วนผ่านสตริงครั้งเดียว ใช้ strchr(\"!@#$%\", c) ตรวจสัญลักษณ์ (ระวัง strchr คืนค่าจริงเมื่อ c เป็น '\\0')")

# =================================================================== p05 ฟังก์ชัน
TOPICS['p05'] = ('ฟังก์ชัน', '🧩', '#db2777')
from math import gcd, comb
def o_gcd(i):
    a, b = map(int, i.split()); g = gcd(a, b); return f'{g} {a // g * b}'
prob('p05', '1', 'easy', 'ห.ร.ม. และ ค.ร.น. ด้วยฟังก์ชัน',
"""เขียนฟังก์ชัน gcd(a, b) หา ห.ร.ม. ของจำนวนเต็มบวกสองจำนวน (ใช้วิธีของยูคลิด) แล้วใช้ในการหา ค.ร.น. = a/gcd*b
รับ a b (1 <= a, b <= 10^9) แสดง "ห.ร.ม. ค.ร.น." คั่นด้วยช่องว่าง (ค.ร.น. อาจเกิน int)
เงื่อนไข: ต้องมีฟังก์ชันชื่อ gcd ในโปรแกรม""",
r"""
#include <stdio.h>
long long gcd(long long a,long long b){while(b){long long t=a%b;a=b;b=t;}return a;}
int main(void){long long a,b;scanf("%lld %lld",&a,&b);long long g=gcd(a,b);printf("%lld %lld\n",g,a/g*b);return 0;}""",
 [("12 18\n", "6 36")], ['1 1\n', '7 13\n', '100 75\n', '1000000000 999999999\n', '123456789 987654321\n', '48 48\n'], o_gcd,
 hint='gcd(a,b): ทำซ้ำ (a,b) = (b, a%b) จน b เป็น 0 แล้วคำตอบคือ a', opts='require=gcd')

def is_prime(n): return n > 1 and all(n % d for d in range(2, int(n**.5) + 1))
def o_isp(i): t = toks(i); return '\n'.join('YES' if is_prime(x) else 'NO' for x in t[1:1+t[0]])
prob('p05', '2', 'easy', 'ตรวจจำนวนเฉพาะหลายค่า',
"""เขียนฟังก์ชัน isPrime(n) คืนค่า 1 ถ้า n เป็นจำนวนเฉพาะ ไม่ใช่คืน 0 แล้วใช้ตรวจจำนวนที่รับเข้ามา q ค่า
Input: q แล้วตามด้วยตัวเลข q ค่า (1 <= q <= 1000, 1 <= n <= 10^9)  Output: YES/NO บรรทัดละค่า  เงื่อนไข: ต้องมีฟังก์ชัน isPrime""",
r"""
#include <stdio.h>
int isPrime(long long n){if(n<2)return 0;for(long long d=2;d*d<=n;d++)if(n%d==0)return 0;return 1;}
int main(void){int q;scanf("%d",&q);while(q--){long long n;scanf("%lld",&n);puts(isPrime(n)?"YES":"NO");}return 0;}""",
 [("4\n1 2 15 17\n", "NO\nYES\nNO\nYES")], [L(1, 1), L(5, '2 3 4 5 6'), L(3, '999999937 1000000000 999999929'), L(8, '97 100 101 7919 7921 1 0 2')], o_isp,
 hint='ลองหารด้วย d ตั้งแต่ 2 ขณะที่ d*d <= n (ใช้ long long กัน overflow)', opts='require=isPrime')

def o_fact(i): import math; return str(math.factorial(int(i)))
prob('p05', '3', 'easy', 'แฟกทอเรียลด้วยฟังก์ชัน',
"""เขียนฟังก์ชัน fact(n) คืน n! (ใช้ long long) รับ n (0 <= n <= 20) แล้วแสดงค่า n!  เงื่อนไข: ต้องมีฟังก์ชัน fact""",
r"""
#include <stdio.h>
long long fact(int n){long long r=1;for(int i=2;i<=n;i++)r*=i;return r;}
int main(void){int n;scanf("%d",&n);printf("%lld\n",fact(n));return 0;}""",
 [("5\n", "120")], [L(x) for x in (0, 1, 10, 15, 20)], o_fact, opts='require=fact')

DIG = '0123456789ABCDEF'
def o_base(i):
    n, b = map(int, i.split()); 
    if n == 0: return '0'
    s = ''
    while n: s = DIG[n % b] + s; n //= b
    return s
prob('p05', '4', 'medium', 'แปลงเลขฐาน',
"""เขียนฟังก์ชัน toBase(n, b) ที่พิมพ์เลข n (ฐานสิบ) ในฐาน b (2 <= b <= 16) หลักที่เกิน 9 ใช้ตัวพิมพ์ใหญ่ A-F
รับ n b (0 <= n <= 10^9) แล้วแสดงผล (n=0 แสดง 0)  เงื่อนไข: ต้องมีฟังก์ชัน toBase""",
r"""
#include <stdio.h>
void toBase(long long n,int b){char d[80];int k=0;const char *D="0123456789ABCDEF";if(n==0)d[k++]='0';while(n){d[k++]=D[n%b];n/=b;}while(k)putchar(d[--k]);putchar('\n');}
int main(void){long long n;int b;scanf("%lld %d",&n,&b);toBase(n,b);return 0;}""",
 [("255 16\n", "FF"), ("10 2\n", "1010")], ['0 2\n', '1 2\n', '1000000000 2\n', '1000000000 16\n', '12345 7\n', '65535 8\n', '99 10\n'], o_base,
 hint='หารด้วย b ซ้ำ เก็บเศษไว้ในอาร์เรย์ แล้วพิมพ์ย้อนกลับ ตัวเลข 10-15 ใช้ "0123456789ABCDEF"[เศษ]', opts='require=toBase')

def is_perfect(n): return n > 1 and sum(d for d in range(1, n) if n % d == 0) == n
def o_perf(i):
    n = int(i); p = [x for x in range(2, n + 1) if is_perfect(x)]
    return ' '.join(map(str, p)) if p else 'NONE'
prob('p05', '5', 'medium', 'ค้นหาจำนวนสมบูรณ์',
"""จำนวนสมบูรณ์คือจำนวนที่เท่ากับผลรวมของตัวหารแท้ทั้งหมด (ไม่รวมตัวมันเอง) เช่น 6 = 1+2+3
เขียนฟังก์ชัน isPerfect(n) แล้วแสดงจำนวนสมบูรณ์ทั้งหมดในช่วง 1..N คั่นด้วยช่องว่าง ถ้าไม่มีแสดง NONE  (N <= 10000)
เงื่อนไข: ต้องมีฟังก์ชัน isPerfect""",
r"""
#include <stdio.h>
int isPerfect(int n){if(n<2)return 0;int s=1;for(int d=2;d*d<=n;d++)if(n%d==0){s+=d;if(d!=n/d)s+=n/d;}return s==n;}
int main(void){int n,f=1;scanf("%d",&n);for(int i=1;i<=n;i++)if(isPerfect(i)){printf(f?"%d":" %d",i);f=0;}puts(f?"NONE":"");return 0;}""",
 [("30\n", "6 28")], [L(x) for x in (1, 5, 6, 28, 495, 496, 8128, 10000)], o_perf,
 hint='รวมตัวหารเป็นคู่ d และ n/d (ระวังกรณี d*d==n นับครั้งเดียว) เริ่มรวมจาก 1', opts='require=isPerfect')

def o_ncr(i): n, r = map(int, i.split()); return str(comb(n, r))
prob('p05', '6', 'hard', 'เลือกกรรมการ (nCr)',
"""เลือกกรรมการ r คนจากผู้สมัคร n คน ได้กี่วิธี = C(n, r) = n! / (r!(n-r)!)
เขียนฟังก์ชัน nCr(n, r) คืนค่าเป็น long long โดย "ห้ามคำนวณแฟกทอเรียลของ n ตรง ๆ" เพราะ n ใหญ่สุด 60 จะล้น
(ใช้สามเหลี่ยมปาสคาล หรือคูณและหารทีละตัวให้ลงตัวเสมอ)  Input: n r (0 <= r <= n <= 60)  เงื่อนไข: ต้องมีฟังก์ชัน nCr""",
r"""
#include <stdio.h>
long long nCr(int n,int r){if(r>n-r)r=n-r;long long v=1;for(int i=1;i<=r;i++){v=v*(n-r+i)/i;}return v;}
int main(void){int n,r;scanf("%d %d",&n,&r);printf("%lld\n",nCr(n,r));return 0;}""",
 [("5 2\n", "10"), ("10 0\n", "1")], ['0 0\n', '60 30\n', '60 1\n', '52 5\n', '40 20\n', '59 58\n', '10 10\n'], o_ncr,
 hint='v = v*(n-r+i)/i สำหรับ i=1..r ตัวคูณต่อเนื่อง i ตัวหารกันลงตัวเสมอ; ใช้ r = min(r, n-r) ให้ล้นยากขึ้น', opts='require=nCr')

ROM = [(1000, 'M'), (900, 'CM'), (500, 'D'), (400, 'CD'), (100, 'C'), (90, 'XC'), (50, 'L'), (40, 'XL'), (10, 'X'), (9, 'IX'), (5, 'V'), (4, 'IV'), (1, 'I')]
def o_rom(i):
    n = int(i); s = ''
    for v, r in ROM:
        while n >= v: s += r; n -= v
    return s
prob('p05', '7', 'hard', 'แปลงเป็นเลขโรมัน',
"""เขียนฟังก์ชัน toRoman(n) ที่พิมพ์เลขโรมันของ n (1 <= n <= 3999) ตามกฎมาตรฐาน: M=1000 D=500 C=100 L=50 X=10 V=5 I=1
และใช้รูปลบ CM=900 CD=400 XC=90 XL=40 IX=9 IV=4 เช่น 1994 -> MCMXCIV  เงื่อนไข: ต้องมีฟังก์ชัน toRoman""",
r"""
#include <stdio.h>
void toRoman(int n){int v[]={1000,900,500,400,100,90,50,40,10,9,5,4,1};const char*s[]={"M","CM","D","CD","C","XC","L","XL","X","IX","V","IV","I"};
 for(int i=0;i<13;i++)while(n>=v[i]){printf("%s",s[i]);n-=v[i];}putchar('\n');}
int main(void){int n;scanf("%d",&n);toRoman(n);return 0;}""",
 [("1994\n", "MCMXCIV"), ("4\n", "IV")], [L(x) for x in (1, 3, 9, 14, 40, 58, 444, 999, 2024, 3999)], o_rom,
 hint='เรียงตารางค่าจากมากไปน้อยรวมรูปลบไว้ด้วย แล้วลดค่า n ด้วยตัวใหญ่สุดที่ยังใส่ได้ ทำซ้ำ (Greedy)', opts='require=toRoman')

ONES = 'zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen'.split()
TENS = 'x x twenty thirty forty fifty sixty seventy eighty ninety'.split()
def words(n):
    if n < 20: return [ONES[n]]
    if n < 100: return [TENS[n // 10]] + (words(n % 10) if n % 10 else [])
    if n < 1000: return [ONES[n // 100], 'hundred'] + (words(n % 100) if n % 100 else [])
    return words(n // 1000) + ['thousand'] + (words(n % 1000) if n % 1000 else [])
def o_words2(i): return ' '.join(words(int(i)))
prob('p05', '8', 'hard', 'อ่านจำนวนเงินเป็นคำภาษาอังกฤษ',
"""เขียนฟังก์ชัน toWords(n) แปลงจำนวนเต็ม 0 <= n <= 99999 เป็นคำอ่านภาษาอังกฤษตัวพิมพ์เล็ก คั่นด้วยช่องว่าง "ไม่ใส่คำว่า and และไม่ใส่ขีด"
เช่น 0 -> zero, 21 -> twenty one, 105 -> one hundred five, 12034 -> twelve thousand thirty four
(ชื่อตัวเลข: one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen / twenty thirty forty fifty sixty seventy eighty ninety / hundred thousand)
เงื่อนไข: ต้องมีฟังก์ชัน toWords""",
r"""
#include <stdio.h>
const char*O[]={"zero","one","two","three","four","five","six","seven","eight","nine","ten","eleven","twelve","thirteen","fourteen","fifteen","sixteen","seventeen","eighteen","nineteen"};
const char*T[]={"","","twenty","thirty","forty","fifty","sixty","seventy","eighty","ninety"};
int first=1;
void w(const char*s){if(!first)putchar(' ');first=0;printf("%s",s);}
void part(int n){ /* 1..999 */
 if(n>=100){w(O[n/100]);w("hundred");n%=100;}
 if(n>=20){w(T[n/10]);n%=10;if(n)w(O[n]);}else if(n>0)w(O[n]);}
void toWords(int n){first=1;if(n==0){w("zero");putchar('\n');return;}
 if(n>=1000){part(n/1000);w("thousand");n%=1000;}
 if(n)part(n);putchar('\n');}
int main(void){int n;scanf("%d",&n);toWords(n);return 0;}""",
 [("12034\n", "twelve thousand thirty four")], [L(x) for x in (0, 7, 10, 19, 20, 21, 100, 105, 110, 999, 1000, 1001, 12000, 12034, 99999, 40404)], o_words2,
 hint='แยกเป็นส่วนพัน (n/1000) กับส่วนที่เหลือ แล้วเขียนฟังก์ชันช่วยอ่านเลข 1-999 (ร้อย + สิบ/หน่วย) ใช้อาร์เรย์ชื่อ 0-19 และชื่อหลักสิบ', opts='require=toWords')

# =================================================================== p06 Recursion
TOPICS['p06'] = ('Recursion', '🌀', '#0891b2')
def o_ds(i): return str(sum(map(int, i.strip())))
prob('p06', '1', 'easy', 'ผลรวมหลักด้วย Recursion',
"""เขียนฟังก์ชันเรียกซ้ำ digitSum(n) คืนผลรวมของทุกหลักของจำนวนเต็มไม่ติดลบ n (n <= 10^18)  ห้ามใช้ลูปใน digitSum
เงื่อนไข: ต้องมีฟังก์ชัน digitSum และห้ามใช้ for / while""",
r"""
#include <stdio.h>
int digitSum(long long n){if(n<10)return (int)n;return (int)(n%10)+digitSum(n/10);}
int main(void){long long n;scanf("%lld",&n);printf("%d\n",digitSum(n));return 0;}""",
 [("1234\n", "10")], [L(x) for x in (0, 9, 10, 99999, 123456789012345678, 1000000000000000000)], o_ds,
 hint='base case: n < 10 คืน n; ไม่เช่นนั้น คืน (n%10) + digitSum(n/10)', opts='require=digitSum\nforbid=for,while')

def o_pw(i): x, n = map(int, i.split()); return str(x ** n)
prob('p06', '2', 'easy', 'ยกกำลังด้วย Recursion',
"""เขียนฟังก์ชันเรียกซ้ำ power(x, n) คืนค่า x ยกกำลัง n (n >= 0) โดยนิยาม x^0 = 1 และ x^n = x * x^(n-1)
รับ x n (1 <= x <= 9, 0 <= n <= 18) แสดงผลลัพธ์ (long long)  เงื่อนไข: ต้องมีฟังก์ชัน power และห้ามใช้ for / while""",
r"""
#include <stdio.h>
long long power(long long x,int n){if(n==0)return 1;return x*power(x,n-1);}
int main(void){long long x;int n;scanf("%lld %d",&x,&n);printf("%lld\n",power(x,n));return 0;}""",
 [("2 10\n", "1024")], ['1 18\n', '9 0\n', '5 3\n', '9 18\n', '3 7\n', '7 1\n'], o_pw, opts='require=power\nforbid=for,while')

def o_sumto(i): n = int(i); return str(n * (n + 1) // 2)
prob('p06', '3', 'easy', 'ผลบวก 1 ถึง n แบบเรียกซ้ำ',
"""เขียนฟังก์ชันเรียกซ้ำ sumTo(n) = 1 + 2 + ... + n  รับ n (1 <= n <= 1000) แสดงผลบวก  เงื่อนไข: ต้องมีฟังก์ชัน sumTo และห้ามใช้ for / while""",
r"""
#include <stdio.h>
int sumTo(int n){if(n<=0)return 0;return n+sumTo(n-1);}
int main(void){int n;scanf("%d",&n);printf("%d\n",sumTo(n));return 0;}""",
 [("10\n", "55")], [L(x) for x in (1, 2, 100, 999, 1000)], o_sumto, opts='require=sumTo\nforbid=for,while')

def fib(n): a, b = 0, 1; [(a := b, b := a + b) for _ in range(0)]; 
def fibn(n):
    a, b = 0, 1
    for _ in range(n): a, b = b, a + b
    return a
def o_fibr(i): return str(fibn(int(i)))
prob('p06', '4', 'medium', 'ลำดับฟีโบนัชชีแบบเรียกซ้ำ',
"""ลำดับฟีโบนัชชี F(0)=0, F(1)=1, F(n)=F(n-1)+F(n-2)  เขียนฟังก์ชันเรียกซ้ำ fib(n) รับ n (0 <= n <= 30) แสดง F(n)
เงื่อนไข: ต้องมีฟังก์ชัน fib และห้ามใช้ for / while""",
r"""
#include <stdio.h>
int fib(int n){if(n<2)return n;return fib(n-1)+fib(n-2);}
int main(void){int n;scanf("%d",&n);printf("%d\n",fib(n));return 0;}""",
 [("10\n", "55")], [L(x) for x in (0, 1, 2, 5, 20, 27, 30)], o_fibr, opts='require=fib\nforbid=for,while', hint='base case สองตัว: n=0 และ n=1 (คืน n)')

def o_ispal(i): s = i.strip(); return 'YES' if s == s[::-1] else 'NO'
prob('p06', '5', 'medium', 'พาลินโดรมแบบเรียกซ้ำ',
"""เขียนฟังก์ชันเรียกซ้ำ isPal(s, i, j) ตรวจว่าสตริง s ช่วงตำแหน่ง i ถึง j เป็นพาลินโดรมหรือไม่ (เทียบตัวหน้าสุดกับตัวท้ายสุดแล้วเรียกซ้ำเข้าด้านใน)
รับคำ 1 คำ (ตัวพิมพ์เล็ก ไม่มีช่องว่าง ยาวไม่เกิน 1000) ตอบ YES/NO  เงื่อนไข: ต้องมีฟังก์ชัน isPal และห้ามใช้ for / while ใน isPal""",
r"""
#include <stdio.h>
#include <string.h>
int isPal(const char*s,int i,int j){if(i>=j)return 1;if(s[i]!=s[j])return 0;return isPal(s,i+1,j-1);}
int main(void){char s[1100];scanf("%1099s",s);puts(isPal(s,0,(int)strlen(s)-1)?"YES":"NO");return 0;}""",
 [("level\n", "YES"), ("hello\n", "NO")], ['a\n', 'ab\n', 'abba\n', 'abcba\n', 'abcda\n', 'madamimadam\n'], o_ispal, opts='require=isPal')

def o_bin(i): n = int(i); return bin(n)[2:]
prob('p06', '6', 'medium', 'พิมพ์เลขฐานสองด้วย Recursion',
"""เขียนฟังก์ชันเรียกซ้ำ printBin(n) พิมพ์เลขฐานสองของ n (0 <= n <= 10^9) โดยไม่มี 0 นำหน้า (n=0 พิมพ์ 0)
ไอเดีย: พิมพ์ของ n/2 ก่อน แล้วค่อยพิมพ์ n%2  เงื่อนไข: ต้องมีฟังก์ชัน printBin และห้ามใช้ for / while""",
r"""
#include <stdio.h>
void printBin(long long n){if(n>1)printBin(n/2);putchar('0'+(int)(n%2));}
int main(void){long long n;scanf("%lld",&n);printBin(n);putchar('\n');return 0;}""",
 [("10\n", "1010")], [L(x) for x in (0, 1, 2, 7, 8, 255, 1000000000)], o_bin, opts='require=printBin\nforbid=for,while')

def o_no11(i):
    n = int(i); out = [format(x, f'0{n}b') for x in range(2 ** n) if '11' not in format(x, f'0{n}b')]
    return '\n'.join([str(len(out))] + out)
prob('p06', '7', 'hard', 'รหัสไบนารีที่ไม่มี 1 ติดกัน',
"""สร้างรหัสไบนารียาว n บิต (0/1) ที่ "ไม่มี 1 สองตัวติดกัน" แสดงจำนวนรหัสทั้งหมดในบรรทัดแรก แล้วแสดงทุกรหัสเรียงตามลำดับพจนานุกรม (0 มาก่อน 1) บรรทัดละรหัส
Input: n (1 <= n <= 10)  แนะนำให้เขียนฟังก์ชันเรียกซ้ำ gen(pos, prev) ที่เติมทีละบิต  เงื่อนไข: ต้องมีฟังก์ชัน gen""",
r"""
#include <stdio.h>
int n,cnt;char buf[16];
void gen(int pos,int prev,int show){if(pos==n){buf[n]=0;if(show)puts(buf);cnt++;return;}
 buf[pos]='0';gen(pos+1,0,show);if(!prev){buf[pos]='1';gen(pos+1,1,show);}}
int main(void){scanf("%d",&n);gen(0,0,0);printf("%d\n",cnt);gen(0,0,1);return 0;}""",
 [("3\n", "5\n000\n001\n010\n100\n101")], [L(x) for x in (1, 2, 4, 6, 8, 10)], o_no11,
 hint='gen(pos, prev): ใส่ 0 ได้เสมอ ใส่ 1 ได้เมื่อบิตก่อนหน้าเป็น 0; ครบ n บิตให้พิมพ์ (นับก่อนโดยรันแบบไม่พิมพ์ก็ได้)', opts='require=gen')

def o_perm(i):
    from itertools import permutations
    n = int(i); return '\n'.join(' '.join(map(str, p)) for p in permutations(range(1, n + 1)))
prob('p06', '8', 'hard', 'จัดเรียงลำดับคิว (Permutation)',
"""มีคน n คน หมายเลข 1..n ต้องการแสดง "ทุกลำดับการยืนต่อแถว" เรียงตามลำดับพจนานุกรม (ลำดับที่ตัวหน้าสุดน้อยกว่ามาก่อน) บรรทัดละหนึ่งลำดับ คั่นด้วยช่องว่าง
Input: n (1 <= n <= 6)  เงื่อนไข: ต้องมีฟังก์ชัน permute""",
r"""
#include <stdio.h>
int n,a[10],used[10];
void permute(int pos){if(pos==n){for(int i=0;i<n;i++)printf("%d%c",a[i],i+1<n?' ':'\n');return;}
 for(int v=1;v<=n;v++)if(!used[v]){used[v]=1;a[pos]=v;permute(pos+1);used[v]=0;}}
int main(void){scanf("%d",&n);permute(0);return 0;}""",
 [("3\n", "1 2 3\n1 3 2\n2 1 3\n2 3 1\n3 1 2\n3 2 1")], [L(x) for x in (1, 2, 4, 5, 6)], o_perm,
 hint='วางทีละตำแหน่ง ลองค่า 1..n ที่ยังไม่ถูกใช้ (ใช้อาร์เรย์ used) เรียกตำแหน่งถัดไป แล้วคืนค่า used ก่อนลองค่าต่อไป', opts='require=permute')

def o_ways(i):
    t = int(i); w = [1] + [0] * t
    for c in (1, 2, 5, 10):
        for x in range(c, t + 1): w[x] += w[x - c]
    return str(w[t])
prob('p06', '9', 'hard', 'นับวิธีทอนเหรียญ',
"""ตู้ทอนเงินมีเหรียญ 1, 2, 5, 10 บาท (ไม่จำกัดจำนวน) ทอนเงิน X บาทได้กี่วิธี (ไม่สนลำดับ: 1+2 กับ 2+1 นับเป็นวิธีเดียวกัน)
Input: X (0 <= X <= 40)  ให้เขียนฟังก์ชันเรียกซ้ำ ways(x, k) = จำนวนวิธีทอน x โดยใช้เหรียญชนิดที่ k ลงไป  เงื่อนไข: ต้องมีฟังก์ชัน ways""",
r"""
#include <stdio.h>
int C[]={1,2,5,10};
long long ways(int x,int k){if(x==0)return 1;if(x<0||k<0)return 0;return ways(x-C[k],k)+ways(x,k-1);}
int main(void){int x;scanf("%d",&x);printf("%lld\n",ways(x,3));return 0;}""",
 [("5\n", "4")], [L(x) for x in (0, 1, 4, 10, 17, 25, 40)], o_ways,
 hint='ways(x,k) = ใช้เหรียญ k อย่างน้อยหนึ่งเหรียญ (ways(x-C[k],k)) + ไม่ใช้เหรียญ k เลย (ways(x,k-1))', opts='require=ways')

# =================================================================== p07 struct
TOPICS['p07'] = ('struct (โครงสร้างข้อมูล)', '🗂️', '#4f46e5')
def o_stu(i):
    n, a, b, c = i.split(); a, b, c = int(a), int(b), int(c); t = a + b + c; return f'{n} {t} {t/3:.2f}'
prob('p07', '1', 'easy', 'ใบรายงานผลนักเรียน',
"""กำหนด struct Student เก็บ name (สตริงไม่มีช่องว่าง) และคะแนน 3 วิชา รับข้อมูลนักเรียน 1 คน แสดง "ชื่อ คะแนนรวม ค่าเฉลี่ย (ทศนิยม 2 ตำแหน่ง)"
Input: name s1 s2 s3  เงื่อนไข: ต้องประกาศ struct Student""",
r"""
#include <stdio.h>
struct Student{char name[50];int s[3];};
int main(void){struct Student st;scanf("%49s %d %d %d",st.name,&st.s[0],&st.s[1],&st.s[2]);int t=st.s[0]+st.s[1]+st.s[2];printf("%s %d %.2f\n",st.name,t,t/3.0);return 0;}""",
 [("Somchai 80 75 90\n", "Somchai 245 81.67")], ['Ann 0 0 0\n', 'Bob 100 100 100\n', 'Chai 50 51 52\n', 'Dao 99 1 0\n'], o_stu, opts='compare=float')

import math
def o_dist(i):
    x1, y1, x2, y2 = map(int, i.split()); return f'{math.hypot(x1-x2, y1-y2):.2f}'
prob('p07', '2', 'easy', 'ระยะห่างระหว่างสองจุด',
"""กำหนด struct Point { int x, y; } รับจุดสองจุด แล้วแสดงระยะทางตรงระหว่างจุดทั้งสอง เป็นทศนิยม 2 ตำแหน่ง
Input: x1 y1 x2 y2 (จำนวนเต็ม ±10000)""",
r"""
#include <stdio.h>
#include <math.h>
struct Point{int x,y;};
double dist(struct Point a,struct Point b){double dx=a.x-b.x,dy=a.y-b.y;return sqrt(dx*dx+dy*dy);}
int main(void){struct Point a,b;scanf("%d %d %d %d",&a.x,&a.y,&b.x,&b.y);printf("%.2f\n",dist(a,b));return 0;}""",
 [("0 0 3 4\n", "5.00")], ['1 1 1 1\n', '-3 -4 0 0\n', '10000 10000 -10000 -10000\n', '1 2 4 6\n', '7 -2 3 9\n'], o_dist, opts='compare=float')

def o_date(i):
    d1, m1, y1, d2, m2, y2 = map(int, i.split()); a, b = (y1, m1, d1), (y2, m2, d2)
    return 'FIRST' if a < b else 'SECOND' if a > b else 'SAME'
prob('p07', '3', 'easy', 'เปรียบเทียบวันที่ด้วย struct',
"""กำหนด struct Date { int d, m, y; } รับวันที่สองวัน (วัน เดือน ปี) แล้วตอบว่า FIRST ถ้าวันแรกเกิดก่อน, SECOND ถ้าวันที่สองเกิดก่อน, SAME ถ้าวันเดียวกัน""",
r"""
#include <stdio.h>
struct Date{int d,m,y;};
int cmp(struct Date a,struct Date b){if(a.y!=b.y)return a.y<b.y?-1:1;if(a.m!=b.m)return a.m<b.m?-1:1;if(a.d!=b.d)return a.d<b.d?-1:1;return 0;}
int main(void){struct Date a,b;scanf("%d %d %d %d %d %d",&a.d,&a.m,&a.y,&b.d,&b.m,&b.y);int c=cmp(a,b);puts(c<0?"FIRST":c>0?"SECOND":"SAME");return 0;}""",
 [("1 1 2020 2 1 2020\n", "FIRST")], ['5 5 2005 5 5 2005\n', '31 12 1999 1 1 2000\n', '1 3 2021 28 2 2021\n', '10 10 2030 9 10 2030\n'], o_date)

def o_ss(i):
    t = i.split(); n = int(t[0]); rows = [(int(t[1+3*k]), t[2+3*k], int(t[3+3*k])) for k in range(n)]
    rows.sort(key=lambda r: (-r[2], r[0])); return '\n'.join(f'{a} {b} {c}' for a, b, c in rows)
def stu(seed, n):
    r = rnd(seed); ids = r.sample(range(1000, 9999), n)
    return L(n, *[f'{i} {"ABCDEFGH"[r.randint(0,7)]}{r.randint(1,99)} {r.randint(40,100)}' for i in ids])
prob('p07', '4', 'medium', 'จัดอันดับนักศึกษาตามคะแนน',
"""รับข้อมูลนักศึกษา n คน (รหัส ชื่อ คะแนน) ด้วย struct แล้วเรียงจากคะแนนมากไปน้อย ถ้าคะแนนเท่ากันให้เรียงตามรหัสน้อยไปมาก
แสดงข้อมูลบรรทัดละคน "รหัส ชื่อ คะแนน"  (n <= 200, รหัสไม่ซ้ำกัน, ชื่อไม่มีช่องว่าง)""",
r"""
#include <stdio.h>
struct S{int id;char name[30];int sc;};
int main(void){int n;struct S a[205];scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d %29s %d",&a[i].id,a[i].name,&a[i].sc);
 for(int i=0;i<n;i++)for(int j=0;j+1<n-i;j++){struct S x=a[j],y=a[j+1];if(x.sc<y.sc||(x.sc==y.sc&&x.id>y.id)){a[j]=y;a[j+1]=x;}}
 for(int i=0;i<n;i++)printf("%d %s %d\n",a[i].id,a[i].name,a[i].sc);return 0;}""",
 [("3\n102 Ann 80\n101 Bob 90\n100 Cat 80\n", "101 Bob 90\n100 Cat 80\n102 Ann 80")], [stu(1, 1), stu(2, 12), stu(3, 60), stu(4, 200), L(3, '5 A 10', '3 B 10', '4 C 10')], o_ss,
 hint='เรียงด้วย bubble/selection sort ของอาร์เรย์ struct เงื่อนไขสลับ: คะแนนน้อยกว่า หรือ (คะแนนเท่ากันและรหัสมากกว่า)')

def o_stock(i):
    t = i.split(); n = int(t[0]); items = {}; order = []; p = 1
    for _ in range(n): items[t[p]] = [int(t[p+1]), int(t[p+2])]; order.append(t[p]); p += 3
    m = int(t[p]); p += 1; rev = 0; fail = 0
    for _ in range(m):
        nm, q = t[p], int(t[p+1]); p += 2
        if nm in items and items[nm][0] >= q: items[nm][0] -= q; rev += q * items[nm][1]
        else: fail += 1
    return '\n'.join([f'{k} {items[k][0]}' for k in order] + [f'revenue {rev}', f'failed {fail}'])
prob('p07', '5', 'medium', 'ระบบสต็อกสินค้า',
"""ร้านมีสินค้า n รายการ (ชื่อ จำนวนคงเหลือ ราคาต่อชิ้น) แล้วมีรายการขาย m ครั้ง (ชื่อสินค้า จำนวนที่ลูกค้าซื้อ)
ขายสำเร็จเมื่อมีสินค้านั้นและจำนวนคงเหลือเพียงพอ (ตัดสต็อก และบวกรายได้ = จำนวน x ราคา) ถ้าไม่มีสินค้าหรือไม่พอ ถือว่าขายไม่สำเร็จ (ไม่ตัดสต็อก)
แสดงสินค้าตามลำดับที่รับเข้ามา "ชื่อ คงเหลือ" ต่อด้วยบรรทัด "revenue รายได้รวม" และ "failed จำนวนครั้งที่ขายไม่สำเร็จ"
Input: n  /  n บรรทัด ชื่อ จำนวน ราคา  /  m  /  m บรรทัด ชื่อ จำนวน    (n, m <= 100, ชื่อไม่มีช่องว่าง)""",
r"""
#include <stdio.h>
#include <string.h>
struct Item{char name[30];int qty,price;};
int main(void){int n,m;struct Item it[105];scanf("%d",&n);for(int i=0;i<n;i++)scanf("%29s %d %d",it[i].name,&it[i].qty,&it[i].price);
 scanf("%d",&m);long long rev=0;int fail=0;while(m--){char nm[30];int q;scanf("%29s %d",nm,&q);int f=-1;for(int i=0;i<n;i++)if(strcmp(it[i].name,nm)==0)f=i;
  if(f>=0&&it[f].qty>=q){it[f].qty-=q;rev+=(long long)q*it[f].price;}else fail++;}
 for(int i=0;i<n;i++)printf("%s %d\n",it[i].name,it[i].qty);printf("revenue %lld\nfailed %d\n",rev,fail);return 0;}""",
 [("2\npen 10 5\nbook 3 120\n3\npen 4\nbook 5\nbag 1\n", "pen 6\nbook 3\nrevenue 20\nfailed 2")],
 [L(1, 'a 1 1', 1, 'a 1'), L(2, 'x 5 10', 'y 5 20', 4, 'x 5', 'y 6', 'x 1', 'z 1'), L(3, 'a 100 1', 'b 100 2', 'c 100 3', 6, 'a 50', 'b 50', 'c 50', 'a 50', 'b 51', 'c 50')], o_stock,
 hint='ค้นหาสินค้าตามชื่อด้วย strcmp ในลูป เก็บดัชนีที่พบ ถ้าพบและ qty พอจึงขาย; รายได้ใช้ long long')

def o_conf(i):
    t = list(map(int, i.split())); n = t[0]; cl = [(t[1+2*k], t[2+2*k]) for k in range(n)]
    return str(sum(1 for a in range(n) for b in range(a+1, n) if cl[a][0] < cl[b][1] and cl[b][0] < cl[a][1]))
def gen_cl(seed, n):
    r = rnd(seed); rows = []
    for _ in range(n): s = r.randint(8, 18) * 100 + r.choice((0, 30)); rows.append(f'{s} {s + r.choice((100, 130, 200, 230, 300))}')
    return L(n, *rows)
prob('p07', '6', 'hard', 'ตรวจคาบเรียนที่ชนกัน',
"""มีคาบเรียน n คาบ แต่ละคาบมี "เวลาเริ่ม เวลาจบ" ในรูปแบบ HHMM (เช่น 0930 = 09:30, 1300 = 13:00 อ่านเป็นจำนวนเต็ม 930, 1300 ได้)
ใช้ struct Slot เก็บคาบเรียน นับจำนวน "คู่ของคาบที่ชนกัน" (ช่วงเวลาซ้อนกันจริง; คาบที่จบเวลาเดียวกับที่อีกคาบเริ่มไม่ถือว่าชน)
Input: n  /  n บรรทัด start end  (n <= 200)  Output: จำนวนคู่ที่ชนกัน""",
r"""
#include <stdio.h>
struct Slot{int s,e;};
int main(void){int n;struct Slot a[205];scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d %d",&a[i].s,&a[i].e);
 int c=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(a[i].s<a[j].e&&a[j].s<a[i].e)c++;printf("%d\n",c);return 0;}""",
 [("3\n900 1100\n1000 1200\n1200 1400\n", "1")], [L(1, '900 1000'), L(2, '900 1000', '1000 1100'), L(2, '900 1000', '900 1000'), gen_cl(31, 20), gen_cl(32, 200)], o_conf,
 hint='สองช่วง [s1,e1) กับ [s2,e2) ซ้อนกันก็ต่อเมื่อ s1 < e2 และ s2 < e1 ลองทุกคู่ (i<j)')

def o_book(i):
    n = int(i.split('\n', 1)[0]); ln = i.split('\n')[1:1+n]; book = {}; out = []
    for l in ln:
        p = l.split(); c = p[0]
        if c == 'ADD':
            out.append('UPDATED' if p[1] in book else 'ADDED'); book[p[1]] = p[2]
        elif c == 'FIND': out.append(book.get(p[1], 'NOT FOUND'))
        else:
            if p[1] in book: del book[p[1]]; out.append('DELETED')
            else: out.append('NOT FOUND')
    return '\n'.join(out)
def gen_book(seed, n):
    r = rnd(seed); names = ['ann', 'bob', 'cat', 'dan', 'eve', 'fay']; rows = []
    for _ in range(n):
        c = r.choice(('ADD', 'ADD', 'FIND', 'DEL')); nm = r.choice(names)
        rows.append(f'ADD {nm} 08{r.randint(10000000, 99999999)}' if c == 'ADD' else f'{c} {nm}')
    return L(n, *rows)
prob('p07', '7', 'hard', 'สมุดโทรศัพท์',
"""สร้างสมุดโทรศัพท์ด้วยอาร์เรย์ของ struct (ชื่อ เบอร์) ประมวลผลคำสั่ง n คำสั่ง:
• ADD ชื่อ เบอร์  — ถ้ามีชื่อนี้อยู่แล้วให้แก้เบอร์และแสดง UPDATED ถ้ายังไม่มีให้เพิ่มและแสดง ADDED
• FIND ชื่อ — แสดงเบอร์ของชื่อนั้น ถ้าไม่มีแสดง NOT FOUND
• DEL ชื่อ — ลบชื่อนั้นแล้วแสดง DELETED ถ้าไม่มีแสดง NOT FOUND
Input: n  /  n บรรทัดคำสั่ง (ชื่อและเบอร์ไม่มีช่องว่าง ยาวไม่เกิน 20, สมุดเก็บได้พร้อมกันไม่เกิน 100 รายการ)  Output: ผลของแต่ละคำสั่งบรรทัดละหนึ่งบรรทัด""",
r"""
#include <stdio.h>
#include <string.h>
struct E{char name[24],tel[24];};
struct E b[105];int m;
int find(const char*s){for(int i=0;i<m;i++)if(strcmp(b[i].name,s)==0)return i;return -1;}
int main(void){int n;scanf("%d",&n);while(n--){char c[8],nm[24],t[24];scanf("%7s %23s",c,nm);
  if(!strcmp(c,"ADD")){scanf("%23s",t);int f=find(nm);if(f>=0){strcpy(b[f].tel,t);puts("UPDATED");}else{strcpy(b[m].name,nm);strcpy(b[m++].tel,t);puts("ADDED");}}
  else if(!strcmp(c,"FIND")){int f=find(nm);puts(f>=0?b[f].tel:"NOT FOUND");}
  else{int f=find(nm);if(f<0)puts("NOT FOUND");else{b[f]=b[--m];puts("DELETED");}}}
 return 0;}""",
 [("5\nADD ann 0811111111\nFIND ann\nADD ann 0822222222\nDEL bob\nDEL ann\n", "ADDED\n0811111111\nUPDATED\nNOT FOUND\nDELETED")],
 [L(1, 'FIND zed'), gen_book(33, 12), gen_book(34, 60), gen_book(35, 100)], o_book,
 hint='ใช้ฟังก์ชัน find(ชื่อ) คืนดัชนี ลบโดยเอารายการสุดท้ายมาทับตำแหน่งที่ลบแล้วลด m')

def o_league(i):
    t = i.split(); n, m = int(t[0]), int(t[1]); names = t[2:2+n]; st = {x: [0, 0, 0] for x in names}; p = 2 + n
    for _ in range(m):
        a, b, ga, gb = t[p], t[p+1], int(t[p+2]), int(t[p+3]); p += 4
        st[a][1] += ga - gb; st[b][1] += gb - ga; st[a][2] += ga; st[b][2] += gb
        if ga > gb: st[a][0] += 3
        elif ga < gb: st[b][0] += 3
        else: st[a][0] += 1; st[b][0] += 1
    rows = sorted(names, key=lambda x: (-st[x][0], -st[x][1], -st[x][2], x))
    return '\n'.join(f'{k+1} {x} {st[x][0]} {st[x][1]} {st[x][2]}' for k, x in enumerate(rows))
def gen_league(seed, n, m):
    r = rnd(seed); names = [f'T{k}' for k in range(1, n + 1)]; rows = []
    for _ in range(m):
        a, b = r.sample(names, 2); rows.append(f'{a} {b} {r.randint(0,4)} {r.randint(0,4)}')
    return L(f'{n} {m}', names, *rows)
prob('p07', '8', 'hard', 'ตารางคะแนนลีกฟุตบอล',
"""ลีกมีทีม n ทีม และผลการแข่งขัน m นัด ("ทีมเหย้า ทีมเยือน ประตูเหย้า ประตูเยือน") ชนะได้ 3 คะแนน เสมอได้ฝ่ายละ 1 แพ้ 0
ใช้ struct Team เก็บ ชื่อ คะแนน ผลต่างประตู (ได้-เสีย) และประตูได้  จัดอันดับโดยเรียงตาม: คะแนนมากกว่าก่อน, ถ้าเท่ากันดูผลต่างประตูมากกว่า, ถ้าเท่ากันดูประตูได้มากกว่า, ถ้ายังเท่ากันเรียงตามชื่อ (ตามพจนานุกรม)
แสดงตาราง บรรทัดละทีม "อันดับ ชื่อ คะแนน ผลต่างประตู ประตูได้"
Input: บรรทัดแรก n m  /  บรรทัดที่สอง ชื่อทีม n ชื่อ (ไม่มีช่องว่าง)  /  m บรรทัดผลการแข่งขัน   (n <= 20, m <= 200)""",
r"""
#include <stdio.h>
#include <string.h>
struct T{char name[24];int pts,gd,gf;};
int better(struct T*a,struct T*b){if(a->pts!=b->pts)return a->pts>b->pts;if(a->gd!=b->gd)return a->gd>b->gd;if(a->gf!=b->gf)return a->gf>b->gf;return strcmp(a->name,b->name)<0;}
int idx(struct T*t,int n,const char*s){for(int i=0;i<n;i++)if(!strcmp(t[i].name,s))return i;return -1;}
int main(void){int n,m;struct T t[25];scanf("%d %d",&n,&m);for(int i=0;i<n;i++){scanf("%23s",t[i].name);t[i].pts=t[i].gd=t[i].gf=0;}
 while(m--){char a[24],b[24];int ga,gb;scanf("%23s %23s %d %d",a,b,&ga,&gb);int x=idx(t,n,a),y=idx(t,n,b);
  t[x].gd+=ga-gb;t[y].gd+=gb-ga;t[x].gf+=ga;t[y].gf+=gb;if(ga>gb)t[x].pts+=3;else if(ga<gb)t[y].pts+=3;else{t[x].pts++;t[y].pts++;}}
 for(int i=0;i<n;i++)for(int j=0;j+1<n-i;j++)if(!better(&t[j],&t[j+1])){struct T s=t[j];t[j]=t[j+1];t[j+1]=s;}
 for(int i=0;i<n;i++)printf("%d %s %d %d %d\n",i+1,t[i].name,t[i].pts,t[i].gd,t[i].gf);return 0;}""",
 [("3 3\nA B C\nA B 2 1\nB C 0 0\nC A 1 3\n", "1 A 6 3 5\n2 B 1 -1 1\n3 C 1 -2 1")],
 [L('2 0', 'X Y'), gen_league(36, 4, 8), gen_league(37, 6, 30), gen_league(38, 20, 200)], o_league,
 hint='ใช้ฟังก์ชัน better(a,b) บอกว่า a ควรอยู่ก่อน b หรือไม่ แล้วเรียงด้วย bubble sort ของอาร์เรย์ struct')

# =================================================================== p08 pointer
TOPICS['p08'] = ('Pointer (ตัวชี้)', '👉', '#be123c')
def o_swap(i): a, b = i.split(); return f'{b} {a}'
prob('p08', '1', 'easy', 'สลับค่าด้วยพอยน์เตอร์',
"""เขียนฟังก์ชัน swap(int *a, int *b) สลับค่าของตัวแปรสองตัวผ่านพอยน์เตอร์ รับ x y แล้วเรียก swap แล้วแสดงค่า x y หลังสลับ คั่นด้วยช่องว่าง
เงื่อนไข: ต้องมีฟังก์ชัน swap""",
r"""
#include <stdio.h>
void swap(int *a,int *b){int t=*a;*a=*b;*b=t;}
int main(void){int x,y;scanf("%d %d",&x,&y);swap(&x,&y);printf("%d %d\n",x,y);return 0;}""",
 [("3 8\n", "8 3")], ['0 0\n', '-5 5\n', '2147483647 -2147483647\n', '7 7\n'], o_swap, opts='require=swap')

def o_sumarr(i): t = toks(i); return str(sum(t[1:1+t[0]]))
prob('p08', '2', 'easy', 'ผลรวมอาร์เรย์ด้วยพอยน์เตอร์',
"""เขียนฟังก์ชัน long long sumArr(int *p, int n) ที่รวมค่าของอาร์เรย์โดย "เข้าถึงสมาชิกด้วยพอยน์เตอร์เลขคณิต" (*(p+i) หรือ p++) ห้ามใช้ p[i]
Input: n แล้วตามด้วยค่า n ตัว (n <= 1000)  เงื่อนไข: ต้องมีฟังก์ชัน sumArr""",
r"""
#include <stdio.h>
long long sumArr(int *p,int n){long long s=0;for(int *e=p+n;p<e;p++)s+=*p;return s;}
int main(void){int n,a[1005];scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d",a+i);printf("%lld\n",sumArr(a,n));return 0;}""",
 [("4\n1 2 3 4\n", "10")], [L(1, 5), arr(41, 50, -1000000000, 1000000000), arr(42, 1000, -5, 5)], o_sumarr, opts='require=sumArr')

def o_mm(i): t = toks(i); a = t[1:1+t[0]]; return f'{min(a)} {max(a)} {max(a)-min(a)}'
prob('p08', '3', 'medium', 'หาค่าน้อยสุด-มากสุดแล้วคืนผ่านพอยน์เตอร์',
"""เขียนฟังก์ชัน void minmax(int *a, int n, int *mn, int *mx) ที่หาค่าน้อยสุดและมากสุดของอาร์เรย์ แล้ว "ส่งค่ากลับผ่านพอยน์เตอร์" mn และ mx (ฟังก์ชันคืนค่าได้ทีละหนึ่งค่า จึงต้องใช้พอยน์เตอร์ช่วย)
แสดง "min max ผลต่าง" คั่นด้วยช่องว่าง  Input: n แล้วค่า n ตัว (n <= 1000)  เงื่อนไข: ต้องมีฟังก์ชัน minmax""",
r"""
#include <stdio.h>
void minmax(int *a,int n,int *mn,int *mx){*mn=*mx=a[0];for(int i=1;i<n;i++){if(a[i]<*mn)*mn=a[i];if(a[i]>*mx)*mx=a[i];}}
int main(void){int n,a[1005],lo,hi;scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d",&a[i]);minmax(a,n,&lo,&hi);printf("%d %d %d\n",lo,hi,hi-lo);return 0;}""",
 [("5\n4 -2 9 0 7\n", "-2 9 11")], [L(1, 3), L(3, '5 5 5'), arr(43, 20, -100, 100), arr(44, 1000, -1000000, 1000000)], o_mm, opts='require=minmax')

def o_revs(i): return i.rstrip('\n')[::-1]
prob('p08', '4', 'medium', 'กลับสตริงด้วยพอยน์เตอร์สองตัว',
"""เขียนฟังก์ชัน void reverseStr(char *s) กลับลำดับตัวอักษรของสตริงในที่เดิม โดยใช้พอยน์เตอร์สองตัว (ชี้หัวและท้าย) เดินเข้าหากันแล้วสลับค่า
รับข้อความ 1 บรรทัด (อาจมีช่องว่าง ไม่เกิน 200 ตัวอักษร) แสดงข้อความที่กลับแล้ว  เงื่อนไข: ต้องมีฟังก์ชัน reverseStr""",
r"""
#include <stdio.h>
#include <string.h>
void reverseStr(char *s){char *a=s,*b=s+strlen(s)-1;while(a<b){char t=*a;*a=*b;*b=t;a++;b--;}}
int main(void){char s[300];fgets(s,sizeof s,stdin);s[strcspn(s,"\n")]=0;reverseStr(s);puts(s);return 0;}""",
 [("hello world\n", "dlrow olleh")], ['a\n', 'ab\n', 'Programming in C\n', 'racecar\n', '  edge  \n'], o_revs, opts='require=reverseStr')

def o_hms(i):
    s = int(i); return f'{s // 3600} {s % 3600 // 60} {s % 60}'
prob('p08', '5', 'medium', 'แปลงวินาทีเป็น ชั่วโมง:นาที:วินาที',
"""เขียนฟังก์ชัน void toHMS(int sec, int *h, int *m, int *s) แยกจำนวนวินาที (0 <= sec <= 10^8) เป็นชั่วโมง นาที วินาที แล้วส่งค่ากลับทางพอยน์เตอร์
แสดงผลเป็น "h m s" คั่นด้วยช่องว่าง  เงื่อนไข: ต้องมีฟังก์ชัน toHMS""",
r"""
#include <stdio.h>
void toHMS(int sec,int *h,int *m,int *s){*h=sec/3600;*m=sec%3600/60;*s=sec%60;}
int main(void){int t,h,m,s;scanf("%d",&t);toHMS(t,&h,&m,&s);printf("%d %d %d\n",h,m,s);return 0;}""",
 [("3725\n", "1 2 5")], [L(x) for x in (0, 59, 60, 3599, 3600, 86399, 100000000)], o_hms, opts='require=toHMS')

def o_part(i):
    t = toks(i); a = t[1:1+t[0]]; return ' '.join(map(str, [x for x in a if x % 2 == 0] + [x for x in a if x % 2]))
prob('p08', '6', 'hard', 'แยกเลขคู่ไปหน้า เลขคี่ไปหลัง',
"""เขียนฟังก์ชัน void partition(int *a, int n) จัดเรียงอาร์เรย์ใหม่ในที่เดิม ให้ "เลขคู่ทั้งหมดมาก่อน เลขคี่ทั้งหมดตามหลัง" โดยแต่ละกลุ่มต้องรักษาลำดับเดิมไว้ (stable)
ใช้พอยน์เตอร์เข้าถึงสมาชิก (ห้ามใช้อาร์เรย์เสริมที่ใหญ่เท่าอาร์เรย์เดิม ถ้าทำได้ — แต่ข้อสอบนี้ตรวจแค่ผลลัพธ์)
Input: n แล้วค่า n ตัว (ติดลบได้ n <= 1000)  Output: อาร์เรย์หลังจัด คั่นด้วยช่องว่าง  เงื่อนไข: ต้องมีฟังก์ชัน partition""",
r"""
#include <stdio.h>
void partition(int *a,int n){int b[1005],k=0;for(int *p=a;p<a+n;p++)if(*p%2==0)b[k++]=*p;for(int *p=a;p<a+n;p++)if(*p%2!=0)b[k++]=*p;for(int i=0;i<n;i++)*(a+i)=b[i];}
int main(void){int n,a[1005];scanf("%d",&n);for(int i=0;i<n;i++)scanf("%d",&a[i]);partition(a,n);for(int i=0;i<n;i++)printf("%d%c",a[i],i+1<n?' ':'\n');return 0;}""",
 [("6\n1 2 3 4 5 6\n", "2 4 6 1 3 5")], [L(1, 7), L(4, '2 4 6 8'), L(4, '-3 -1 1 3'), arr(45, 30, -20, 20), arr(46, 1000, -999, 999)], o_part,
 hint='เลขคู่ (รวมติดลบ) ตรวจด้วย x%2==0 (อย่าใช้ x%2==1 กับเลขลบ); เก็บลำดับเดิมด้วยการเดินสองรอบ', opts='require=partition')

def o_strfn(i):
    a, b = i.split('\n')[:2]
    cmp = (a > b) - (a < b)
    return f'{len(a)} {len(b)}\n{a + b}\n{cmp}'
def two(a, b): return a + '\n' + b + '\n'
prob('p08', '7', 'hard', 'เขียนฟังก์ชันสตริงเอง (strlen / strcat / strcmp)',
"""เขียนฟังก์ชันของตัวเองโดย "ห้ามเรียกฟังก์ชันจาก string.h" ในส่วนที่ต้องเขียน: 
• int myStrlen(const char *s) — ความยาวสตริง
• void myStrcat(char *dst, const char *src) — ต่อ src ท้าย dst
• int myStrcmp(const char *a, const char *b) — คืนค่า -1 ถ้า a<b, 0 ถ้าเท่ากัน, 1 ถ้า a>b (เทียบรหัส ASCII ทีละตัว)
Input: สองบรรทัด (สตริง a และ b อาจมีช่องว่าง ยาวไม่เกิน 100)  Output: บรรทัดแรก "ความยาวของ a ความยาวของ b"  บรรทัดสอง a ต่อด้วย b  บรรทัดสาม ผลของ myStrcmp(a, b)
เงื่อนไข: ต้องมีฟังก์ชัน myStrlen, myStrcat, myStrcmp และห้าม #include <string.h>""",
r"""
#include <stdio.h>
int myStrlen(const char *s){int n=0;while(*s++)n++;return n;}
void myStrcat(char *dst,const char *src){while(*dst)dst++;while((*dst++=*src++));}
int myStrcmp(const char *a,const char *b){while(*a&&*a==*b){a++;b++;}return (unsigned char)*a<(unsigned char)*b?-1:(unsigned char)*a>(unsigned char)*b?1:0;}
int main(void){char a[300],b[300];fgets(a,sizeof a,stdin);fgets(b,sizeof b,stdin);
 for(char *p=a;*p;p++)if(*p=='\n')*p=0;for(char *p=b;*p;p++)if(*p=='\n')*p=0;
 printf("%d %d\n",myStrlen(a),myStrlen(b));int c=myStrcmp(a,b);myStrcat(a,b);puts(a);printf("%d\n",c);return 0;}""",
 [("abc\nabd\n", "3 3\nabcabd\n-1")],
 [two('a', 'a'), two('hello', 'hell'), two('Zebra', 'apple'), two('ab cd', 'ef gh'), two('same', 'same'), two('x', 'xy')], o_strfn,
 opts='require=myStrlen,myStrcat,myStrcmp\nforbid=strlen,strcat,strcmp,string.h',
 hint='ใช้ while(*s) เดินไปทีละตัว; myStrcat เดิน dst ไปที่ \'\\0\' ก่อนแล้วคัดลอก src (รวม \'\\0\')')

# =================================================================== p09 อาร์เรย์ 2 มิติ
TOPICS['p09'] = ('อาร์เรย์ 2 มิติ', '🔲', '#0d9488')
def mat(seed, r, c, lo, hi): rr = rnd(seed); return L(f'{r} {c}', *[ints(rr, c, lo, hi) for _ in range(r)])
def pm(i):
    t = toks(i); r, c = t[0], t[1]; return r, c, [t[2+k*c:2+(k+1)*c] for k in range(r)]
def o_rc(i):
    r, c, m = pm(i); return '\n'.join([' '.join(str(sum(row)) for row in m), ' '.join(str(sum(m[a][b] for a in range(r))) for b in range(c))])
prob('p09', '1', 'easy', 'ยอดรวมแถวและคอลัมน์',
"""ตารางยอดขาย r แถว c คอลัมน์ (แถว = สาขา, คอลัมน์ = เดือน) แสดงผลรวมของแต่ละแถวในบรรทัดแรก (คั่นด้วยช่องว่าง) และผลรวมของแต่ละคอลัมน์ในบรรทัดที่สอง
Input: r c แล้วตามด้วยตาราง r บรรทัด (r, c <= 20)""",
r"""
#include <stdio.h>
int main(void){int r,c,m[25][25];scanf("%d %d",&r,&c);for(int i=0;i<r;i++)for(int j=0;j<c;j++)scanf("%d",&m[i][j]);
 for(int i=0;i<r;i++){int s=0;for(int j=0;j<c;j++)s+=m[i][j];printf("%d%c",s,i+1<r?' ':'\n');}
 for(int j=0;j<c;j++){int s=0;for(int i=0;i<r;i++)s+=m[i][j];printf("%d%c",s,j+1<c?' ':'\n');}return 0;}""",
 [("2 3\n1 2 3\n4 5 6\n", "6 15\n5 7 9")], [L('1 1', 5), mat(51, 3, 4, -9, 9), mat(52, 20, 20, 0, 100), mat(53, 1, 6, 1, 9), mat(54, 6, 1, 1, 9)], o_rc)

def o_diag(i):
    r, c, m = pm(i); n = r
    return f'{sum(m[k][k] for k in range(n))} {sum(m[k][n-1-k] for k in range(n))}'
prob('p09', '2', 'easy', 'ผลรวมเส้นทแยงมุม',
"""รับเมทริกซ์จัตุรัสขนาด n x n แสดง "ผลรวมเส้นทแยงมุมหลัก (บนซ้ายไปล่างขวา)" และ "ผลรวมเส้นทแยงมุมรอง (บนขวาไปล่างซ้าย)" คั่นด้วยช่องว่าง
Input: n แล้วตามด้วยเมทริกซ์ n บรรทัด (n <= 20)  (ถ้า n เป็นเลขคี่ ค่ากลางถูกนับทั้งสองเส้น)""",
r"""
#include <stdio.h>
int main(void){int n,m[25][25];scanf("%d",&n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)scanf("%d",&m[i][j]);
 int a=0,b=0;for(int i=0;i<n;i++){a+=m[i][i];b+=m[i][n-1-i];}printf("%d %d\n",a,b);return 0;}""",
 [("3\n1 2 3\n4 5 6\n7 8 9\n", "15 15")],
 [L(1, 5), L(2, '1 2', '3 4')] + [L(n, *[ints(rnd(55 + n), n, -9, 9) for _ in range(n)]) for n in (5, 8, 20)],
 lambda i: (lambda t: (lambda n: f'{sum(t[1+k*n+k] for k in range(n))} {sum(t[1+k*n+n-1-k] for k in range(n))}')(t[0]))(toks(i)))

def o_maxpos(i):
    r, c, m = pm(i); best = (-10**18, 0, 0)
    for a in range(r):
        for b in range(c):
            if m[a][b] > best[0]: best = (m[a][b], a + 1, b + 1)
    return f'{best[0]} {best[1]} {best[2]}'
prob('p09', '3', 'easy', 'หาค่ามากสุดและตำแหน่ง',
"""รับตาราง r x c แสดงค่าที่มากที่สุด พร้อม "แถว คอลัมน์" ของตำแหน่งนั้น (นับเริ่มที่ 1) ถ้ามีค่ามากสุดซ้ำกัน ให้เลือกตัวที่เจอก่อนเมื่ออ่านจากบนลงล่าง ซ้ายไปขวา
Input: r c แล้วตาราง r บรรทัด (r, c <= 20)  Output: "ค่า แถว คอลัมน์\"""",
r"""
#include <stdio.h>
int main(void){int r,c,m[25][25];scanf("%d %d",&r,&c);int bv=0,bi=0,bj=0,f=1;for(int i=0;i<r;i++)for(int j=0;j<c;j++){scanf("%d",&m[i][j]);if(f||m[i][j]>bv){bv=m[i][j];bi=i+1;bj=j+1;f=0;}}
 printf("%d %d %d\n",bv,bi,bj);return 0;}""",
 [("2 3\n1 9 3\n9 2 0\n", "9 1 2")], [L('1 1', -5), mat(56, 4, 5, -50, 50), mat(57, 20, 20, 0, 5), L('2 2', '-1 -1', '-1 -1')], o_maxpos)

def o_transpose(i):
    r, c, m = pm(i); return '\n'.join(' '.join(str(m[a][b]) for a in range(r)) for b in range(c))
prob('p09', '4', 'medium', 'ทรานสโพสเมทริกซ์',
"""รับเมทริกซ์ r x c แล้วแสดงเมทริกซ์ทรานสโพส (สลับแถวกับคอลัมน์) ขนาด c x r  Input: r c แล้วตาราง r บรรทัด (r, c <= 20)""",
r"""
#include <stdio.h>
int main(void){int r,c,m[25][25];scanf("%d %d",&r,&c);for(int i=0;i<r;i++)for(int j=0;j<c;j++)scanf("%d",&m[i][j]);
 for(int j=0;j<c;j++)for(int i=0;i<r;i++)printf("%d%c",m[i][j],i+1<r?' ':'\n');return 0;}""",
 [("2 3\n1 2 3\n4 5 6\n", "1 4\n2 5\n3 6")], [L('1 1', 7), mat(58, 3, 5, -9, 9), mat(59, 5, 3, 0, 99), mat(60, 20, 20, 0, 9), mat(61, 1, 8, 1, 9)], o_transpose)

def o_matmul(i):
    t = toks(i); n, m, p = t[0], t[1], t[2]; A = [t[3+k*m:3+(k+1)*m] for k in range(n)]; off = 3 + n * m; B = [t[off+k*p:off+(k+1)*p] for k in range(m)]
    return '\n'.join(' '.join(str(sum(A[a][k] * B[k][b] for k in range(m))) for b in range(p)) for a in range(n))
def mm(seed, n, m, p, lo=-9, hi=9):
    r = rnd(seed); return L(f'{n} {m} {p}', *[ints(r, m, lo, hi) for _ in range(n)], *[ints(r, p, lo, hi) for _ in range(m)])
prob('p09', '5', 'medium', 'คูณเมทริกซ์',
"""คูณเมทริกซ์ A (ขนาด n x m) กับ B (ขนาด m x p) ได้ C (ขนาด n x p) โดย C[i][j] = Σ A[i][k] * B[k][j]
Input: n m p / เมทริกซ์ A (n บรรทัด) / เมทริกซ์ B (m บรรทัด) (n, m, p <= 15 ค่าสมาชิก ±1000)  Output: เมทริกซ์ C n บรรทัด""",
r"""
#include <stdio.h>
int main(void){int n,m,p;long long A[20][20],B[20][20];scanf("%d %d %d",&n,&m,&p);
 for(int i=0;i<n;i++)for(int j=0;j<m;j++)scanf("%lld",&A[i][j]);for(int i=0;i<m;i++)for(int j=0;j<p;j++)scanf("%lld",&B[i][j]);
 for(int i=0;i<n;i++)for(int j=0;j<p;j++){long long s=0;for(int k=0;k<m;k++)s+=A[i][k]*B[k][j];printf("%lld%c",s,j+1<p?' ':'\n');}return 0;}""",
 [("2 2 2\n1 2\n3 4\n5 6\n7 8\n", "19 22\n43 50")], [mm(62, 1, 1, 1), mm(63, 2, 3, 2), mm(64, 3, 4, 5), mm(65, 15, 15, 15, -1000, 1000), mm(66, 4, 1, 4)], o_matmul)

def o_mine(i):
    t = i.split(); r, c = int(t[0]), int(t[1]); g = t[2:2+r]; out = []
    for a in range(r):
        row = ''
        for b in range(c):
            if g[a][b] == '*': row += '*'
            else: row += str(sum(1 for da in (-1, 0, 1) for db in (-1, 0, 1) if (da or db) and 0 <= a+da < r and 0 <= b+db < c and g[a+da][b+db] == '*'))
        out.append(row)
    return '\n'.join(out)
def mine_grid(seed, r, c, pct):
    rr = rnd(seed); return L(f'{r} {c}', *[''.join('*' if rr.randint(1, 100) <= pct else '.' for _ in range(c)) for _ in range(r)])
prob('p09', '6', 'medium', 'ตัวเลขใบ้เกมเก็บทุ่นระเบิด',
"""กระดานเก็บทุ่นระเบิดขนาด r x c ใช้ '*' แทนทุ่นระเบิด และ '.' แทนช่องว่าง ให้แทนช่องว่างแต่ละช่องด้วย "จำนวนทุ่นระเบิดในช่องรอบข้าง 8 ทิศ" (ถ้าไม่มีเลยให้เป็น 0) ส่วนช่องที่เป็นระเบิดคงเป็น '*'
Input: r c แล้วกระดาน r บรรทัด (บรรทัดละ c ตัวอักษร ไม่มีช่องว่าง, r, c <= 30)  Output: กระดานหลังแทนค่า""",
r"""
#include <stdio.h>
int main(void){int r,c;char g[35][40];scanf("%d %d",&r,&c);for(int i=0;i<r;i++)scanf("%39s",g[i]);
 for(int i=0;i<r;i++){for(int j=0;j<c;j++){if(g[i][j]=='*'){putchar('*');continue;}int k=0;
  for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++){int x=i+a,y=j+b;if((a||b)&&x>=0&&x<r&&y>=0&&y<c&&g[x][y]=='*')k++;}putchar('0'+k);}putchar('\n');}return 0;}""",
 [("3 3\n*..\n...\n..*\n", "*10\n121\n01*")], [L('1 1', '.'), L('1 1', '*'), mine_grid(67, 5, 5, 25), mine_grid(68, 10, 8, 40), mine_grid(69, 30, 30, 15), mine_grid(70, 3, 7, 0)], o_mine,
 hint='ลูปซ้อนสองชั้นเพื่อเดินตามช่อง และลูปซ้อนอีก 2 ชั้น (-1..1) เพื่อนับรอบข้าง อย่าลืมเช็กขอบกระดานก่อนเข้าถึง g[x][y]')

def o_magic(i):
    t = toks(i); n = t[0]; m = [t[1+k*n:1+(k+1)*n] for k in range(n)]; s = sum(m[0])
    ok = all(sum(row) == s for row in m) and all(sum(m[a][b] for a in range(n)) == s for b in range(n)) \
        and sum(m[k][k] for k in range(n)) == s and sum(m[k][n-1-k] for k in range(n)) == s
    return 'MAGIC' if ok else 'NOT MAGIC'
prob('p09', '7', 'hard', 'ตรวจสี่เหลี่ยมมหัศจรรย์ (Magic Square)',
"""เมทริกซ์ n x n เป็น Magic Square เมื่อ "ผลรวมของทุกแถว ทุกคอลัมน์ และเส้นทแยงมุมทั้งสองเส้น เท่ากันหมด" ตรวจแล้วตอบ MAGIC หรือ NOT MAGIC
Input: n แล้วเมทริกซ์ n บรรทัด (n <= 20, ค่าสมาชิก ±1000 ไม่จำเป็นต้องเป็น 1..n²)""",
r"""
#include <stdio.h>
int main(void){int n,m[25][25];scanf("%d",&n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)scanf("%d",&m[i][j]);
 long long s=0;for(int j=0;j<n;j++)s+=m[0][j];int ok=1;long long d1=0,d2=0;
 for(int i=0;i<n;i++){long long r=0,c=0;for(int j=0;j<n;j++){r+=m[i][j];c+=m[j][i];}if(r!=s||c!=s)ok=0;d1+=m[i][i];d2+=m[i][n-1-i];}
 if(d1!=s||d2!=s)ok=0;puts(ok?"MAGIC":"NOT MAGIC");return 0;}""",
 [("3\n2 7 6\n9 5 1\n4 3 8\n", "MAGIC")],
 [L(1, 5), L(2, '1 1', '1 1'), L(2, '1 2', '3 4'), L(3, '8 1 6', '3 5 7', '4 9 2'), L(3, '8 1 6', '3 5 7', '4 2 9'), L(4, '16 3 2 13', '5 10 11 8', '9 6 7 12', '4 15 14 1'), L(3, '1 1 1', '1 1 1', '1 1 2'), L(3, '2 2 2', '2 2 2', '2 2 2')], o_magic)

def o_spiral(i):
    t = toks(i); r, c = t[0], t[1]; m = [t[2+k*c:2+(k+1)*c] for k in range(r)]; out = []
    top, bot, lft, rgt = 0, r - 1, 0, c - 1
    while top <= bot and lft <= rgt:
        for j in range(lft, rgt + 1): out.append(m[top][j])
        top += 1
        for i2 in range(top, bot + 1): out.append(m[i2][rgt])
        rgt -= 1
        if top <= bot:
            for j in range(rgt, lft - 1, -1): out.append(m[bot][j])
            bot -= 1
        if lft <= rgt:
            for i2 in range(bot, top - 1, -1): out.append(m[i2][lft])
            lft += 1
    return ' '.join(map(str, out))
prob('p09', '8', 'hard', 'อ่านเมทริกซ์แบบเกลียว (Spiral)',
"""รับเมทริกซ์ r x c แล้วแสดงสมาชิกตามลำดับการเดนแบบเกลียวตามเข็มนาฬิกา เริ่มจากมุมบนซ้าย: ไปทางขวา ลงล่าง ไปทางซ้าย ขึ้นบน แล้ววนเข้าด้านในจนครบ คั่นด้วยช่องว่าง
เช่น 1 2 3 / 4 5 6 / 7 8 9 -> 1 2 3 6 9 8 7 4 5   Input: r c แล้วตาราง r บรรทัด (r, c <= 20)""".replace('เดนแบบ', 'เดินแบบ'),
r"""
#include <stdio.h>
int main(void){int r,c,m[25][25],o[500],k=0;scanf("%d %d",&r,&c);for(int i=0;i<r;i++)for(int j=0;j<c;j++)scanf("%d",&m[i][j]);
 int t=0,b=r-1,l=0,rt=c-1;
 while(t<=b&&l<=rt){for(int j=l;j<=rt;j++)o[k++]=m[t][j];t++;for(int i=t;i<=b;i++)o[k++]=m[i][rt];rt--;
  if(t<=b){for(int j=rt;j>=l;j--)o[k++]=m[b][j];b--;}if(l<=rt){for(int i=b;i>=t;i--)o[k++]=m[i][l];l++;}}
 for(int i=0;i<k;i++)printf("%d%c",o[i],i+1<k?' ':'\n');return 0;}""",
 [("3 3\n1 2 3\n4 5 6\n7 8 9\n", "1 2 3 6 9 8 7 4 5")], [L('1 1', 4), L('1 5', '1 2 3 4 5'), L('5 1', 1, 2, 3, 4, 5), mat(71, 3, 4, 1, 99), mat(72, 4, 3, 1, 99), mat(73, 7, 7, 0, 9), mat(74, 20, 20, 0, 99)], o_spiral,
 hint='เก็บขอบเขต top bottom left right แล้วเดินทีละด้าน หดขอบเขตทุกครั้ง ระวังกรณีเหลือแถว/คอลัมน์เดียว (เช็ก top<=bottom และ left<=right ก่อนเดินด้านล่าง/ซ้าย)')

def o_sudoku(i):
    t = toks(i); g = [t[k*9:(k+1)*9] for k in range(9)]
    def good(v): return sorted(v) == list(range(1, 10))
    ok = all(good(g[a]) for a in range(9)) and all(good([g[a][b] for a in range(9)]) for b in range(9)) \
        and all(good([g[3*p+a][3*q+b] for a in range(3) for b in range(3)]) for p in range(3) for q in range(3))
    return 'VALID' if ok else 'INVALID'
SOL = ['534678912', '672195348', '198342567', '859761423', '426853791', '713924856', '961537284', '287419635', '345286179']
def sud(mut=None):
    g = [list(map(int, r)) for r in SOL]
    if mut: mut(g)
    return L(*g)
def swap_cells(g): g[0][0], g[0][1] = g[0][1], g[0][0]
def dup_box(g): g[4][4] = g[4][3]
def zero_cell(g): g[8][8] = 0
def swap_rows_ok(g): g[0], g[1] = g[1], g[0]
prob('p09', '9', 'hard', 'ตรวจกระดาน Sudoku 9x9',
"""รับกระดาน Sudoku ที่กรอกครบ 9 x 9 (ตัวเลข 0-9) ตรวจว่าถูกต้องตามกติกาหรือไม่: ทุกแถว ทุกคอลัมน์ และทุกบล็อกย่อย 3x3 (9 บล็อก) ต้องมีเลข 1-9 ครบทุกตัวพอดี ไม่ซ้ำ
ตอบ VALID หรือ INVALID (ช่องที่เป็น 0 ถือว่ายังไม่กรอก = INVALID)  Input: 9 บรรทัด บรรทัดละ 9 ตัวเลขคั่นด้วยช่องว่าง""",
r"""
#include <stdio.h>
int chk(int *v){int s[10]={0};for(int i=0;i<9;i++){if(v[i]<1||v[i]>9||s[v[i]])return 0;s[v[i]]=1;}return 1;}
int main(void){int g[9][9];for(int i=0;i<9;i++)for(int j=0;j<9;j++)scanf("%d",&g[i][j]);int ok=1;
 for(int i=0;i<9;i++){int r[9],c[9];for(int j=0;j<9;j++){r[j]=g[i][j];c[j]=g[j][i];}if(!chk(r)||!chk(c))ok=0;}
 for(int p=0;p<3;p++)for(int q=0;q<3;q++){int b[9],k=0;for(int a=0;a<3;a++)for(int d=0;d<3;d++)b[k++]=g[3*p+a][3*q+d];if(!chk(b))ok=0;}
 puts(ok?"VALID":"INVALID");return 0;}""",
 [(sud(), "VALID")], [sud(), sud(swap_cells), sud(dup_box), sud(zero_cell), sud(swap_rows_ok)], o_sudoku,
 hint='เขียนฟังก์ชัน chk(int v[9]) ตรวจว่าเป็น 1-9 ไม่ซ้ำ (อาร์เรย์ seen) แล้วใช้กับแถว คอลัมน์ และบล็อก (p,q) ที่รวมค่า g[3p+a][3q+b]')


def block(p):
    s = f"##### {p['no']}\n=== title\n{p['title']}\n=== statement\n{p['statement']}\n=== options\n{p['opts']}\n"
    if p['hint']: s += f"=== hint\n{p['hint']}\n"
    s += f"=== ref\n{p['ref']}\n"
    for inp, out in p['samples']:
        s += f"=== sample\n{inp.rstrip()}\n---\n{out.strip(chr(10))}\n"
    for t in p['tests']:
        s += f"=== test\n{t.rstrip()}\n"
    return s

def same(want, got, flt):
    if len(want) != len(got): return False
    for a, b in zip(want, got):
        if a == b: continue
        if flt:
            try:
                if abs(float(a) - float(b)) <= 0.011: continue
            except ValueError: pass
        return False
    return True

def main():
    if '--verify' in sys.argv:
        data = {p['id']: p for p in json.load(open(os.path.join(ROOT, 'problems', 'data.json')))}
        bad = n = 0
        for mod, ps in P.items():
            for p in ps:
                d = data.get(f"{mod}-{p['no']}")
                if not d: print('ไม่พบใน data.json:', mod, p['no']); bad += 1; continue
                flt = 'compare=float' in p['opts']
                for t in d['tests']:
                    n += 1
                    want = p['oracle'](t['input']).split(); got = t['output'].split()
                    if not same(want, got, flt):
                        bad += 1; print('ไม่ตรง oracle:', d['id'], repr(t['input'][:60]), 'oracle', want[:6], 'ref', got[:6])
        print(f'ตรวจ {n} test case กับ oracle: ' + ('ผ่านทั้งหมด' if not bad else f'ผิด {bad}')); sys.exit(1 if bad else 0)
    for mod, ps in P.items():
        open(os.path.join(SRC, f'{mod}.txt'), 'w', encoding='utf-8').write('\n'.join(block(p) for p in ps))
    json.dump([dict(id=m, title=t[0], icon=t[1], color=t[2]) for m, t in TOPICS.items()],
              open(os.path.join(SRC, 'applied-topics.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print('เขียน', ', '.join(f'{m}.txt({len(ps)})' for m, ps in P.items()), '= ', sum(len(v) for v in P.values()), 'ข้อ')

main()
