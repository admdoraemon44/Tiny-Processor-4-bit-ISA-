module tb_tiny_processor;

    reg clk;
    reg reset;
    reg [3:0] SW_A, SW_B, SW_C;
    reg [1:0] program_sel;

    wire [7:0] LED;
    wire done;
    wire error;

    // DUT
    tiny_processor uut (
        .clk(clk),
        .reset(reset),
        .SW_A(SW_A),
        .SW_B(SW_B),
        .SW_C(SW_C),
        .program_sel(program_sel),
        .LED(LED),
        .done(done),
        .error(error)
    );

    // Clock
    always #5 clk = ~clk;

    initial begin
        clk = 0;

        // -------- TEST 1 --------
        program_sel = 2'b00; // MAC1
        SW_A = 2; SW_B = 3; SW_C = 4;

        reset = 1;
        #10;
        reset = 0;

        #100; // wait for execution

        // -------- TEST 2 --------
        program_sel = 2'b01; // MAC2
        SW_A = 7; SW_B = 3; SW_C = 4;

        reset = 1;
        #10;
        reset = 0;

        #100;

        // -------- TEST 3 --------
        program_sel = 2'b10; // ADD3
        SW_A = 2; SW_B = 3; SW_C = 4;

        reset = 1;
        #10;
        reset = 0;

        #100;

        $stop;
    end

endmodule