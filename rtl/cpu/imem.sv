// eventually, you'll need to append to this some way of writing instruction memory via spi slave; 
// for now, you can use initial begin to load instructions in at the start of execution.
module imem #(
    parameter IMEM_SIZE = 4
)(
    input logic clk,
    input logic wr_en, //used by spi
    input logic [$clog2(IMEM_SIZE)-1:0] wr_addr,
    input logic [7:0] wr_data,

    input logic [$clog2(IMEM_SIZE)-1:0] pc,
    output logic [7:0] instruction

);

    logic [7:0] imem_reg [0:IMEM_SIZE-1];

    //reads need to be combinational because the instruction memory needs to be read in the same clock cycle
    //and also the IM is small so the muxing logic is pretty small
    //and every index is valid, won't produce X
    assign instruction = imem_reg[pc];

    always_ff @(posedge clk) begin
        if (wr_en) begin
            imem_reg[wr_addr] <= wr_data;
        end
    end


endmodule