import cocotb
from cocotb.triggers import Timer

@cocotb.test()
async def test_32bit_adder(dut):
    f = open("binary_pairs.txt", "r")
    lines= f.readlines()
    f_out = open("adder_test_results.txt", "w")
    for line in lines:
        a, b, cin = line.strip().split()
        dut.A.value = int(a, base=2)
        dut.B.value = int(b, base=2)
        dut.Cin.value = int(cin)
        await Timer(1, units='ns')
        full_sum = int(a, base=2) + int(b, base=2) + int(cin)
        expected_sum = full_sum & 0xFFFFFFFF
        expected_cout = 1 if full_sum > 0xFFFFFFFF else 0
        f_out.write(f"Expected sum: {expected_sum} | Actual sum: {dut.sum.value} | Expected carry-out: {expected_cout} | Actual carry-out: {dut.Cout.value}\n")
        assert int(str(dut.sum.value),2) == expected_sum, f"Test failed for inputs {a} and {b}. Expected sum: {expected_sum}, but got: {dut.sum.value}"
        assert int(str(dut.Cout.value)) == expected_cout, f"Test failed for inputs {a} and {b}. Expected carry-out: {expected_cout}, but got: {dut.Cout.value}"
    f.close()     
    f_out.close()
