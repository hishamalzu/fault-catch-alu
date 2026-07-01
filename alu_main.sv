module alu_main (
    input  [31:0] A,
    input  [31:0] B,
    input  [2:0]  ALU_Sel,
    output logic [31:0] Res,
    output logic        Cout
);

    logic [31:0] mux_B;
    logic        Cin_internal;
    logic [31:0] adder_sum;
    logic        adder_cout;

    always_comb begin
        case (ALU_Sel)
            3'd1: begin
                mux_B        = ~B;
                Cin_internal = 1'b1;
            end
            default: begin
                mux_B        = B;
                Cin_internal = 1'b0;
            end
        endcase
    end

    carry_select_32 adder (
        .A(A),
        .B(mux_B),
        .Cin(Cin_internal),
        .sum(adder_sum),
        .Cout(adder_cout)
    );

    always_comb begin
        Res = adder_sum;
        Cout = adder_cout;
    end

endmodule