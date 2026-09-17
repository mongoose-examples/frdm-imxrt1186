/*
 * Copyright 2016-2026 NXP
 * All rights reserved.
 *
 * SPDX-License-Identifier: BSD-3-Clause
 */

/**
 * @file    frdm_imxrt1186_baremetal.c
 * @brief   Application entry point.
 */
#include <stdio.h>
#include "board.h"
#include "peripherals.h"
#include "pin_mux.h"
#include "ele_crypto.h"
#include "clock_config.h"
#include "fsl_debug_console.h"
/* TODO: insert other include files here. */
#include "hal.h"
#include "mongoose.h"
#include "ele_fw.h"
/* TODO: insert other definitions and declarations here. */

static bool s_trng_status = false;
static void trng_init(void) {
	if (ELE_LoadFw(MU_RT_S3MUA, ele_fw) != kStatus_Success) {
		return;
	}
	if (ELE_InitServices(MU_RT_S3MUA) != kStatus_Success) return;
	if (ELE_StartRng(MU_RT_S3MUA) != kStatus_Success) return;
	s_trng_status = true;
}

static uint32_t trng_read() {
	uint32_t timeout = 10000, status = 0, random;
	if (!s_trng_status) return 0;
	while (timeout--) {
		if (ELE_GetTrngState(MU_RT_S3MUA, &status) != kStatus_Success) {
			s_trng_status = false;
			return 0;
		}
		if ((status & 0xFFu) == kELE_TRNG_ready) {
			ELE_RngGetRandom(MU_RT_S3MUA, &random, sizeof(random), kNoReseed);
			return random;
		}
	}
	s_trng_status = false;
	return 0;
}

bool mg_random(void *buf, size_t len) {  // Use on-board RNG or custom PRNG
  for (size_t n = 0; n < len; n += sizeof(uint32_t)) {
    uint32_t r = trng_read();
    memcpy((char *) buf + n, &r, n + sizeof(r) > len ? len - n : sizeof(r));
  }
  return true; // TODO(): change rng_read() sig: check chip RNG, return false
}

static void http_ev_handler(struct mg_connection *c, int ev, void *ev_data) {
  if (ev == MG_EV_HTTP_MSG) {  // New HTTP request received
    struct mg_http_message *hm = (struct mg_http_message *) ev_data;
    if (mg_match(hm->uri, mg_str("/api/tick"), NULL)) {
      mg_http_reply(c, 200, "", "{%m:%llu}\n", MG_ESC("tick"), mg_millis());
    } else {
      mg_http_reply(c, 200, "", "Hi from Mongoose, tick %llu\n",
    		  mg_millis());
    }
  }
}

/*
 * @brief   Application entry point.
 */
int main(void) {

    /* Init board hardware. */
    BOARD_InitBootPins();
    BOARD_InitBootClocks();
    BOARD_InitBootPeripherals();
#ifndef BOARD_INIT_DEBUG_CONSOLE_PERIPHERAL
    /* Init FSL debug console. */
    BOARD_InitDebugConsole();
#endif
    SysTick_Config(SystemCoreClock / 1000);
    hal_ethernet_init();
    trng_init();

    // Start a minimal web server
    struct mg_mgr mgr;
    mg_mgr_init(&mgr);
    mg_http_listen(&mgr, "http://0.0.0.0", http_ev_handler, NULL);

    for (;;) {
      mg_mgr_poll(&mgr, 0);
    }


    return 0 ;
}
