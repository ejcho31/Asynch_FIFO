
module 2ffsynch(
input clk,
input [3:0] din,
input rst_n,
output [3:0] dout

);
	reg [3:0] ffcon; //connects the 2 flipflops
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