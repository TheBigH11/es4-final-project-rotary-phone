// Todo: make frequency variable
// 48MHz/16384 clock cycles = frequency of output waveform =~ 2.9297 Hz

module audio_out (
    input logic clk, // 48MHz clock
    // input logic num,
    input logic enable,
    output logic sound
);

logic [10:0] clk_counter1; // 10 bit counter with one spillover bit
logic [10:0] clk_counter2; // 10 bit counter with one spillover bit
logic [4:0] num = 5'd4;
logic [5:0] addr1 = 0;
logic [5:0] addr2 = 0;
logic [7:0] duty_cycle1;
logic [7:0] duty_cycle2;
logic [7:0] sound_comb1;
logic [7:0] sound_comb2;
logic [7:0] pulse_counter1 = 0;
logic [7:0] pulse_counter2 = 0;
logic [10:0] freq_mult1;
logic [10:0] freq_mult2;
logic sound1;
logic sound2;

// assign sound = sound1 | sound2;
assign sound = sound1;

always_ff @(posedge clk) begin
    if (enable) begin
        if (clk_counter1[10] == 1) begin
            // Output high for duty_cycle/256 clock cycles

            if (pulse_counter1 < duty_cycle1) begin
                sound1 <= 1;
            end else begin
                sound1 <= 0;
            end
            // Read ROM
            if (pulse_counter1 == '0) begin
                duty_cycle1 <= sound_comb1;
                addr1 = addr1 + 1;
            end;
            pulse_counter1 = pulse_counter1 + 1;
            clk_counter1 = 0;
        end
        // if (clk_counter2[10] == 0) begin
        //     // Output high for duty_cycle/256 clock cycles
        //     if (pulse_counter2 < duty_cycle2) begin
        //         sound2 <= 1;
        //     end else begin
        //         sound2 <= 0;
        //     end
        //     // Read ROM
        //     if (pulse_counter2 == '0) begin
        //         duty_cycle2 <= sound_comb2;
        //         addr2 = addr2 + 1;
        //     end;
        //     pulse_counter2 = pulse_counter2 + 1;
        //     clk_counter2 = 0;
        // end
        clk_counter1 = clk_counter1 + freq_mult1;
        // clk_counter2 = clk_counter2 + freq_mult2;
    end
end

always_comb begin
    case(num)
        5'd0: begin
            freq_mult1 = 467;
            freq_mult2 = 329;
        end
        5'd1: begin
            freq_mult1 = 424;
            freq_mult2 = 244;
        end
        5'd2: begin
            freq_mult1 = 467;
            freq_mult2 = 244;
        end
        5'd3: begin
            freq_mult1 = 516;
            freq_mult2 = 244;
        end
        5'd4: begin
            freq_mult1 = 424;
            freq_mult2 = 269; 
        end
        5'd5: begin
            freq_mult1 = 467;
            freq_mult2 = 269;
        end
        5'd6: begin
            freq_mult1 = 516;
            freq_mult2 = 269;
        end
        5'd7: begin
            freq_mult1 = 424;
            freq_mult2 = 298;
        end
        5'd8: begin
            freq_mult1 = 467;
            freq_mult2 = 298;
        end
        5'd9: begin
            freq_mult1 = 516;
            freq_mult2 = 298;
        end
        default: begin
            freq_mult1 = 467;
            freq_mult2 = 329;
        end
    endcase


    case(addr1)
        6'd0: sound_comb1 = 8'd128;
        6'd1: sound_comb1 = 8'd140;
        6'd2: sound_comb1 = 8'd152;
        6'd3: sound_comb1 = 8'd165;
        6'd4: sound_comb1 = 8'd176;
        6'd5: sound_comb1 = 8'd188;
        6'd6: sound_comb1 = 8'd198;
        6'd7: sound_comb1 = 8'd208;
        6'd8: sound_comb1 = 8'd218;
        6'd9: sound_comb1 = 8'd226;
        6'd10: sound_comb1 = 8'd234;
        6'd11: sound_comb1 = 8'd240;
        6'd12: sound_comb1 = 8'd245;
        6'd13: sound_comb1 = 8'd250;
        6'd14: sound_comb1 = 8'd253;
        6'd15: sound_comb1 = 8'd254;
        6'd16: sound_comb1 = 8'd255;
        6'd17: sound_comb1 = 8'd254;
        6'd18: sound_comb1 = 8'd253;
        6'd19: sound_comb1 = 8'd250;
        6'd20: sound_comb1 = 8'd245;
        6'd21: sound_comb1 = 8'd240;
        6'd22: sound_comb1 = 8'd234;
        6'd23: sound_comb1= 8'd226;
        6'd24: sound_comb1 = 8'd218;
        6'd25: sound_comb1 = 8'd208;
        6'd26: sound_comb1 = 8'd198;
        6'd27: sound_comb1 = 8'd188;
        6'd28: sound_comb1 = 8'd176;
        6'd29: sound_comb1 = 8'd165;
        6'd30: sound_comb1 = 8'd152;
        6'd31: sound_comb1 = 8'd140;
        6'd32: sound_comb1 = 8'd128;
        6'd33: sound_comb1 = 8'd115;
        6'd34: sound_comb1 = 8'd103;
        6'd35: sound_comb1 = 8'd90;
        6'd36: sound_comb1 = 8'd79;
        6'd37: sound_comb1 = 8'd67;
        6'd38: sound_comb1 = 8'd57;
        6'd39: sound_comb1 = 8'd47;
        6'd40: sound_comb1 = 8'd37;
        6'd41: sound_comb1 = 8'd29;
        6'd42: sound_comb1 = 8'd21;
        6'd43: sound_comb1 = 8'd15;
        6'd44: sound_comb1 = 8'd10;
        6'd45: sound_comb1 = 8'd5;
        6'd46: sound_comb1 = 8'd2;
        6'd47: sound_comb1 = 8'd1;
        6'd48: sound_comb1 = 8'd0;
        6'd49: sound_comb1 = 8'd1;
        6'd50: sound_comb1 = 8'd2;
        6'd51: sound_comb1 = 8'd5;
        6'd52: sound_comb1 = 8'd10;
        6'd53: sound_comb1 = 8'd15;
        6'd54: sound_comb1 = 8'd21;
        6'd55: sound_comb1 = 8'd29;
        6'd56: sound_comb1 = 8'd37;
        6'd57: sound_comb1 = 8'd47;
        6'd58: sound_comb1 = 8'd57;
        6'd59: sound_comb1 = 8'd67;
        6'd60: sound_comb1 = 8'd79;
        6'd61: sound_comb1 = 8'd90;
        6'd62: sound_comb1 = 8'd103;
        6'd63: sound_comb1 = 8'd115;
        default: sound_comb1 = 0;
    endcase

    case(addr2)
        6'd0: sound_comb2 = 8'd128;
        6'd1: sound_comb2 = 8'd140;
        6'd2: sound_comb2 = 8'd152;
        6'd3: sound_comb2 = 8'd165;
        6'd4: sound_comb2 = 8'd176;
        6'd5: sound_comb2 = 8'd188;
        6'd6: sound_comb2 = 8'd198;
        6'd7: sound_comb2 = 8'd208;
        6'd8: sound_comb2 = 8'd218;
        6'd9: sound_comb2 = 8'd226;
        6'd10: sound_comb2 = 8'd234;
        6'd11: sound_comb2 = 8'd240;
        6'd12: sound_comb2 = 8'd245;
        6'd13: sound_comb2 = 8'd250;
        6'd14: sound_comb2 = 8'd253;
        6'd15: sound_comb2 = 8'd254;
        6'd16: sound_comb2 = 8'd255;
        6'd17: sound_comb2 = 8'd254;
        6'd18: sound_comb2 = 8'd253;
        6'd19: sound_comb2 = 8'd250;
        6'd20: sound_comb2 = 8'd245;
        6'd21: sound_comb2 = 8'd240;
        6'd22: sound_comb2 = 8'd234;
        6'd23: sound_comb2= 8'd226;
        6'd24: sound_comb2 = 8'd218;
        6'd25: sound_comb2 = 8'd208;
        6'd26: sound_comb2 = 8'd198;
        6'd27: sound_comb2 = 8'd188;
        6'd28: sound_comb2 = 8'd176;
        6'd29: sound_comb2 = 8'd165;
        6'd30: sound_comb2 = 8'd152;
        6'd31: sound_comb2 = 8'd140;
        6'd32: sound_comb2 = 8'd128;
        6'd33: sound_comb2 = 8'd115;
        6'd34: sound_comb2 = 8'd103;
        6'd35: sound_comb2 = 8'd90;
        6'd36: sound_comb2 = 8'd79;
        6'd37: sound_comb2 = 8'd67;
        6'd38: sound_comb2 = 8'd57;
        6'd39: sound_comb2 = 8'd47;
        6'd40: sound_comb2 = 8'd37;
        6'd41: sound_comb2 = 8'd29;
        6'd42: sound_comb2 = 8'd21;
        6'd43: sound_comb2 = 8'd15;
        6'd44: sound_comb2 = 8'd10;
        6'd45: sound_comb2 = 8'd5;
        6'd46: sound_comb2 = 8'd2;
        6'd47: sound_comb2 = 8'd1;
        6'd48: sound_comb2 = 8'd0;
        6'd49: sound_comb2 = 8'd1;
        6'd50: sound_comb2 = 8'd2;
        6'd51: sound_comb2 = 8'd5;
        6'd52: sound_comb2 = 8'd10;
        6'd53: sound_comb2 = 8'd15;
        6'd54: sound_comb2 = 8'd21;
        6'd55: sound_comb2 = 8'd29;
        6'd56: sound_comb2 = 8'd37;
        6'd57: sound_comb2 = 8'd47;
        6'd58: sound_comb2 = 8'd57;
        6'd59: sound_comb2 = 8'd67;
        6'd60: sound_comb2 = 8'd79;
        6'd61: sound_comb2 = 8'd90;
        6'd62: sound_comb2 = 8'd103;
        6'd63: sound_comb2 = 8'd115;
        default: sound_comb2 = 0;
    endcase
    
end

endmodule