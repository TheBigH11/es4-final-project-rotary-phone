/*  This module is meant to create a random number
    I remember him talking about it in class at some point,
    but there's no way I'm going to look through and find it
    when I rememeber the basic idea, register with XOR input
    or something
    However, I thought of a better idea, a small counter is basically the same
    as random if you have a high enough clk, so that's what I'm doing
*/

module random #(parameter size=4) (
    input logic clk,
    output logic [size-1:0] data
);
    always_ff @(posedge clk) begin
        data <= data + 1; 
    end
endmodule