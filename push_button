module push_button (
    input logic clk,
    input logic push_one,
    input logic push_two,
    output logic [3:0] lvl
);

logic [3:0] count = 1;
logic prev_one = 1;
logic prev_two = 1;
logic [19:0] idx;

always_ff @(posedge clk) begin
    if (idx == 20'b1111_1111_1111_1111_1111) begin
        if (push_one == 0) begin
            if (count > 1 && prev_one == 1) begin
                count <= count - 1;
                prev_one <= 0;
            end else if (count == 1 && prev_one == 1) begin
                count <= 1;
                prev_one <= 0;
            end
        end

        if (push_two == 0) begin
            if (count < 9 && prev_two == 1) begin
                count <= count + 1;
                prev_two <= push_two;
            end else if (count == 9 && prev_two == 1) begin
                count <= 9;
                prev_two <= 0;
            end
        end

        if (push_one == 1) begin
            prev_one <= 1;
        end
        if (push_two == 1) begin
            prev_two <= 1;
        end

        idx <= 0;
    end
    idx <= idx + 1;
end

assign lvl = count;

endmodule
