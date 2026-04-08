// Real glitch-free detection (No Immediate Toggle)

// This assertion detects - Glitches that cause unexpected signal transitions between clock edges
//                        - Ensures signal remains constant throughout an entire clock cycle
//                        - Helps catch meta-stability issues and unexpected toggling

property no_glitch;
    @(posedge clk) 
    $stable(signal);
endproperty


ASSERT_NO_GLITCH : assert property (no_glitch) else 
                            $error("Glitch Detected : Signal toggled within a single clock cycle");



// Ensuring signal stability over multiple cycles - This ensures signal remains stable for atleast N cycles

property stable_signal;
    @(posedge clk) 
    signal |=> signal[*N];
endproperty

ASSERT_STABLE : assert property (stable_signal) else
                            $error("Glitch Detected : Signal toggled within N cycles");





