// Ensuring databus is glitch free - If any bit toggles, the assertion fails.

property glitchfree_databus;
    @(posedge clk) disable iff(!resetn) 
    $stable(data_bus);
endproperty

ASSERT_GLITCHFREE_DATABUS : assert property(glitchfree_databus) else
                                        $error("Glitch detected: Bus toggled within a single cycle");
