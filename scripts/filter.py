import re, sys

pat = re.compile(r"0x([0-9a-f]+) \(0x([0-9a-f]+)\) x\s*(\d+)\s+0x([0-9a-f]+)")

for line in open(sys.argv[1]):
    m = pat.search(line)
    if not m:
        continue
    pc, insn, rd, val = m.groups()
    if int(pc, 16) < 0x80000000:
        continue
    if int(insn, 16) & 0x7F in (0x33, 0x13):
        print(f"{pc} x{rd} {val}")
