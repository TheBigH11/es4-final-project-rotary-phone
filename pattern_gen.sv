// Pattern generation module for VGA

module pattern_gen (
    input logic [9:0] row,      // row index of the current pixel
    input logic [9:0] col,      // column index of the current pixel
    //input logic [3:0] digit,    // what digit we're displaying. values above 9 display no digit.
    //input logic [1:0] bg_color, // background color. 00: default. 01: correct. 10: incorrect.
    output logic [5:0] rgb      // the color the current pixel will be set to
);
    logic [3:0] digit = 8;
    logic [1:0] bg_color = 2'b00;

    logic [5:0] on_color = 6'b111000; // color of digit
    logic [5:0] bg_default_color = 6'b000111; // default color of background
    logic [5:0] bg_correct_color = 6'b001100; // color of background for correct input
    logic [5:0] bg_incorrect_color = 6'b110000; // color of background for incorrect input

    logic [5:0] current_bg_color;
    
    // (row, col) indices of upper left corner of digit display area
    logic [9:0] row_offset = (480 / 2) - 63;
    logic [9:0] col_offset = (640 / 2) - 31;
    
    // row is 7 bits, 0-127
    // col is 6 bits, 0-63
    logic [6:0] row_small;
    logic [5:0] col_small;
    
    logic [6:0] segments;
    sevenseg u_sevenseg(digit, ~segments); // digits are displayed in seven-segment style
    
    always_comb begin
        // set background color
        case(bg_color)
            2'b00: current_bg_color = bg_default_color;
            2'b01: current_bg_color = bg_correct_color;
            2'b11: current_bg_color = bg_incorrect_color;
            default: current_bg_color = bg_default_color;
        endcase
        
        row_small = row - row_offset;
        col_small = col - col_offset;
        
        // pixels outside the visible area are set to 0
        if (col >= 640 || row >= 480) begin
            rgb = 6'd0;
        end
        // pixels in the digit area are set to the on_color or the appropriate background color
        else if (row >= row_offset && row <= row_offset + 127
                 && col >= col_offset && col <= col_offset + 63) begin
            rgb = on_color;
            // ABCDEFG
            // 6543210
            if (row_small < 12) begin // segment A
                // if (segments[6]) begin
                //     rgb = on_color; // segment A is on
                // end
                // else begin
                //     rgb = current_bg_color;  // segment A is off
                // end
                case(segments[6])
                    1'b0: rgb = current_bg_color;
                    1'b1: rgb = on_color;
                endcase
            end
            else if (row_small < 46) begin // top 2 vertical segments
                if (col_small < 12) begin // segment F
                    case(segments[1])
                        1'b0: rgb = current_bg_color;
                        1'b1: rgb = on_color;
                    endcase
                end
                else if (col_small >= 52) begin // segment B
                    case(segments[5])
                        1'b0: rgb = current_bg_color;
                        1'b1: rgb = on_color;
                    endcase
                end
            end
            else if (row_small < 58) begin // segment G
                case(segments[0])
                    1'b0: rgb = current_bg_color;
                    1'b1: rgb = on_color;
                endcase
            end
            else if (row_small < 116) begin // bottom 2 vertical segments
                if (col_small < 12) begin // segment E
                    case(segments[2])
                        1'b0: rgb = current_bg_color;
                        1'b1: rgb = on_color;
                    endcase
                end
                else if (col_small >= 52) begin // segment C
                    case(segments[4])
                        1'b0: rgb = current_bg_color;
                        1'b1: rgb = on_color;
                    endcase
                end
            end
            else if (row_small >= 116) begin // segment D
                case(segments[3])
                    1'b0: rgb = current_bg_color;
                    1'b1: rgb = on_color;
                endcase
            end
        end
        // pixels outside the digit area are set to the color indicated by bg_color
        else begin
            rgb = current_bg_color;
        end
    end
endmodule