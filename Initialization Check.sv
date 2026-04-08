// Immediate assertion - Initialization Check : Checks that the reset is active at simulation start

initial begin
    assert(reset == 1'b1)
        else
            $fatal("Reset not asserted at time zero");
        end