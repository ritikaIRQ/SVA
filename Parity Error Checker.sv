// Parity Error Checker - Detects parity mismatches for an 8-bit data signal


property perror_checker;
    @(posedge clk) disable iff(!rstn)
    (parity == ^data);
endproperty



ASSERT_PERROR_CHECKER : assert property(perror_checker) else 
                                    $error("Parity Error Detected");
