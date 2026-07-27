module controller (
    input clk,
    input reset,
    input [3:0] opcode,
    output reg pc_inc,
    output reg ir_en,
    output reg input_en,
    output reg rr_en,
    output reg or_en,
    output reg done,
    output reg error
);

    // State encoding
    parameter RESET = 4'd0,
              FETCH = 4'd1,
              DECODE = 4'd2,
              EXEC_LOADIN = 4'd3,
              EXEC_MAC1 = 4'd4,
              EXEC_MAC2 = 4'd5,
              EXEC_ADD3 = 4'd6,
              EXEC_OUT = 4'd7,
              HALT = 4'd8,
              INVALID = 4'd9;

    reg [3:0] state, next_state;

    // Sequential state update
    always @(posedge clk) begin
        if (reset)
            state <= RESET;
        else
            state <= next_state;
    end

    // Next state logic
    always @(*) begin
        case (state)
            RESET:   next_state = FETCH;
            FETCH:   next_state = DECODE;

            DECODE: begin
                case (opcode)
                    4'b0000: next_state = EXEC_LOADIN;
                    4'b0001: next_state = EXEC_MAC1;
                    4'b0010: next_state = EXEC_MAC2;
                    4'b0011: next_state = EXEC_ADD3;
                    4'b0100: next_state = EXEC_OUT;
                    4'b1111: next_state = HALT;
                    default: next_state = INVALID;
                endcase
            end

            EXEC_LOADIN,
            EXEC_MAC1,
            EXEC_MAC2,
            EXEC_ADD3,
            EXEC_OUT: next_state = FETCH;

            HALT:     next_state = HALT;
            INVALID:  next_state = INVALID;

            default:  next_state = RESET;
        endcase
    end

    // Output logic (Moore)
    always @(*) begin
        pc_inc = 0;
        ir_en = 0;
        input_en = 0;
        rr_en = 0;
        or_en = 0;
        done = 0;
        error = 0;

        case (state)
            FETCH: begin
                ir_en = 1;
            end

            DECODE: begin
                pc_inc = 1; 
            end

            EXEC_LOADIN: begin
                input_en = 1;
            end

            EXEC_MAC1,
            EXEC_MAC2,
            EXEC_ADD3: begin
                rr_en = 1;
            end

            EXEC_OUT: begin
                or_en = 1;
                done = 1;
            end

            HALT: begin
                done = 1;
            end

            INVALID: begin
                error = 1;
            end
        endcase
    end

endmodule