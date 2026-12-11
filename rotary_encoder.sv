//rotary encoder stuff
//tested it and I think it worked, but not too sure. might have to debug later
//when turned counter clockwise, it counts up to 9
//when turned clockwise, it counts down to 0

module rotary_encoder (
    input logic clk,
    input logic encoder_clk,
    input logic dt,
    output logic [3:0] count
);

logic prev_clk;

always_ff @(posedge clk) begin
    prev_clk <= encoder_clk;
    if (prev_clk && !encoder_clk) begin
        if (dt != encoder_clk) begin
            if (count < 4'd9) begin
                count <= count + 1'b1;
            end
        end else begin
            if (count > 4'd0) begin
                count <= count - 1'b1;
            end
        end
    end
end
endmodule
