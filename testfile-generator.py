import random

count = 1000000

with open("binary_pairs.txt", "w") as f:
    for _ in range(count):
        bits1 = random.getrandbits(32)
        bits2 = random.getrandbits(32)
        cin = random.randint(0, 1)
        
        line = f"{bits1:032b} {bits2:032b} {cin}"
        f.write(line + "\n")

print(f"Successfully generated {count} pairs of 32-bit binary strings in 'binary_pairs.txt'")