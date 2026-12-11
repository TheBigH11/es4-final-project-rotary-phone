/*  This module is meant to create a random number
    A small counter is basically the same as random if you have a high enough clk */

module random #(parameter size=4) (
    input logic clk,
    output logic [size-1:0] data
);
    always_ff @(posedge clk) begin
        data <= data + 1; 
    end
endmodule