/*  This module is meant to create a random number
    A small counter is basically the same as random if you have a high enough clk */

module random #(parameter size=4) (
    input logic clk,
    input logic [3:0] difficulty,
    output logic [size-1:0] data = '0
);
    always_ff @(posedge clk) begin
        if (data >= difficulty) data <= 0;
        else data <= data + 1; 
    end
endmodule