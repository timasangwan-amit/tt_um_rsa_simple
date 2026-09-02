// rsa_simple.v — RSA encrypt wrapper (textbook RSA, not for real security use)
// Hardcoded public key: e=5, n=221 (=13*17)

`default_nettype none

module rsa_simple (
        input  wire         clk,
        input  wire         rst,
        input  wire         start,
    input  wire [7:0]   message,
    output wire [7:0]   encrypted,
        output wire         done
);

    parameter [7:0] e = 8'd5;
    parameter [7:0] n = 8'd221;

    modexp enc (
        .clk      (clk),
        .rst      (rst),
        .start    (start),
        .base     (message),
        .exponent (e),
        .modulus  (n),
        .result   (encrypted),
        .done     (done)
    );

endmodule

`default_nettype wire
