module sequence_storage #(parameter data_len=4, addr_len=6) (
    /* I can't really think of what io we need rn, I guess the clk at least */
    input logic clk,
    // What I want is an input that gets used for the wr, but only for one clk cycle
    input logic w_once,
    input logic [addr_len-1:0] cur_addr,
    // I do need a name for this output, which is meant to be the current simon
    output logic [data_len-1:0] current
);
    /*  Okay, now the new stuff, specifically the addr (which we don't know the lenght of fuck)
        We're going to have one internal variable that stores the current lowest unoccupied addr
        and one that stores which addr to compare against at present, but that could be externally
        given, though I don't know if this module should trust the outside modules. */
    logic [addr_len-1:0] lu_addr;
    initial lu_addr = 'b0;
    // After some thought, I have decided that the cur_addr will be controled externally
    
    /* Okay so here, I want two things, first a FSM that cycles through r, w once, wait until r */
    typedef enum logic [1:0] {Read, Write, Wait} statetype;
    statetype state, nextstate;
    always_ff @(posedge clk) begin
        if (state == Write) lu_addr <= lu_addr + 'b1; // This line will break from timing or something
        state <= nextstate;
    end
    always_comb 
        case (state)
            Read:   if (w_once) nextstate = Write;
            Write:  /* I'm making the assumption that we aren't going to Write, Read, Write*/
                    nextstate = Wait;
            Wait:   if (~w_once) nextstate = Read;
            default: nextstate = Wait;
        endcase
    assign wr = (state == Write);
    /* This is the end of the state machine that writes once and then goes back to reading */

    /*  Now I need to modifiy the next open memory address when given the write signal, 
        then go back to reading from the first memory adress. This is so that the player can
        play the next level after beating the first one.
        Simple plan, varibale that stores the last memory adress and then we have the RNG output
        go to the write input of the RAM, with wr going to the wr input of the RAM.
        Both will have the same clk, and the read from the RAM will go to the current output */
    logic [data_len-1:0] write;
    random #(.data_len(data_len)) u_random (.clk(clk), .data(write));
    // Fuck I forgot about the addr, shit shit shit balls
    RAM #(addr_len, data_len) u_RAM
        (.clk(clk), .wr(wr), .addr(wr ? lu_addr : cur_addr), .write(write), .read(current));
    /*  Okay, from looking at the internet, it looks like ciel(log2(max)) would not be possible
        However, I still need to look and see if there exists a way to find the binary width
        of a value in decimal, meaning the number of bits it would take to store a given decimal
        value. */

    // The whole ceil(log2(max)) issue is getting shifted upwards, this relies on it too much
endmodule