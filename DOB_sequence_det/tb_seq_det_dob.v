`timescale 1ns/1ps

module tb_seq_det_10001110;
    reg  clk;
    reg  rst;
    reg  din;
    wire o_det;

    
    seq_det_10001110 dut (
        .clk  (clk),
        .rst  (rst),
        .din  (din),
        .o_det(o_det)
    );

    
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_seq_det_10001110);

        $monitor("t=%0t ns | rst=%b | din=%b | state=%0d | o_det=%b",
                 $time, rst, din, dut.state, o_det);

      
        rst = 1'b1;
        din = 1'b0;
        #20;
        rst = 1'b0;

        // sequence 1000_1110
        din = 1'b1; #10;
        din = 1'b0; #10;
        din = 1'b0; #10;
        din = 1'b0; #10;
        din = 1'b1; #10;
        din = 1'b1; #10;
        din = 1'b1; #10;
        din = 1'b0; #10; // o_det goes high

        // continuation 0011_1011
        din = 1'b0; #10;
        din = 1'b0; #10;
        din = 1'b1; #10;
        din = 1'b1; #10;
        din = 1'b1; #10;
        din = 1'b0; #10; // o_det goes high again
        din = 1'b1; #10;
        din = 1'b1; #10;

        #10;
        $finish;
    end
endmodule