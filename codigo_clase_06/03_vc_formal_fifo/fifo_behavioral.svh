`timescale 1ns/1ps

module fifo_behavioral (
    input  logic        clk,
    input  logic        rst_n,
    input  logic        wr_en,
    input  logic        rd_en,
    output logic        full,
    output logic        empty,
    input  logic [7:0]  data_in,
    output logic [7:0]  data_out
);

    assign full = predicted_full;
    assign empty = predicted_empty;
    
    logic [7:0] predicted_dout = '0;
    logic       predicted_full;
    logic       predicted_empty;
    logic [7:0] mem[$];

    logic       rst_n_s;
    logic       wr_en_s;
    logic       rd_en_s;
    logic [7:0] data_in_s;

    forever begin : self_checker
        // 1. Sample inputs on the exact posedge clk that the DUT samples them
        @(posedge clk);
        rst_n_s   = rst_n;
        wr_en_s   = wr_en;
        rd_en_s   = rd_en;
        data_in_s = data_in;

        // 2. Compute expected state for this clock edge
        if (!rst_n_s) begin
            mem.delete();
            predicted_dout = '0;
        end else begin
            case ({wr_en_s, rd_en_s})
                2'b00: ;
                2'b01: begin
                    if (mem.size() > 0)
                        predicted_dout = mem.pop_front();
                end
                2'b10: begin
                    if (mem.size() < 8)
                        mem.push_back(data_in_s);
                end
                2'b11: begin
                    if (mem.size() == 0) begin
                        mem.push_back(data_in_s);
                    end else if (mem.size() == 8) begin
                        predicted_dout = mem.pop_front();
                    end else begin
                        mem.push_back(data_in_s);
                        predicted_dout = mem.pop_front();
                    end
                end
            endcase
        end

        predicted_full  = (mem.size() == 8) ? 1'b1 : 1'b0;
        predicted_empty = (mem.size() == 0) ? 1'b1 : 1'b0;


endmodule
