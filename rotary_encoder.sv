//rotary encoder stuff
//tested it and I think it worked, but not too sure. might have to debug later
//when turned counter clockwise, it counts up to 9
//when turned clockwise, it counts down to 0

module rotary_encoder (
    input logic clk,
    input logic reset,
    input logic encoder_clk,
    input logic dt,
    output logic [3:0] count
);

logic prev_clk;

//rotary encoder stuff
//tested it and I think it worked, but not too sure. might have to debug later
//when turned counter clockwise, it counts up to 9
//when turned clockwise, it counts down to 0

always_ff @(posedge encoder_clk and reset) begin
    if (reset) begin
        count <= 4'd0;
    end else begin
        if (count < 4'd9) begin
            count <= count + 1'b1;
        end
    end
end

always_ff @(negedge encoder_clk and reset) begin
    if (reset) begin
        count <= 4'd1;
    end else begin
        if (count > 4'd1) begin
            count <= count - 1'b1;
        end
    end
end

always_ff @(posedge clk) begin
    if (sw) begin
        lvl <= count;
    end
end
endmodule

endmodule
