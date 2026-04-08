// Detecting multiple toggles in a short window - If signal rises twice within 1 to 3 cycles, it's considered a glitch. 
property multiple_toggles;
    @(posedge clk) 
    $rose(signal) |-> ##[1:3] $rose(signal);
endproperty

ASSERT_MULTIPLE_TOGGLES : assert property (multiple_toggles) else
                                    $error ("Glitch detected: Signal toggled multiple times within 3 cycles");