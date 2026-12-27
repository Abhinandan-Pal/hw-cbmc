module main(input [31:0] x);

  // Each iteration uses a and b twice. As a tree, the value of a after N
  // iterations has a number of nodes that grows as the Fibonacci numbers.
  function automatic logic [31:0] f(input logic [31:0] h);
    logic [31:0] a, b;
    a = h;
    b = ~h;
    for(int t = 0; t < 64; t++) begin
      logic [31:0] t1;
      t1 = a + b;
      b = a;
      a = t1;
    end
    return a;
  endfunction

  wire [31:0] y = f(x);

  // a = F(65) * h + F(64) * ~h, with the Fibonacci numbers modulo 2^32
  p0: assert property (x == 0 -> y == 32'd2654330693);
  p1: assert property (x == 1 -> y == 32'd1709589543);
  p2: assert property (x == 32'hdeadbeef -> y == 32'd528337475);
  // fails
  p3: assert property (x == 1 -> y == 32'd1709589542);

endmodule
