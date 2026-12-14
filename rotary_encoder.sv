//Input: clk, clk pin of encoder, dt pin, and sw pin
//output: 4 bit lvl
//when turned clockwise, it counts up to 9
//when turned counter clockwise, it counts down to 0

module rotary_encoder (
    input logic clk,
    input logic encoder_clk,
    input logic dt,
    input logic sw,
    output logic [3:0] lvl
);

logic [3:0] count = 4'd1;

always_ff @(posedge encoder_clk) begin
    if (dt != encoder_clk) begin
        if (count > 4'd1) begin
            count <= count - 1'b1;
        end else begin
            count <= 4'b1;
        end
    end else if (dt == encoder_clk) begin
        if (count < 4'd9) begin
            count <= count + 1'b1;
        end else begin
            count <= 4'd9;
        end
    end
end

always_ff @(posedge clk) begin
if (sw) begin
        lvl <= count;
    end
end

endmodule

