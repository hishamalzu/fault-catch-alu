module carry_select_32 (
    input [31:0] A,
    input [31:0] B,
    input Cin,
    output [31:0] sum,
    output Cout
);
    logic Cout_lower;
    logic [15:0] sum_upper_0;
    logic [15:0] sum_upper_1;
    logic Cout_upper_0;
    logic Cout_upper_1;

    ks_adder_16 lower_adder (
        .A(A[15:0]),
        .B(B[15:0]),
        .Cin(Cin),
        .Sum(sum[15:0]),
        .Cout(Cout_lower)
    );

    ks_adder_16 upper_adder_0 (
        .A(A[31:16]),
        .B(B[31:16]),
        .Cin(1'b0),
        .Sum(sum_upper_0),
        .Cout(Cout_upper_0)
    );

    ks_adder_16 upper_adder_1 (
        .A(A[31:16]),
        .B(B[31:16]),
        .Cin(1'b1),
        .Sum(sum_upper_1),
        .Cout(Cout_upper_1)
    );

    assign sum[31:16] = Cout_lower ? sum_upper_1 : sum_upper_0;
    assign Cout = Cout_lower ? Cout_upper_1 : Cout_upper_0;
endmodule
