// One-hot encoding check - Checks if signal is one-hot encoded (only one bit is 1)


property encoding_check;
    $onehot(signal);
endproperty

ASSERT_ONEHOT_ENCODING_CHECK : assert property(encoding_check) else
                                            $error("One hot encoding violated");