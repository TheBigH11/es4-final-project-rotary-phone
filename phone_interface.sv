// Henry Matchett
// Module to parse pulses from rotary phone
// The three wires to the phone should be: 2V source, signal output, GND

module phone_interface (
    input logic in,
    output logic in_test,
    output logic [6:0] leds
);

logic clk;
logic [24:0] counter;
logic [3:0] num;

logic [9:0] pins; // Ignore osc errors

assign in_test = in;

// HSOSC component -> On chip oscillator
SB_HFOSC #(
.CLKHF_DIV("0b00")
) osc (
.CLKHFPU(1'b1), // Power up
.CLKHFEN(1'b1), // Enable
.CLKHF(clk), // Clock output

// Fix errors
.TRIM0(pins[0]),
.TRIM1(pins[1]),
.TRIM2(pins[2]),
.TRIM3(pins[3]),
.TRIM4(pins[4]),
.TRIM5(pins[5]),
.TRIM6(pins[6]),
.TRIM7(pins[7]),
.TRIM8(pins[8]),
.TRIM9(pins[9])
);


// Capture rising edge of rotary dial pulse
// THIS SEEMS BAD, SYNCHRONOUS LOGIC WITHOUT CLK
always_ff @(posedge in) begin
    num <= num + 1;
end


sevseg input_num (
    .in(num),
    .leds(leds)
);

endmodule