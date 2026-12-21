Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858872;
	b=M774yhkQzGPkLR4PggkDyQSKs2a1gvWbt67GkAl+2bGfUDvTmKpOC72B08AS0K066uwP
	 5lEYOs6csWcj8RdJ2WY/82tAT0AYq6IG7oavjsbJoMtBNxo83NOToiFSinpb/UpbJ99rK
	 1cUyOYS0ADrS5mOIltrFkfUb3PGuPf4U+iXKoa+pflP5YxgqrWMb81dg5wW5k4SBrcUuF
	 Kyc3kiRstKIVKybJrC+CQZefyseS3mTMc/O4Z/XL1vAn4lyH2VXiNk7RtZaWSDO+0BHLE
	 b72Comw53FBEUwai/zfQBsJM5UTf1jKPsAiew54oJyVNOSLdsVkLJLm+DOVa3YK8ohQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858872;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4vkaLSNq5ZWixgLHd6vYl9UliI30J5Zu8M/moHGCJfw=;
	b=Vke4N9OB8mk2gdq0c7AsGrRmufvnyDdMySh7aBgK+3S9ectNdkxMEoueSdP+1bA3bZ+m
	 pQXCiyxbQCrMX3wwpAPRng1hW8YNyPhqxDXS+Jbd7cXe+4OJQUvZHSTNZJOJ5GFP7m3PJ
	 FgAmBmxFrDyeI1dPD7QERQbuHLMUoI3yRzwJ/p/IWtfTlDsNHcoZQ3U9b0uiA18dkoqom
	 Yf8psB+Wgn2UBgacCPgtF9dlROX685+3NjX2Vcu5EtTtDT2Xe4zdxLmj0Xj+J8Y9tYUWG
	 Qoqgr5r7GGooeWdDEXsU8OXxZnH7j8CLU73eKVA9P26h24JoBoQ6KDLSsuarPbPuStQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAjiqnFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23076606A31A;
	Mon, 21 Dec 2026 13:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAjiqnFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 459ED1F000D9;
	Mon, 21 Dec 2026 13:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858871;
	bh=4vkaLSNq5ZWixgLHd6vYl9UliI30J5Zu8M/moHGCJfw=;
	h=From:To:Cc:Subject:Date;
	b=XAjiqnFGLiBAF7sTqKBM4focYgsHTL3DkCdX/Ta/AjXJzhiPUIE6aw/OtZhH9Lbw6
	 +0UAanWaZQJ5G6ioL16RKEdFlEvbo+oCoBpstVCNqoPR0x2TiyZHZrXUd5hN8sRrXz
	 vwlRJzwHAmsRx9Y+Mn27TE9HoODlig1ZuRQQEh2P7azeEOHatuXmb0062eqQQJTnGK
	 OlUr6/c1VBHJG7PiBnShnEhHZgQT0RQ7BAhvGp9EX7j9snbLQ3vDAg7kqdP1I43HJI
	 9HB6xs3Zy9z5w0YXUD1X3cIlaNL+qSxnoAQZjAvf1UrZ65uNIKPsSv6zNgtxlY/j0x
	 PQUMem5g1/eMQ==
From: Chen-Yu Tsai <wens@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>
Cc: linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Mon, 21 Dec 2026 21:13:56 +0800
Message-ID: <20261221131357.2904549-1-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Commit 04b93ac5f082 ("pinctrl: sunxi: use automatic voltage detection on
A733") writes 0x55555555 (0b01 per two-bit field) to GPIO_POW_MOD_SEL
and SGPIO_POW_MOD_SEL, following the field descriptions in sections
18.14.6.1 and 18.14.7.20 of the A733 User Manual.

However, those register field descriptions contradict both the hardware
reset defaults (0x2 / 0b10 for every bank in sections 18.14.6.1 and
18.14.7.20) and section 18.14.4 ("Configuring Group Withstand Voltage"),
which states that the GPIO groups default to adaptive mode and that
"In adaptive mode, each bit is set as 10 in GPIO_POW_MOD_SEL."

Hardware testing on a Radxa Cubie A7A (discovered while debugging eMMC
initialization failures with a coding agent) confirms that 0b01 actually
forces 3.3 V mode rather than automatic detection:
- On 3.3 V banks (such as PH for RGMII on Orange Pi 4 Pro and Cubie A7A),
  0b01 worked by coincidence because it matched the 3.3 V rail.
- On 1.8 V banks (such as PC for mmc2 eMMC on Cubie A7A), 0b01 and 0b11
  leave the pads in 3.3 V withstand mode, causing high-speed signal
  degradation and eMMC initialization failures (-84 / -EILSEQ at 50 MHz).
- Writing 0b10 (0xaaaaaaaa) enables adaptive mode as intended, restoring
  1.8 V eMMC at 150 MHz 8-bit HS200 while keeping 3.3 V banks (SD card
  on PF and RGMII Gigabit Ethernet on PH) working simultaneously.

Write 0xaaaaaaaa (0b10 per bank) instead of 0x55555555 for
BIAS_VOLTAGE_PIO_POW_AUTO. Hardware-tested on Radxa Cubie A7A (A733).

Fixes: 04b93ac5f082 ("pinctrl: sunxi: use automatic voltage detection on A733")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Another case of the user manual being wrong.
---
 drivers/pinctrl/sunxi/pinctrl-sunxi.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
index 3b48c214add8..16d70a0fba58 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
@@ -1680,9 +1680,13 @@ int sunxi_pinctrl_init_with_flags(struct platform_device *pdev,
 	if (IS_ERR(clk))
 		return PTR_ERR(clk);
 
-	/* Select auto (01) for every bank, including shared VCC-IO. */
+	/*
+	 * Select auto (10) for every bank, including shared VCC-IO.
+	 * The manual's register definition is wrong. Follow the value
+	 * given in the "Power Configuration" section instead.
+	 */
 	if (desc->io_bias_cfg_variant == BIAS_VOLTAGE_PIO_POW_AUTO)
-		writel(0x55555555, pctl->membase + pctl->pow_mod_sel_offset);
+		writel(0xaaaaaaaa, pctl->membase + pctl->pow_mod_sel_offset);
 
 	/*
 	 * Seed the output latch shadow from the hardware so pins the
-- 
2.53.0

