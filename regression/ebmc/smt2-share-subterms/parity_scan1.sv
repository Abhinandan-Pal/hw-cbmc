module main(input clk, input fill);

  reg valid[16];

  initial for(integer k = 0; k < 16; k++) valid[k] = 0;

  // whether an entry with an even index is invalid: the terms
  // !valid[k] && !k[0] differ only in the constant k
  logic even_work;
  always_comb begin
    even_work = 0;
    for(integer k = 0; k < 16; k++)
      if(!valid[k] && !k[0]) even_work = 1;
  end

  // the lowest even entry that is invalid becomes valid
  always_ff @(posedge clk)
    if(fill)
      for(integer k = 0; k < 16; k++)
        if(!valid[k] && !k[0]) begin
          valid[k] <= 1;
          break;
        end

  p0: assert property (valid[1] == 0);
  // fails after two fills
  p1: assert property (valid[2] == 0);
  p2: assert property (even_work);

endmodule
