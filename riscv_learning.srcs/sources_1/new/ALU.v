`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/24/2026 06:09:08 PM
// Design Name: 
// Module Name: ALU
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

module ImmGen (
    output [31:0] Out,
    input  [15:0] In
);

  assign Out = {{16{In[15]}}, In};
endmodule

module ALU (
    output reg [31:0] ALUOut,
    output Zero,
    input [31:0] A,
    input [31:0] B,
    input [3:0] ALUOp
);

  assign Zero = ALUOut == 0;
  always @(*) begin
    case (ALUOp)
      4'b0000:  // AND
      ALUOut = A & B;
      4'b0001:  // OR
      ALUOut = A | B;
      4'b0010:  // ADD
      ALUOut = A + B;
      4'b0110:  // SUB
      ALUOut = A - B;
      4'b0111:  // SLT
      ALUOut = A < B ? 1 : 0;
      4'b1100:  // NOR
      ALUOut = ~(A | B);
      default: begin
        $error("ALU: Unknown operation");
        ALUOut = 0;
      end
    endcase
  end

endmodule
