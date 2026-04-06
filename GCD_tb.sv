`timescale 1ps/1ps
module GCD_tb ;
    logic CLK,RST,Start_i;
    byte X_i,Y_i;

    logic Done_o;
    byte GCD_o;

    GCD #(.BIT_WIDTH(8)) myGCD (
        .CLK(CLK),
        .RST(RST),
        .X_i(X_i),
        .Y_i(Y_i),
        .Start_i(Start_i),
        .Done_o(Done_o),
        .GCD_o(GCD_o)
    );

    initial begin
        // Start-up phase
        $display("time: %d :Start up",$time);
        CLK = 0;
        RST = 1;
        Start_i = 0;
        #5 RST = 0; // hold RST for 5 ms
        $display("time: %d :Start up",$time);

        // Test parsing

        #5 Start_i=0; #50 X_i = 8; Y_i = 12; #3 Start_i = 1;
        $display("time: %d.  A:%d    B:%d    GCD:%d",$time,X_i,Y_i,GCD_o);

        #5 Start_i=0; #50 X_i = 12; Y_i = 8; #3 Start_i = 1;
        $display("time: %d.  A:%d    B:%d    GCD:%d",$time,X_i,Y_i,GCD_o);
 
        #5 Start_i=0; #50 X_i = 3; Y_i = 5; #3 Start_i = 1;
        $display("time: %d.  A:%d    B:%d    GCD:%d",$time,X_i,Y_i,GCD_o);

        #5 Start_i=0; #50 X_i = 100; Y_i = 95; #3 Start_i = 1;
        $display("time: %d.  A:%d    B:%d    GCD:%d",$time,X_i,Y_i,GCD_o);

        #200 RST = 1;
        #10 $finish;
        $display("time: %d. Test end",$time);
    end

    initial begin
        $dumpfile("dump.vcd"); $dumpvars;
    end
    //CLK behavioral
    always #1 CLK = ~CLK;


endmodule