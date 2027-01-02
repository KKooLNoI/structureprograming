// ทดสอบ cvm.js: รันโค้ดเฉลยทุกข้อในตัวจำลอง แล้วเทียบ output กับ data.json  (node tools/cvm_test.js)
const fs=require('fs');process.chdir(__dirname);const {VM,CError}=require('../public/cvm.js');
const data=JSON.parse(fs.readFileSync('../problems/data.json'));
const src={}; for(const f of fs.readdirSync('../problems/src')) if(/^[wapx]\d+\.txt$/.test(f)) src[f.slice(0,-4)]=fs.readFileSync('../problems/src/'+f,'utf8');
function ref(id){const [m,no]=id.split('-');const blk=src[m].split(/^##### /m).find(b=>b.split('\n')[0].trim()===no);const mm=/=== ref\n([\s\S]*?)\n=== /.exec(blk);return mm[1];}
const norm=s=>s.split('\n').map(l=>l.replace(/\s+$/,'')).join('\n').replace(/\s+$/,'');
let ok=0,bad=0,unsup=0;const fails={};
for(const p of data){if(p.outfiles)continue;let code;try{code=ref(p.id);}catch(e){continue;}
  let res='ok';
  for(const t of p.tests.slice(0,3)){
    try{const out=new VM(code,t.input,{}).runAll(2e6);
      const cmp=p.compare==='float'||p.compare==='tokens';
      const A=cmp?out.split(/\s+/).filter(Boolean):norm(out), B=cmp?t.output.split(/\s+/).filter(Boolean):norm(t.output);
      const same=cmp?(A.length===B.length&&A.every((x,i)=>x===B[i]||Math.abs(parseFloat(x)-parseFloat(B[i]))<0.011)):A===B;
      if(!same){res='WRONG '+JSON.stringify(out.slice(0,60))+' vs '+JSON.stringify(t.output.slice(0,60));break;}
    }catch(e){res=(e instanceof CError?'ERR ':'JS ')+e.message.slice(0,120);break;}
  }
  if(res==='ok')ok++;else{ if(/ยังไม่รองรับ|ไม่พบฟังก์ชัน/.test(res))unsup++;else bad++; (fails[res.slice(0,70)]=fails[res.slice(0,70)]||[]).push(p.id);}
}
process.exitCode=bad?1:0;console.log({ok,unsup,bad,total:data.filter(p=>!p.outfiles).length});
for(const k in fails)console.log(fails[k].length,k,fails[k].slice(0,6).join(','));
