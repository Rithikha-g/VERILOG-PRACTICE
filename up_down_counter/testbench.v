module tb_up_down_counter;
    reg clk, rst, en, up_down;
    wire [3:0] count;

    up_down_counter dut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .up_down(up_down),
        .count(count)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_up_down_counter);

        rst = 1; en = 0; up_down = 1;
        #12 rst = 0; en = 1;
        #200 up_down = 0;
        #200 en = 0;
        #20 en = 1;
        #20 rst = 1;
        #20 rst = 0;
        #50 $finish;
    end

endmodule