module main(input clk, input [1:0] sel, input d);
  reg v[4];  // an array of Booleans, written with a variable index
  always_ff @(posedge clk) v[sel] <= d;
  p0: assert property (@(posedge clk) ##1 v[$past(sel)] == $past(d));
endmodule
