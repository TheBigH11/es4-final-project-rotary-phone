//inputs: hang_up, clk, and two push buttons
//outputs: count that tracks and outputs the number, lvl that is the chosen difficulty

module push_button (
    input logic hang_up,
    input logic clk,
    input logic push_one,
    input logic push_two,
    output logic [3:0] count = 9, // Default to using all digits
    output logic [3:0] lvl = 9
);

logic prev_one = 1;
logic prev_two = 1;
logic [18:0] idx = 0;

always_ff @(posedge clk) begin
    if (idx == '1) begin // 20'b1111_1111_1111_1111_1111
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

always_ff @(negedge hang_up) begin
    lvl <= count;
end

endmodule
