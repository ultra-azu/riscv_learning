`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/21/2026 12:34:12 AM
// Design Name: 
// Module Name: pc
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module PCSum (
    output reg [31:0] O,
    input [31:0] PC
);

  always @(PC) begin
    O = PC + 4;
  end
endmodule

module PCMux (
    output reg [31:0] O,
    input [31:0] A0,
    input [31:0] A1,
    input S
);

  always @(*) begin
    if (S === 0) begin
      O = A0;
    end else begin
      O = A1;
    end
  end

endmodule

module PCReg (
    output reg [31:0] Q,
    input [31:0] D,
    input LE,
    input Rst,
    input Clk
);

  always @(posedge Clk) begin
    if (Rst) begin
      Q <= 0;
    end else if (LE) begin
      Q <= D;
    end
  end
endmodule

module PC (
    output [31:0] ins_addr,
    input [31:0] next_addr,
    input J,
    input LE,
    input Rst,
    input Clk
);
  wire [31:0] PC_sum_out;
  wire [31:0] PC_in;

  PCSum m_PCSum (
      .O (PC_sum_out),
      .PC(PC_out)
  );

  PCMux m_PCMux (
      .O (PC_in),
      .A0(PC_sum_out),
      .A1(next_addr),
      .S (J)
  );

  PCReg m_PC (
      .Q  (ins_addr),
      .D  (PC_in),
      .LE (LE),
      .Rst(Rst),
      .Clk(Clk)
  );

endmodule
