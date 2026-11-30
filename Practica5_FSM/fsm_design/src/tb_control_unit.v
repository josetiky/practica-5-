`timescale 1ns/1ps
module tb_control_unit;
  reg clk;
  reg rst;
  reg [6:0] opcode;
  wire reg_write;
  wire mem_read;
  wire mem_write;
  control_unit dut (.clk(clk), .rst(rst), .opcode(opcode),
    .reg_write(reg_write), .mem_read(mem_read), .mem_write(mem_write));
  // Reloj de 20 ns
  initial clk = 0;
  always #10 clk = ~clk;
  initial begin
    rst = 1; opcode = 7'h00;
    #20; rst = 0; // Reset
    #20; rst = 1;
    #40;
    opcode = 7'h33; #80; // Tipo R (0 -> 1 -> 2 -> 6)
    opcode = 7'h03; #80; // LOAD (0 -> 1 -> 4 -> 6)
    opcode = 7'h23; #80; // STORE (0 -> 1 -> 4 -> 5)
    opcode = 7'h63; #80; // BRANCH (0 -> 1 -> 2 -> 6)
    opcode = 7'h7F; #60; // Invalido (0 -> 1 -> 0)
    $stop;
  end
endmodule
