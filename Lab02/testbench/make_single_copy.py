"""The testbenches need all Verilog files in ONE compilation, but every file in
src/exN is a complete project and has its own copy of hex7seg (and tick_gen).
This script writes lab2_all.v: all modules, each module only once.
Usage (from Lab02/testbench):  python make_single_copy.py ../src lab2_all.v
It also checks that the copies are really the same circuit."""
import re, sys, pathlib
src, out = pathlib.Path(sys.argv[1]), sys.argv[2]
files = ['ex1/lab2_ex1.v', 'ex2/lab2_ex2.v', 'ex3/lab2_ex3.v', 'ex4/lab2_ex4.v', 'ex5/ex5.v',
         'ex6/lab2_ex6.v']
def bare(t):                      # text without comments and spaces
    t = re.sub(r'//.*', '', t)
    return re.sub(r'\s+', '', t)
seen, result = {}, []
for f in files:
    text = (src / f).read_text(encoding='latin-1')
    for m in re.finditer(r'^module\s+(\w+).*?^endmodule', text, re.S | re.M):
        name, body = m.group(1), m.group(0)
        if name in seen:
            same = bare(body) == bare(seen[name])
            print(f'{f}: {name} skipped (copy is {"identical" if same else "DIFFERENT"})')
            if not same: sys.exit(1)
        else:
            seen[name] = body; result.append(body)
pathlib.Path(out).write_text('\n\n'.join(result) + '\n', encoding='latin-1')
print(len(result), 'modules written:', ', '.join(seen))
