module instr_memory #(
    parameter MEM_FILE = "program1.mem"
)(
    input [2:0] addr,
    output reg [3:0] instr
);

    reg [3:0] ROM [0:7];

    initial begin
        $readmemb(MEM_FILE, ROM); // load selected program
    end

    always @(*) begin
        instr = ROM[addr];
    end

endmodule