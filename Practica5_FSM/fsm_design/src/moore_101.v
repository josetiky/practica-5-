module moore_101 (
  input wire clk,
  input wire rst, // Reset activo en bajo
  input wire input_bit,
  output reg output_bit
);
  localparam [1:0] s0 = 2'd0, s1 = 2'd1, s2 = 2'd2, s3 = 2'd3;
  reg [1:0] current_state, next_state;
  // 1. Registro de estado
  always @(posedge clk or negedge rst) begin
    if (!rst) current_state <= s0;
    else current_state <= next_state;
  end
  // 2. Siguiente estado y salida (Moore: depende solo del estado)
  always @(*) begin
    next_state = s0;
    output_bit = 1'b0;
    case (current_state)
      s0: begin output_bit = 1'b0; if (input_bit == 1'b0) next_state = s0; else next_state = s1; end
      s1: begin output_bit = 1'b0; if (input_bit == 1'b0) next_state = s2; else next_state = s1; end
      s2: begin output_bit = 1'b0; if (input_bit == 1'b0) next_state = s0; else next_state = s3; end
      s3: begin output_bit = 1'b1; // Se detecto 101
          if (input_bit == 1'b0) next_state = s2; else next_state = s1; end
      default: begin output_bit = 1'b0; next_state = s0; end
    endcase
  end
endmodule
