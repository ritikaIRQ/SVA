// Handshake Protocol - If "req" is asserted, then "ack" must be asserted 1 or 2 cycles later.

property handshake;
    @(posedge clk) 
    req |-> ## [1:2] ack ;
endproperty

HANDSHAKE : assert property(handshake);

