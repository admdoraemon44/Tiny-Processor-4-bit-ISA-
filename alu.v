module alu(
    input [7:0] a,
    input [7:0] b,
    input [7:0] c,
    input [3:0] opcode,
    output reg [7:0] result
);

    parameter MAC1 = 4'b0001,
              MAC2 = 4'b0010,
              ADD3 = 4'b0011;

    always @(*) begin
        case (opcode)
            MAC1: result = (a * b) + c;
            MAC2: result = a + (b * c);
            ADD3: result = a + b + c;
            default: result = 8'd0; // safe
        endcase
    end

endmodule