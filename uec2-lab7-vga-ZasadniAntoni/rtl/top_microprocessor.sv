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

module top_microprocessor (
        input  logic clk,
        input  logic rst,
        input  logic btnL,
        input  logic btnR,
        input  logic btnU,
        input  logic [5:0] sw,
        input  logic rx,
        output logic tx,
        output logic [3:0] an,
        output logic [6:0] sseg,
        output logic led
    );

    timeunit 1ns;
    timeprecision 1ps;

    /**
     * Local variables and signals
     */
    localparam WIDTH          = 16;
    localparam IRAM_ADDR_BITS = 8;
    localparam DBIT = 8;
    localparam SB_TICK = 16;
    localparam DVSR = 54;       // 100 MHz clk / (16 * 115200 baud)
    localparam DVSR_BIT = 6;
    localparam FIFO_W = 2;

    // Debounce signals
    logic                        dbR_extCtl;
    logic                        dbL_PCenable;
    logic                        dbU_mode;
    // microcontroller signals
    logic   [3:0]                monRFSrc;
    logic   [WIDTH-1:0]          monRFData;
    logic   [WIDTH-1:0]          monInstr;
    logic   [IRAM_ADDR_BITS-1:0] monPC;
    logic   [IRAM_ADDR_BITS-1:0] monPCNext;
    logic                        PCenable_mode;
    logic                        mode;
    // save-to-RAM signals
    logic [IRAM_ADDR_BITS-1:0] iram_wa;             // write address
    logic                      iram_wen;            // write enable
    logic [15:0]               iram_din;            // write data input
    logic                      iram_write_start;    // 0 => write received to MSB; 1 => save to ram 2 bytes
    logic [7:0]                iram_din_high;        // MSB byte of 2 bytes
    logic [IRAM_ADDR_BITS-1:0] write_addr_ctr;      // address of writing
    // seg7display signals
    logic   [15:0]  display_data;
    logic   [3:0]   hex0, hex1, hex2, hex3;
    // uart signals
    logic [7:0] r_data, w_data;
    logic rd_uart, wr_uart; 
    logic rx_empty, rx_empty_prev, tx_full;

    /**
     * Signals assignments
     */
    // control Register Display with switches
    assign monRFSrc = sw[3:0];
    // displayed data divided into hex
    assign hex0 = display_data[3:0];
    assign hex1 = display_data[7:4];
    assign hex2 = display_data[11:8];
    assign hex3 = display_data[15:12];
    // led controlled by R0 bit 0
    assign led = (sw[3:0] == 4'b0000) ? monRFData[0] : '0;
    // mode==1 auto ; mode==0 step
    assign PCenable_mode = (mode == '1) ? 1'b1 : dbL_PCenable;

    /**
     * Submodules instances
     */
    debounce u_db_PCenable (
        .clk(clk),
        .reset(rst),
        .sw(btnL),
        .db_level(),
        .db_tick(dbL_PCenable)
    );

    debounce u_db_extCtl (
        .clk(clk),
        .reset(rst),
        .sw(btnR),
        .db_level(dbR_extCtl),
        .db_tick()
    );

    debounce u_db_mode (
        .clk(clk),
        .reset(rst),
        .sw(btnU),
        .db_level(),
        .db_tick(dbU_mode)
    );
    
    // display data based on sw[5:4]
    always_comb begin
        case (sw[5:4])
            2'b00: display_data = monRFData;            // contents of monitored register
            2'b01: display_data = monInstr;             // OPcode of the instruction
            default: display_data = {8'h00, monPC};     // Current Program Counter Value
        endcase
    end

    disp_hex_mux seg7display (
        .clk(clk),
        .reset(rst),
        .hex3(hex3),
        .hex2(hex2),
        .hex1(hex1),
        .hex0(hex0),
        .dp_in(4'b1111),    // dots are off
        .an(an),
        .sseg(sseg)
    );

    // Store and decode received byte
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            rx_empty_prev    <= '0;
            rd_uart          <= '0;
            iram_write_start <= '0;
            iram_din_high    <= '0;
            write_addr_ctr   <= '0;
            iram_wa          <= '0;
            iram_wen         <= '0;
            iram_din         <= '0;
            mode             <= '0;
        end else begin
            rx_empty_prev <= rx_empty;
            rd_uart       <= (rx_empty_prev & ~rx_empty);
            // When data is received
            if (rd_uart) begin
                if(~iram_write_start) begin
                    iram_din_high     <= r_data;
                    iram_write_start <= '1;
                end else begin
                    // Has to be Big-endian 0x_MSB_LSB_ ; MSB comes first from UART
                    iram_wa          <= write_addr_ctr;
                    iram_wen         <= '1;
                    iram_din         <= {iram_din_high, r_data};
                    write_addr_ctr   <= write_addr_ctr + 1;
                    iram_write_start <= '0;
                end
            end else begin
                iram_wen <= '0;     //disable after receiving
            end
            if(dbU_mode) begin
                mode <= ~mode;
            end
        end
    end

    uart #(
        .DBIT(DBIT),
        .SB_TICK(SB_TICK),
        .DVSR(DVSR),
        .DVSR_BIT(DVSR_BIT),
        .FIFO_W(FIFO_W)
    ) u_uart (
        .clk(clk),
        .reset(rst),
        .rd_uart(rd_uart),
        .wr_uart(wr_uart),
        .rx(rx),
        .w_data(w_data),
        .tx(tx),
        .tx_full(tx_full),
        .rx_empty(rx_empty),
        .r_data(r_data)
    );

     micro #(
        .WIDTH (WIDTH),
        .IRAM_ADDR_BITS(IRAM_ADDR_BITS)
    ) u_micro (
        .clk (clk),
        .reset (rst),
        .iram_wa(iram_wa),
        .iram_wen(iram_wen),
        .iram_din(iram_din),
        .PCenable (PCenable_mode),              //program counter enable
        .extCtl (dbR_extCtl),                   //external program control signal (e.g. button)
        .monRFSrc (monRFSrc),                   //select register for monitoring
        .monRFData(monRFData),                  //contents of monitored register
        .monInstr (monInstr),                   //OPcode of the instruction
        .monPC ( {monPC, monPCNext} )           //{CurrentProgramCounterValue, NextProgramCounterValue,}
    );

endmodule
