module ks_adder_16 (
    input [15:0] A,
    input [15:0] B,
    input Cin,
    output [15:0] Sum,
    output Cout
);
    logic [15:0] g0, p0;
    logic [15:0] g1, p1;
    logic [15:0] g2, p2;
    logic [15:0] g3, p3;
    logic [15:0] g4, p4;
    logic [16:0] C;

    assign g0 = A & B;
    assign p0 = A ^ B;

    assign g1[0] = g0[0];
    assign p1[0] = p0[0];
    genvar i;
    generate
        for (i = 1; i < 16; i++) begin : stage1
            assign g1[i] = g0[i] | (p0[i] & g0[i-1]);
            assign p1[i] = p0[i] & p0[i-1];
        end
    endgenerate 

    assign g2[1:0] = g1[1:0];
    assign p2[1:0] = p1[1:0];
    generate
        for (i = 2; i < 16; i++) begin : stage2
            assign g2[i] = g1[i] | (p1[i] & g1[i-2]);
            assign p2[i] = p1[i] & p1[i-2];
        end
    endgenerate

    assign g3[3:0] = g2[3:0];
    assign p3[3:0] = p2[3:0];
    generate
        for (i = 4; i < 16; i++) begin : stage3
            assign g3[i] = g2[i] | (p2[i] & g2[i-4]);
            assign p3[i] = p2[i] & p2[i-4];
        end
    endgenerate

    assign g4[7:0] = g3[7:0];
    assign p4[7:0] = p3[7:0];
    generate
        for (i = 8; i < 16; i++) begin : stage4
            assign g4[i] = g3[i] | (p3[i] & g3[i-8]);
            assign p4[i] = p3[i] & p3[i-8];
        end
    endgenerate

    assign C[0] = Cin;

    generate
        for (i = 1; i < 16; i++) begin : carry_gen
            assign C[i+1] = g4[i] | (p4[i] & C[0]);
        end
    endgenerate

    assign Sum = p0 ^ C[15:0];
    assign Cout = C[16];
endmodule