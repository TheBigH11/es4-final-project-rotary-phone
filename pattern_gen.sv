// Pattern generation module for VGA

module pattern_gen (
    input logic [9:0] row,
    input logic [9:0] col,
    // TODO input for which digit we're displaying
    output logic [5:0] rgb
);
    // (row, col) indices of upper left corner of digit display area
    logic [9:0] row_offset = (480 / 2) - 63;
    logic [9:0] col_offset = (640 / 2) - 31;
    
    // row is 7 bits, 0-127
    // col is 6 bits, 0-63
    logic [6:0] row_small;
    logic [5:0] col_small;
    
    always_comb begin
        row_small = row - row_offset;
        col_small = col - col_offset;
        
        if (col >= 640 || row >= 480) begin
            rgb = 6'd0; // outside visible area
        end
        else if (row >= row_offset && row <= row_offset + 127
                 && col >= col_offset && col <= col_offset + 63) begin
            // TODO set rgb to the color stored in memory at address {digit, row_small, col_small}
            rgb = 6'b111000;
        end
        else begin
            rgb = 6'b000111;
        end
    end
endmodule