module mem_selector (
    input [1:0] sel,
    input [3:0] instr1,
    input [3:0] instr2,
    input [3:0] instr3,
    output reg [3:0] instr_out
);

    always @(*) begin
        case (sel)
            2'b00: instr_out = instr1;
            2'b01: instr_out = instr2;
            2'b10: instr_out = instr3;
            default: instr_out = 4'b1111; // HALT safe
        endcase
    end

endmodule