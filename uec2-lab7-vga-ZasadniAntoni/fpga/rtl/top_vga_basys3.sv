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
        input  wire btnL,
        input  wire btnR,
        input  wire btnU,
        input  wire [5:0] sw,
        input  wire RsRx,
        output wire RsTx,
        output wire [3:0] an,
        output wire [6:0] seg,
        output wire [0:0] led
    );

    timeunit 1ns;
    timeprecision 1ps;

    /**
     * Local variables and signals
     */

    wire b_clk;


    BUFG clk_bufg (
        .I(clk),
        .O(b_clk)
    );

    /**
     *  Project functional top module
     */

    top_microprocessor u_top_microprocessor (
        .clk(b_clk),
        .rst(btnC),
        .btnL(btnL),
        .btnR(btnR),
        .btnU(btnU),
        .sw(sw),
        .rx(RsRx),
        .tx(RsTx),
        .an(an),
        .sseg(seg),
        .led(led[0])
    );

endmodule
