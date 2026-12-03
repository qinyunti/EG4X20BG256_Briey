`timescale 1ns/1ps

module top (
    // ===== 全局时钟与复位 =====
    input  wire       sys_clk,          // 板载晶振
    input  wire       reset_n,          // 低有效复位

    // ===== JTAG 接口 =====
    input  wire       jtag_tms,
    input  wire       jtag_tdi,
    output wire       jtag_tdo,
    input  wire       jtag_tck,

    // ===== SDRAM 接口 =====
    output wire [12:0] sdram_addr,
    output wire [1:0]  sdram_ba,
    inout  wire [15:0] sdram_dq,
    output wire [1:0]  sdram_dqm,
    output wire        sdram_cas_n,
    output wire        sdram_cke,
    output wire        sdram_cs_n,
    output wire        sdram_ras_n,
    output wire        sdram_we_n,
    output wire        sdram_clk,
    
    // ===== GPIO (一组双向 8-bit) =====
    inout  wire [7:0] gpio,

    // ===== UART =====
    output wire        uart_txd,
    input  wire        uart_rxd,

    // ===== 核心中断 =====
    input  wire        core_interrupt,
    
    output wire        led
);
    // ============================================================
    // PLL 实例化
    // clk0_out -> axi_clk (50MHz)
    // ============================================================
    wire axi_clk;
    wire vga_clk;
    (* keep = "true" *)  wire pll_locked;

    PLL_0 u_pll (
        .refclk   (sys_clk),
        .reset    (1'b0),
        .extlock  (pll_locked),
        .clk0_out (axi_clk)
    );

    // ============================================================
    // 复位处理：reset_n 低有效 -> 取反接 Briey 的 asyncReset
    // ============================================================
    wire sys_reset;
    assign sys_reset = ~reset_n;  /* synthesis keep */

    assign sdram_clk = axi_clk;  // PLL 直接驱动 SDRAM 时钟
    
    assign led = pll_locked; 
    // ============================================================
    // SDRAM 双向总线拆分
    // Briey 输出: DQ_write / DQ_writeEnable
    // Briey 输入: DQ_read
    // ============================================================
    // SDRAM 双向总线拆分
    wire [15:0] sdram_dq_read;
    wire [15:0] sdram_dq_write;
    wire [15:0] sdram_dq_writeEnable;

    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin : sdram_dq_gen
            assign sdram_dq[i] = sdram_dq_writeEnable[i] ? sdram_dq_write[i] : 1'bz;
            assign sdram_dq_read[i] = sdram_dq[i];
        end
    endgenerate
    // ============================================================
    // GPIO 双向总线拆分
    // ============================================================
    wire [7:0] gpio_in;
    wire [7:0] gpio_out;
    wire [7:0] gpio_oe;

    generate
        for (i = 0; i < 8; i = i + 1) begin : gpio_gen
            assign gpio[i] = gpio_oe[i] ? gpio_out[i] : 1'bz;
            assign gpio_in[i] = gpio[i];
        end
    endgenerate

    // ============================================================
    // Timer tick 分频：axi_clk / 50000 -> ~1MHz tick
    // ============================================================
    reg [15:0] tick_cnt;
    wire       timer_ext_tick;

    always @(posedge axi_clk or posedge sys_reset) begin
        if (sys_reset)
            tick_cnt <= 16'd0;
        else
            tick_cnt <= tick_cnt + 16'd1;
    end
    assign timer_ext_tick = (tick_cnt == 16'd49);
    
    // ============================================================
    // Briey 核实例化
    // ============================================================
    Briey u_briey (
        .io_asyncReset              (sys_reset),
        .io_axiClk                  (axi_clk),

        .clk                        (axi_clk),
        .reset                      (sys_reset),
        
        // JTAG
        .io_jtag_tms                (jtag_tms),
        .io_jtag_tdi                (jtag_tdi),
        .io_jtag_tdo                (jtag_tdo),
        .io_jtag_tck                (jtag_tck),

        // SDRAM 物理接口（直接连接，非AXI）
        .io_sdram_ADDR              (sdram_addr),
        .io_sdram_BA                (sdram_ba),
        .io_sdram_DQ_read           (sdram_dq_read),
        .io_sdram_DQ_write          (sdram_dq_write),
        .io_sdram_DQ_writeEnable    (sdram_dq_writeEnable),
        .io_sdram_DQM               (sdram_dqm),
        .io_sdram_CASn              (sdram_cas_n),
        .io_sdram_CKE               (sdram_cke),
        .io_sdram_CSn               (sdram_cs_n),
        .io_sdram_RASn              (sdram_ras_n),
        .io_sdram_WEn               (sdram_we_n),

        // GPIO A
        .io_gpioA_read              (gpio_in),
        .io_gpioA_write             (gpio_out),
        .io_gpioA_writeEnable       (gpio_oe),

        // UART
        .io_uart_txd                (uart_txd),
        .io_uart_rxd                (uart_rxd),

        // Timer
        .io_timerExternal_clear     (1'b0),
        .io_timerExternal_tick      (timer_ext_tick),

        // Core interrupt
        .io_coreInterrupt           ()
    );

endmodule