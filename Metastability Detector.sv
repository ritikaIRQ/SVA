// Metastability Detector - Detects if a signal violates setup time and changes near clock edges

property detect_metastability;
    @(posedge clk) 
    signal |=> ##1 $past(signal) && $past($past(signal));
endproperty

ASSERT_DETECT_METASTABILITY : assert property (detect_metastability) else 
                                        $error ("GLITCH DETECTED : Signal changed unexpectedly");