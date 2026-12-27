module main(input clk, input a, input b, output reg q);
  initial q = 0;
  always @(posedge clk) q <= a | b;
  a1: assume property (@(posedge clk) !a);
  a2: assume property (@(posedge clk) !b);
  // holds under a1 and a2
  p1: assert property (@(posedge clk) !q);
  // not covered under a1 and a2
  c1: cover property (@(posedge clk) q);
endmodule
