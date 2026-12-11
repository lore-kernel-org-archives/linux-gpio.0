Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979792;
	b=Dz4mGVGwfFJ8v3eLyhRY8NVGfrAQAr1gz65kqCNBuRmvmetT8LU3GMNCrsEsEqtzpGmu
	 wyU5I6/eq6fCtlufn/c9cIAutQL6m97EYqPHh6+3UlE+IRQUbIGh+QgHVCG8juCadOAfo
	 a/Vxu0d6cUO9kssmZ0QQhz51R0etDBe1w3r4D8AsXgYYGPbQ6z2PS8u1aKPcRmGD6cgWe
	 TzuPLdxKpvIkggSx6pDuBDth9Iglyf6RADrzdiwK7DRAzJN5/RtlEVb1oMpKg079lbYup
	 Ubq1/k7KuPH3fhbO29mYncujR565x8SpkOff12gTsc+OAElQdneBiTaSn4MUMiw3lpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979792;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=41ezqo8T2ww4d9E/UgGEzyfJyy4f0d7iSwA/soWmtEw=;
	b=zSTkeM1b68Dq7OHyua6fBxGyUZFO6AqKRD9OQNE+hLA3qjWSDrMM8frkwxc90nUKaZnw
	 vZ9ick4FBzS43WQBeFs0JsFJhMbF8Luqd+fZ/O7kvjLySTOXNfNagbfWa2BmBQu/M9827
	 xlMW5CnCh/cOPoEznVa2i+OI0a+eIe021u7j3TCtF03ZohJiaIQ//xeBplzlNP/i2u+Qk
	 f5RWnyHy/uhVjIXoSSUC2H3GWYCfeoe5Ov21NCkiQUR3z3BZx7H/KVdD8/dxL7r+bm+AL
	 3PNS+rWLZ1k1oRAUIN+OhFJkrb/xPFQnP7xkc54SGI36CVzroRX8s/jKxz7qzXyYDdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=C2cssDcL;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5360F606A697;
	Fri, 11 Dec 2026 09:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5360F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=C2cssDcL
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id B788D4015B;
	Fri, 11 Dec 2026 20:02:57 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796979777;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=41ezqo8T2ww4d9E/UgGEzyfJyy4f0d7iSwA/soWmtEw=;
	b=C2cssDcLbronQEoFlEUDzAKPMyhz1blQNQvOOT+agyD/eP+Tudu8xtCLe3n4ZgszRnTOwn
	d5gxC730a5sElUYzhhZCOaJlKxJ9H60ZWxhvFDfkdizibrk9fVShnb141U10j3oKAN7wEu
	KhsEMva3SI4L8sdaRolZD2FIFOdo0cY2gW7q8oP6jWYdTCyZc9bqcrEed/JByYC1BzPDaw
	fniiPbbmJIrp6IZCeN5dxgDI7V5KHHZ0tC6NqWAUt5mcJ43dU48sX2RfpGAwRxeh2Jr5q8
	lVzW7jrIzQCgie9R57AxOfJA7Hbk8F8FM/5hRqsSH5v48Mo0F4g2FOmt7h8HIQ==
X-GPT-Reason: legitimate; the email is a technical software patch
	submission containing a code diff for a Linux kernel driver (sunxi
	pinctrl); the sender (alastair@d-silva.org) matches the personal
	address list provided in the context; the content is highly specific
	to hardware engineering (OrangePi 4 Pro, Allwinner A733, register
	layouts) and contains no marketing, urgency, or phishing indicators;
	no external URLs are present, and the "Signed-off-by" line confirms
	a standard developer workflow.
From: Alastair D'Silva <alastair@d-silva.org>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH] pinctrl: sunxi: use new disabled mux value on NCAT3 controllers
Date: Fri, 11 Dec 2026 20:02:57 +1100
Message-ID: <20261211090257.3110337-1-alastair@d-silva.org>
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

NCAT3 pin controllers (such as Allwinner A733) use 0xf
(SUN4I_FUNC_DISABLED_NEW) as the reset pin mux value, matching NCAT2.

sunxi_pinctrl_irq_request_resources() only checks
SUNXI_PINCTRL_NCAT2_REG_LAYOUT when selecting disabled_mux. On NCAT3,
it compares against SUN4I_FUNC_DISABLED_OLD (0x7), leaves reset pins
disabled, and fails gpiochip_lock_as_irq() with -ENODEV.

Check SUNXI_PINCTRL_NCAT3_REG_LAYOUT alongside
SUNXI_PINCTRL_NCAT2_REG_LAYOUT so reset pins switch to GPIO input
before locking as IRQs.

Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO register layout")
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
Discovery & testing:
Discovered on OrangePi 4 Pro V1.3.2 (Allwinner A733) when requesting an
IRQ on reset-muxed PD9 (HW IRQ 73, PD_CFG1 reset mux 0xf) for the
HYM8563 RTC.

Before:
  gpio gpiochip1: (2000000.pinctrl): gpiochip_lock_as_irq: cannot get GPIO direction
  sun60i-a733-pinctrl 2000000.pinctrl: unable to lock HW IRQ 73 for IRQ
  rtc-hym8563 1-0051: irq 195 request failed, -19

After (arm64 build on OrangePi 4 Pro V1.3.2):
  PD9 switches from reset mux 0xf to GPIO input, locks as IRQ 195
  (sunxi_pio_level, HW IRQ 73), muxes to EINT (0xe), and rtc-hym8563
  probes cleanly.

 drivers/pinctrl/sunxi/pinctrl-sunxi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
index 44495de02573..b33503ebf063 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
@@ -1137,7 +1137,8 @@ static int sunxi_pinctrl_irq_request_resources(struct irq_data *d)
 	muxval = (readl(pctl->membase + reg) & mask) >> shift;
 
 	/* Change muxing to GPIO INPUT mode if at reset value */
-	if (pctl->flags & SUNXI_PINCTRL_NCAT2_REG_LAYOUT)
+	if (pctl->flags & (SUNXI_PINCTRL_NCAT2_REG_LAYOUT |
+			   SUNXI_PINCTRL_NCAT3_REG_LAYOUT))
 		disabled_mux = SUN4I_FUNC_DISABLED_NEW;
 	else
 		disabled_mux = SUN4I_FUNC_DISABLED_OLD;

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.53.0

