module tb_sequence_storage;
    logic clk;
    logic w_once;
    logic [4:0] cur_addr;
    logic [3:0] difficulty;
    logic [3:0] current;
    logic wr;
    logic [4:0] lu_addr;
    logic [3:0] write;

    sequence_storage #(
        .data_len(4), .addr_len(5)
    ) u_sequence_storage (
        .clk(clk), 
        .w_once(w_once), 
        .cur_addr(cur_addr), 
        .difficulty(difficulty),
        .current(current),
        .wr(wr),
        .lu_addr(lu_addr),
        .write(write)
    );

    always begin
        #1;
        clk = ~clk;
        // $diplay(clk);
        // assert(wr !== 1) $error("wr == 1, current: ", current);
    end

    initial begin
        clk = 0;
        w_once = 0;
        cur_addr = 0;
        difficulty = 1; #10;
        $display("\nStart");
        $display("clk: ", clk);
        $display("w_once: ", w_once);
        $display("cur_addr: ", cur_addr);
        $display("difficutly: ", difficulty);
        $display("current: ", current);
        $display("wr: ", wr);
        $display("lu_addr: ", lu_addr);
        $display("write: ", write);
        #1;

        $display("\nFirst");
        w_once = 1; #10;    
        $display("current: ", current);
        $display("wr: ", wr);
        $display("lu_addr: ", lu_addr);
        $display("write: ", write);
        #1;

        $display("\nIs the second address being accessed?");
        w_once = 0;
        cur_addr = lu_addr;
        #10;
        $display("current: ", current);
        $display("wr: ", wr);
        $display("lu_addr: ", lu_addr);
        $display("write: ", write);
        #1;

        $finish;
    end
endmodule