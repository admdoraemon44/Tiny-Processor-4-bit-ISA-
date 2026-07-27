module datapath #(
    parameter DATA_WIDTH = 8
)(
    input clk,
    input reset,

    input [3:0] input_a,
    input [3:0] input_b,
    input [3:0] input_c,

    input input_en,
    input rr_en,
    input or_en,
    input ir_en,

    input [3:0] instr_in,
    output [3:0] ir_out,

    output [7:0] result
);

    wire [7:0] a_out, b_out, c_out;
    wire [7:0] alu_out;
    wire [7:0] rr_out;

    // Instruction Register
    register #(4) IR (
        .clk(clk),
        .reset(reset),
        .enable(ir_en),
        .data_in(instr_in),
        .data_out(ir_out)
    );

    // Operand Registers (ZERO EXTENDED)
    register #(8) A_reg (
        .clk(clk),
        .reset(reset),
        .enable(input_en),
        .data_in({4'b0000, input_a}), 
        .data_out(a_out)
    );

    register #(8) B_reg (
        .clk(clk),
        .reset(reset),
        .enable(input_en),
        .data_in({4'b0000, input_b}),
        .data_out(b_out)
    );

    register #(8) C_reg (
        .clk(clk),
        .reset(reset),
        .enable(input_en),
        .data_in({4'b0000, input_c}),
        .data_out(c_out)
    );

    // ALU
    alu ALU (
        .a(a_out),
        .b(b_out),
        .c(c_out),
        .opcode(ir_out),
        .result(alu_out)
    );

    // Result Register
    register #(8) RR (
        .clk(clk),
        .reset(reset),
        .enable(rr_en),
        .data_in(alu_out),
        .data_out(rr_out)
    );

    // Output Register
    register #(8) OUT_reg (
        .clk(clk),
        .reset(reset),
        .enable(or_en),
        .data_in(rr_out),
        .data_out(result)
    );

endmodule