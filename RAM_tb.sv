module tb_RAM;
    logic clk, wr;
    logic [4:0] addr;
    logic [3:0] write;
    logic [3:0] read;
    logic [3:0] difficulty;

    RAM #(
        .addr_len(5), 
        .data_len(4)
    ) u_RAM (
        .clk(clk), 
        .wr(wr), 
        .addr(addr), 
        .write(write), 
        .read(read),
        .difficulty(difficulty)
    );

    always begin
        #1;
        clk = ~clk;
    end

    initial begin
        $dumpvars(0, tb_RAM);
        clk = 0; 
        wr = 0;
        addr = 0;
        write = 0;
        difficulty = 4'd9;
        #10;
        $display("clk: ", clk);
        $display("wr: ", wr);
        $display("addr: ", addr);
        $display("write: ", write);
        $display("read: ", read);
        #1;

        $display("\nWriting");
        wr = 1;
        #10;
        for (int i = 0; i < 16; i = i + 1) begin
            addr = i;
            #5;
            $display("write: ", write);
        end
        #100;

        $display("\nReading");
        wr = 0;
        addr = 0;
        #10;
        for (int i = 0; i < 16; i = i + 1) begin
            addr = i;
            $display("read: ", read);
            #5;
        end
        #100;
        $finish;
    end
endmodule