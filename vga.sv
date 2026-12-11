// module for VGA signals (hsync, vsync, row, column)

module vga (
    input logic clk,
    output logic hsync, vsync,
    output logic [9:0] row,
    output logic [9:0] col
);
    
    always_ff @(posedge clk) begin
        if (col >= 799) begin // the whole row is 800 pixels
            col <= 0;
        end
        else begin
            col <= col + 1; // increment to next pixel every clock cycle
        end
        
        if (row >= 524) begin // whole frame is 525 rows
            row <= 0;
        end
        else if (col == 0) begin
            row <= row + 1; // increment to next row on each 0th column
        end
    end
    
    always_comb begin // combinational logic for HSYNC and VSYNC
        // HSYNC
        if (col >= 656 && col <= 751) begin
            hsync = 0;
        end
        else begin
            hsync = 1;
        end
        
        // VSYNC
        if (row >= 489 && row <= 490) begin
            vsync = 0;
        end
        else begin
            vsync = 1;
        end
    end
endmodule