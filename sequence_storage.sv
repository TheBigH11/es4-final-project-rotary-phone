module sequence_storage #(parameter data_len=4, addr_len=6) (
    input logic clk,
    // What I want is an input that gets used for the wr, but only for one clk cycle
    input logic w_once,
    input logic [addr_len-1:0] cur_addr,
    input logic [3:0] difficulty,
    input logic reset,
    output logic [data_len-1:0] current
    //TEST CODE
    // output logic wr,
    // output logic [addr_len-1:0] lu_addr = 'b0,
    // output logic [data_len-1:0] write
);
    /*  Okay, now the new stuff, specifically the addr
        We're going to have one internal variable that stores the current lowest unoccupied addr */
    logic [addr_len-1:0] lu_addr = 'b0;
    logic wr;
    // After some thought, I have decided that the cur_addr will be controled externally
    
    // Okay: This is a test to see if I'm just not writing fully 
    // (It worked so I'm not getting rid of it)
    logic [data_len-1:0] write;
    logic [data_len-1:0] next_write;

    /* Okay so here, I want two things, first a FSM that cycles through r, w once, wait until r */
    typedef enum logic [1:0] {Read, Write, Wait} statetype;
    statetype state, nextstate;
    always_ff @(posedge clk) begin
        if (reset) lu_addr <= 0;
        else if (state == Write) lu_addr <= lu_addr + 'b1; // This line will break from timing or something
        state <= nextstate;
        write <= next_write;
    end
    always_comb 
        case (state)
            Read:   if (w_once) nextstate = Write; 
                    else nextstate = Read;
            Write:  /* I'm making the assumption that we aren't going to Write, Read, Write*/
                    nextstate = Wait;
            Wait:   if (~w_once) nextstate = Read;
                    else nextstate = Wait;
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
    
    random #(
        .size(data_len)
    ) u_random (
        .clk(clk),
        .difficulty(difficulty), 
        .data(next_write)
    );
    
    RAM #(
        .addr_len(addr_len), 
        .data_len(data_len)
    ) u_RAM (
        .clk(clk), 
        .wr(wr), 
        .addr(wr ? lu_addr : cur_addr), 
        .write(write),
        .difficulty(difficulty),
        .read(current)
    );
endmodule