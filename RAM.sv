/*  My main goal is to have something that takes in a digit input and stores 
    it in a shift register, or some other form of memory
*/
// I love copying from the textbook (pg. 230)
module RAM #(parameter addr_len=6, data_len=32)
(
    input logic clk, wr,
    input logic [addr_len-1:0] addr,
    input logic [data_len-1:0] write,
    input logic [3:0] difficulty,
    output logic [data_len-1:0] read
);
    // This is the mem settup line
    logic [data_len-1:0] mem [2**addr_len-1:0];
    always_ff @(posedge clk)
        if (wr) begin
            if (addr == 0) mem[addr] <= write;
            else if (write == mem[addr-1]) begin
                if (write + 1 > difficulty) mem[addr] <= write - 1; 
                else mem[addr] <= write + 1; 
            end
            else mem[addr] <= write;
        end
    assign read = mem[addr];
endmodule