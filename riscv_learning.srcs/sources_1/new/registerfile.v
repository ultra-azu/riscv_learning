`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/20/2026 11:42:17 PM
// Design Name: 
// Module Name: register_file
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

module Dec5to32 (
    output reg [31:0] O,
    input [4:0] D,
    input E
);

  always @(*) begin
    O = 32'b0;

    if (E) begin
      case (D)
        5'b00000: O[0] = 1;
        5'b00001: O[1] = 1;
        5'b00010: O[2] = 1;
        5'b00011: O[3] = 1;
        5'b00100: O[4] = 1;
        5'b00101: O[5] = 1;
        5'b00110: O[6] = 1;
        5'b00111: O[7] = 1;
        5'b01000: O[8] = 1;
        5'b01001: O[9] = 1;
        5'b01010: O[10] = 1;
        5'b01011: O[11] = 1;
        5'b01100: O[12] = 1;
        5'b01101: O[13] = 1;
        5'b01110: O[14] = 1;
        5'b01111: O[15] = 1;

        5'b10000: O[16] = 1;
        5'b10001: O[17] = 1;
        5'b10010: O[18] = 1;
        5'b10011: O[19] = 1;
        5'b10100: O[20] = 1;
        5'b10101: O[21] = 1;
        5'b10110: O[22] = 1;
        5'b10111: O[23] = 1;
        5'b11000: O[24] = 1;
        5'b11001: O[25] = 1;
        5'b11010: O[26] = 1;
        5'b11011: O[27] = 1;
        5'b11100: O[28] = 1;
        5'b11101: O[29] = 1;
        5'b11110: O[30] = 1;
        5'b11111: O[31] = 1;
      endcase
    end
  end
endmodule

module Mux32to1 (
    output reg [31:0] P,
    input [4:0] R,
    input [31:0] Q0,
    input [31:0] Q1,
    input [31:0] Q2,
    input [31:0] Q3,
    input [31:0] Q4,
    input [31:0] Q5,
    input [31:0] Q6,
    input [31:0] Q7,
    input [31:0] Q8,
    input [31:0] Q9,
    input [31:0] Q10,
    input [31:0] Q11,
    input [31:0] Q12,
    input [31:0] Q13,
    input [31:0] Q14,
    input [31:0] Q15,
    input [31:0] Q16,
    input [31:0] Q17,
    input [31:0] Q18,
    input [31:0] Q19,
    input [31:0] Q20,
    input [31:0] Q21,
    input [31:0] Q22,
    input [31:0] Q23,
    input [31:0] Q24,
    input [31:0] Q25,
    input [31:0] Q26,
    input [31:0] Q27,
    input [31:0] Q28,
    input [31:0] Q29,
    input [31:0] Q30,
    input [31:0] Q31
);

  always @(*) begin
    case (R)
      5'b00000: P = Q0;
      5'b00001: P = Q1;
      5'b00010: P = Q2;
      5'b00011: P = Q3;
      5'b00100: P = Q4;
      5'b00101: P = Q5;
      5'b00110: P = Q6;
      5'b00111: P = Q7;
      5'b01000: P = Q8;
      5'b01001: P = Q9;
      5'b01010: P = Q10;
      5'b01011: P = Q11;
      5'b01100: P = Q12;
      5'b01101: P = Q13;
      5'b01110: P = Q14;
      5'b01111: P = Q15;

      5'b10000: P = Q16;
      5'b10001: P = Q17;
      5'b10010: P = Q18;
      5'b10011: P = Q19;
      5'b10100: P = Q20;
      5'b10101: P = Q21;
      5'b10110: P = Q22;
      5'b10111: P = Q23;
      5'b11000: P = Q24;
      5'b11001: P = Q25;
      5'b11010: P = Q26;
      5'b11011: P = Q27;
      5'b11100: P = Q28;
      5'b11101: P = Q29;
      5'b11110: P = Q30;
      5'b11111: P = Q31;
    endcase
  end
endmodule

module register (
    output reg [31:0] Q,
    input [31:0] D,
    input LE,
    input Clk
);

  always @(posedge Clk) begin
    if (LE) Q <= D;
  end
endmodule

module RegisterFile (
    output [31:0] PA,
    output [31:0] PB,
    input [4:0] RA,
    input [4:0] RB,
    input [4:0] RW,
    input [31:0] PW,
    input LE,
    input Clk
);

  wire [31:0] Q[31:1];
  wire [31:0] Dec_LE;

  Dec5to32 decoder (
      .O(Dec_LE),
      .D(RW),
      .E(LE)
  );

  register x1 (
      .Q  (Q[1]),
      .D  (PW),
      .LE (Dec_LE[1]),
      .Clk(Clk)
  );
  register x2 (
      .Q  (Q[2]),
      .D  (PW),
      .LE (Dec_LE[2]),
      .Clk(Clk)
  );
  register x3 (
      .Q  (Q[3]),
      .D  (PW),
      .LE (Dec_LE[3]),
      .Clk(Clk)
  );
  register x4 (
      .Q  (Q[4]),
      .D  (PW),
      .LE (Dec_LE[4]),
      .Clk(Clk)
  );
  register x5 (
      .Q  (Q[5]),
      .D  (PW),
      .LE (Dec_LE[5]),
      .Clk(Clk)
  );
  register x6 (
      .Q  (Q[6]),
      .D  (PW),
      .LE (Dec_LE[6]),
      .Clk(Clk)
  );
  register x7 (
      .Q  (Q[7]),
      .D  (PW),
      .LE (Dec_LE[7]),
      .Clk(Clk)
  );
  register x8 (
      .Q  (Q[8]),
      .D  (PW),
      .LE (Dec_LE[8]),
      .Clk(Clk)
  );
  register x9 (
      .Q  (Q[9]),
      .D  (PW),
      .LE (Dec_LE[9]),
      .Clk(Clk)
  );
  register x10 (
      .Q  (Q[10]),
      .D  (PW),
      .LE (Dec_LE[10]),
      .Clk(Clk)
  );
  register x11 (
      .Q  (Q[11]),
      .D  (PW),
      .LE (Dec_LE[11]),
      .Clk(Clk)
  );
  register x12 (
      .Q  (Q[12]),
      .D  (PW),
      .LE (Dec_LE[12]),
      .Clk(Clk)
  );
  register x13 (
      .Q  (Q[13]),
      .D  (PW),
      .LE (Dec_LE[13]),
      .Clk(Clk)
  );
  register x14 (
      .Q  (Q[14]),
      .D  (PW),
      .LE (Dec_LE[14]),
      .Clk(Clk)
  );
  register x15 (
      .Q  (Q[15]),
      .D  (PW),
      .LE (Dec_LE[15]),
      .Clk(Clk)
  );
  register x16 (
      .Q  (Q[16]),
      .D  (PW),
      .LE (Dec_LE[16]),
      .Clk(Clk)
  );
  register x17 (
      .Q  (Q[17]),
      .D  (PW),
      .LE (Dec_LE[17]),
      .Clk(Clk)
  );
  register x18 (
      .Q  (Q[18]),
      .D  (PW),
      .LE (Dec_LE[18]),
      .Clk(Clk)
  );
  register x19 (
      .Q  (Q[19]),
      .D  (PW),
      .LE (Dec_LE[19]),
      .Clk(Clk)
  );
  register x20 (
      .Q  (Q[20]),
      .D  (PW),
      .LE (Dec_LE[20]),
      .Clk(Clk)
  );
  register x21 (
      .Q  (Q[21]),
      .D  (PW),
      .LE (Dec_LE[21]),
      .Clk(Clk)
  );
  register x22 (
      .Q  (Q[22]),
      .D  (PW),
      .LE (Dec_LE[22]),
      .Clk(Clk)
  );
  register x23 (
      .Q  (Q[23]),
      .D  (PW),
      .LE (Dec_LE[23]),
      .Clk(Clk)
  );
  register x24 (
      .Q  (Q[24]),
      .D  (PW),
      .LE (Dec_LE[24]),
      .Clk(Clk)
  );
  register x25 (
      .Q  (Q[25]),
      .D  (PW),
      .LE (Dec_LE[25]),
      .Clk(Clk)
  );
  register x26 (
      .Q  (Q[26]),
      .D  (PW),
      .LE (Dec_LE[26]),
      .Clk(Clk)
  );
  register x27 (
      .Q  (Q[27]),
      .D  (PW),
      .LE (Dec_LE[27]),
      .Clk(Clk)
  );
  register x28 (
      .Q  (Q[28]),
      .D  (PW),
      .LE (Dec_LE[28]),
      .Clk(Clk)
  );
  register x29 (
      .Q  (Q[29]),
      .D  (PW),
      .LE (Dec_LE[29]),
      .Clk(Clk)
  );
  register x30 (
      .Q  (Q[30]),
      .D  (PW),
      .LE (Dec_LE[30]),
      .Clk(Clk)
  );
  register x31 (
      .Q  (Q[31]),
      .D  (PW),
      .LE (Dec_LE[31]),
      .Clk(Clk)
  );
  Mux32to1 mux_a (
      .P  (PA),
      .R  (RA),
      .Q0 (32'b0),
      .Q1 (Q[1]),
      .Q2 (Q[2]),
      .Q3 (Q[3]),
      .Q4 (Q[4]),
      .Q5 (Q[5]),
      .Q6 (Q[6]),
      .Q7 (Q[7]),
      .Q8 (Q[8]),
      .Q9 (Q[9]),
      .Q10(Q[10]),
      .Q11(Q[11]),
      .Q12(Q[12]),
      .Q13(Q[13]),
      .Q14(Q[14]),
      .Q15(Q[15]),
      .Q16(Q[16]),
      .Q17(Q[17]),
      .Q18(Q[18]),
      .Q19(Q[19]),
      .Q20(Q[20]),
      .Q21(Q[21]),
      .Q22(Q[22]),
      .Q23(Q[23]),
      .Q24(Q[24]),
      .Q25(Q[25]),
      .Q26(Q[26]),
      .Q27(Q[27]),
      .Q28(Q[28]),
      .Q29(Q[29]),
      .Q30(Q[30]),
      .Q31(Q[31])
  );

  Mux32to1 mux_b (
      .P  (PB),
      .R  (RB),
      .Q0 (32'b0),
      .Q1 (Q[1]),
      .Q2 (Q[2]),
      .Q3 (Q[3]),
      .Q4 (Q[4]),
      .Q5 (Q[5]),
      .Q6 (Q[6]),
      .Q7 (Q[7]),
      .Q8 (Q[8]),
      .Q9 (Q[9]),
      .Q10(Q[10]),
      .Q11(Q[11]),
      .Q12(Q[12]),
      .Q13(Q[13]),
      .Q14(Q[14]),
      .Q15(Q[15]),
      .Q16(Q[16]),
      .Q17(Q[17]),
      .Q18(Q[18]),
      .Q19(Q[19]),
      .Q20(Q[20]),
      .Q21(Q[21]),
      .Q22(Q[22]),
      .Q23(Q[23]),
      .Q24(Q[24]),
      .Q25(Q[25]),
      .Q26(Q[26]),
      .Q27(Q[27]),
      .Q28(Q[28]),
      .Q29(Q[29]),
      .Q30(Q[30]),
      .Q31(Q[31])
  );

endmodule
