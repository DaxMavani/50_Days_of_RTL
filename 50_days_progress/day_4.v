/* Name: Daksh Mavani
 Date: 5/12/26
 Time: 1:40 PM
 Purpose: Learning about wires. 
1. A wire only reflects the value driver onto it. An unknown state of high impedance z, is held there where, no input is associated there
2. A wire can be asigned only in assign or continuos assignmen block (Assign) 
3. In any prpcrdural blocks like always and initial, the wire cant be assigned.*/

/* Purpose: Build a 2 bit comparatorand observe its
output when the input drivers for a_in and b_in are
removed in the testbench stimulus. */

Code :
`timescale 1ns / 1ps

module comp_2bit (
    input  wire [1:0] a_in, b_in,
    output reg        a_lt_b, a_eq_b, a_gt_b
);

    always @(*) begin
        a_lt_b = 1'b0;
        a_eq_b = 1'b0;
        a_gt_b = 1'b0;

        if (a_in > b_in) begin
            a_gt_b = 1'b1;
        end
        else if (a_in < b_in) begin
            a_lt_b = 1'b1;
        end
        else if (a_in == b_in) begin
            a_eq_b = 1'b1;
        end
    end

endmodule

Testbench : 
`module tb_comparator_2bit;

    // Inputs declared as reg initialize to 'x' (unknown)
    reg [1:0] a_in;
    reg [1:0] b_in;

    // Outputs declared as wire
    wire a_gt_b;
    wire a_eq_b;
    wire a_lt_b;

    // Instantiate the corrected module name
    comp_2bit uut (
        .a_in(a_in),
        .b_in(b_in),
        .a_gt_b(a_gt_b),
        .a_eq_b(a_eq_b),
        .a_lt_b(a_lt_b)
    );

    initial begin
        $monitor("Time=%0t | a_in=%b, b_in=%b | gt=%b, eq=%b, lt=%b", 
                 $time, a_in, b_in, a_gt_b, a_eq_b, a_lt_b);

        // --- INPUT DRIVERS REMOVED ---
        // a_in = 2'b00; b_in = 2'b00; #10;
        // a_in = 2'b10; b_in = 2'b01; #10;
        // a_in = 2'b01; b_in = 2'b11; #10;
        
        #20;
        $finish;
    end

endmodule


What did i learn? 

1. Simulation Can Lie to You (X-Optimism)

• The Trap: Verilog's if-else statements treat unknown (x) inputs as false, forcing your circuit to output a clean 0 or 1 instead of showing an error.
• The Lesson: A passing testbench with valid 0 and 1 drivers only proves your logic works under ideal conditions, completely hiding how your circuit behaves when upstream hardware powers down or fails to reset.

2. Undriven Signals Are Never "Empty"

• The Trap: Unlike software variables that can be null, hardware wires always carry an electrical state—even if nothing is driving them.
• The Lesson: In Verilog testbenches, an undriven reg defaults to x (unknown) and an undriven wire defaults to z (high-impedance), both of which propagate through your circuit unless you explicitly design around them.

3. Hardware Syntax Maps Directly to Physical Gates

• The Trap: Treating Verilog like Python or C—using operators in signal names (a_<_b), confusing assignment (=) with comparison (==), or misplacing begin/end blocks—breaks compilation immediately.
• The Lesson: Every character in Verilog defines physical wiring and gate boundaries, so strict syntax discipline is mandatory to prevent unintended hardware structures.

4. Good Verification Tests Failure Modes, Not Just Success

• The Trap: Only testing expected inputs leaves blind spots in your verification coverage.
• The Lesson: Professional verification requires testing edge cases—like removing drivers, injecting x values, or skipping resets—to make sure your design fails safely rather than silently producing false data.
