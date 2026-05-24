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
 * The project top module.
 */

module top_vga (
        input  logic clk,
        input  logic rst,
        output logic vs,
        output logic hs,
        output logic [3:0] r,
        output logic [3:0] g,
        output logic [3:0] b
    );

    timeunit 1ns;
    timeprecision 1ps;

    /**
     * Local variables and signals
     */

    // VGA signals from timing
    vga_if vga_timing();

    // VGA signals from background
    vga_if vga_bg();

    // VGA signals from rectangle
    vga_if vga_rect();

    /**
     * Signals assignments
     */

    assign vs = vga_rect.vsync;
    assign hs = vga_rect.hsync;
    assign {r,g,b} = vga_rect.rgb;


    /**
     * Submodules instances
     */

    vga_timing u_vga_timing (
        .clk,
        .rst,
        .vcount (vga_timing.vcount),
        .vsync  (vga_timing.vsync),
        .vblnk  (vga_timing.vblnk),
        .hcount (vga_timing.hcount),
        .hsync  (vga_timing.hsync),
        .hblnk  (vga_timing.hblnk)
    );

    draw_bg u_draw_bg (
        .clk,
        .rst,

        .bg_in  (vga_timing),

        .bg_out (vga_bg)
    );

    draw_rect u_draw_rect (
        .clk,
        .rst,

        .rect_in    (vga_bg),
        
        .rect_out   (vga_rect)
    );

endmodule
