//=====================================================================================
//		Clock Divider Module
//
//		Parameters:
//			CLK_FREQUENCY – clock signal frequency
//			REQ_FREQUENCY - required output frequency
//
//		Control signals:
//			clk – clock signal
//			rst_n – reset (Active-Low)
//
//		Data:
//			sclk - output signal
//
//=====================================================================================

module clk_divider
#(
	parameter CLK_FREQUENCY = 50_000_000,
	parameter REQ_FREQUENCY = 100
)
(
	input clk, 							// Clock input
	input rst_n, 						// Reset
	output reg sclk 					// Clock output
);

localparam FREQUENCY_CNT = CLK_FREQUENCY/REQ_FREQUENCY/2 - 1; // Counter value
localparam CNT_WIDTH = $clog2(FREQUENCY_CNT); // Counter resolution

reg [CNT_WIDTH - 1:0] clk_cnt; // Counter

//=====================================================================================
// Counting to the maximum set value
//=====================================================================================
always @ (posedge clk, negedge rst_n) begin
	if (!rst_n)
		clk_cnt <= 1'b0;
	else if (clk_cnt == FREQUENCY_CNT)
		clk_cnt <= 1'b0;
	else
		clk_cnt <= clk_cnt + 1'b1;
end

//=====================================================================================
// Inverting the output signal when the counter reaches is maximum value
//=====================================================================================
always @ (posedge clk, negedge rst_n) begin
	if (!rst_n)
		sclk <= 0;
	else if (clk_cnt == FREQUENCY_CNT)
		sclk <= ~sclk;
	else
		sclk <= sclk;
end

endmodule