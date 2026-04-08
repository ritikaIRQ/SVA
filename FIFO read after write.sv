// FIFO Write-Read Constraint : After a write, a read must occur between 2 to 4 cycles

property fifo_read_after_write;
    @(posedge clk)
    wr |-> ##[2:4] rd;
endproperty

FIFO_READ_AFTER_WRITE : assert property (fifo_read_after_write);

