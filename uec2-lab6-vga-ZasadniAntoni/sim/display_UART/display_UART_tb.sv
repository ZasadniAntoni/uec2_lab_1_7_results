`timescale 1ns/1ps

module display_UART_tb;

    // Parameters
    parameter DBIT = 8;
    parameter SB_TICK = 16;
    parameter DVSR = 22;
    parameter DVSR_BIT = 5;
    parameter FIFO_W = 2;

    // Clock and reset
    logic clk;
    logic rst;

    // Inputs
    logic rx;
    logic increase_enable;

    // Outputs
    logic [7:0] sseg;
    logic [3:0] an;
    logic tx;

    // Instantiate the DUT
    display_UART #(
        .DBIT(DBIT),
        .SB_TICK(SB_TICK),
        .DVSR(DVSR),
        .DVSR_BIT(DVSR_BIT),
        .FIFO_W(FIFO_W)
    ) dut (
        .clk(clk),
        .rst(rst),
        .rx(rx),
        .increase_enable(increase_enable),
        .sseg(sseg),
        .an(an),
        .tx(tx)
    );

    // Clock generation
    always #12.5 clk = ~clk;  // 40MHz clock

    // Task to simulate UART transmission (8N1)
    task uart_write_byte(input byte data);
        integer i;
        begin
            // Start bit (0)
            rx = 0;
            #(DVSR * 10);

            // 8 data bits, LSB first
            for (i = 0; i < 8; i = i + 1) begin
                rx = data[i];
                #(DVSR * 10);
            end

            // Stop bit (1)
            rx = 1;
            #(DVSR * 10);
        end
    endtask

    initial begin
        // Initialize
        clk = 0;
        rst = 1;
        rx = 1; // Idle UART line
        increase_enable = 0;

        // Wait for reset
        #100;
        rst = 0;

        // Send first byte: 0x12
        uart_write_byte(8'h12);
        #2000;

        // Send second byte: 0xAB
        uart_write_byte(8'hAB);
        #2000;

        // Send third byte with increase_enable = 1: 0x01 -> should store 0x04
        increase_enable = 1;
        uart_write_byte(8'h01);
        #2000;
        increase_enable = 0;

        // Wait to observe result
        #5000;

        $finish;
    end

endmodule
