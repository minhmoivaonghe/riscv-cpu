import re, sys, os

out = sys.argv[2]
os.makedirs(out, exist_ok=True)
pat = re.compile(r"core\s+\d+:\s+\d\s+0x([0-9a-f]+) \(0x([0-9a-f]+)\)(.*)")

with open(f"{out}/exp_pc.txt", "w") as fpc, open(f"{out}/answers.txt", "w") as fan:
    for line in open(sys.argv[1]):
        m = pat.match(line)
        if not m:
            continue
        pc, insn, rest = int(m[1], 16), int(m[2], 16), m[3]
        if pc < 0x80000000:          # bỏ boot ROM
            continue
        if insn == 0x0000006F:       # vòng lặp kết thúc
            break
        w = re.search(r"\bx\s*(\d+)\s+0x([0-9a-f]+)", rest)
        rd, val = (int(w[1]), int(w[2], 16)) if w else (0, 0)
        fpc.write(f"{pc - 0x80000000:08x}\n")
        fan.write(f"{rd:02x}_{val:08x}\n")