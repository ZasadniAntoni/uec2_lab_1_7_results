/**
 * Copyright (C) 2025  AGH University of Science and Technology
 * MTM UEC2
 * Author: Antoni Zasadni
 *
 * Description:
 * Draw RECTANGE.
 */

 module draw_rect (
    input  logic clk,
    input  logic rst,

    input   logic   [11:0] xpos,
    input   logic   [11:0] ypos,

    vga_if.in_m     rect_in,

    vga_if.out_m    rect_out
);

timeunit 1ns;
timeprecision 1ps;

import vga_pkg::*;


/**
 * Local variables and signals
 */

logic [11:0] rgb_nxt;

// HOR_X and VER_Y changed for external xpos and ypos
//localparam POSITION_HOR_X = 300;
localparam WIDTH_HOR_X = 120;
//localparam POSITION_VER_Y = 50;
localparam HEIGHT_VER_Y = 500;
localparam RECT_COLOR = 12'hF_0_0;


/**
 * Internal logic
 */

always_ff @(posedge clk) begin : rect_ff_blk
    if (rst) begin
        rect_out.vcount <= '0;
        rect_out.vsync  <= '0;
        rect_out.vblnk  <= '0;
        rect_out.hcount <= '0;
        rect_out.hsync  <= '0;
        rect_out.hblnk  <= '0;
        rect_out.rgb    <= '0;
    end else begin
        rect_out.vcount <= rect_in.vcount;
        rect_out.vsync  <= rect_in.vsync;
        rect_out.vblnk  <= rect_in.vblnk;
        rect_out.hcount <= rect_in.hcount;
        rect_out.hsync  <= rect_in.hsync;
        rect_out.hblnk  <= rect_in.hblnk;
        rect_out.rgb    <= rgb_nxt;
    end
end

always_comb begin : rect_comb_blk
    if (rect_in.vblnk || rect_in.hblnk) begin             // Blanking region:
        rgb_nxt = rect_in.rgb;                    // - make it BACKGROUND.
    end else begin                              // Active region:
        // draw rectangle
        if (rect_in.hcount >= xpos && rect_in.hcount <= (xpos + WIDTH_HOR_X)      // horizontal limits
        && rect_in.vcount >= ypos && rect_in.vcount <= (ypos + HEIGHT_VER_Y))     // vertical limits
            rgb_nxt = RECT_COLOR; // RECTANGLE COLOR
        else                                    // The rest of active display pixels:
            rgb_nxt = rect_in.rgb;                   // - fill with BACKGROUND.
    end
end

endmodule
