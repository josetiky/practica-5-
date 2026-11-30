module mealy_101 (
  input wire clk,
  input wire rst, // Reset activo en bajo
  input wire input_bit,
  output reg output_bit
);
  localparam [1:0] s0 = 2'd0, s1 = 2'd1, s2 = 2'd2;
  reg [1:0] current_state, next_state;
  // 1. Registro de estado
  always @(posedge clk or negedge rst) begin
    if (!rst) current_state <= s0;
    else current_state <= next_state;
  end
  // 2. Siguiente estado y salida (Mealy: depende de estado y entrada)
  always @(*) begin
    next_state = s0;
    output_bit = 1'b0;
    case (current_state)
      s0: if (input_bit == 1'b0) begin next_state = s0; output_bit = 1'b0; end
          else begin next_state = s1; output_bit = 1'b0; end
      s1: if (input_bit == 1'b0) begin next_state = s2; output_bit = 1'b0; end
          else begin next_state = s1; output_bit = 1'b0; end
      s2: if (input_bit == 1'b0) begin next_state = s0; output_bit = 1'b0; end
          else begin next_state = s1; output_bit = 1'b1; end // 101
      default: begin next_state = s0; output_bit = 1'b0; end
    endcase
  end
endmodule
