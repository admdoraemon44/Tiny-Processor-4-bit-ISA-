module program_counter (
    input clk,
    input reset,
    input pc_inc,
    output reg [2:0] pc
);

    always @(posedge clk) begin
        if (reset)
            pc <= 3'b000;
        else if (pc_inc)
            pc <= pc + 1;
        // else: hold (important for HALT)
    end

endmodule