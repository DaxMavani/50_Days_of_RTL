/* Here, we learnt about anming conventions in the code of verilog. 

Naming conventions are important because it teaches you better clarity on the code, and it makes the readability far far better than what we are taught in colleges.

Now, what i learnt here is mentioned below:

1. Use CamelCase or snake_case for module names
2. module names should never be vague
3. signal_in and signal_out is preffered to be used for dedicating the output and input signals
4. parameters and constants should be well documented, like FIFO_DEPTH and DATA_WIDTH
5. use _n to determine the signals which are low, like rst_n
6. A header comment is must before any project being made which includes, the purpose of the code, author, last modified and etc details.

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Assignment: Develop the half adder using the correct naming technologies. 

  Half Adder, the components required here are, 

  /* Author: Daksh Mavani
  Date and Time: 2/12/26, 2:39 PM
  This is a half adder, which has to have strict naming practice and we will be developing each and every code with behavioral mdoelling.
  2 inputs and 2 outputs. where, a sum and a carry is present. Now, sum = a xor b and carry = ab */

  module half_adder (
    input  wire a_in, b_in,
    output reg  sum_out, carry_out
);
    always @(*) begin
        sum_out   <= a_in ^ b_in;
        carry_out <= a_in & b_in;
    end
endmodule
