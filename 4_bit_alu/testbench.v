module tb_alu_4_bit;
	reg [3:0] a,b;
	reg [2:0] sel;
	wire [3:0] out;
	
	alu_4_bit dut(.a(a), .b(b), .sel(sel), .out(out));
	
	initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_alu_4_bit);
        $monitor("t=%0t a=%b b=%b sel=%b out=%b", $time, a, b, sel, out);

	a=4'b0101; b=4'b1001;
	sel = 3'b000; #10;
        sel = 3'b001; #10;
        sel = 3'b010; #10;
        sel = 3'b011; #10;
        sel = 3'b100; #10;
        sel = 3'b101; #10;
        sel = 3'b110; #10;
        sel = 3'b111; #10;

        // edge cases
        a = 4'b1111; b = 4'b0001; 
	sel = 3'b000; #10;  
        a = 4'b0000; b = 4'b0111; 
	sel = 3'b001; #10;  


	$finish;
	end
endmodule


