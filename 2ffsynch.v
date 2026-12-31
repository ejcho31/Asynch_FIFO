
module 2ffsynch #(
	parameter REG_WIDTH = 3
)(
input clk,
input [REG_WIDTH:0] din,
input rst_n,
output [REG_WIDTH:0] dout

);
	reg [REG_WIDTH:0] ffcon; //connects the 2 flipflops
	always @(posedge clk)begin
		if(!rst_n)begin
			ffcon <= 0;
			dout <= 0;
		end else begin
			ffcon <= din;
			dout <= ffcon;
		end
	end


endmodule