/*
 * Module: and_gate_with_reset
 * Description: 
 * This module implements a basic AND gate with a synchronous reset and a clock signal. 
 * The AND gate performs a bitwise AND operation on two input signals (`data_a` and `data_b`). 
 * It outputs the result (`data_out`) and its complement (`data_out_n`).
 * The result is cleared to 0 when the reset (`rst_n`) is asserted (active-low).
 *
 * Engineer: Daksh Mavani
 * Date: 15/6/2026
 */

module and_gate_with_reset (
    input  wire clk_sys,      // System clock
    input  wire rst_n,        // Active-low reset
    input  wire data_a,       // Input data A
    input  wire data_b,       // Input data B
    output wire data_out,     // AND gate output
    output wire data_out_n    // Complement output
);

    reg and_result;           // Intermediate AND result

    always @(posedge clk_sys or negedge rst_n) begin
        if (!rst_n)
            and_result <= 1'b0; // Reset output to 0
        else
            and_result <= data_a & data_b; // Perform AND operation
    end

    assign data_out = and_result;       // Drive output
    assign data_out_n = ~and_result;   // Complement output

endmodule
