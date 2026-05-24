# Copyright (C) 2025  AGH University of Science and Technology
# MTM UEC2
# Author: Piotr Kaczmarczyk
#
# Description:
# Project detiles required for generate_bitstream.tcl
# Make sure that project_name, top_module and target are correct.
# Provide paths to all the files required for synthesis and implementation.
# Depending on the file type, it should be added in the corresponding section.
# If the project does not use files of some type, leave the corresponding section commented out.

#-----------------------------------------------------#
#                   Project details                   #
#-----------------------------------------------------#
# Project name                                  -- EDIT
set project_name vga_project

# Top module name                               -- EDIT
set top_module top_vga_basys3

# FPGA device
set target xc7a35tcpg236-1

#-----------------------------------------------------#
#                    Design sources                   #
#-----------------------------------------------------#
# Specify .xdc files location                   -- EDIT
set xdc_files {
    constraints/top_vga_basys3.xdc
}

# Specify SystemVerilog design files location   -- EDIT
set sv_files {
    ../rtl/microprocessor_pkg.sv
    ../rtl/top_microprocessor.sv
    rtl/top_vga_basys3.sv
}

# Specify Verilog design files location         -- EDIT
set verilog_files {
    ../rtl/lab7_files/regfile.v
    ../rtl/lab7_files/mux2.v
    ../rtl/lab7_files/micro.v
    ../rtl/lab7_files/imem.v
    ../rtl/lab7_files/flopr.v
    ../rtl/lab7_files/flopenr.v
    ../rtl/lab7_files/decode.v
    ../rtl/lab7_files/control_unit.v
    ../rtl/lab7_files/branch_ctl.v
    ../rtl/lab7_files/alu.v
    ../rtl/lab7_files/adder.v

    ../rtl/lab6_files/list_ch04_11_mod_m_counter.v
    ../rtl/lab6_files/list_ch04_15_disp_hex_mux.v
    ../rtl/lab6_files/list_ch04_20_fifo.v
    ../rtl/lab6_files/list_ch06_02_debounce.v
    ../rtl/lab6_files/list_ch08_01_uart_rx.v
    ../rtl/lab6_files/list_ch08_02_flag_buf.v
    ../rtl/lab6_files/list_ch08_03_uart_tx.v
    ../rtl/lab6_files/list_ch08_04_uart.v
    ../rtl/lab6_files/list_ch08_05_uart_test.v
}

# Specify VHDL design files location            -- EDIT
# set vhdl_files {
#    path/to/file.vhd
# }

# Specify files for a memory initialization     -- EDIT
# set mem_files {
#    path/to/file.data
# }
