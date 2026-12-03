############################################################
# Briey.sdc - EG4X20BG256
# Tang Dynasty Release_2026.2
#
# 策略：
#   - sys_clk / jtag_tck 作为 primary clock
#   - clk0 由 TD 自动从 PLL 推导，不手动定义
#   - 不定义 sdram_clk（fanout=0 的伪时钟，是之前所有违例的根源）
#   - SDRAM IO delay 挂 sys_clk（50MHz，与 clk0 同频）
#   - 无 create_generated_clock，无 derive_clocks
############################################################

############################################################
# 1. 主时钟
############################################################
create_clock -name sys_clk -period 20.000 [get_ports {sys_clk}]
create_clock -name jtag_tck -period 100.000 [get_ports {jtag_tck}]

derive_clocks

############################################################
# 2. 时钟组
############################################################
set_clock_groups -asynchronous -group sys_clk -group jtag_tck

############################################################
# 3. False Path
############################################################
set_false_path -from [get_ports {reset_n}]

set_false_path -from [get_ports {jtag_tms}]
set_false_path -from [get_ports {jtag_tdi}]
set_false_path -to   [get_ports {jtag_tdo}]

set_false_path -from [get_ports {uart_rxd}]
set_false_path -to   [get_ports {uart_txd}]

set_false_path -from [get_ports {core_interrupt}]

set_false_path -from [get_ports {gpio[0]}]
set_false_path -to   [get_ports {gpio[0]}]
set_false_path -from [get_ports {gpio[1]}]
set_false_path -to   [get_ports {gpio[1]}]
set_false_path -from [get_ports {gpio[2]}]
set_false_path -to   [get_ports {gpio[2]}]
set_false_path -from [get_ports {gpio[3]}]
set_false_path -to   [get_ports {gpio[3]}]
set_false_path -from [get_ports {gpio[4]}]
set_false_path -to   [get_ports {gpio[4]}]
set_false_path -from [get_ports {gpio[5]}]
set_false_path -to   [get_ports {gpio[5]}]
set_false_path -from [get_ports {gpio[6]}]
set_false_path -to   [get_ports {gpio[6]}]
set_false_path -from [get_ports {gpio[7]}]
set_false_path -to   [get_ports {gpio[7]}]

############################################################
# 4. SDRAM Input Delay (SDRAM -> FPGA, 读方向)
#    参考时钟: sys_clk (50MHz, 与 clk0 同频)
############################################################
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[0]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[1]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[2]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[3]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[4]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[5]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[6]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[7]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[8]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[9]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[10]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[11]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[12]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[13]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[14]}]
set_input_delay -clock sys_clk -max 7.000 [get_ports {sdram_dq[15]}]

set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[0]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[1]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[2]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[3]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[4]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[5]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[6]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[7]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[8]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[9]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[10]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[11]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[12]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[13]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[14]}]
set_input_delay -clock sys_clk -min 2.000 [get_ports {sdram_dq[15]}]

############################################################
# 5. SDRAM Output Delay (FPGA -> SDRAM, 写方向)
#    参考时钟: sys_clk
############################################################

# addr[12:0]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[0]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[1]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[2]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[3]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[4]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[5]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[6]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[7]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[8]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[9]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[10]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[11]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_addr[12]}]

set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[0]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[1]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[2]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[3]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[4]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[5]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[6]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[7]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[8]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[9]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[10]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[11]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_addr[12]}]

# ba[1:0]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_ba[0]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_ba[1]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_ba[0]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_ba[1]}]

# dqm[1:0]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dqm[0]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dqm[1]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dqm[0]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dqm[1]}]

# ctrl
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_cas_n}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_cke}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_cs_n}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_ras_n}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_we_n}]

set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_cas_n}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_cke}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_cs_n}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_ras_n}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_we_n}]

# dq[15:0] 写方向
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[0]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[1]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[2]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[3]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[4]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[5]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[6]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[7]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[8]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[9]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[10]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[11]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[12]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[13]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[14]}]
set_output_delay -clock sys_clk -max 3.000 [get_ports {sdram_dq[15]}]

set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[0]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[1]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[2]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[3]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[4]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[5]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[6]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[7]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[8]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[9]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[10]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[11]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[12]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[13]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[14]}]
set_output_delay -clock sys_clk -min 1.000 [get_ports {sdram_dq[15]}]