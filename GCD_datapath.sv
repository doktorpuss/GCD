module MUX_2 #(parameter CH_WIDTH = 8) (a,b,sel,y);
    input logic [CH_WIDTH-1:0] a,b;
    input logic sel;

    output logic [CH_WIDTH-1:0] y;

    assign y = sel ? a:b;
endmodule

module REGn #(parameter BIT_WIDTH = 8) (CLK,RST,D,en,Q);
    input logic CLK,RST;
    input logic [BIT_WIDTH-1 : 0] D;
    input logic en;

    output logic [BIT_WIDTH-1 : 0] Q;

    always @(posedge CLK) 
    begin
        if (RST)
        begin
            Q <= {BIT_WIDTH{1'b0}};
        end
        else if (en)
        begin
            Q <= D;
        end
    end
endmodule

module neq #(parameter BIT_WIDTH = 8)(a,b,z);
    input logic signed [BIT_WIDTH-1 : 0] a,b;
    output logic z;

    assign z = (a!=b); 
endmodule

module lt #(parameter BIT_WIDTH = 8)(a,b,z);
    input logic signed [BIT_WIDTH-1 : 0] a,b;
    output logic z;
 
    assign z = (a<b); 
endmodule

module sub #(parameter BIT_WIDTH = 8)(a,b,y);
    input logic signed [BIT_WIDTH-1 : 0] a,b;
    output logic signed [BIT_WIDTH-1 : 0] y;
 
    assign y = a-b; 
endmodule

module GCD_datapath #(parameter BIT_WIDTH = 8) (
    CLK,
    RST,
    
    X_i,
    X_sel,
    X_ld,
    
    Y_i,
    Y_sel,
    Y_ld,
    
    X_neq_Y,
    X_lt_Y,
    
    GCD_o,
    GCD_ld
);
    input logic CLK,RST;
    
    input logic [BIT_WIDTH-1:0] X_i;
    input logic X_sel,X_ld;
    
    input logic [BIT_WIDTH-1:0] Y_i;
    input logic Y_sel,Y_ld; 
    
    output logic X_neq_Y,X_lt_Y;
    
    output logic [BIT_WIDTH-1:0] GCD_o;
    input logic GCD_ld;

    wire [BIT_WIDTH-1 : 0] X_src,Y_src;
    wire [BIT_WIDTH-1 : 0] X_sub_Y, Y_sub_X;    
    wire [BIT_WIDTH-1 : 0] X,Y;

    MUX_2 #(.CH_WIDTH(BIT_WIDTH)) mux_x(
        .a(X_i),
        .b(X_sub_Y),
        .sel(X_sel),
        .y(X_src)
        );
    
    MUX_2 #(.CH_WIDTH(BIT_WIDTH)) mux_y(
        .a(Y_i),
        .b(Y_sub_X),
        .sel(Y_sel),
        .y(Y_src)
        );

    REGn #(.BIT_WIDTH(BIT_WIDTH)) Reg_x(
        .CLK(CLK),
        .RST(RST),
        .D(X_src),
        .en(X_ld),
        .Q(X));
    
    REGn #(.BIT_WIDTH(BIT_WIDTH)) Reg_y (
        .CLK(CLK),
        .RST(RST),
        .D(Y_src),
        .en(Y_ld),
        .Q(Y));

    neq #(.BIT_WIDTH(BIT_WIDTH)) neq_XY (
        .a(X),
        .b(Y),
        .z(X_neq_Y)
        );
    
    lt #(.BIT_WIDTH(BIT_WIDTH)) lt_XY (
        .a(X),
        .b(Y),
        .z(X_lt_Y)
        );

    sub #(.BIT_WIDTH(BIT_WIDTH)) sub_XY (
        .a(X),
        .b(Y),
        .y(X_sub_Y)
        );

    sub #(.BIT_WIDTH(BIT_WIDTH)) sub_YX (
        .a(Y),
        .b(X),
        .y(Y_sub_X)
        );

    REGn #(.BIT_WIDTH(BIT_WIDTH)) Reg_GCD (
        .CLK(CLK),
        .RST(RST),
        .D(X),
        .en(GCD_ld),
        .Q(GCD_o));    
endmodule