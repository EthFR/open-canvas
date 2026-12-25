import {load} from './wasm.mjs';import fs from 'node:fs';
const W='C:/Users/Administrator/repos/pen/engine-src/';const bn=process.argv[2],hold=+(process.argv[3]||0);
const A=load(W+'../engine-project/combined/pen-editor/engine/dist/pencil-Cu0GkL8Q.wasm'),B=load(W+'build/'+bn+'.wasm');
const fa=id=>A.f[id-A.ni],fb=id=>B.f[id-B.ni];const ab=new Map(),ba=new Map();
const grams=f=>{if(f.g)return f.g;const m=new Map();for(let i=0;i<f.ops.length;i++){const k=f.ops[i]+'|'+(f.ops[i+1]??'');m.set(k,(m.get(k)||0)+1)}return f.g=m};
const sim=(x,y)=>{if(x.h===y.h)return 1;if(!x.n||!y.n)return 0;const r=x.n/y.n;if(r>3||r<1/3)return 0;const p=grams(x),q=grams(y);let c=0;for(const [k,v] of p){const w=q.get(k);if(w)c+=Math.min(v,w)}return 2*c/(x.n+y.n)};
const held=new Map();let hs=1;const rnd=()=>(hs=hs*48271%2147483647)/2147483647;
const add=(x,y,how,s,round)=>{if(!x||!y||x.type!==y.type||ab.has(x.id)||ba.has(y.id))return false;ab.set(x.id,{b:y.id,how,s,round});ba.set(y.id,x.id);return true};
const uniq=(M,used,k)=>{const m=new Map();for(const f of M.f){if(used.has(f.id))continue;const x=k(f);if(x==null)continue;m.set(x,m.has(x)?null:f)}return m};
const byU=(k,how,min,round)=>{let n=0;const a=uniq(A,ab,k),b=uniq(B,ba,k);for(const [h,x] of a){const y=x&&b.get(h);if(!y)continue;const s=sim(x,y);if(s<min)continue;if(round===0&&how==='exact'&&rnd()<hold){held.set(x.id,y.id);continue}if(held.has(x.id)&&how==='exact')continue;n+=add(x,y,how,s,round)}return n};
const pairCalls=(x,y,how,thr,round)=>{let n=0;const p=x.calls,q=y.calls;const go=(i0,i1,j0,j1)=>{if(i1-i0!==j1-j0)return;for(let k=0;k<i1-i0;k++){const u=fa(p[i0+k]),v=fb(q[j0+k]);if(u&&v&&!ab.has(u.id)&&!ba.has(v.id)){const s=sim(u,v);if(s>=thr)n+=add(u,v,how,s,round)}}};
 if(x.h===y.h)go(0,p.length,0,q.length);else{let i=0,j=0;const anch=[];const pos=new Map();q.forEach((c,k)=>{if(!pos.has(c))pos.set(c,[]);pos.get(c).push(k)});let last=-1;p.forEach((c,k)=>{const m=ab.get(c);const l=m&&pos.get(m.b)?.find(z=>z>last);if(l!==undefined&&l!==false&&m){anch.push([k,l]);last=l}});for(const [k,l] of [...anch,[p.length,q.length]]){go(i,k,j,l);i=k+1;j=l+1}}return n};
const vt=new Set();const slot=(M,a)=>{const v=M.i32(a);return v>0&&v<M.table.length?M.table[v]:undefined};
const pairData=(x,y,thr,round)=>{if(x.addrs.length!==y.addrs.length)return 0;let n=0;for(let i=0;i<x.addrs.length;i++){const a=x.addrs[i],b=y.addrs[i],k=a+':'+b;if(vt.has(k+thr))continue;vt.add(k+thr);let c=0,good=0,bad=0;const ps=[];for(let j=0;j<80;j++){const u=slot(A,a+j*4),v=slot(B,b+j*4);if(u===undefined||v===undefined){if(j<1)continue;break}const f=fa(u),g=fb(v);if(!f||!g)break;if(f.type!==g.type)break;const s=ab.get(u)?.b===v?1:sim(f,g);s>=.5?good++:bad++;ps.push([f,g,s]);c++}
 if(c>=2&&good>=bad)for(const [f,g,s] of ps)if(s>=thr)n+=add(f,g,'vtable',s,round)}return n};
const strKey=f=>{const s=[...new Set(f.strs.filter(t=>t.length>=8&&!/^\[skia\]|^\.\.\/|^\/Users/.test(t)))].sort();return s.length&&s.join('').length>=12?f.type+s.join('\u0001'):null};
let c=[byU(f=>f.n>=8?f.h:null,'exact',1,0),byU(strKey,'strings',.6,0)];console.log('seeds',c.join());
for(const thr of [1,.9,.75,.6,.5]){for(let r=1;r<40;r++){let n=0;for(const [x,m] of [...ab]){const X=fa(x),Y=fb(m.b);if(m.s<.6&&thr<.75)continue;n+=pairCalls(X,Y,'calls',thr,r);n+=pairData(X,Y,thr,r)}
 n+=byU(f=>f.n>=8?f.h:null,'exact',1,r);
 // callers context: unique hash among small groups with the same matched callees
 n+=byU(f=>{const k=[...new Set(f.calls.map(q=>ab.get(q)?.b))].filter(z=>z).sort().join();return k&&f.n>=6&&A.f[f.id-A.ni]===f?f.h+k:(A.f[f.id-A.ni]===f?null:(k2=>k2&&f.n>=6?f.h+k2:null)([...new Set(f.calls.filter(q=>ba.has(q)))].sort().join()))},'exact+callees',1,r);
 n+=byU(strKey,'strings',Math.max(thr,.6),r);if(!n)break}
 console.log('thr',thr,'matched',ab.size,'bytes',(A.f.filter(f=>ab.has(f.id)).reduce((s,f)=>s+f.n,0)/A.f.reduce((s,f)=>s+f.n,0)*100).toFixed(1)+'%')}
if(hold){let ok=0,no=0,un=0;const ex=[];for(const [a,b] of held){const m=ab.get(a);if(!m)un++;else if(m.b===b)ok++;else{no++;ex.push(B.names[b]+' <> '+B.names[m.b]+' '+m.how+' '+m.s.toFixed(2))}}console.log('holdout correct',ok,'wrong',no,'unmatched',un,ex.slice(0,8))}
const how={};for(const m of ab.values()){const k=m.how+(m.s===1?'=':m.s>=.9?'>.9':m.s>=.75?'>.75':'>.5');how[k]=(how[k]||0)+1}console.log(how);
fs.writeFileSync(W+'matches-'+bn+'.json',JSON.stringify([...ab].map(([a,m])=>({a,name:B.names[m.b],how:m.how,s:+m.s.toFixed(3)}))));
const E=Object.fromEntries(A.exports);globalThis.A=A;
console.log('largest unmatched',A.f.filter(f=>!ab.has(f.id)).sort((p,q)=>q.n-p.n).slice(0,12).map(f=>f.id+':'+f.n+':'+(f.strs[0]||'').slice(0,30)).join(' | '));
