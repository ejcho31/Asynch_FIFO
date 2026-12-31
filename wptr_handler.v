module wptr_handler #(
	parameter REG_WIDTH = 3
)(
	input wclk,
	input rst_n,
	input w_en,
	input [REG_WIDTH:0] g_rptr_sync,
	output reg [REG_WIDTH:0] b_wptr, g_wptr,
	output reg fullflag
);

	reg [REG_WIDTH:0] b_wptr_next, g_wptr_next;
	
	wire fullwire;
	
	assign b_wptr_next = b_wptr + (w_en & !fullflag); //next pointer is plus 1 of current if write is enabled and full flag is false
	assign g_wptr_next = (b_wptr_next >> 1)^b_wptr_next; //convert to grey
	
	assign fullwire = (g_wptr_next == ~{g_rptr_sync[REG_WIDTH:REG_WIDTH-1],g_rptr_sync[REG_WIDTH-2:0]}); //wptr is the same as readptr when everything is the same except the first 2 bits which are inverted

	always @(posedge wclk or negedge rst_n)begin
		if(!rst_n)begin
			b_wptr <= 0;
			g_wptr <= 0;
			fullflag <= 0;
		end else begin
			b_wptr <= b_wptr_next;
			g_wptr <= g_wptr_next;
			fullflag <= fullwire;
		end
	
	
	end
endmodule