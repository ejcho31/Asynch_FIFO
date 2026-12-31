module rptr_handler#(
	parameter REG_WIDTH = 3
)(
	input rclk,
	input rst_n,
	input r_en,
	input [REG_WIDTH:0] g_wptr_sync,
	output reg [REG_WIDTH:0] b_rptr, g_rptr,
	output reg emptyflag
);

	reg [REG_WIDTH:0] b_rptr_next, g_rptr_next;
	
	assign b_rptr_next = b_rptr + (r_en & !emptyflag);//same as wph
	assign g_rptr_next = (b_rptr_next >> 1)^b_rptr_next; //same
	assign emptyflag = (g_wptr_sync == g_rptr_next) // if wptr is at gptr then the thing is empty
	
	//same flipflop thing as wph
	always @(posedge rclk or negedge rst_n) begin
		if(!rst_n)begin
			b_rptr <= 0;
			g_rptr <= 0;
			emptyflag <= 0;
		end else begin
			b_rptr <= b_rptr_next;
			g_rptr <= g_rptr_next;
			emptyflag <= emptyflag;
		end
	
endmodule