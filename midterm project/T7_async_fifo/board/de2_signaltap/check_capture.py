# Checks SignalTap captures: python check_capture.py file.stp [more files]
# One push must appear in both clock domains, one bit at a time, in the right order.
import re,sys
g2b=lambda s:int(''.join(str(s[:i+1].count('1')%2) for i in range(len(s))),2)
R={}
for F in sys.argv[1:]:
  t=open(F).read()
  for i in(0,1):
      s=t[t.index(f'name="auto_signaltap_{i}" source'):];s=s[:s.index('</instance>')]
      w=re.findall(r'<wire name="([^"]+)"',s[s.index('<data_input_vec'):s.index('</data_input_vec')]);n=len(w)
      f={}
      for k,x in enumerate(w):f.setdefault(x.split('|')[-1].split('[')[0],[]).append(k)
      for nm,d in re.findall(r'<data [^>]*name="([^"]+)"[^>]*>([01]+)</data>',s):
          R[i,re.sub(r'\D','',F.split('/')[-1]) or '0']=[{a:''.join(d[q*n+k] for k in reversed(b)) for a,b in f.items()} for q in range(len(d)//n)]
  ch=lambda L,k:[(q,L[q-1][k],L[q][k]) for q in range(1,len(L)) if L[q][k]!=L[q-1][k]]
  
ok=same=ptr=0;WS=set()
for k in sorted({k for _,k in R},key=int):
    a,b=R[0,k],R[1,k];p=[q for q,x in enumerate(a) if x['push']=='1'];w=int(a[p[0]]['PWDATA'],2);g=ch(a,'gray');s1,s2,e=ch(b,'s1'),ch(b,'s2'),ch(b,'rempty');rg=ch(b,'gray')
    f=e[0][0];res=int(b[f]['rx_data'],2);one=all(sum(x!=y for x,y in zip(o,n))==1 for _,o,n in g+s1+s2+rg)
    good=len(p)==1 and len(g)==1 and g[0][0]==p[0]+1 and one and [s1[0][0],s2[0][0],f,e[1][0],rg[0][0]]==[f-2,f-1,f,f+1,f+1]
    sm=g[0][2]==s2[0][2];ok+=good;same+=sm;pt=g2b(g[0][1])==w%32 and g2b(g[0][2])==(w+1)%32 and g2b(s2[0][1])==res%32;ptr+=pt;WS.add(w)
    print(k,'word',w,'wgray',g[0][1:],'| s2',s2[0][1:],'result',res,'seq ok' if good else 'CHECK','same word' if sm else '')
print('sequence ok',ok,'same word',same,'pointer = word mod 32',ptr,'different words',len(WS))
