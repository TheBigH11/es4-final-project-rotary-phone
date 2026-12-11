module top (
	//phone
    input logic phone_in,
    output logic phone_pulse_led,
    output logic hang_up,
    output logic [6:0] sevseg_leds,

	//rotary encoder
	input logic encoder_clk,
	input logic dt,
	input logic sw,
    
    // VGA
    input logic clock_in,
	output logic clock_out,
    output logic hsync, vsync,
    output logic [5:0] rgb
);

logic [3:0] lvl;
logic [3:0] num;
logic clk;
assign phone_pulse_led = phone_in; // To show rotary pulses


// Chip oscillator, 48MHz
SB_HFOSC #(
.CLKHF_DIV("0b00")
) osc (
.CLKHFPU(1'b1), // Power up
.CLKHFEN(1'b1), // Enable
.CLKHF(clk) // Clock output
);


// SUPER HACKY WAY TO TRIGGER RESET for pulse_sensor ONCE AT START
logic pulse_reset = 1;
logic [2:0] reset_counter;

always_ff @(posedge clk) begin
    if (reset_counter == 3'b111) begin
        pulse_reset <= 0;
    end
    reset_counter <= reset_counter + 1;
end


pulse_sensor #( .COUNTER_WIDTH(20) ) num_input (
    .in(phone_in),
    .clk(clk),
    .out(num),
    .hang_up(hang_up),
    .reset(pulse_reset)
);

rotary_encoder encoder (
	.clk(clk),
	.encoder_clk(encoder_clk),
	.dt(dt),
	.sw(sw),
	.lvl(lvl)
);

// OUTPUT TEST NUMBER (WAS NUM)
sevseg input_num (
    .in(lvl),
    .leds(sevseg_leds)
);


// PLL
logic locked;
mypll u_pll(clock_in, clock_out, locked);

// VGA
logic [9:0] row;
logic [9:0] col;
vga u_vga(clock_out, hsync, vsync, row, col);

// pattern gen
pattern_gen u_pattern_gen(row, col, rgb);

endmodule
