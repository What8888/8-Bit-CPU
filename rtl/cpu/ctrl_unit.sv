module ctrl_unit (
    input  logic [7:0] insn,
    output logic wr_en, // write the reg file (all except jif)
    output logic [2:0] alu_op,
    output logic jump_en, // jif
    output logic wr_data_c, // 0 = rd_data1 (mov), 1 = ALU result
    output logic [1:0] wr_addr_c, // 0 = r1, 1 = insn[1:0] (mov), 2 = insn[4:3](shift)
    output logic [1:0] alu_op2 // 0 = rd_data2, 1 = insn[1:0], 2 = insn[2:0]

    // output logic reg_write,         // write back to rf (0 for branch, store, etc.)
    // // output logic mem_write,         // write to mem (can remove if you don't have ld/st support)
    // output logic mem_to_reg,        // perform load (write to rf from memory)
    // output logic branch,            // perform branch (can remove if you don't have branch support)
    // output logic [2:0] alu_op,      // ALU operation (e.g. 000 -> add, 001 -> sub, etc.)
    // output logic alu_src,            // immediate or second source register as ALU input
    // output logic jump_en, 

);

    logic m;

    logic [2:0] op;


    typedef enum logic [2:0] {
        ADD = 3'd0,
        SUB = 3'd1,
        XOR = 3'd2,
        OR  = 3'd3,
        MOV = 3'd4,
        SHL = 3'd5,
        SHR = 3'd6,
        JIF = 3'd7
    } opcode_t;

    opcode_t op;

    assign op = insn[7:5];
    assign m = insn[2];
    assign alu_op = insn[7:5];  // alu uses the opcode directly

    always_comb begin
        wr_en     = 1'b1;
        jump_en   = 1'b0;
        wr_data_c = 1'b1;
        wr_addr_c = 2'd0;
        alu_op2   = 2'd0;

        case (op)
            ADD, SUB, XOR, OR: begin
                if (m) alu_op2 = 2'd1;
            end

            MOV: begin
                wr_data_c = 1'b0;
                wr_addr_c = 2'd1;
            end
            SHL, SHR: begin
                wr_addr_c = 2'd2;
                alu_op2   = 2'd2;
            end
            JIF: begin
                wr_en   = 1'b0;
                jump_en = 1'b1;
            end

            default: wr_en = 1'b0;
        endcase
    end

endmodule