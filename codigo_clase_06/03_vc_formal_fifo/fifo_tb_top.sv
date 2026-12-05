module fifo_tb_top (
    input logic clk,
    input logic rst_n,
    input  logic wr_en,
    input  logic rd_en,
    input  logic [7:0]  data_in
);

    // Outputs from reference behavioral model
    logic        full_spec;
    logic        empty_spec;
    logic [7:0]  data_out_spec;
    
    // Outputs from implementation RTL
    logic        full_impl;
    logic        empty_impl;
    logic [7:0]  data_out_impl;

    // Instantiate Reference Model
    fifo_behavioral u_spec (
        .clk            (clk),
        .rst_n          (rst_n),
        .wr_en          (wr_en),
        .rd_en          (rd_en),
        .full           (full_spec),
        .empty          (empty_spec),
        .data_in        (data_in),
        .data_out       (data_out_spec)
    );                                                                       
                                                                             
    // Instantiate RTL Implementation
    fifo u_impl (
        .clk            (clk),
        .rst_n          (rst_n),
        .wr_en          (wr_en),
        .rd_en          (rd_en),
        .full           (full_impl),
        .empty          (empty_impl),
        .data_in        (data_in),
        .data_out       (data_out_impl)
    );

    // Formal Assertions: Check that outputs match identically
    always_ff @(posedge clk) begin
        if (rst_n) begin
            assert_data_out_match: assert (data_out_impl == data_out_spec)
                else $error("Mismatch: RTL out = %0h, Behavioral out = %0h", data_out_impl, data_out_spec);
                
            assert_full_match: assert (full_impl == full_spec)
                else $error("Mismatch: RTL full = %0b, Behavioral full = %0b", full_impl, full_spec);
            
            assert_empty_match: assert (empty_impl == empty_spec)
                else $error("Mismatch: RTL empty = %0b, Behavioral empty = %0b", empty_impl, empty_spec);
        end
    end

endmodule
