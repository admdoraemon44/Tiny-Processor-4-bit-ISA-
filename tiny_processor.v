module tiny_processor (
    input clk,
    input reset,
    input [3:0] SW_A,
    input [3:0] SW_B,
    input [3:0] SW_C,
    input [1:0] program_sel,
    output [7:0] LED,
    output done,
    output error
);

    wire [2:0] pc;

    wire [3:0] instr1, instr2, instr3;
    wire [3:0] instr;
    wire [3:0] ir_out;

    wire pc_inc, ir_en, input_en, rr_en, or_en;

    // ---------------- PC ----------------
    program_counter PC (
        .clk(clk),
        .reset(reset),
        .pc_inc(pc_inc),
        .pc(pc)
    );

    // ---------------- PROGRAM MEMORIES ----------------
    instr_memory #("program1.mem") mem1 (
        .addr(pc),
        .instr(instr1)
    );

    instr_memory #("program2.mem") mem2 (
        .addr(pc),
        .instr(instr2)
    );

    instr_memory #("program3.mem") mem3 (
        .addr(pc),
        .instr(instr3)
    );

    // ---------------- SELECTOR ----------------
    mem_selector sel (
        .sel(program_sel),
        .instr1(instr1),
        .instr2(instr2),
        .instr3(instr3),
        .instr_out(instr)
    );

    // ---------------- DATAPATH ----------------
    datapath dp (
        .clk(clk),
        .reset(reset),
        .input_a(SW_A),
        .input_b(SW_B),
        .input_c(SW_C),
        .input_en(input_en),
        .rr_en(rr_en),
        .or_en(or_en),
        .ir_en(ir_en),
        .instr_in(instr),
        .ir_out(ir_out),
        .result(LED)
    );

    // ---------------- CONTROLLER ----------------
    controller ctrl (
        .clk(clk),
        .reset(reset),
        .opcode(ir_out),
        .pc_inc(pc_inc),
        .ir_en(ir_en),
        .input_en(input_en),
        .rr_en(rr_en),
        .or_en(or_en),
        .done(done),
        .error(error)
    );

endmodule