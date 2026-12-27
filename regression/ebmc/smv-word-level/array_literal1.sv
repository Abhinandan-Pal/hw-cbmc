module main(input clk, input [7:0] d);
  wire [7:0] w[0:3] = '{d, 8'd1, 8'd2, 8'd3};  // w is an array literal
  reg [7:0] r[0:3];
  always @(posedge clk) r <= w;
  p0: assert property (@(posedge clk) ##1 r[0] == $past(d));
  p1: assert property (@(posedge clk) ##1 r[3] == 3);
endmodule
