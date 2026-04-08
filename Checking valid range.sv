// Immediate Assertion - Checking valid range : Ensures that the "addr" signal never exceeds the limit of 1023 at any positive clock edge

always@(posedge clk) begin 
    assert(addr < 1024)
        else
            $fatal("Address out of range at time %0t", $time);
    end
