module top(
    input [0:0] sw, // w
    output [9:0] led, // see IO table
    input btnC, // clk
    input btnU // reset
);

   one_hot ohState(
        .w(sw[0]),
        .clk(btnC),
        .reset(btnU),   
        .z(led[0]),
        .A_out(led[2]),
        .B_out(led[3]),
        .C_out(led[4]),
        .D_out(led[5]),
        .E_out(led[6])
    );
    
    binary binState(
        .w(sw[0]),
        .clk(btnC),
        .reset(btnU),   
        .z(led[1]),
        .State_out(led[9:7]) 
    );
    

endmodule

module binary(
    input w,
    input clk,
    input reset,
    output z,
    output [2:0]State_out
);

    wire [2:0] State;
    wire [2:0] Next;
    
    assign State_out = State;

    dff dffq2(
        .Default(1'b0),
        .D(Next[2]),
        .clk(clk),
        .reset(reset),
        .Q(State[2])
    );

    dff dffq1(
        .Default(1'b0),
        .D(Next[1]),
        .clk(clk),
        .reset(reset),
        .Q(State[1])
    );
    
    dff dffq0(
        .Default(1'b0),
        .D(Next[0]),
        .clk(clk),
        .reset(reset),
        .Q(State[0])
    );
    

   assign z = ~State[0] & (State[1] ^ State[2]);
   

   assign Next[2] = w & (State[0] & State[1] & ~State[2] | ~State[0] & ~State[1] & State[2]);
   assign Next[1] = (State[1] ^ State[0]) | (w & ~State[2] & ~State[1]);
   
   assign Next[0] = (w & ~State[2] & ~State[1]) 
                  | (w & ~State[2] & ~State[0]) 
                  | (~w & ~State[2] & State[1] & State[0]) 
                  | (~w & ~State[1] & ~State[0]);

endmodule


module one_hot(
    input w,
    input clk,
    input reset,
    output A_out, B_out, C_out, D_out, E_out,
    output z
);
    wire Anext, Bnext, Cnext, Dnext, Enext;
    wire Astate, Bstate, Cstate, Dstate, Estate; // Fixed capitalization
    
    assign A_out = Astate;
    assign B_out = Bstate;
    assign C_out = Cstate;
    assign D_out = Dstate;
    assign E_out = Estate;

    // Fixed default values to be 1-bit
    dff Adff(
        .Default(1'b1), 
        .D(Anext),
        .clk(clk),
        .reset(reset),
        .Q(Astate)
    );

    dff Bdff(
        .Default(1'b0),
        .D(Bnext),
        .clk(clk),
        .reset(reset),
        .Q(Bstate)
    );

    dff Cdff(
        .Default(1'b0),
        .D(Cnext),
        .clk(clk),
        .reset(reset),
        .Q(Cstate)
    );
    
     dff Ddff(
        .Default(1'b0),
        .D(Dnext),
        .clk(clk),
        .reset(reset),
        .Q(Dstate)
    );
    
     dff Edff(
        .Default(1'b0),
        .D(Enext),
        .clk(clk),
        .reset(reset),
        .Q(Estate)
    );

    assign z = Cstate | Estate;

    assign Anext = 1'b0; // Added missing logic: State A is never entered again
    assign Bnext = ~w & ~(Bstate | Cstate);
    assign Cnext = ~w & (Bstate | Cstate);
    assign Dnext = w & (Astate | Bstate | Cstate);
    assign Enext = w & (Dstate | Estate);
    
endmodule