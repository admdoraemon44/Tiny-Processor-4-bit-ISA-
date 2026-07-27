module register #(parameter WIDTH = 8) (
    input clk,
    input reset,
    input enable,
    input [WIDTH-1:0] data_in,
    output reg [WIDTH-1:0] data_out
);

    always @(posedge clk) begin
        if (reset)
            data_out <= {WIDTH{1'b0}};
        else if (enable)
            data_out <= data_in;
    end

endmodule