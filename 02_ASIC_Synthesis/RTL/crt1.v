`timescale 1ns/1ps

module crt_solver (
    input wire clk,
    input wire rst_n,
    input wire start,
    input wire [3:0] a1, // remainder mod 3
    input wire [3:0] a2, // remainder mod 5
    input wire [3:0] a3, // remainder mod 7

    output reg [7:0] x,
    output reg valid
);

    // CRT constants for moduli 3,5,7
    localparam CONST_C1 = 8'd70;
    localparam CONST_C2 = 8'd21;
    localparam CONST_C3 = 8'd15;
    localparam MODULUS_M = 8'd105;

    // FSM States
    localparam IDLE_STATE = 2'b00;
    localparam MULT_STATE = 2'b01;
    localparam MOD_STATE = 2'b10;

    reg [1:0] current_state;
    reg [1:0] next_state;

    reg [9:0] internal_sum;

    //-------------------------------------------------
    // State Register
    //-------------------------------------------------
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n)
            current_state <= IDLE_STATE;
        else
            current_state <= next_state;
    end

    //-------------------------------------------------
    // Next State Logic
    //-------------------------------------------------
    always @(*) begin
        case(current_state)

            IDLE_STATE:
                if(start)
                    next_state = MULT_STATE;
                else
                    next_state = IDLE_STATE;

            MULT_STATE:
                next_state = MOD_STATE;

            MOD_STATE:
                if(internal_sum >= MODULUS_M)
                    next_state = MOD_STATE;
                else
                    next_state = IDLE_STATE;

            default:
                next_state = IDLE_STATE;

        endcase
    end

    //-------------------------------------------------
    // Datapath
    //-------------------------------------------------
    always @(posedge clk or negedge rst_n) begin

        if(!rst_n) begin

            internal_sum <= 10'd0;
            x <= 8'd0;
            valid <= 1'b0;

        end
        else begin

            case(current_state)

                IDLE_STATE: begin
                    valid <= 1'b0;
                end

                MULT_STATE: begin
                    internal_sum <=
                        (a1 * CONST_C1) +
                        (a2 * CONST_C2) +
                        (a3 * CONST_C3);
                end

                MOD_STATE: begin

                    if(internal_sum >= MODULUS_M)
                        internal_sum <= internal_sum - MODULUS_M;
                    else begin
                        x <= internal_sum[7:0];
                        valid <= 1'b1;
                    end

                end

            endcase

        end

    end

endmodule
