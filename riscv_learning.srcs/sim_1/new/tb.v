`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/20/2026 03:11:03 PM
// Design Name: 
// Module Name: tb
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


module tb ();

  wire [31:0] PC_out;
  reg [31:0] PC_in;
  reg J;
  reg PC_LE;
  reg Rst = 1;
  reg Clk = 0;

  // Fase 1
  PC m_PC (
      .ins_addr(PC_out),
      .next_addr(PC_in),
      .J(J),
      .LE(PC_LE),
      .Rst(Rst),
      .Clk(Clk)
  );

  wire [31:0] ALUOut;
  wire ALU_Zero;
  reg [31:0] A;
  reg [31:0] B;
  reg [3:0] ALUOp = 0;


  ALU m_ALU (
      .ALUOut(ALUOut),
      .Zero(ALU_Zero),
      .A(A),
      .B(B),
      .ALUOp(ALUOp)
  );

  wire [31:0] PA, PB;
  reg [31:0] PW;
  reg [4:0] RA, RB, RW;
  reg RF_LE;

  RegisterFile m_rf (
      .PA (PA),
      .PB (PB),
      .RA (RA),
      .RB (RB),
      .RW (RW),
      .PW (PW),
      .LE (RF_LE),
      .Clk(Clk)
  );

  reg stop = 0;
  initial begin

    fork
      while (!stop) begin
        Clk = ~Clk;
        #1;
      end
      begin
        #2;
        Rst = 0;
        PC_in = 31'hAA;
        PC_LE = 1;
        J = 1;
        #6;
        PW = 31'hAA;
        RW = 31;
        RF_LE = 1;
        #2;
        PW = 31'hFF;
        RW = 0;
        RF_LE = 1;
        #2;
        RF_LE = 0;
        RA = 31;
        RB = 0;
        #2;
        A = 31'hA;
        B = 31'hB;
        #2;
        ALUOp = 4'b0001;
        #2;
        ALUOp = 4'b0010;
        #2;
        ALUOp = 4'b0110;
        #2;
        ALUOp = 4'b1100;
        #2;
        stop = 1;
      end
    join
    $finish;
  end

endmodule
