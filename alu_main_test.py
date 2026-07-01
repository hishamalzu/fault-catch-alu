import cocotb
from cocotb.triggers import Timer

@cocotb.test()
async def test_32bit_adder(dut):
    f = open("binary_pairs.txt", "r")
    lines= f.readlines()
    current = 0
    for line in lines:
        a, b, sel = line.strip().split()
        dut.A.value = int(a, base=2)
        dut.B.value = int(b, base=2)
        dut.ALU_Sel.value = int(sel, base=2)
        await Timer(1, unit='ps')
        if sel == "000":
            full_sum = int(a, base=2) + int(b, base=2)
            type = "addition"
            expected_sum = full_sum & 0xFFFFFFFF
            expected_cout = 1 if full_sum >= 0xFFFFFFFF else 0
        else:
            full_sum = int(a, base=2) - int(b, base=2)
            type = "subtraction"
            expected_sum = full_sum & 0xFFFFFFFF
            expected_cout = 1 if full_sum >= 0 else 0
        current += 1
        if current % 10000 == 0:
            print(f"Processed {current/1000000:.2%}% of pairs of binary strings")

        assert int(str(dut.Res.value),2) == expected_sum, f"Test failed for inputs {a} and {b} and type: {type}. Expected sum: {expected_sum}, but got: {dut.Res.value}"
        assert int(str(dut.Cout.value)) == expected_cout, f"Test failed for inputs {a} and {b} and type: {type}. Expected carry-out: {expected_cout}, but got: {dut.Cout.value}"
    f.close()     
