/**
 * San Jose State University
 * EE178 Lab #4
 * Author: prof. Eric Crabilla
 *
 * Modified by:
 * 2025  AGH University of Science and Technology
 * MTM UEC2
 * Piotr Kaczmarczyk
 *
 * Description:
 * Top level synthesizable module including the project top and all the FPGA-referred modules.
 */

module top_vga_basys3 (
    input  wire clk,
    input  wire btnC,
    input  wire btnU,
    input  wire RsRx,
    input  wire [0:0] sw,
    output wire [3:0] an,
    output wire [7:0] seg,
    output wire RsTx,
    output wire [1:0] JA
);
    timeunit 1ns;
    timeprecision 1ps;

    /**
     * Local variables and signals
     */

    wire b_clk;

    /**
     * Signals assignments
     */

    assign JA[0] = rx_monitor;
    assign JA[1] = tx_monitor;


    /**
     * FPGA submodules placement
     */

    BUFG clk_bufg
    (
        .I(clk),
        .O(b_clk)
    );

    /**
     *  Project functional top module
     */

    top_uart u_top_uart (
        .clk(b_clk),
        .rst(btnC),
        .uart_rx(RsRx),
        .uart_tx(RsTx),
        .loopback_enable(sw[0]),
        .increase_enable(btnU),
        .an(an),
        .sseg(seg),
        .rx_monitor(rx_monitor),
        .tx_monitor(tx_monitor)
    );

endmodule
