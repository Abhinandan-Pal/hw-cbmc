module main(input clk);

  typedef struct packed {
    logic [2:0] a;
    logic b;
  } s_t;

  s_t mem[8];
  logic [7:0] bytes[4];

  initial begin
    for(integer i = 0; i < 8; i++) mem[i] = 0;
    for(integer i = 0; i < 4; i++) bytes[i] = 8'h55;
  end

  // Every element of mem is assigned, each as one slice. Element 1 of
  // bytes is assigned in part, so its value is made of two slices.
  always_ff @(posedge clk) begin
    for(integer i = 0; i < 8; i++) mem[i] <= '{a: 7 - i, b: i[0]};
    bytes[1][3:0] <= 4'hA;
    bytes[2] <= 8'h3C;
  end

  p0: assert property (##1 mem[0].a == 7 && mem[0].b == 0);
  p1: assert property (##1 mem[5].a == 2 && mem[5].b == 1);
  p2: assert property (##1 mem[7] == 4'b0001);
  p3: assert property (##1 bytes[0] == 8'h55 && bytes[3] == 8'h55);
  p4: assert property (##1 bytes[1] == 8'h5A);
  p5: assert property (##1 bytes[2] == 8'h3C);
  // fails
  p6: assert property (##1 bytes[1] == 8'h55);

endmodule
