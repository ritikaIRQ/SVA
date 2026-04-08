// Reset Safe Access - This assertion is disabled during reset. When enable is asserted, ready must be asserted in the next cycle

property safe_access;
    @(posedge clk) disable iff(rst)
    en |-> ##1 ready;
endproperty 

RESET_SAFE_ACCESS : assert property(safe_access);
