import subprocess,re,sys,glob,os
os.chdir('/work/skia')
cls=set()
hs=[]
for d in ['include/core','include/effects','include/pathops','include/utils','include/codec','include/encode','include/docs','include/gpu/ganesh','include/svg','include/ports','modules/skparagraph/include','modules/skunicode/include','modules/skshaper/include']:
    hs+=glob.glob(d+'/**/*.h',recursive=True)
for h in hs:
    t=open(h,errors='ignore').read()
    cls|=set(re.findall(r'(?:class|struct|namespace)\s+(?:SK_API\s+|SK_SPI\s+)?(\w+)',t))
cls-={'std','skia','private','skgpu'}
nm=subprocess.run(['/emsdk/upstream/bin/llvm-nm','--defined-only','--extern-only']+[sys.argv[1]+'/'+a for a in ['libskia.a','libskparagraph.a','libskunicode_icu.a']],capture_output=True,text=True).stdout
syms=sorted({l.split()[2] for l in nm.splitlines() if len(l.split())==3 and l.split()[1] in 'T'})
dem=subprocess.run(['/emsdk/upstream/bin/llvm-cxxfilt'],input='\n'.join(syms),capture_output=True,text=True).stdout.splitlines()
out=[]
for s,d in zip(syms,dem):
    q=d.split('(')[0]; parts=[p for p in re.split('::',q)]
    if '(anonymous' in d or '<' in q: continue
    if len(parts)>=2 and all(p in cls or p in('skia','textlayout','skgpu') for p in parts[:-1]) : out.append(s)
open('/b/roots.txt','w').write('\n'.join('--export-if-defined='+s for s in out)+'\n')
print(len(syms),len(out))
