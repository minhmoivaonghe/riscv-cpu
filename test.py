import random, sys

seed = int(sys.argv[1]) if len(sys.argv) > 1 else random.randrange(100000)
print("seed =", seed)
random.seed(seed)                       # 1. seed

R_OPS = ["add", "sub", "and", "or", "xor"]   # 2. luật
I_OPS = ["addi", "andi", "ori", "xori"]
S_OPS = ["sb", "sh", "sw"]
LOAD_OPS = ["lb", "lh", "lw", "lbu", "lhu"]
ALIGN = {"sb": 1, "sh": 2, "sw": 4, "lb": 1, "lbu": 1, "lh": 2, "lhu": 2, "lw": 4}


def reg():  return f"x{random.randint(0, 29)}"
def imm():  return random.choice([0, 1, -1, 2047, -2048,
                                  random.randint(-2048, 2047)])
def immram(op): return random.randrange(0, 255, ALIGN[op])   # offset chia hết cho độ rộng

code = [".globl _start", "_start:"]
for i in range(1, 31):                  # 3. khởi tạo (x31 để làm nền data)
    code.append(f"addi x{i}, x0, {imm()}")
code += ["jal x31, 4",                  # x31 = địa chỉ jal + 4 + 4096 (vùng data)
         "addi x31, x31, 2047",
         "addi x31, x31, 2047",
         "addi x31, x31, 2"]
for k in range(64):                     # xóa 256 byte data để RTL không đọc ra X
    code.append(f"sw x0, {4 * k}(x31)")

for _ in range(700):                    # 4. thân
    p = random.random()                 # bốc thăm MỘT lần
    if p < 0.25:
        code.append(f"{random.choice(R_OPS)} {reg()}, {reg()}, {reg()}")
    elif p < 0.50:
        code.append(f"{random.choice(I_OPS)} {reg()}, {reg()}, {imm()}")
    elif p < 0.75:
        op = random.choice(S_OPS)
        code.append(f"{op} {reg()}, {immram(op)}(x31)")
    else:
        op = random.choice(LOAD_OPS)
        code.append(f"{op} {reg()}, {immram(op)}(x31)")

code.append("end: jal x0, end")         # 5. kết thúc
open(f"rand_{seed}.s", "w").write("\n".join(code) + "\n")
from pathlib import Path

folder = Path(__file__).resolve().parent      # thư mục chứa script
(folder / "test_add.s").write_text("\n".join(code) + "\n", encoding="utf-8")