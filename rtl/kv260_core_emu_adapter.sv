`timescale 1ns / 1ps
// Auto-generated KV260 emu adapter for MiSTer core: gng
/* verilator lint_off UNUSEDSIGNAL */
module kv260_core_emu_adapter (
	input wire CLK_50M, input wire RESET, inout wire [48:0] HPS_BUS,
	input kv260_hps_pkg::kv260_hps_to_core_t kv260_hps_in,
	output kv260_hps_pkg::kv260_core_to_hps_t kv260_hps_out,
	output wire CLK_VIDEO, output wire CE_PIXEL,
	output wire [12:0] VIDEO_ARX, output wire [12:0] VIDEO_ARY,
	output wire [7:0] VGA_R, output wire [7:0] VGA_G, output wire [7:0] VGA_B,
	output wire VGA_HS, output wire VGA_VS, output wire VGA_DE, output wire [1:0] VIDEO_ROTATE,
	output wire signed [15:0] AUDIO_L, output wire signed [15:0] AUDIO_R,
	output wire DDRAM_CLK, input wire DDRAM_BUSY, output wire [7:0] DDRAM_BURSTCNT,
	output wire [28:0] DDRAM_ADDR, input wire [63:0] DDRAM_DOUT, input wire DDRAM_DOUT_READY,
	output wire DDRAM_RD, output wire [63:0] DDRAM_DIN, output wire [7:0] DDRAM_BE, output wire DDRAM_WE,
	output wire [25:0] SDRAM_ADDR, output wire [15:0] SDRAM_DIN, input wire [15:0] SDRAM_DOUT,
	output wire SDRAM_RD, output wire SDRAM_WR, output wire [1:0] SDRAM_DS,
	input wire SDRAM_READY, input wire SDRAM_ACK, output wire [31:0] DIAG_OUT
);
	wire [44:0] emu_hps_bus = HPS_BUS[44:0];
	wire [12:0] emu_arx; wire [12:0] emu_ary;
	assign VIDEO_ARX = 13'd4;
	assign VIDEO_ARY = 13'd3;
	assign VIDEO_ROTATE = 2'b00;
	assign DIAG_OUT = 32'hA55A_0278;
	assign DDRAM_CLK = CLK_50M; assign DDRAM_BURSTCNT = 8'd0; assign DDRAM_ADDR = 29'd0; assign DDRAM_RD = 1'b0; assign DDRAM_DIN = 64'd0; assign DDRAM_BE = 8'd0; assign DDRAM_WE = 1'b0;
	assign SDRAM_ADDR = 26'd0; assign SDRAM_DIN = 16'd0; assign SDRAM_RD = 1'b0; assign SDRAM_WR = 1'b0; assign SDRAM_DS = 2'b00;
	emu u_core_emu (
		.CLK_50M(CLK_50M),
		.RESET(RESET),
		.HPS_BUS(emu_hps_bus),
		.kv260_hps_in(kv260_hps_in),
		.kv260_hps_out(kv260_hps_out),
		.VGA_CLK(CLK_VIDEO),
		.VGA_CE(CE_PIXEL),
		.VGA_R(VGA_R),
		.VGA_G(VGA_G),
		.VGA_B(VGA_B),
		.VGA_HS(VGA_HS),
		.VGA_VS(VGA_VS),
		.VGA_DE(VGA_DE),
		.AUDIO_L(AUDIO_L),
		.AUDIO_R(AUDIO_R)
	);
endmodule
/* verilator lint_on UNUSEDSIGNAL */
