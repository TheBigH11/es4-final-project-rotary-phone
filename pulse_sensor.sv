// Henry Matchett
// Dec. 2026
// Detects pulses (dips) in voltage and converts them to a number, updates on each new recognized number
// Hang_up is high when the reciever is placed on the base

module pulse_sensor #( parameter COUNTER_WIDTH=20, parameter PREV_WIDTH=20 ) (
    input logic in,
    input logic clk,
    input logic reset,
    output logic hang_up,
    output logic [3:0] out = 4'hA,
    output logic new_input = 0
);

logic [PREV_WIDTH-1:0] previous = '1; // keeps track of nth previous states -> only reset when all are high
logic [COUNTER_WIDTH-1:0] counter = 0; // 22 bits Should give a frequency of 45.77Hz, rotary phone sends at 9.6Hz
logic [3:0] num = 0;

always_ff @(posedge clk) begin
    // $display("counter: ", counter);
    //$display("previous: ", previous, ", num: ", num, ", new_input: ", new_input);
    if (counter == 0) begin
        // On a falling edge pulse, increase number
        if ((previous[0] == 1) & ~in) begin
            num <= num + 1;
        end
        // Output number of pulses and reset when all nth previous states were consecutively high
        else if (previous == '1 & (num == 4'hA)) begin
            out <= 0;
            num <= 0;
            new_input <= 1;
        end else if (previous == '1 & (num != 0)) begin
            out <= num;
            num <= 0;
            new_input <= 1;
        end
        if (previous == 0) begin
        // Check if the reciever has been put down
            hang_up <= 1;
        end else begin
            if (hang_up == 1) begin
                num <= 0;
            end
            hang_up <= 0;
        end
        // Update previous values
        previous <= previous << 1; // By shifting
        previous[0] <= in;
    end
    counter <= counter + 1;

    // This shit only supposed to be on for one pulse
    if (new_input == 1) new_input <= 0;

    // Reset
    if (reset) begin
        //$display("\nRESET\n");
        out <= 4'hA;
        num <= 0;
        counter <= 0;
        previous <= '1;
    end
    // out <= num; // Testing
end

endmodule
