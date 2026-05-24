/**
 * Copyright (C) 2025  AGH University of Science and Technology
 * MTM UEC2
 * Author: Piotr Kaczmarczyk
 *
 * Description:
 * Draw background.
 */

module draw_bg (
        input  logic clk,
        input  logic rst,

        input  logic [10:0] vcount_in,
        input  logic        vsync_in,
        input  logic        vblnk_in,
        input  logic [10:0] hcount_in,
        input  logic        hsync_in,
        input  logic        hblnk_in,

        output logic [10:0] vcount_out,
        output logic        vsync_out,
        output logic        vblnk_out,
        output logic [10:0] hcount_out,
        output logic        hsync_out,
        output logic        hblnk_out,

        output logic [11:0] rgb_out
    );

    timeunit 1ns;
    timeprecision 1ps;

    import vga_pkg::*;


    /**
     * Local variables and signals
     */

    logic [11:0] rgb_nxt;


    /**
     * Internal logic
     */

    always_ff @(posedge clk) begin : bg_ff_blk
        if (rst) begin
            vcount_out <= '0;
            vsync_out  <= '0;
            vblnk_out  <= '0;
            hcount_out <= '0;
            hsync_out  <= '0;
            hblnk_out  <= '0;
            rgb_out    <= '0;
        end else begin
            vcount_out <= vcount_in;
            vsync_out  <= vsync_in;
            vblnk_out  <= vblnk_in;
            hcount_out <= hcount_in;
            hsync_out  <= hsync_in;
            hblnk_out  <= hblnk_in;
            rgb_out    <= rgb_nxt;
        end
    end

    always_comb begin : bg_comb_blk
        if (vblnk_in || hblnk_in) begin             // Blanking region:
            rgb_nxt = 12'h0_0_0;                    // - make it it black.
        end else begin                              // Active region:
            if (vcount_in == 0)                     // - top edge:
                rgb_nxt = 12'hf_f_0;                // - - make a yellow line.
            else if (vcount_in == VER_PIXELS - 1)   // - bottom edge:
                rgb_nxt = 12'hf_0_0;                // - - make a red line.
            else if (hcount_in == 0)                // - left edge:
                rgb_nxt = 12'h0_f_0;                // - - make a green line.
            else if (hcount_in == HOR_PIXELS - 1)   // - right edge:
                rgb_nxt = 12'h0_0_f;                // - - make a blue line.

            // Add your code here.
            else if ((hcount_in >= 235 && hcount_in <= 250 && vcount_in >= 200 && vcount_in <= 400) // horizontal_1
            || (hcount_in >= 235 && hcount_in <= 340 && vcount_in >= 200 && vcount_in <= 215)       // vertical_1
            || (hcount_in >= 340 && hcount_in <= 355 && vcount_in >= 200 && vcount_in <= 400)       // horizontal_2
            || (hcount_in >= 235 && hcount_in <= 340 && vcount_in >= 290 && vcount_in <= 305))      // vertical_2
                rgb_nxt = 12'hA_0_A;  // Letter A
            
            else if ((hcount_in >= 400 && hcount_in <= 520 && vcount_in >= 200 && vcount_in <= 215) // vertical_1
            || ( (vcount_in + 2*hcount_in >= 1185) && (vcount_in + 2*hcount_in <= 1255) 
            && vcount_in >= 215 && vcount_in <= 385)                                                // diagonal_1
            || (hcount_in >= 400 && hcount_in <= 520 && vcount_in >= 385 && vcount_in <= 400))      // vertical_2
                rgb_nxt = 12'hA_0_A;  // Letter Z

            else if ((hcount_in - 580)*(hcount_in - 580) + (vcount_in - 395)*(vcount_in - 395) <= 12*12)
                    rgb_nxt = 12'h0_0_0;  // Dot
                    
            else if ((hcount_in - 380)*(hcount_in - 380) + (vcount_in - 250)*(vcount_in - 250) <= 120*120)
                    rgb_nxt = 12'hD_D_D;  // Big Circle

            else                                    // The rest of active display pixels:
                rgb_nxt = 12'h8_8_8;                // - fill with gray.
        end
    end

endmodule
