// frequency divider multiplexer module.
// Given a number 0-9, outputs the two frequency divider values neccessary
// to produce the corresponding DTMF tone.
// If a number greater than 9 is entered, the ouptut frequency dividers will
// not play any sound.
// Asssumes a 48 MHz clock is used for audio.

module freq_mux (
    input logic [3:0] number,
    output logic [15:0] freq_div_1,
    output logic [15:0] freq_div_2
);
    // Formula: freq_div = 0.5 * 48MHz / (desired tone frequency)
    
    always_comb begin
        case(number)
        0: begin
            freq_div_1 = 25505; // 941 Hz
            freq_div_2 = 17964; // 1336 Hz
        end
        1: begin
            freq_div_1 = 34433; // 687 Hz
            freq_div_2 = 19851; // 1209 Hz
        end
        2: begin
            freq_div_1 = 34433; // 687 Hz
            freq_div_2 = 17964; // 1336 Hz
        end
        3: begin
            freq_div_1 = 34433; // 687 Hz
            freq_div_2 = 16249; // 1477 Hz
        end
        4: begin
            freq_div_1 = 31169; // 770 Hz
            freq_div_2 = 19851; // 1209 Hz
        end
        5: begin
            freq_div_1 = 31169; // 770 Hz
            freq_div_2 = 17964; // 1336 Hz
        end
        6: begin
            freq_div_1 = 31169; // 770 Hz
            freq_div_2 = 16249; // 1477 Hz
        end
        7: begin
            freq_div_1 = 28169; // 852 Hz
            freq_div_2 = 19851; // 1209 Hz
        end
        8: begin
            freq_div_1 = 28169; // 852 Hz
            freq_div_2 = 17964; // 1336 Hz
        end
        9: begin
            freq_div_1 = 28169; // 852 Hz
            freq_div_2 = 16249; // 1477 Hz
        end
        default: begin
            // will not play a sound
            freq_div_1 = 16'hFFFF;
            freq_div_2 = 16'hFFFF;
        end
        endcase
    end
endmodule