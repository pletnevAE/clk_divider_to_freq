`timescale 1 ns / 100 ps

//=====================================================================================
//		Clock Divider Testbench Module
//
//		The module is used to test the clock divider.
//		The test was conducted in ModelSim 10.6d.
//		To verify the correctness of the division, it is necessary to output the waveforms of the clk and sclk signals.
//		The console window displays data on the clock frequency, the frequency obtained after division and a message about the success of the test.
//
//=====================================================================================

module testbench;

//=====================================================================================
// Testbench parameters
//=====================================================================================
parameter Tt = 20; // Clock period
parameter CLK_FREQUENCY = 50_000_000; // Clock signal frequency
parameter REQ_FREQUENCY = 25_000_000; // Required output frequency

//=====================================================================================
// Testbench signals
//=====================================================================================
logic clk;
logic rst_n;
logic sclk;

real clk_freq, req_freq, actual_clk_freq, actual_sclk_freq;

//=====================================================================================
// Clock Enable Module Instantiation with parameters
//=====================================================================================
clk_divider #(.CLK_FREQUENCY(CLK_FREQUENCY), .REQ_FREQUENCY(REQ_FREQUENCY)) top
(
	.clk(clk),
	.rst_n(rst_n),
	.sclk(sclk)
);

//=====================================================================================
// Clock signal generation
//=====================================================================================
initial begin
	clk = 0;
	forever clk = #(Tt/2) ~clk;
end

//=====================================================================================
// Frequency meter task
//=====================================================================================
task automatic freq_meter (ref logic clk_signal, output real measured_freq);
	realtime time_start, time_end, period;
	parameter int N_periods = 100;
	
	time_start = $realtime;
	repeat (N_periods + 1) @(posedge clk_signal);
	time_end = $realtime;
	
	period = (time_end - time_start) / N_periods;
	measured_freq = 1_000_000_000.0 / period;
endtask : freq_meter

//=====================================================================================
// Setting test environment signals
//=====================================================================================
initial begin
	clk_freq = CLK_FREQUENCY;
	req_freq = REQ_FREQUENCY;
	rst_n = 0;

	repeat(4) @(posedge clk);
	rst_n = 1;
	
	repeat(10) @(posedge clk);
	
	freq_meter(clk, actual_clk_freq);
	$display("Measured clock frequency: %0f Hz. Setting clock frequency: %0f Hz.", actual_clk_freq, clk_freq);
	
	freq_meter(sclk, actual_sclk_freq);
	$display("Measured divided frequency: %0f Hz. Required divided frequency: %0f Hz.", actual_sclk_freq, req_freq);
	
	if (actual_sclk_freq > REQ_FREQUENCY * 0.95 && actual_sclk_freq < REQ_FREQUENCY * 1.05) begin
		$display("Frequency check PASSED!");
	end
	else begin
		$error("Frequency check FAILED!");
	end
	
	$stop;
end

endmodule