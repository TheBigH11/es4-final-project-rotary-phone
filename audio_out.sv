// Todo: make frequency variable

module audio_out (
    input logic clk,
    output logic sound
);

logic [5:0] addr = 0;
logic [7:0] duty_cycle;
logic [7:0] sound_comb;
logic [7:0] pulse_counter = 0;

always_ff @(posedge clk) begin
    // Output high for duty_cycle/256 clock cycles
    if (pulse_counter < duty_cycle) begin
        sound <= 1;
    end else begin
        sound <= 0;
    end
    // Read ROM
    if (pulse_counter == '0) begin
        duty_cycle <= sound_comb;
        addr = addr + 1;
    end;
    pulse_counter = pulse_counter + 1;
end

always_comb begin
    case(addr)
        6'd0: sound_comb = 8'd128;
        6'd1: sound_comb = 8'd140;
        6'd2: sound_comb = 8'd152;
        6'd3: sound_comb = 8'd165;
        6'd4: sound_comb = 8'd176;
        6'd5: sound_comb = 8'd188;
        6'd6: sound_comb = 8'd198;
        6'd7: sound_comb = 8'd208;
        6'd8: sound_comb = 8'd218;
        6'd9: sound_comb = 8'd226;
        6'd10: sound_comb = 8'd234;
        6'd11: sound_comb = 8'd240;
        6'd12: sound_comb = 8'd245;
        6'd13: sound_comb = 8'd250;
        6'd14: sound_comb = 8'd253;
        6'd15: sound_comb = 8'd254;
        6'd16: sound_comb = 8'd255;
        6'd17: sound_comb = 8'd254;
        6'd18: sound_comb = 8'd253;
        6'd19: sound_comb = 8'd250;
        6'd20: sound_comb = 8'd245;
        6'd21: sound_comb = 8'd240;
        6'd22: sound_comb = 8'd234;
        6'd23: sound_comb= 8'd226;
        6'd24: sound_comb = 8'd218;
        6'd25: sound_comb = 8'd208;
        6'd26: sound_comb = 8'd198;
        6'd27: sound_comb = 8'd188;
        6'd28: sound_comb = 8'd176;
        6'd29: sound_comb = 8'd165;
        6'd30: sound_comb = 8'd152;
        6'd31: sound_comb = 8'd140;
        6'd32: sound_comb = 8'd128;
        6'd33: sound_comb = 8'd115;
        6'd34: sound_comb = 8'd103;
        6'd35: sound_comb = 8'd90;
        6'd36: sound_comb = 8'd79;
        6'd37: sound_comb = 8'd67;
        6'd38: sound_comb = 8'd57;
        6'd39: sound_comb = 8'd47;
        6'd40: sound_comb = 8'd37;
        6'd41: sound_comb = 8'd29;
        6'd42: sound_comb = 8'd21;
        6'd43: sound_comb = 8'd15;
        6'd44: sound_comb = 8'd10;
        6'd45: sound_comb = 8'd5;
        6'd46: sound_comb = 8'd2;
        6'd47: sound_comb = 8'd1;
        6'd48: sound_comb = 8'd0;
        6'd49: sound_comb = 8'd1;
        6'd50: sound_comb = 8'd2;
        6'd51: sound_comb = 8'd5;
        6'd52: sound_comb = 8'd10;
        6'd53: sound_comb = 8'd15;
        6'd54: sound_comb = 8'd21;
        6'd55: sound_comb = 8'd29;
        6'd56: sound_comb = 8'd37;
        6'd57: sound_comb = 8'd47;
        6'd58: sound_comb = 8'd57;
        6'd59: sound_comb = 8'd67;
        6'd60: sound_comb = 8'd79;
        6'd61: sound_comb = 8'd90;
        6'd62: sound_comb = 8'd103;
        6'd63: sound_comb = 8'd115;
        default: sound_comb = 0;
    endcase
end

endmodule