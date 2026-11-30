module control_unit (
  input wire clk,
  input wire rst, // Reset activo en bajo
  input wire [6:0] opcode,
  output wire reg_write,
  output wire mem_read,
  output wire mem_write
);
  // Estados de la unidad de control
  localparam [2:0] FETCH = 3'd0, DECODE = 3'd1, EXEC_R = 3'd2,
                   MEM_ADDR = 3'd4, MEM_Write = 3'd5, WRITEBACK = 3'd6;
  // Opcodes RV32I
  localparam [6:0] OP_R = 7'h33, OP_LOAD = 7'h03, OP_STORE = 7'h23, OP_BRANCH = 7'h63;
  reg [2:0] current_state, next_state;
  // 1. Registro de estado
  always @(posedge clk or negedge rst) begin
    if (!rst) current_state <= FETCH;
    else current_state <= next_state;
  end
  // 2. Logica de transiciones
  always @(*) begin
    next_state = FETCH;
    case (current_state)
      FETCH: next_state = DECODE;
      DECODE: begin
        case (opcode)
          OP_R, OP_BRANCH: next_state = EXEC_R;
          OP_LOAD, OP_STORE: next_state = MEM_ADDR;
          default: next_state = FETCH; // Opcode no valido
        endcase
      end
      EXEC_R: next_state = WRITEBACK;
      MEM_ADDR: next_state = (opcode == OP_LOAD) ? WRITEBACK : MEM_Write;
      MEM_Write: next_state = FETCH;
      WRITEBACK: next_state = FETCH;
      default: next_state = FETCH;
    endcase
  end
  // 3. Senales de control
  assign reg_write = (current_state == WRITEBACK);
  assign mem_read = (current_state == MEM_ADDR) && (opcode == OP_LOAD);
  assign mem_write = (current_state == MEM_Write);
endmodule
