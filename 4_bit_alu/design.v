module alu_4_bit( input [3:0] a, input [3:0] b, input [2:0] sel, output reg [3:0] out );

always @(*) begin
	case(sel)

	3'b000 : out=a+b;
	3'b001 : out=a-b;
	3'b010 : out=a&b;
	3'b011 : out=a|b;
	3'b100 : out=a^b;
	3'b101 : out=~a;
	3'b110 : out=a<<1;
	3'b111 : out=a>>1;
	default : out=4'b0000;

	endcase

end
endmodule