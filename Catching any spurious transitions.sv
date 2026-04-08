// Catching any spurious transitions - Ensures that signal remains unchanged for at least 5 cycles. 

property no_spurious_toggle;
    @(posedge clk) 
    signal |=> signal throughout[*5];
endproperty

ASSERT_NO_SPURIOUS_TOGGLE : assert property (no_spurious_toggle) else
                            $error("Glitch detected: Unwanted toggle detected within 5 clock cycles");
