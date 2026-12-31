Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704350;
	b=gHYnuewP3kqA/DvOf/+KJw0QYFVmfb4Tid8DCHC+fUBZig6Nta9nCQoTsmj/FH6i7TuJ
	 RsVtzPUVxB3nat1Wb8IJXuxW4HAQw0ha1vOnAe3EkUbhaaKKxwLE6hXko1//jh9nVGr89
	 5YhMpMPOSYMRif3xV6vX/TAZIxtEne/MSPoGgLCagsA/A9NQTjAb8BIQwMApS1TirewBi
	 tngAesE9pLSaiMoToh73eSEdNYUk74JfsgNlEGwZEZy0Z3FAtrHsF3bsWq7aPCEYiIagu
	 8U/SjSCVZf1L/3COngMqAl1jXJVWWIcE8iwtJzL16nQFXcXFSZgJa+buqp4aPHJ3ZlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=thAKtyLJ1xt1cn3EYJQEgEGx0Mj3/yhi3v6hZrT+a9I=;
	b=sUrfjWlmTUhvtYR+eQQUkA+RWSqz/WkQ6JFOe0pznEwRruGteTQkYe0YKi8ST8uAZ8cl
	 UPOO3Pmn9XXF1Z5ntJslYLNH7JV9uO13HtI/vXAUtHIc/cm+1zkuuBUY+YoBkFtCiGyi0
	 /fTUQLbVm11N4y6IPPPRsLgRHawTJX3Z96br5hCvq99rLJqMgh5R6lVfLauuklrYZbNtb
	 Mlr2xjTCp0b51XJ4U5oyJi0Clg+4hfMyByF6B2Au/bUeCzQ4t+wCEQud7bafScam4uvJx
	 lTXkbmfnc1oOn2K9Y+HtiCvmXxj9ExJVQAQqXzTsiUPmIh9G7MbbRq6d6KfGO264PUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RKLaIxXs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvJngueU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA461606A683
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 08:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA461606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RKLaIxXs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvJngueU
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5twhn026800
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 08:05:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=thAKtyLJ1xt
	1cn3EYJQEgEGx0Mj3/yhi3v6hZrT+a9I=; b=RKLaIxXsDP0/Zr0YYzwCqIAAvv8
	fBfdTWHW/zIhYjvbYlo6TVsBAvsGPRrX4E6CB7zi5bMMuRGmu751KpaChokUIwPJ
	XjCRJxH8Dr8nBU0lgx9fp4xIKDIj/zNcjDXFfMvfwBZ9XN+TxbM0RHiTtgKwS0Wc
	wMnkGW/307jk+eoVvVGu3PQPQ7rVh8unwgh9d7968KNV6pIKpX7N5AhQ2wiufc6f
	lXndOeTeF1VjpBe2eCHycUAaAVGqoM/nYY2LGIeamIUOGcWVqzbbt1iKuKbGhR6a
	BOUyDM9ZPWdTGBQGJvuSu3KTmXvuRLzf1YtWA5v+vnbnEBfPDV4AmlOVNCw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7grpk6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 08:05:49 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso4328184a91.1
        for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 00:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798704348; x=1799309148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thAKtyLJ1xt1cn3EYJQEgEGx0Mj3/yhi3v6hZrT+a9I=;
        b=VvJngueUk2q0wJesJ47kYzQsh7vp0I781Em0y1tGxoJuTOEzxfRevj/+AEu6kvPIuM
         4f39IdNzYICYrw2AXWXw4l5dw+/BAwVR+WL0VZH/VrbBDAgfkMTdpbmbB0UsmseNIKb9
         MFeyfzTvaRGNNSDMBDmdmdSya2bsT7gA4qhsnUY4mTKZXT3xTatmm9HFyV2yfRl2klaT
         a8MN6JoHcJUNmoZsUSQqVq1YZIYCG7c1pL+qiXPwuFDnDDoSrBnaOqBvzj6fYo+bfXKG
         YTG9CyONe3AagfsFIsyX0kJfXx2CVLLj1dBbYG9F8gWuqVKAfqIEeZHR5pil/+jb/HJ/
         Mvyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704348; x=1799309148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thAKtyLJ1xt1cn3EYJQEgEGx0Mj3/yhi3v6hZrT+a9I=;
        b=06/CAJh2BMB6Y1bano5rfHNm2VDRpeUu1PL9S5z7YrrM6SudafkdbJjucxI2X2OqI2
         mmFfVaWg4GrexXASZ3OOmAuq3cCQAnZNCtih7OMDvGz8T7SaTLU/YBpNoYCSXyhaPemv
         Z3uG7lN8cgSgzoql+xxRaBxDqQLuVoPS7Hr5n00zgUDXIX9ihFpcH6YmcqdPCIOajWxJ
         W0p8x997OTbGs7iHDnNM7ZV3URD7nMI6lO26ksISiAp+a0Q0WpaES0crrjChzFICvRYY
         oCam3l++vWGZwFB9ARlmfFOQNxxq7hHhx6hmiXT/YrAtULZ5ZKaioc5Z8zMngqjsvsMQ
         6S2w==
X-Forwarded-Encrypted: i=1; AL+hErFeV+a+FCNkvkA5vde7x4P33vuSd4eIVvatHtxnjmuiA/dUPwkbK9KlEn5W9nrJW5IuFExH9u2z9aKY@vger.kernel.org
X-Gm-Message-State: AB4q+uFqsuZJwZRY8TFEq0NE3MzB1gBhJlqpEf5Hfs7M+Xis2U/BEYK6
	K3thf7bkrUAAI6LPpOPgj8K61i2uy/KteEPnuVnMsPhrd5sj+LZDCMEkANfX/vljMisg0kxQJz6
	1xNV2M1LbWPxcwa98EMm7akIUXvB/7cbs0zf7JRzg4PTLqGFaVMGb/sRK87JgmcsP
X-Gm-Gg: AZFdTZe/SVv7U2HyJfO3C2Ss/VUhAnYMoU32yUD3zY2rlcBvZVQHQSPFtpRz03Cc6wP
	qvH+eD8p9oFgVHQurKrOpLbm0jkGxkM4csD4iPYCkPNeHdbIwGxK0uQ1V4jC1ZSsZmMPU0El8hM
	sHDoG6ChhdXGQNTCbMSCSdNvoPs+D1HTh2eEmUWzp8VvVac18c3/RetQV7xZGsFfvY90JiKt8jp
	xJiHX57J82m6ReVQFEzdNMBAfTAgBOgpkm7gnaW6yx4vIDAOtSsM/qDceLHvliSziYfCSNu/NCT
	W+EnjN1b1yfgoeVxFJ9YRqiofLxFfq1FLs5uP4CA2ReyU0faB63klvpOhXCy0SbtKt3URr3KRh1
	QoZaHC1IvHgvCotTxn8ovlhqHWEh7BSlMFqWhy+Smns1x6WiCwBDp9S+9lg8H20AZ4WowNCbHxU
	50yTvwN9jCJGFZhu1cxuY=
X-Received: by 2002:a17:90b:5550:b0:3bc:20b:323b with SMTP id 98e67ed59e1d1-3bc020b3384mr18324299a91.23.1798704348223;
        Thu, 31 Dec 2026 00:05:48 -0800 (PST)
X-Received: by 2002:a17:90b:5550:b0:3bc:20b:323b with SMTP id 98e67ed59e1d1-3bc020b3384mr18324277a91.23.1798704347679;
        Thu, 31 Dec 2026 00:05:47 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm26437748b3a.4.2026.12.31.00.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:05:47 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v3 3/3] pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power collapse
Date: Thu, 31 Dec 2026 16:05:20 +0800
Message-ID: <20261231080520.2256719-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
References: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX9SwAcSLdMIgC
 0iVpXS7kblBuJCbIDESW1oO3UfBZo404OP9kiRM/uK6bd3BWHAqTwC+SMLBSWks2sL800y9Ynlc
 y57rchp0pASKhXAG2VE75+SOCQQvnIs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX9emu9W5Z8kpz
 0Wl5+tbsgNKl/XDVd2sWXwhfitHrmWBt5yhuE4fJ0QJb9P70c6VQePhH2azvATQ8UwYjysmqnTc
 44z80AxrRVwIyPSTjf/rOOjkYsoiSXxedEGK6byX2gvoFRfUWVAg5ehjapRJ4qP6V745VzE9CM7
 KVB5Lt4Ww9NblA8BRbCsiJa3vwRUezy8Nq4/NeW4vif6t/TNjyUvgcU7lFx8uufqe1Iw+wIUSVM
 2AEOm8zhvIcAWOJzorhCRsssPhl6afoOoIjCT0EIrGSVV30dnF3nXMAyGGNnGS8Shnwm8LZ3tIX
 rAPH2FjobU13sQ8AIvg93hhkABucYIHLmUDBBGeyD7oB9hGuB6CQ5vlTtQmA/FLJ5sz5uYVOQGS
 cQTw4jB2EPWB/o7lk1EHen5iA9CPnm7pjQVNyLyYBBr82zHxPbzhpeP28l6vx989DwSwNZSkDTT
 T02ePpiVj7h8XdWiJzA==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b360cdd cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=p_4j4v65j4RaC9jSUEAA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: Qu1xUum5aEu5Ah1ndoD1RhORCiBJ_-wR
X-Proofpoint-ORIG-GUID: Qu1xUum5aEu5Ah1ndoD1RhORCiBJ_-wR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310031

The LPASS LPI pin controller loses its register contents when the LPASS
is power collapsed, which happens whenever the audio DSP is stopped or
restarted, leaving the pins in their reset state. On the Lenovo Yoga
Slim 7x, this disconnects the speaker SoundWire buses and holds the
WSA884x amplifiers in reset, so the speakers stay silent after an ADSP
restart.

Keep a copy of the programmed pin configuration, value and slew rate
registers, base register updates on it, and write it back when the
registers no longer match it. For the slew rate registers, which are
shared between pins, only keep the fields set through this driver.

Check the registers on runtime resume, which the consumers trigger
through their device links before they resume themselves, and, for a
pin controller that stays active across the restart, from the LPASS SSR
notification once the DSP is back. The pin registers stay accessible
while the DSP is down.

As the runtime PM callbacks now take the lock, initialize it with
devm_mutex_init() before enabling runtime PM, and take it in runtime
suspend as well, so that system sleep can't turn the clocks off under
the SSR notifier. Depend on QCOM_RPROC_COMMON when it is enabled, for
the notifier.

Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
during playback and while audio was idle.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/Kconfig             |   1 +
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 295 ++++++++++++++++++++---
 2 files changed, 266 insertions(+), 30 deletions(-)

diff --git a/drivers/pinctrl/qcom/Kconfig b/drivers/pinctrl/qcom/Kconfig
index 707067b9251f..c2661b7f0514 100644
--- a/drivers/pinctrl/qcom/Kconfig
+++ b/drivers/pinctrl/qcom/Kconfig
@@ -57,6 +57,7 @@ config PINCTRL_LPASS_LPI
 	select GENERIC_PINCTRL_GROUPS
 	depends on PM_CLK
 	depends on GPIOLIB
+	depends on QCOM_RPROC_COMMON || !QCOM_RPROC_COMMON
 	help
 	  This is the pinctrl, pinmux, pinconf and gpiolib driver for the
 	  Qualcomm Technologies Inc LPASS (Low Power Audio SubSystem) LPI
diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index f4237cc357a5..746fc02e1f19 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -20,6 +20,7 @@
 #include <linux/pm_clock.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
+#include <linux/remoteproc/qcom_rproc.h>
 
 #include "../pinctrl-utils.h"
 
@@ -40,6 +41,26 @@ struct lpi_pinctrl {
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
 	/* Pins in gpio-reserved-ranges, possibly protected by the firmware */
 	DECLARE_BITMAP(reserved, MAX_NR_GPIO);
+	/*
+	 * Values programmed into the pin and slew registers. The LPASS loses
+	 * its register contents when it is power collapsed, e.g. across an
+	 * ADSP restart, so these, and not the registers, are what updates are
+	 * based on. Protected by the lock.
+	 */
+	u32 cfg_shadow[MAX_NR_GPIO];
+	u32 value_shadow[MAX_NR_GPIO];
+	DECLARE_BITMAP(cfg_valid, MAX_NR_GPIO);
+	DECLARE_BITMAP(value_valid, MAX_NR_GPIO);
+	/* The slew registers are shared, only restore the fields set here */
+	u32 slew_shadow;
+	u32 spare_1_shadow;
+	u32 slew_mask;
+	u32 spare_1_mask;
+	/* The clocks are on, so the registers can be accessed, under the lock */
+	bool clocks_on;
+	/* Restores the pins after an audio DSP restart */
+	struct notifier_block ssr_nb;
+	void *ssr_cookie;
 	/* A pin was configured, see lpi_pinctrl_hold() */
 	bool pins_in_use;
 	const struct lpi_pinctrl_variant_data *data;
@@ -69,6 +90,30 @@ static void lpi_gpio_write_reg(struct lpi_pinctrl *state,
 			       unsigned int val)
 {
 	iowrite32(val, lpi_gpio_reg(state, pin, addr));
+
+	if (addr == LPI_GPIO_CFG_REG) {
+		state->cfg_shadow[pin] = val;
+		__set_bit(pin, state->cfg_valid);
+	} else if (addr == LPI_GPIO_VALUE_REG) {
+		state->value_shadow[pin] = val;
+		__set_bit(pin, state->value_valid);
+	}
+}
+
+/*
+ * The configuration to update for a pin: what was programmed, as the register
+ * may have been reset since. Called with the lock held.
+ */
+static u32 lpi_gpio_get_cfg(struct lpi_pinctrl *state, unsigned int pin)
+{
+	u32 val;
+
+	if (test_bit(pin, state->cfg_valid))
+		return state->cfg_shadow[pin];
+
+	lpi_gpio_read_reg(state, pin, LPI_GPIO_CFG_REG, &val);
+
+	return val;
 }
 
 static int lpi_gpio_read(struct lpi_pinctrl *state, unsigned int pin,
@@ -172,7 +217,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 {
 	struct lpi_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
 	const struct lpi_pingroup *g = &pctrl->data->groups[group];
-	u32 io_val, val;
+	u32 io_val, out_val, val;
 	int i, pin = g->pin, ret;
 
 	for (i = 0; i < g->nfuncs; i++) {
@@ -188,7 +233,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 		return ret;
 
 	guard(mutex)(&pctrl->lock);
-	lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
+	val = lpi_gpio_get_cfg(pctrl, pin);
 
 	/*
 	 * If this is the first time muxing to GPIO and the direction is
@@ -200,16 +245,18 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 	    !test_and_set_bit(group, pctrl->ever_gpio)) {
 		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_VALUE_REG, &io_val);
 
-		if (io_val & LPI_GPIO_VALUE_IN_MASK) {
-			if (!(io_val & LPI_GPIO_VALUE_OUT_MASK))
-				lpi_gpio_write_reg(pctrl, pin,
-						   LPI_GPIO_VALUE_REG,
-						   io_val | LPI_GPIO_VALUE_OUT_MASK);
+		if (io_val & LPI_GPIO_VALUE_IN_MASK)
+			out_val = io_val | LPI_GPIO_VALUE_OUT_MASK;
+		else
+			out_val = io_val & ~LPI_GPIO_VALUE_OUT_MASK;
+
+		if (out_val != io_val) {
+			lpi_gpio_write_reg(pctrl, pin, LPI_GPIO_VALUE_REG,
+					   out_val);
 		} else {
-			if (io_val & LPI_GPIO_VALUE_OUT_MASK)
-				lpi_gpio_write_reg(pctrl, pin,
-						   LPI_GPIO_VALUE_REG,
-						   io_val & ~LPI_GPIO_VALUE_OUT_MASK);
+			/* Not written, but needed to restore the pin */
+			pctrl->value_shadow[pin] = out_val;
+			__set_bit(pin, pctrl->value_valid);
 		}
 	}
 
@@ -294,9 +341,9 @@ static int lpi_config_set_slew_rate(struct lpi_pinctrl *pctrl,
 				    const struct lpi_pingroup *g,
 				    unsigned int group, unsigned int slew)
 {
-	unsigned long sval;
 	void __iomem *reg;
 	int slew_offset, ret;
+	u32 sval, field;
 
 	if (slew > LPI_SLEW_RATE_MAX) {
 		dev_err(pctrl->dev, "invalid slew rate %u for pin: %d\n",
@@ -320,12 +367,38 @@ static int lpi_config_set_slew_rate(struct lpi_pinctrl *pctrl,
 	if (ret < 0)
 		return ret;
 
+	field = LPI_SLEW_RATE_MASK << slew_offset;
+
 	mutex_lock(&pctrl->lock);
 
-	sval = ioread32(reg);
-	sval &= ~(LPI_SLEW_RATE_MASK << slew_offset);
-	sval |= slew << slew_offset;
-	iowrite32(sval, reg);
+	if (pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG) {
+		if (reg == lpi_gpio_reg(pctrl, group, LPI_GPIO_CFG_REG)) {
+			sval = lpi_gpio_get_cfg(pctrl, group);
+			sval = (sval & ~field) | (slew << slew_offset);
+			iowrite32(sval, reg);
+			pctrl->cfg_shadow[group] = sval;
+			__set_bit(group, pctrl->cfg_valid);
+		} else {
+			sval = ioread32(reg);
+			sval = (sval & ~field) | (slew << slew_offset);
+			iowrite32(sval, reg);
+		}
+	} else {
+		u32 *shadow = g->slew_base_spare_1 ? &pctrl->spare_1_shadow :
+						     &pctrl->slew_shadow;
+		u32 *mask = g->slew_base_spare_1 ? &pctrl->spare_1_mask :
+						   &pctrl->slew_mask;
+
+		/* Keep the fields set here even if the register was reset */
+		sval = ioread32(reg);
+		sval = (sval & ~*mask) | (*shadow & *mask);
+		sval = (sval & ~field) | (slew << slew_offset);
+		iowrite32(sval, reg);
+
+		/* Only this pin's field, the others may not be set here */
+		*shadow = (*shadow & ~field) | (slew << slew_offset);
+		*mask |= field;
+	}
 
 	mutex_unlock(&pctrl->lock);
 
@@ -397,7 +470,7 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 		lpi_gpio_write_reg(pctrl, group, LPI_GPIO_VALUE_REG, val);
 	}
 
-	lpi_gpio_read_reg(pctrl, group, LPI_GPIO_CFG_REG, &val);
+	val = lpi_gpio_get_cfg(pctrl, group);
 
 	u32p_replace_bits(&val, pullup, LPI_GPIO_PULL_MASK);
 	u32p_replace_bits(&val, LPI_GPIO_DS_TO_VAL(strength),
@@ -613,6 +686,9 @@ static int lpi_build_pin_desc_groups(struct lpi_pinctrl *pctrl)
 	return ret;
 }
 
+static int lpi_pinctrl_ssr_notify(struct notifier_block *nb,
+				  unsigned long action, void *data);
+
 int lpi_pinctrl_probe(struct platform_device *pdev)
 {
 	const struct lpi_pinctrl_variant_data *data;
@@ -669,6 +745,14 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	if (ret < 0 && ret != -ENODEV)
 		return ret;
 
+	/*
+	 * Taken by the runtime resume callback, so it must stay valid until
+	 * devres has disabled runtime PM.
+	 */
+	ret = devm_mutex_init(dev, &pctrl->lock);
+	if (ret)
+		return ret;
+
 	pm_runtime_set_autosuspend_delay(dev, 100);
 	pm_runtime_use_autosuspend(dev);
 	ret = devm_pm_runtime_enable(dev);
@@ -698,31 +782,31 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	pctrl->chip.label = dev_name(dev);
 	pctrl->chip.can_sleep = true;
 
-	mutex_init(&pctrl->lock);
-
 	pctrl->ctrl = devm_pinctrl_register(dev, &pctrl->desc, pctrl);
 	if (IS_ERR(pctrl->ctrl)) {
-		ret = PTR_ERR(pctrl->ctrl);
 		dev_err(dev, "failed to add pin controller\n");
-		goto err_pinctrl;
+		return PTR_ERR(pctrl->ctrl);
 	}
 
 	ret = lpi_build_pin_desc_groups(pctrl);
 	if (ret)
-		goto err_pinctrl;
+		return ret;
 
 	ret = devm_gpiochip_add_data(dev, &pctrl->chip, pctrl);
 	if (ret) {
 		dev_err(pctrl->dev, "can't add gpio chip\n");
-		goto err_pinctrl;
+		return ret;
 	}
 
-	return 0;
-
-err_pinctrl:
-	mutex_destroy(&pctrl->lock);
+	pctrl->ssr_nb.notifier_call = lpi_pinctrl_ssr_notify;
+	pctrl->ssr_cookie = qcom_register_ssr_notifier("lpass", &pctrl->ssr_nb);
+	if (IS_ERR(pctrl->ssr_cookie)) {
+		dev_warn(dev, "failed to register for audio DSP restarts: %ld\n",
+			 PTR_ERR(pctrl->ssr_cookie));
+		pctrl->ssr_cookie = NULL;
+	}
 
-	return ret;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(lpi_pinctrl_probe);
 
@@ -731,16 +815,167 @@ void lpi_pinctrl_remove(struct platform_device *pdev)
 	struct lpi_pinctrl *pctrl = platform_get_drvdata(pdev);
 	int i;
 
-	mutex_destroy(&pctrl->lock);
+	if (pctrl->ssr_cookie)
+		qcom_unregister_ssr_notifier(pctrl->ssr_cookie, &pctrl->ssr_nb);
 
 	for (i = 0; i < pctrl->data->npins; i++)
 		pinctrl_generic_remove_group(pctrl->ctrl, i);
 }
 EXPORT_SYMBOL_GPL(lpi_pinctrl_remove);
 
+/* The bits lpi_gpio_set_mux() and lpi_config_set() program */
+#define LPI_GPIO_CFG_MASK	(LPI_GPIO_PULL_MASK | LPI_GPIO_FUNCTION_MASK | \
+				 LPI_GPIO_OUT_STRENGTH_MASK | LPI_GPIO_OE_MASK)
+
+static u32 lpi_gpio_cfg_mask(struct lpi_pinctrl *pctrl, unsigned int pin)
+{
+	const struct lpi_pingroup *g;
+	u32 mask = LPI_GPIO_CFG_MASK;
+
+	/* Some variants keep the slew rate in the configuration register */
+	if (!(pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG))
+		return mask;
+
+	g = lpi_pin_group(pctrl, pin);
+	if (g && g->slew_offset != LPI_NO_SLEW)
+		mask |= LPI_SLEW_RATE_MASK << g->slew_offset;
+
+	return mask;
+}
+
+static bool lpi_slew_lost(struct lpi_pinctrl *pctrl, unsigned int reg,
+			  u32 shadow, u32 mask)
+{
+	return mask && ((ioread32(pctrl->slew_base + reg) ^ shadow) & mask);
+}
+
+static void lpi_slew_restore(struct lpi_pinctrl *pctrl, unsigned int reg,
+			     u32 shadow, u32 mask)
+{
+	u32 val;
+
+	if (!mask)
+		return;
+
+	val = ioread32(pctrl->slew_base + reg);
+	val = (val & ~mask) | (shadow & mask);
+	iowrite32(val, pctrl->slew_base + reg);
+}
+
+static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
+{
+	unsigned int pin;
+	u32 val;
+
+	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
+		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
+		if ((val ^ pctrl->cfg_shadow[pin]) & lpi_gpio_cfg_mask(pctrl, pin))
+			return true;
+	}
+
+	return lpi_slew_lost(pctrl, LPI_SLEW_RATE_CTL_REG, pctrl->slew_shadow,
+			     pctrl->slew_mask) ||
+	       lpi_slew_lost(pctrl, LPI_SPARE_1_REG, pctrl->spare_1_shadow,
+			     pctrl->spare_1_mask);
+}
+
+static void lpi_pinctrl_restore(struct lpi_pinctrl *pctrl)
+{
+	unsigned int pin;
+
+	/* As in lpi_config_set(), set the output value before enabling OE */
+	for_each_set_bit(pin, pctrl->value_valid, pctrl->data->npins)
+		iowrite32(pctrl->value_shadow[pin],
+			  lpi_gpio_reg(pctrl, pin, LPI_GPIO_VALUE_REG));
+
+	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins)
+		iowrite32(pctrl->cfg_shadow[pin],
+			  lpi_gpio_reg(pctrl, pin, LPI_GPIO_CFG_REG));
+
+	lpi_slew_restore(pctrl, LPI_SLEW_RATE_CTL_REG, pctrl->slew_shadow,
+			 pctrl->slew_mask);
+	lpi_slew_restore(pctrl, LPI_SPARE_1_REG, pctrl->spare_1_shadow,
+			 pctrl->spare_1_mask);
+}
+
+/* Called with the lock held and the clocks on */
+static void lpi_pinctrl_check_restore(struct lpi_pinctrl *pctrl,
+				      const char *when)
+{
+	if (lpi_pinctrl_lost_context(pctrl)) {
+		dev_info(pctrl->dev, "lost pin configuration %s, restoring\n",
+			 when);
+		lpi_pinctrl_restore(pctrl);
+	}
+}
+
+static int lpi_pinctrl_runtime_suspend(struct device *dev)
+{
+	struct lpi_pinctrl *pctrl = dev_get_drvdata(dev);
+	int ret;
+
+	/* Not while lpi_pinctrl_ssr_notify() accesses the registers */
+	guard(mutex)(&pctrl->lock);
+
+	ret = pm_clk_suspend(dev);
+	if (!ret)
+		pctrl->clocks_on = false;
+
+	return ret;
+}
+
+static int lpi_pinctrl_runtime_resume(struct device *dev)
+{
+	struct lpi_pinctrl *pctrl = dev_get_drvdata(dev);
+	int ret;
+
+	ret = pm_clk_resume(dev);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&pctrl->lock);
+
+	pctrl->clocks_on = true;
+	lpi_pinctrl_check_restore(pctrl, "while suspended");
+
+	return 0;
+}
+
+/*
+ * The LPASS is power collapsed while the audio DSP is down, also when the pin
+ * controller stays runtime active and isn't resumed to restore its pins.
+ * Restore them right away once the DSP is back, before the other listeners
+ * and the consumers run. A pin controller that can't be resumed yet, as its
+ * clock votes aren't restored, restores its pins when it next resumes.
+ */
+static int lpi_pinctrl_ssr_notify(struct notifier_block *nb,
+				  unsigned long action, void *data)
+{
+	struct lpi_pinctrl *pctrl = container_of(nb, struct lpi_pinctrl, ssr_nb);
+	struct device *dev = pctrl->dev;
+
+	if (action != QCOM_SSR_AFTER_POWERUP)
+		return NOTIFY_OK;
+
+	if (pm_runtime_resume_and_get(dev) < 0)
+		return NOTIFY_OK;
+
+	scoped_guard(mutex, &pctrl->lock) {
+		/* System sleep may have forced the clocks off meanwhile */
+		if (pctrl->clocks_on)
+			lpi_pinctrl_check_restore(pctrl, "across audio DSP restart");
+	}
+
+	pm_runtime_mark_last_busy(dev);
+	pm_runtime_put_autosuspend(dev);
+
+	return NOTIFY_OK;
+}
+
 EXPORT_GPL_DEV_PM_OPS(lpi_pinctrl_pm_ops) = {
 	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
-	RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
+	RUNTIME_PM_OPS(lpi_pinctrl_runtime_suspend, lpi_pinctrl_runtime_resume,
+		       NULL)
 };
 
 MODULE_DESCRIPTION("QTI LPI GPIO pin control driver");
-- 
2.47.3

