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
 * Testbench for top_fpga.
 * Thanks to the tiff_writer module, an expected image
 * produced by the project is exported to a tif file.
 * Since the vs signal is connected to the go input of
 * the tiff_writer, the first (top-left) pixel of the tif
 * will not correspond to the vga project (0,0) pixel.
 * The active image (not blanked space) in the tif file
 * will be shifted down by the number of lines equal to
 * the difference between VER_SYNC_START and VER_TOTAL_TIME.
 */

`timescale 1ns/1ps

module top_uart_tb;

    // DUT signals
    logic clk;
    logic rst;
    logic uart_rx;
    logic loopback_enable;
    logic increase_enable;
    logic [3:0] an;
    logic [6:0] sseg;
    logic uart_tx;
    logic rx_monitor;
    logic tx_monitor;


    // Instantiate DUT
    top_uart dut (
        .clk(clk),
        .rst(rst),
        .uart_rx(uart_rx),
        .loopback_enable(loopback_enable),
        .increase_enable(increase_enable),
        .an(an),
        .sseg(sseg),
        .uart_tx(uart_tx),
        .rx_monitor(rx_monitor),
        .tx_monitor(tx_monitor)
    );

    // Clock generation: 100 MHz
    initial clk = 0;
    always #5 clk = ~clk;

    // UART send task (1 start bit, 8 data bits, 1 stop bit) for 115200 baud
    task send_uart_byte(input byte data);
        int i;
        begin
            uart_rx = 0; // Start bit
            #(8681);     // 115200 baud => ~8.68 us per bit

            for (i = 0; i < 8; i++) begin
                uart_rx = data[i];
                #(8681);
            end

            uart_rx = 1; // Stop bit
            #(8681);
        end
    endtask

    initial begin
        // Init
        uart_rx = 1;     // idle line
        loopback_enable = 0;
        increase_enable = 0;
        rst = 1;
        #100;
        rst = 0;

        // Test 1: send a character with loopback disabled
        // UART STARTS FROM LSB SO 0b'1100 IS SENT AS 0011
        send_uart_byte(8'h41); // 'A'
        #200000;

        // Test 2: enable loopback and send another char
        loopback_enable = 1;
        #1000;
        send_uart_byte(8'h43); // 'C'
        #200000;

        // Test 3: enable increasing by 3 (send last char)
        increase_enable = 1;
        #1000;
        send_uart_byte(8'h41); // 'A' , should give 'D'
        #200000;
        #200000;

        // End simulation
        $finish;
    end

endmodule
