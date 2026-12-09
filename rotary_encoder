//rotary encoder stuff if we decide to use it
//haven't tested it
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

always_ff @(posedge clk or posedge reset) begin
    if (reset) begin
        prev_clk <= encoder_clk;
        count <= 4'd0;
    end else begin
        prev_clk <= encoder_clk;

        if (prev_clk && !encoder_clk) begin
            if (dt != encoder_clk) begin
                if (count < 4'd9)
                count <= count + 1'b1;
            end else begin
                if (count > 4d'0)
                count <= count - 1'b1;
            end
        end
    end
end
endmodule
