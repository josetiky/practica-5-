`timescale 1ns/1ps
module tb_detectores;
  reg clk;
  reg rst;
  reg input_bit;
  wire out_mealy;
  wire out_moore;
  // Secuencia de 15 bits: 010110101001011
  reg [0:14] seq = 15'b010110101001011;
  integer i;
  mealy_101 u_mealy (.clk(clk), .rst(rst), .input_bit(input_bit), .output_bit(out_mealy));
  moore_101 u_moore (.clk(clk), .rst(rst), .input_bit(input_bit), .output_bit(out_moore));
  // Reloj de 20 ns
  initial clk = 0;
  always #10 clk = ~clk;
  initial begin
    rst = 1; input_bit = 0;
    #20; rst = 0; // Reset activo en bajo (20 a 40 ns)
    #20; rst = 1;
    #20;
    for (i = 0; i < 15; i = i + 1) begin
      input_bit = seq[i];
      #20;
    end
    #80;
    $stop;
  end
endmodule
