`timescale 1ns/1ps

module tb_crt_solver;

    // Inputs
    reg clk;
    reg rst_n;
    reg start;
    reg [3:0] a1;
    reg [3:0] a2;
    reg [3:0] a3;

    // Outputs
    wire [7:0] x;
    wire valid;

    // Instantiate the Unit Under Test (UUT)
    crt_solver uut (
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .a1(a1),
        .a2(a2),
        .a3(a3),
        .x(x),
        .valid(valid)
    );

    // Clock Generation (100 MHz)
    always #5 clk = ~clk;

    initial begin

        // Initialize Inputs
        clk = 0;
        rst_n = 0;
        start = 0;
        a1 = 0;
        a2 = 0;
        a3 = 0;

        // Apply Reset
        #20;
        rst_n = 1;
        #20;

        // Test Vector
        // x ≡ 2 (mod 3)
        // x ≡ 3 (mod 5)
        // x ≡ 4 (mod 7)
        // Expected x = 53

        $display("---------------------------------------");
        $display("Starting CRT Test");
        $display("---------------------------------------");

        a1 = 4'd2;
        a2 = 4'd3;
        a3 = 4'd4;

        start = 1;
        #10;
        start = 0;

        // Wait for valid signal
        @(posedge valid);
        #2;

        $display("CRT Calculation Completed");
        $display("a1 = %d", a1);
        $display("a2 = %d", a2);
        $display("a3 = %d", a3);
        $display("Output X = %d", x);

        // Verification
        if (x == 8'd53)
            $display("TEST PASSED : Expected = 53, Obtained = %d", x);
        else
            $display("TEST FAILED : Expected = 53, Obtained = %d", x);

        #40;
        $finish;

    end

endmodule
