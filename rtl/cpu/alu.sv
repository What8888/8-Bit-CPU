typedef enum logic [2:0] {
  ALU_ADD   = 3'b000,
  ALU_SUB   = 3'b001,
  ALU_OR    = 3'b010,
  ALU_XOR   = 3'b011,
  ALU_LSHFT = 3'b100,
  ALU_RSHFT = 3'b101
} alu_op_t;

module alu (
    input alu_op_t op,
    input logic [7:0] src_1,
    input logic [7:0] src_2,

    output logic [7:0] dst_val
);

    // add / subtract unit
    logic is_subtraction;
    logic [7:0] sum, operand2;

    assign is_subtraction = op[0];
    assign operand2 = is_subtraction ? (~src_2 + 1) : src_2;
    assign sum = src_1 + operand2;


    // shifter
    logic is_rshift;
    logic [7:0] shift_result;
    logic [2:0] shift_amt;

    assign is_rshift = op[0];
    assign shift_amt = src_2[2:0];

    always_comb begin
      case (is_rshift)
        1'b0:     shift_result = src_1 << shift_amt;
        1'b1:     shift_result = src_1 >> shift_amt;
        default:  shift_result = src_1;
      endcase
    end

    // XOR
    logic [7:0] xor_result;
    assign xor_result = src_1 ^ src_2;

    // OR
    logic [7:0] or_result;
    assign or_result = src_1 | src_2;

    // result selection
    always_comb begin
      case (op)
        ALU_ADD, ALU_SUB:     dst_val = sum;
        ALU_LSHFT, ALU_RSHFT: dst_val = shift_result;
        ALU_OR:               dst_val = or_result;
        ALU_XOR:              dst_val = xor_result;
        default:              dst_val = 7'b0;
      endcase
    end
endmodule
