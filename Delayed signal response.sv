// Delayed signal response : Ensures "data_valid" is high exactly one cycle after wr_en

property delayed_signal;
@(posedge clk)  disable iff(!reset)
wr_en ##1 data_valid;
endproperty

DELAYED_SIGNAL_RESPONSE : assert property (delayed_signal)
                            else
                                $fatal("Datavalid not asserted one cycle after write enable");

                                