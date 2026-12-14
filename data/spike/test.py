import random, sys

seed = int(sys.argv[1]) if len(sys.argv) > 1 else random.randrange(100000)
print("seed =", seed)
random.seed(seed)                       # 1. seed

R_OPS = ["add", "sub", "and", "or", "xor"]   # 2. luật
I_OPS = ["addi", "andi", "ori", "xori"]

def reg():  return f"x{random.randint(0, 29)}"
def imm():  return random.choice([0, 1, -1, 2047, -2048,
                                  random.randint(-2048, 2047)])

code = [".globl _start", "_start:"]
for i in range(1, 32):                  # 3. khởi tạo
    code.append(f"addi x{i}, x0, {imm()}")

for _ in range(200):                    # 4. thân
    if random.random() < 0.5:
        code.append(f"{random.choice(R_OPS)} {reg()}, {reg()}, {reg()}")
    else:
        code.append(f"{random.choice(I_OPS)} {reg()}, {reg()}, {imm()}")

code.append("end: jal x0, end")         # 5. kết thúc
open(f"rand_{seed}.s", "w").write("\n".join(code) + "\n")
from pathlib import Path

folder = Path(__file__).resolve().parent      # thư mục chứa script
(folder / "test_add.s").write_text("\n".join(code) + "\n", encoding="utf-8")