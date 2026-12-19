module crt_solver (
    input wire clk,
    input wire rst_n,
    input wire start,
    input wire [3:0] a1, // Remainder mod 3 (max value 2)
    input wire [3:0] a2, // Remainder mod 5 (max value 4)
    output reg [7:0] x, // Final reconstructed CRT solution
    output reg valid // Asserted high when calculation finishes
);

    // Hardcoded design constants based on m1=3, m2=5
    localparam CONST_C1 = 8'd10; // M1 * M1_inv = 5 * 2
    localparam CONST_C2 = 8'd6; // M2 * M2_inv = 3 * 2
    localparam MODULUS_M = 8'd15; // Total range (3 * 5)

    // FSM States
    localparam IDLE_STATE = 2'b00;
    localparam MULT_STATE = 2'b01;
    localparam MOD_STATE = 2'b10;

    reg [1:0] current_state, next_state;
    reg [7:0] internal_sum;

    // State Transitions
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= IDLE_STATE;
        else
            current_state <= next_state;
    end

    // Next State Logic
    always @(*) begin
        case (current_state)
            IDLE_STATE: next_state = start ? MULT_STATE : IDLE_STATE;
            MULT_STATE: next_state = MOD_STATE;
            MOD_STATE: next_state = (internal_sum >= MODULUS_M) ? MOD_STATE : IDLE_STATE;
            default: next_state = IDLE_STATE;
        endcase
    end

    // Datapath operations
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            internal_sum <= 8'd0;
            x <= 8'd0;
            valid <= 1'b0;
        end else begin
            case (current_state)
                IDLE_STATE: begin
                    valid <= 1'b0;
                end

                MULT_STATE: begin
                    // Compute raw combined product step: (a1 * 10) + (a2 * 6)
                    internal_sum <= (a1 * CONST_C1) + (a2 * CONST_C2);
                end

                MOD_STATE: begin
                    // Efficient bitwise/subtraction-based modular loop execution
                    if (internal_sum >= MODULUS_M) begin
                        internal_sum <= internal_sum - MODULUS_M;
                    end else begin
                        x <= internal_sum; // Captures final result
                        valid <= 1'b1; // Signal downstream modules
                    end
                end
            endcase
        end
    end

endmodule