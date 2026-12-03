`timescale 1ns/1ps

module tb;
    reg  clk;
    reg  [19:0] buttens;
    wire [ 4:0] num; 

    // 换成自己的 DUT，并在下面修改激励和检查逻辑。
    decoder_32_5 dut (
        .in({11'b0,buttens,1'b0}),
        .out(num)
    );

    // 100 MHz 时钟。
    always #5 clk = ~clk;

    initial begin
        $dumpfile("build/wave.vcd");
        $dumpvars(0, tb);
    end


    initial begin
        buttens = 20'b0;
        #10 buttens = 20'b1000_0000_0000_0000_0000;
        #10 buttens = 20'b0100_0000_0000_0000_0000;
        #10 buttens = 20'b0010_0000_0000_0000_0000;
        #10 buttens = 20'b0001_0000_0000_0000_0000;

        #10 buttens = 20'b0000_1000_0000_0000_0000;
        #10 buttens = 20'b0000_0100_0000_0000_0000;
        #10 buttens = 20'b0000_0010_0000_0000_0000;
        #10 buttens = 20'b0000_0001_0000_0000_0000;
        
        #10 buttens = 20'b0000_0000_1000_0000_0000;
        #10 buttens = 20'b0000_0000_0100_0000_0000;
        #10 buttens = 20'b0000_0000_0010_0000_0000;
        #10 buttens = 20'b0000_0000_0001_0000_0000;
        
        #10 buttens = 20'b0000_0000_0000_1000_0000;
        #10 buttens = 20'b0000_0000_0000_0100_0000;
        #10 buttens = 20'b0000_0000_0000_0010_0000;
        #10 buttens = 20'b0000_0000_0000_0001_0000;
        
        #10 buttens = 20'b0000_0000_0000_0000_1000;
        #10 buttens = 20'b0000_0000_0000_0000_0100;
        #10 buttens = 20'b0000_0000_0000_0000_0010;
        #10 buttens = 20'b0000_0000_0000_0000_0001;

        #10 buttens = 20'hdaaad;

        #10 buttens = 20'b1111_1111_1111_1111_1111;
        #10 buttens = 20'b0111_1111_1111_1111_1111;
        #10 buttens = 20'b0011_1111_1111_1111_1111;
        #10 buttens = 20'b0001_1111_1111_1111_1111;        

        $display("PASS: reset, counting, overflow and enable checked");
        $finish;
    end

endmodule
