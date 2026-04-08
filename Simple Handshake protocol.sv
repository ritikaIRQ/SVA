// Simple Handshake Protocol : This assertion checks that if "req" goes high, then "ack" must follow in the next clock cycle

property handshake;
    @(posedge clk) disable iff(!reset)
    req |=> ack;
endproperty

SIMPLE_HANDSHAKE : assert property(handhsake)
                    else
                        $fatal("ACK not asserted after REQ");





