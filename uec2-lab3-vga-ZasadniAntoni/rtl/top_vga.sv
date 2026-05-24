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
        input  logic clk100MHz,
        inout  logic ps2_clk,
        inout  logic ps2_data,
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

    // VGA signals from mouse
    vga_if vga_mouse();

    // xpos, ypos signals
    logic [11:0] xpos, ypos;
    /**
     * Signals assignments
     */
    assign vs = vga_mouse.vsync;
    assign hs = vga_mouse.hsync;
    assign {r,g,b} = vga_mouse.rgb;

    //assign xpos = 12'b0;
    //assign ypos = 12'b0;
    /**
     * Submodules instances
     */

    vga_timing u_vga_timing (
        .clk(clk),
        .rst(rst),
        .vcount (vga_timing.vcount),
        .vsync  (vga_timing.vsync),
        .vblnk  (vga_timing.vblnk),
        .hcount (vga_timing.hcount),
        .hsync  (vga_timing.hsync),
        .hblnk  (vga_timing.hblnk)
    );

    draw_bg u_draw_bg (
        .clk(clk),
        .rst(rst),

        .bg_in  (vga_timing),

        .bg_out (vga_bg)
    );

    MouseCtl u_MouseCtl(
        .clk(clk100MHz),
        .rst(rst),
        .value(12'b0),
        .setx(1'b0),
        .sety(1'b0),
        .setmax_x(1'b0),
        .setmax_y(1'b0),
        .ps2_clk(ps2_clk),
        .ps2_data(ps2_data),
        .xpos(xpos),
        .ypos(ypos)
    );

    draw_rect u_draw_rect (
        .clk(clk),
        .rst(rst),

        .xpos(xpos),
        .ypos(ypos),

        .rect_in    (vga_bg),
        
        .rect_out   (vga_rect)
    );

    draw_mouse u_draw_mouse (
        .clk(clk),
        .rst(rst),

        .xpos(xpos),
        .ypos(ypos),

        .mouse_in    (vga_rect),
        
        .mouse_out   (vga_mouse)
    );

endmodule
