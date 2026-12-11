//rotary encoder stuff
//tested it and I think it worked, but not too sure. might have to debug later
//when turned counter clockwise, it counts up to 9
//when turned clockwise, it counts down to 0

module rotary_encoder (
    input logic clk,
    input logic reset,
    input logic encoder_clk,
    input logic dt,
    input logic sw,
    output logic [3:0] lvl
);

logic [3:0] count;

always_ff @(posedge encoder_clk) begin
     if (count > 1'd1) begin
            count <= count - 1'b1;
     end
end

always_ff @(negedge encoder_clk) begin
    if (count < 4'd9) begin
        count <= count + 1'b1;
    end
end

always_ff @(posedge clk, reset) begin
    if (sw) begin
        lvl <= count;
    end
end

endmodule
