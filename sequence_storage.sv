module sequence_storage #(parameter Y=4, /* NTS: rename with something that makes sense*/ max=50) (
    /* I can't really think of what io we need rn, I guess the clk at least*/
    input logic clk,
    // What I want is an input that gets used for the wr, but only for one clk cycle
    input logic w_once,
    // I so want to just put a magic number here, but I'll be kind
    output logic [Y-1:0]
);
    /* Okay so here, I want two things, first a FSM that cycles through r, w once, wait until r */
    typedef enum logic [1:0] {Read, Write, Wait} statetype;
    statetype state, nextstate;
    always_ff @(posedge clk) state <= nextstate;
    always_comb 
        case (state)
            Read:   if (w_once) nextstate = Write;
            Write:  if (~w_once) nextstate = Read;
                    else nextstate = Wait;
            Wait:   if (~w_once) nextstate = Read;
            default: nextstate = Wait;
        endcase
    assign wr = (state == Write);
    /* This is the end of the state machine that writes once and then goes back to reading */
endmodule