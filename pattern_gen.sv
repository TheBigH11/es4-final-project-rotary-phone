// Pattern generation module for VGA

module pattern_gen (
    input logic [9:0] row,      // row index of the current pixel
    input logic [9:0] col,      // column index of the current pixel
    input logic [3:0] digit,    // what digit we're displaying. values above 9 display no digit.
    input logic [1:0] bg_color, // background color. 00: default. 01: correct. 10: incorrect.
    output logic [5:0] rgb      // the color the current pixel will be set to
);

    logic [5:0] on_color = 6'b111111; // color of digit
    logic [5:0] bg_default_color = 6'b000010; // default color of background
    logic [5:0] bg_correct_color = 6'b001100; // color of background for correct input
    logic [5:0] bg_incorrect_color = 6'b110000; // color of background for incorrect input

    logic [5:0] current_bg_color;
    
    // (row, col) indices of upper left corner of digit display area
    logic [9:0] row_offset = (480 / 2) - 63;
    logic [9:0] col_offset = (640 / 2) - 31;
    
    // row is 7 bits, 0-127
    // col is 6 bits, 0-63
    logic [9:0] row_small;
    logic [9:0] col_small;
    
    logic [6:0] segments_flipped;
    logic [6:0] segments = ~segments_flipped;
    sevseg u_sevenseg(digit, segments_flipped); // digits are displayed in seven-segment style
    
    always @(bg_color) begin
        // set background color
        case(bg_color)
            2'b00: current_bg_color = bg_default_color;
            2'b01: current_bg_color = bg_correct_color;
            2'b11: current_bg_color = bg_incorrect_color;
            default: current_bg_color = bg_default_color;
        endcase
    end
    
    // ABCDEFG
    // 6543210
    logic [2:0] curr_segment;
    logic [2:0] curr_intersection; // an intersection between segments is on when any adjacent segment is on
    logic [5:0] curr_seg_rgb;
    always @(curr_segment or curr_intersection) begin
        if (curr_segment == 7) curr_seg_rgb = current_bg_color; // not currently in a segment
        else begin
            case(segments[curr_segment])
                1'b0: curr_seg_rgb = current_bg_color;
                1'b1: curr_seg_rgb = on_color;
            endcase
        end
    end
    
    always_comb begin
        row_small = row - row_offset;
        col_small = col - col_offset;
        
        // pixels are the background color by default
        rgb = current_bg_color;
        
        // pixels outside the visible area are set to 0
        if (col >= 640 || row >= 480) begin
            rgb = 6'd0;
            curr_segment = 7;
        end
        // pixels in the digit area are set to the on_color or the appropriate background color
        else if (row >= row_offset && row <= row_offset + 127
                 && col >= col_offset && col <= col_offset + 63) begin
            rgb = curr_seg_rgb;
            // segment F
            if (col_small < 12 && row_small < 63)        curr_segment = 1;
            // segment E
            else if (col_small < 12 && row_small >= 63)  curr_segment = 2;
            // segment B
            else if (col_small >= 52 && row_small < 63)  curr_segment = 5;
            // segment C
            else if (col_small >= 52 && row_small >= 63) curr_segment = 4;
            // segment A
            else if (row_small < 12)                     curr_segment = 6;
            // segment G
            else if (row_small >= 58 && row_small < 70)  curr_segment = 0;
            // segment D
            else if (row_small >= 116)                   curr_segment = 3;
            // not currently in a segment
            else                                         curr_segment = 7;
        end
        else curr_segment = 7;
    end
endmodule