// Pattern generation module for VGA

module pattern_gen (
    input logic [9:0] row,
    input logic [9:0] col,
    output logic [5:0] rgb
);
    logic [9:0] xor_res;
    
    always_comb begin
        // TEST: left half of screen is white
        // if (col >= 640) rgb = 6'd0;
        // else if (col < 320) rgb = 6'b111111;
        // else rgb = 6'd0;
        
        // orange and blue checkerboard pattern
        xor_res = col ^ row;
        if (col >= 640 || row >= 480) rgb = 6'd0; // outside visible area
        else if (xor_res[3] == 0) rgb = 6'b111000;
        else rgb = 6'b000111;
    end
endmodule