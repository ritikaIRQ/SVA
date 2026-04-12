// constraint to read after write, Padder must be the same value for 3 cycles after write is true.
property read_after_writes;
  @(posedge HCLK) disable iff(!HRESETn)
    write ##1 read |-> ##1 $past(Paddr,2) == $past(Paddr);
endproperty

//checks if all items are at zero after reset
property reset_check_Penable;
  @(posedge HCLK) 
    $rose(HRESETn) |-> Penable == 0;
endproperty
