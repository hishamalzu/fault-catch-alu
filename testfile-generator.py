import random

count = 1000000

with open("binary_pairs.txt", "w") as f:
    for _ in range(count):
        bits1 = random.getrandbits(32)
        bits2 = random.getrandbits(32)
        sel = "000"
        if _ % 2 == 0:
            sel = "001"
        
        line = f"{bits1:032b} {bits2:032b} {sel}"
        f.write(line + "\n")

print(f"Successfully generated {count} pairs of 32-bit binary strings in 'binary_pairs.txt'")