module main(input [7:0] req);
  logic [15:0] v;
  logic [3:0] w, idx;

  always_comb begin
    v = 16'h0000;
    w = 0;
    idx = 8;
    for (int i = 0; i < 8; i++) begin
      w = w + 1;              // assigned on every path
      if (req[i]) begin
        v[2*i +: 2] = 2'b11;  // a slice of v
        idx = i;
        break;
      end
    end
  end

  p0: assert final (req == 0 -> v == 0 && w == 8 && idx == 8);
  p1: assert final (req != 0 -> req[idx] && (req & ((8'd1 << idx) - 8'd1)) == 0);
  p2: assert final (req != 0 -> v == (16'b11 << (2 * idx)) && w == idx + 1);
  // shows that the break is not ignored
  p3: assert final (w == 8);
endmodule
