// ทดสอบตัวประมาณ Big O (node tools/bigo_test.js)
const {analyze}=require('../public/bigo.js');
const H='#include <stdio.h>\n#include <string.h>\n';
const T={
 'O(1)':['int main(){int a,b;scanf("%d %d",&a,&b);printf("%d",a+b);}','int main(){for(int i=1;i<=12;i++)printf("%d",31*i);}','#define N 10\nint main(){int a[N];for(int i=0;i<N;i++)for(int j=0;j<N;j++)a[i]=j;}'],
 'O(n)':['int main(){int n,s=0;scanf("%d",&n);for(int i=0;i<n;i++)s+=i;}','int main(){int x,s=0;while(scanf("%d",&x)==1&&x)s+=x;}','int f(int n){if(n<=1)return 1;return n*f(n-1);}int main(){f(5);}','int main(){char s[100];scanf("%s",s);int n=strlen(s);for(int i=0;i<n;i++)putchar(s[i]);}'],
 'O(log n)':['int main(){int n;scanf("%d",&n);while(n>0){n/=10;}}','int main(){int a,b;scanf("%d %d",&a,&b);while(b){int t=a%b;a=b;b=t;}}','int main(){int a[100],l=0,r=99,x=3;while(l<=r){int m=(l+r)/2;if(a[m]<x)l=m+1;else r=m-1;}}'],
 'O(√n)':['int main(){int n;scanf("%d",&n);for(int i=2;i*i<=n;i++)if(n%i==0)return 0;}'],
 'O(n²)':['int main(){int n,a[100];scanf("%d",&n);for(int i=0;i<n-1;i++)for(int j=0;j<n-1-i;j++)if(a[j]>a[j+1]){}}','void row(int n){for(int i=0;i<n;i++)putchar(42);}int main(){int n;scanf("%d",&n);for(int i=0;i<n;i++)row(i);}','int main(){char s[100];for(int i=0;i<strlen(s);i++)putchar(s[i]);}'],
 'O(n³)':['int main(){int n;for(int i=0;i<n;i++)for(int j=0;j<n;j++)for(int k=0;k<n;k++);}'],
 'O(2ⁿ)':['int f(int n){if(n<2)return n;return f(n-1)+f(n-2);}int main(){f(9);}'],
};
let bad=0; for(const [want,list] of Object.entries(T)) for(const c of list){const r=analyze(H+c); if(r.big!==want){bad++;console.log('want',want,'got',r.big,c);}}
console.log('cases',Object.values(T).flat().length,'bad',bad);
const d=require('../problems/data.json'); const dist={}, fail=[];
for(const p of d){try{const r=analyze(p.solution); dist[r.big]=(dist[r.big]||0)+1;}catch(e){fail.push(p.id+' '+e.message.slice(0,50));}}
console.log(dist,'fail',fail.length,fail.slice(0,5));
process.exitCode = bad || fail.length ? 1 : 0;
