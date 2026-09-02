`default_nettype none

// tt_um_rsa_simple — TinyTapeout top module
//
// Pinout:
// ui_in[7:0]  : message[7:0] (8-bit plaintext)
// uio_in[0]   : start (pulse high for 1 cycle to begin encryption)
// uio_out[1]  : done (pulses high for 1 cycle when ciphertext is valid)
//
// uo_out[7:0] : encrypted[7:0] (ciphertext, valid when done=1)

module tt_um_rsa_simple (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
        input  wire       ena,
        input  wire       clk,
        input  wire       rst_n
);

    wire rst = ~rst_n;

    wire       start   = uio_in[0];
    wire [7:0] message = ui_in;

    wire [7:0] encrypted;
    wire       done;

    rsa_simple core (
        .clk      (clk),
        .rst      (rst),
        .start    (start),
        .message  (message),
        .encrypted(encrypted),
        .done     (done)
    );

    assign uo_out  = encrypted;
    assign uio_out = {6'b0, done, 1'b0};
    assign uio_oe  = 8'b0000_0010;

    wire _unused = &{ena, uio_in[7:1], 1'b0};

endmodule

`default_nettype wire
