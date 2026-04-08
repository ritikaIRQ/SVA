// Using $past() for more robust glitch detection - Checks if the signal is different from its previous and two-cycle-old states. 
// If signal flips twice within two cycles, a glitch is detected.

property glitch_detection;
    @(posedge clk) 
    (signal !== $past(signal))&&(signal !== $past(signal,2));
endproperty

ASSERT_ROBUST_GLITCH_DETECTION : assert property(glitch_detection) else
                                            $error("Glitch detected: Signal toggled too quickly");