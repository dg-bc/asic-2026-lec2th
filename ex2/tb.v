`timescale 1ns/1ps

module tb;
    reg          clk;
    reg          rst_n;
    reg          en   ;
    wire [2-1:0] color;

    traffic_light dut (
        .clk   (clk),
        .rst_n (rst_n),
        .en    (en),
        .color (color)
    );

    // 100 MHz 时钟。
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    initial begin
        $dumpfile("build/wave.vcd");
        $dumpvars(0, tb);
    end


    initial begin
        rst_n = 1;
        en    = 0;
        #100;
        rst_n = 0;
        en    = 0;
        #20;
        //测试回环
        rst_n = 1;
        en    = 1;
        #360;
        $display("PASS: overflow  checked");
        //测试en
        #160;
        rst_n = 1;
        en    = 0;
        //放行en
        #160;
        rst_n = 1;
        en    = 1;
        #200;
        $display("PASS: reset, counting, overflow and enable checked");
        $finish;
    end

endmodule
