/*  My main goal is to have something that takes in a digit input and stores 
    it in a shift register, or some other form of memory. I will have to re-read 
    the section of the textbook about memory to remind myself if I need to output
    that somehow. Now however all I know is that I need the input
*/
// I love copying from the textbook (pg. 230)
module RAM #(parameter addr_len=6, data_len=32)
(
    input logic clk, wr,
    input logic [addr_len-1:0] addr,
    input logic [data_len-1:0] write,
    output logic [data_len-1:0] read
);
    // This is the mem settup line
    logic [data_len-1:0] mem [2**addr_len-1:0];
    always_ff @(posedge clk)
        if (wr) mem [addr] <= write;
    assign read = mem[addr];
endmodule