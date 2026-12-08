#ifndef __PLATFORM_CONFIG_H_
#define __PLATFORM_CONFIG_H_

#define STDOUT_IS_UARTLITE
#define STDOUT_BASEADDR XPAR_AXI_UARTLITE_0_BASEADDR

/* ==========================================================================
 * AXI GPIO 0: Status Flags (4 signals via xlconcat)
 * In0: qplllock_out
 * In1: prbs_active_out
 * In2: sfp_los
 * In3: err_flags_valid
 * ========================================================================== */
#define STATUS_GPIO_DEVICE_ID       XPAR_AXI_GPIO_0_DEVICE_ID
#define STATUS_GPIO_BASEADDR        XPAR_AXI_GPIO_0_BASEADDR
#define STATUS_CHANNEL              1

#define STATUS_QPLL_LOCK_MASK       (1 << 0)  // In0
#define STATUS_PRBS_ACTIVE_MASK     (1 << 1)  // In1
#define STATUS_SFP_LOS_MASK         (1 << 2)  // In2
#define STATUS_ERR_FLAGS_VALID_MASK (1 << 3)  // In3
#define STATUS_SNAP_UPDATE_MASK     (1 << 4)  //

/* ==========================================================================
 * AXI GPIO 1: Received Bit Counter (rx_bit_counter_out[63:0])
 * ========================================================================== */
#define BIT_CNT_GPIO_DEVICE_ID  XPAR_AXI_GPIO_1_DEVICE_ID
#define BIT_CNT_GPIO_BASEADDR   XPAR_AXI_GPIO_1_BASEADDR
#define BIT_CNT_LOWER_CHANNEL   1  // Din[63:0] -> Dout[31:0]
#define BIT_CNT_UPPER_CHANNEL   2  // Din[63:0] -> Dout[31:0] (bits [63:32])

/* ==========================================================================
 * AXI GPIO 2: Error Counter (rx_error_counter_out[47:0])
 * ========================================================================== */
#define ERR_CNT_GPIO_DEVICE_ID  XPAR_AXI_GPIO_2_DEVICE_ID
#define ERR_CNT_GPIO_BASEADDR   XPAR_AXI_GPIO_2_BASEADDR
#define ERR_CNT_LOWER_CHANNEL   1  // Din[47:0] -> Dout[31:0]
#define ERR_CNT_UPPER_CHANNEL   2  // Din[47:0] -> Dout[15:0] (bits [47:32])

#endif
