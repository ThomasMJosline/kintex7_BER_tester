#include <stdio.h>
#include <stdint.h>
#include <math.h>
#include "platform.h"
#include "xil_printf.h"
#include "xgpio.h"
#include "platform_config.h"

// Instance structures for the three AXI GPIO controllers
static XGpio GpioStatus;
static XGpio GpioBitCnt;
static XGpio GpioErrCnt;

// Initialize GPIO drivers and configure all channels as inputs
static int init_gpios(void) {
    int status;

    // GPIO 0: Status signals
    status = XGpio_Initialize(&GpioStatus, STATUS_GPIO_DEVICE_ID);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: Failed to initialize Status GPIO!\r\n");
        return XST_FAILURE;
    }
    XGpio_SetDataDirection(&GpioStatus, STATUS_CHANNEL, 0xFFFFFFFF); // All inputs

    // GPIO 1: 64-bit Bit Counter
    status = XGpio_Initialize(&GpioBitCnt, BIT_CNT_GPIO_DEVICE_ID);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: Failed to initialize Bit Counter GPIO!\r\n");
        return XST_FAILURE;
    }
    XGpio_SetDataDirection(&GpioBitCnt, BIT_CNT_LOWER_CHANNEL, 0xFFFFFFFF); // Lower 32 bits
    XGpio_SetDataDirection(&GpioBitCnt, BIT_CNT_UPPER_CHANNEL, 0xFFFFFFFF); // Upper 32 bits

    // GPIO 2: 48-bit Error Counter
    status = XGpio_Initialize(&GpioErrCnt, ERR_CNT_GPIO_DEVICE_ID);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: Failed to initialize Error Counter GPIO!\r\n");
        return XST_FAILURE;
    }
    XGpio_SetDataDirection(&GpioErrCnt, ERR_CNT_LOWER_CHANNEL, 0xFFFFFFFF); // Lower 32 bits
    XGpio_SetDataDirection(&GpioErrCnt, ERR_CNT_UPPER_CHANNEL, 0xFFFFFFFF); // Upper 16 bits

    return XST_SUCCESS;
}

// Convert a 64-bit unsigned integer to a null-terminated decimal string
static void u64_to_dec_str(uint64_t val, char *buf) {
    char temp[24];
    int i = 0;
    int j = 0;

    if (val == 0) {
        buf[0] = '0';
        buf[1] = '\0';
        return;
    }

    while (val > 0) {
        temp[i++] = (char)('0' + (val % 10));
        val /= 10;
    }

    // Reverse into output buffer
    while (i > 0) {
        buf[j++] = temp[--i];
    }
    buf[j] = '\0';
}

// Read status flags and sample 64-bit/48-bit counters with rollover protection
static void sample_ber_data(uint32_t *raw_status, uint64_t *total_bits, uint64_t *total_errors) {
    uint32_t b_hi1, b_hi2, b_lo;
    uint32_t e_hi1, e_hi2, e_lo;

    // 1. Read status flags
    *raw_status = XGpio_DiscreteRead(&GpioStatus, STATUS_CHANNEL);

    // 2. Read 64-bit bit counter with tear-free rollover protection
    do {
        b_hi1 = XGpio_DiscreteRead(&GpioBitCnt, BIT_CNT_UPPER_CHANNEL);
        b_lo  = XGpio_DiscreteRead(&GpioBitCnt, BIT_CNT_LOWER_CHANNEL);
        b_hi2 = XGpio_DiscreteRead(&GpioBitCnt, BIT_CNT_UPPER_CHANNEL);
    } while (b_hi1 != b_hi2);
    *total_bits = (((uint64_t)b_hi1) << 32) | b_lo;

    // 3. Read 48-bit error counter with tear-free rollover protection
    do {
        e_hi1 = XGpio_DiscreteRead(&GpioErrCnt, ERR_CNT_UPPER_CHANNEL);
        e_lo  = XGpio_DiscreteRead(&GpioErrCnt, ERR_CNT_LOWER_CHANNEL);
        e_hi2 = XGpio_DiscreteRead(&GpioErrCnt, ERR_CNT_UPPER_CHANNEL);
    } while (e_hi1 != e_hi2);
    *total_errors = (((uint64_t)e_hi1) << 32) | e_lo;
}

int main(void) {
    init_platform();

    if (init_gpios() != XST_SUCCESS) {
        xil_printf("Initialization failed. Halting system.\r\n");
        cleanup_platform();
        return -1;
    }

    // Print plain diagnostic banner
        xil_printf("\r\n--- UART DIAGNOSTIC TEST ---\r\n");
        xil_printf("Testing MicroBlaze serial link...\r\n");

    // State tracking for the timestamp reset
	int prev_err_valid = 0;
	uint32_t elapsed_sec = 0;
	int prev_snap_toggle = 0;
	uint64_t initial_bits = 0;
	uint64_t prev_bits = 0;

	// Read initial toggle state
	uint32_t init_status = XGpio_DiscreteRead(&GpioStatus, STATUS_CHANNEL);
	prev_snap_toggle = (init_status & STATUS_SNAP_UPDATE_MASK) ? 1 : 0;

    while (1) {


        uint32_t status_val = 0;

        int current_snap_toggle = 0;

		// 1. Wait for hardware 1-second pulse to toggle the snapshot flag
		do {
			status_val = XGpio_DiscreteRead(&GpioStatus, STATUS_CHANNEL);
			current_snap_toggle = (status_val & STATUS_SNAP_UPDATE_MASK) ? 1 : 0;
		} while (current_snap_toggle == prev_snap_toggle);

		prev_snap_toggle = current_snap_toggle;

        uint64_t total_bits = 0;
        uint64_t total_err  = 0;

        sample_ber_data(&status_val, &total_bits, &total_err);

        // Decode the 4 status bits using platform_config.h masks
        int qpll_locked     = (status_val & STATUS_QPLL_LOCK_MASK)       ? 1 : 0;
        int prbs_active     = (status_val & STATUS_PRBS_ACTIVE_MASK)     ? 1 : 0;
        int sfp_lost        = (status_val & STATUS_SFP_LOS_MASK)         ? 1 : 0;
        int err_flags_valid = (status_val & STATUS_ERR_FLAGS_VALID_MASK) ? 1 : 0;

        // --- TIMESTAMP TRANSITION LOGIC ---
		// 0 -> 1 edge detection: reset counter to 0
		if (!prev_err_valid && err_flags_valid) {
			elapsed_sec = 1;
		} else if (err_flags_valid) {
			elapsed_sec++;
		} else {
			elapsed_sec = 0; // Remain 0 while flags are not valid
		}
		prev_err_valid = err_flags_valid;

		// Calculate bits accumulated since valid lock and delta per second
		uint64_t active_bits = (total_bits >= initial_bits) ? (total_bits - initial_bits) : 0;
		uint64_t delta_bits  = (total_bits >= prev_bits)    ? (total_bits - prev_bits)    : 0;
		prev_bits = total_bits;

        // Reset cursor to top-left for stable in-place refresh
        xil_printf("==================================================\r\n");

        // Format elapsed time as HH:MM:SS (or total seconds)
		uint32_t hrs  = elapsed_sec / 3600;
		uint32_t mins = (elapsed_sec % 3600) / 60;
		uint32_t secs = elapsed_sec % 60;
		xil_printf("  Elapsed Time       : %02u:%02u:%02u (%u s)\r\n", hrs, mins, secs, elapsed_sec);

        xil_printf("  1. QPLL Lock       : %s\r\n", qpll_locked     ? "LOCKED (OK)"      : "UNLOCKED (FAIL)");
        xil_printf("  2. PRBS Active     : %s\r\n", prbs_active     ? "ACTIVE"           : "INACTIVE");
        xil_printf("  3. SFP LOS         : %s\r\n", sfp_lost        ? "SIGNAL LOST"      : "OPTICAL OK");
        xil_printf("  4. err_flags_valid : %s\r\n", err_flags_valid ? "VALID (CHECKING)" : "WAITING / RESET");

        char str_bits[24];
        char str_delta[24];
		char str_errs[24];

		u64_to_dec_str(active_bits, str_bits);
		u64_to_dec_str(delta_bits, str_delta);
		u64_to_dec_str(total_err, str_errs);
//
//		xil_printf("  Total Rx Bits      : %s  (0x%08x%08x)\r\n",
//				   str_bits, (uint32_t)(active_bits >> 32), (uint32_t)(active_bits & 0xFFFFFFFFULL));
//		xil_printf("  Rate (Bits/sec)    : %s\r\n", str_delta);
//		xil_printf("  Total Errors       : %s  (0x%04x%08x)\r\n",
//				   str_errs, (uint32_t)(total_err >> 32), (uint32_t)(total_err & 0xFFFFFFFFULL));

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////

		// Convert uint64_t to double for floating-point / scientific formatting
		double d_total_bits = (double)active_bits;
		double d_total_errs = (double)total_err;
		double d_rate_bps   = (double)delta_bits;

		// Print in scientific notation (e.g., 4 decimal places: 1.0523e+10)
		printf("  Total Rx Bits      : %.4e (%s) (0x%08lx%08lx)\r\n",
		       d_total_bits, str_bits, (uint32_t)(active_bits >> 32), (uint32_t)(active_bits & 0xFFFFFFFFULL));

		printf("  Rate (Bits/sec)    : %.4e\r\n", d_rate_bps);

		printf("  Total Errors       : %.4e (%s)  (0x%04lx%08lx)\r\n",
		       d_total_errs, str_errs, (uint32_t)(total_err >> 32), (uint32_t)(total_err & 0xFFFFFFFFULL));

		fflush(stdout); // Flush standard I/O buffer to the UART immediately

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////

		if (!err_flags_valid || active_bits == 0) {
			xil_printf("  BER                : Waiting for Pattern Lock...\r\n");
		} else if (total_err == 0) {
			int order_of_mag = (int)log10((double)active_bits);
			if (order_of_mag < 1) {
				order_of_mag = 1;
			}
			xil_printf("  BER                : 0 (No Errors, Upper Bound < 1.0e-%d)\r\n", order_of_mag);
		} else {
			double ber = (double)total_err / (double)active_bits;
			printf("  BER                : %.4e\r\n", ber);
			fflush(stdout);
		}
        xil_printf("==================================================\r\n");

    }

    cleanup_platform();
    return 0;
}
