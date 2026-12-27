module main(input clk, input [1:0] d, input [1:0] sel);
  reg [1:0] mem[4];
  reg grant[3];

  always_ff @(posedge clk) begin
    mem[0] <= d;  // the other elements hold their value
    mem[2] <= mem[3];
    grant[0] <= 0;
    grant[1] <= 0;
    grant[2] <= 0;
    if(sel < 3) grant[sel] <= 1;
  end

  p0: assert property (@(posedge clk) ##1 mem[0] == $past(d));
  p1: assert property (@(posedge clk) ##1 mem[1] == $past(mem[1]));
  p2: assert property (@(posedge clk) ##1 mem[2] == $past(mem[3]));
  p3: assert property (@(posedge clk) ##1 grant[1] == ($past(sel) == 1));
  p4: assert property (@(posedge clk) ##1 mem[1] == 0);
endmodule
