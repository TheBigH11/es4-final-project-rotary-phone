module tb_RAM;
    logic clk, wr;
    logic [4:0] addr;
    logic [3:0] write;
    logic [3:0] read;

    RAM #(
        .addr_len(5), 
        .data_len(4)
    ) u_RAM (
        .clk(clk), 
        .wr(wr), 
        .addr(addr), 
        .write(write), 
        .read(read)
    );

    always begin
        #1;
        clk = ~clk;
    end

    initial begin
        clk = 0; 
        wr = 0;
        addr = 0;
        write = 0;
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
        for (int i = 0; i < 2**4; i++) begin
            addr = i;
            #1;
            write = write + 1;
            #1;
        end
        #100;

        $display("\nReading");
        wr = 0;
        addr = 0;
        #10;
        for (int i = 0; i < 2**4; i++) begin
            addr = i;
            $display("read: ", read);
            #5;
        end
        #100;
        $finish;
    end
endmodule