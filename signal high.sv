// Ensure signal "data_valid" stays high for exactly 4 cycles after start is asserted

property high;
@(posedge clk) disable iff(!reset)
start |=> data_valid[*4];
endproperty

SIGNAL_HIGH : assert property(high);