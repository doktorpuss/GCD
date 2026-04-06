module GCD #(parameter BIT_WIDTH = 8)(
    input logic CLK
);

    //IO
    logic RST;
    logic Start_i;
    logic [BIT_WIDTH-1:0] X_i, Y_i;

    logic Done_o;
    logic [BIT_WIDTH-1:0] GCD_o;

    // Control ↔ Datapath signals
    logic X_sel, Y_sel, X_ld, Y_ld, GCD_ld;
    logic X_neq_Y, X_lt_Y;

    // Datapath
    GCD_datapath #(.BIT_WIDTH(BIT_WIDTH)) datapath (
        .CLK(CLK),
        .RST(RST),

        .X_i(X_i),
        .X_sel(X_sel),
        .X_ld(X_ld),

        .Y_i(Y_i),
        .Y_sel(Y_sel),
        .Y_ld(Y_ld),

        .X_neq_Y(X_neq_Y),
        .X_lt_Y(X_lt_Y),

        .GCD_o(GCD_o),
        .GCD_ld(GCD_ld)
    );

    // Control
    GCD_control control (
        .CLK(CLK),
        .RST(RST),
        .Start_i(Start_i),

        .X_neq_Y(X_neq_Y),
        .X_lt_Y(X_lt_Y),

        .X_sel(X_sel),
        .Y_sel(Y_sel),
        .X_ld(X_ld),
        .Y_ld(Y_ld),
        .GCD_ld(GCD_ld),

        .Done_o(Done_o)
    );
    
//    // VIO connecttions
//    vio_1 myVIO (
//        .clk(CLK),
//        .probe_in0(Done_o),
//        .probe_in1(GCD_o),
//        .probe_out0(RST),
//        .probe_out1(Start_i),
//        .probe_out2(X_i),
//        .probe_out3(Y_i)
//        );

endmodule