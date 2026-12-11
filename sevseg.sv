// Henry Matchett
// Seven segment display module from ES4 Lab05

module sevseg (
    input logic [3:0] in,
    output logic [6:0] leds // light emmitting diodes
);

always_comb begin
    // leds assigned to low values light up
    case(in)
        4'h0: leds = 7'b0000001;
        4'h1: leds = 7'b1001111;
        4'h2: leds = 7'b0010010;
        4'h3: leds = 7'b0000110;
        4'h4: leds = 7'b1001100;
        4'h5: leds = 7'b0100100;
        4'h6: leds = 7'b0100000;
        4'h7: leds = 7'b0001111;
        4'h8: leds = 7'b0000000;
        4'h9: leds = 7'b0001100;
        // 4'hA: leds = 7'b0001000;
        // 4'hB: leds = 7'b1100000;
        // 4'hC: leds = 7'b0110001;
        // 4'hD: leds = 7'b1000010;
        // 4'hE: leds = 7'b0110000;
        // 4'hF: leds = 7'b0111000;
        default: leds = 7'b1111111;
    endcase
end

endmodule