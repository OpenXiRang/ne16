`timescale 1ns/1ps
module tb_smoke;
  reg clk = 1'b0;
  always #5 clk = ~clk;

  reg         rst_n = 1'b0;
  reg         test_mode_i = 1'b0;
  wire [17:0] evt_o;
  wire        busy_o;

  wire [8:0]   tcdm_req;
  reg  [8:0]   tcdm_gnt = 9'h1FF;
  wire [287:0] tcdm_add;
  wire [8:0]   tcdm_wen;
  wire [35:0]  tcdm_be;
  wire [287:0] tcdm_data;
  reg  [287:0] tcdm_r_data = 288'd0;
  reg  [8:0]   tcdm_r_valid = 9'd0;

  reg         periph_req = 1'b0;
  wire        periph_gnt;
  reg  [31:0] periph_add = 32'd0;
  reg         periph_wen = 1'b1; // PULP OBI/periph: 1=read, 0=write
  reg  [3:0]  periph_be  = 4'hF;
  reg  [31:0] periph_data = 32'd0;
  reg  [15:0] periph_id   = 16'd0;
  wire [31:0] periph_r_data;
  wire        periph_r_valid;
  wire [15:0] periph_r_id;

  ne16_top_wrap dut (
    .clk_i(clk),
    .rst_ni(rst_n),
    .test_mode_i(test_mode_i),
    .evt_o(evt_o),
    .busy_o(busy_o),
    .tcdm_req(tcdm_req),
    .tcdm_gnt(tcdm_gnt),
    .tcdm_add(tcdm_add),
    .tcdm_wen(tcdm_wen),
    .tcdm_be(tcdm_be),
    .tcdm_data(tcdm_data),
    .tcdm_r_data(tcdm_r_data),
    .tcdm_r_valid(tcdm_r_valid),
    .periph_req(periph_req),
    .periph_gnt(periph_gnt),
    .periph_add(periph_add),
    .periph_wen(periph_wen),
    .periph_be(periph_be),
    .periph_data(periph_data),
    .periph_id(periph_id),
    .periph_r_data(periph_r_data),
    .periph_r_valid(periph_r_valid),
    .periph_r_id(periph_r_id)
  );

  reg saw_gnt = 1'b0;
  reg saw_rvalid = 1'b0;
  reg [31:0] rdata_q = 32'd0;

  initial begin
    repeat (6) @(posedge clk);
    rst_n = 1'b1;
    repeat (4) @(posedge clk);
    if (busy_o !== 1'b0) $fatal(1, "FAIL: busy_o high after reset");

    // HWPE-ctrl read ACQUIRE register (offset 0x04)
    @(posedge clk);
    periph_req <= 1'b1;
    periph_wen <= 1'b1;
    periph_add <= 32'h0000_0004;
    periph_id  <= 16'h00A5;

    repeat (20) begin
      @(posedge clk);
      if (periph_req && periph_gnt) begin
        saw_gnt = 1'b1;
        periph_req <= 1'b0;
      end
      if (periph_r_valid) begin
        saw_rvalid = 1'b1;
        rdata_q = periph_r_data;
      end
    end

    if (!saw_gnt || !saw_rvalid)
      $fatal(1, "FAIL: periph handshake failed gnt=%0d rvalid=%0d", saw_gnt, saw_rvalid);
    if (busy_o !== 1'b0)
      $fatal(1, "FAIL: unexpected busy_o=%0d", busy_o);

    $display("NE16_SMOKE_PASS acq=0x%08x busy=%0d", rdata_q, busy_o);
    $finish;
  end
endmodule
