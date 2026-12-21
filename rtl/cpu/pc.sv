// increment pc every clock cycle, changing which instruction is executed; if you support branch, take that pc instead on branch_taken
module pc #(
    parameter IMEM_SIZE = 4
)(
    input logic clk,
    input logic rst_n,

    input logic jump_en,
    input logic jump, //rd_data1[0]
    input logic [2:0] jump_amt,
    input logic cpu_run, // data is not being loaded by spi

    output logic [$clog2(IMEM_SIZE)-1:0] pc_out
);
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pc_out <= 0;
        end else if (!cpu_run) begin //separate it from the above case so if there is a glitch, it wont reset
            pc_out <= 0;
        end else if (jump_en && jump) begin
            pc_out <= pc_out + jump_amt;
        end else begin
            pc_out <= pc_out + 1;
        end
    end

endmodule