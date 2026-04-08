// Read followed by acknowledge within 3 cycles

property following;
@(posedge clk) disable iff(!reset)
read |=> ##[1:3] ack;
endproperty

READ_FOLLOWED_BY_ACK : assert property(following)
                        else
                            $fatal("Acknowledge not received withing 3 cycles of read request");

                            