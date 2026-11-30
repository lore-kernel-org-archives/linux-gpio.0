Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037989;
	b=eIeCKVEqMQwnOrTXUwwTuhvthnR7Ipx4qPjBjIdL4cAQwSiER1B/BTiCQoNAgjuQ1BJs
	 X3q4+x9HueIWlYUeffDNoYwmIZCrdMgJ/ibmZ+9Y73IEme3aFgjFsUITZyWnmomDZGlaQ
	 YRcB164qVCa74ipuO3lc7yqqgOptW9NiE6+9OXhhz6r35umKJIL7tR382TSNkCjakZozF
	 J5lYPq3tC7J952gJcUcJlIgRZAO5ztUL2fWGCd6zOIIrk2qYdyXSiUoumTrMMRYw0o0IY
	 nadN0/EP4Z/xls2nuSugFwp/ASb9SnwN3k1ESmBvbD0NFjWG7OpKO2CSjUh88+GpbtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+qSR88Cr9s4dsqf/qsJhhmrhR9QLoE4uQ5kKwQYNPKY=;
	b=qub5LRnf27R9xRZIs0u3nZMYoWM64jCRgZ5sS8KQcPsl/pEN7BbYaxex6Kvf/+0HrAtG
	 52S7KRgHqkm6H8ug6dol7GgilOsfDij/qUceT2rXbIqBWjMNyAZNpF6jQAQCjajGpfXpN
	 jL5QJ4TIW82XxpfYGWhS8mMO8SXKZJ+Gnv1HGphL9uui/nfZUAVdhSjZYX/lvLjtWyHz0
	 ro+E8i3ZgFEA2+5SjEgEdoaK9pcwJC/6oc1X101bPYJrItXZ1r2RowDsRJlh65WTnv03X
	 pjvvivydIj+F59/afok2t2f2zIH4w3T5I6okuvkrDCOmNb/xamB5HG5418ptiERvt4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhznyUFp;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB4D606A31C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 11:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB4D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhznyUFp
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso4177895a91.2
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 03:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037988; x=1796642788; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qSR88Cr9s4dsqf/qsJhhmrhR9QLoE4uQ5kKwQYNPKY=;
        b=XhznyUFp/I4rXfXIyfkdcl3vhNrCbsqloZsS+OQk5IB9e1XS4Il5u65H1kdu18yEKk
         2IZJ2/LEQeGRkJauVbYKD9A7a9qinvTV4HaUvrK9BXk2aGna/3D6j4l6o26OE1H+8aas
         nOGBWlFJ8pVwQnad8JbLra2MRbQ0sesl2u3EJJDdh4j+e7aRxrZ0moaplGXCjO7xOrm7
         UkFngMlhUhoAlo469npvfqBmlVxVEk3eimhW2lzUIFl83QHURid2DtzwC75unAu+6FgL
         rrBwFBntriIeXz4P+CGRkShFJHHe6LPVKUtbIfdBZk0f/Qnui4f7kIbHYR79GiuXP1W+
         yLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037988; x=1796642788;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qSR88Cr9s4dsqf/qsJhhmrhR9QLoE4uQ5kKwQYNPKY=;
        b=j2/BF3W4YrBWkMikoIDOls/NEyoV5Zkm0r/7kOVpkTRUbK4PVUC2xJIsTZU4pH9u7P
         Tysctzo/rkspgxE2U+dim6Jw2P+QO4mF2tlng0zxowqCKZ/VmDZz/0OTUy/D06MsErVs
         TxtRoWwyogNLFxPMjWte9jR/H0+RkjRGaVeNy4xnX59P2LTKPvsho+UwScuQA7slgr1h
         geOORCQFRitpmTR0YtcwZENziDgS+VQMpOg7r92x+mWCfdpIbtNdKE1vwbdWLLomdFJJ
         BafXTuwl7gEvg3eoKhEXHTgjdgxVqYbi2Abkk+lvOjnLid1fE+MjmRPIsKR75ZfWXvi5
         MNeA==
X-Forwarded-Encrypted: i=1; AL+hErEBBSGztI2jM5aVjpErax1g5mYYMHMxheTW5jooHlLK610LUpTWxPLMgDeHUQ3v/Sw2Q6LibGDLEAvV@vger.kernel.org
X-Gm-Message-State: APuU4Z/7ffmbdLDgACHEvOM9q7wlLo1vBFVnY9d3jFUjvCr1TEf3Z9xl
	sTpxtKjWNHeh8b8zZefZT1al/gibeZTKTVVLc17T5OBGZtzkses5rl5c
X-Gm-Gg: AZFdTZcXRUJfyJbCj10hYd2Pwf0MctigiOPle61++1NGYGWmp2he6SYGysX/0dz9eGZ
	XGqTKpA7EjpoUhK4iu/BnopIAhdj+DuwCIbbBgZlH+6A882bZLAT114cE1nlPTYrCrtMP9+3UWo
	MCMqJSpQRhEK8MufOAEYCL+RW5VzHHYT6Gi97nHq44JycegKNEROhDSFTKz+EiZUVsNp9/d8Dur
	Df6FVDo0m/Im69/DG9BBwrVpTdjdRgb7/LwEPd0tc1b4d24UP+YcHlDJDcBXhlIG9iErMxQRUI9
	zNmEzrwDTEof1eBHJmJ9VKXZXvladiibJp2kaCm+YzfWgSd384su1BxEeXLpT5pgTBmjFqiqhwN
	nlc9qX4iIwX2EpthnBa2HlGfNzYm65QOD3lXs57GyhrCmZlZsfU7O0rOjeyR1rHIoct4u2zBEOr
	gh5GF59/ozDeC/0TFj91s3AEXt+ZnARqrcBuzCzl/yQctLdisCB1bG/Rc5TG+FSJEmQ2wFuSzLd
	fk/l6EqRCxwhqwpFzeD7J095Wosh5Aw1+JjhkAXRD2nnB7SrVEk78ys+hbofpHeznrP1Jm24EoV
	M1YSdRhqiSHKtbdwo5icAhH1FU529g==
X-Received: by 2002:a17:90b:3c11:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b41c97bc96mr33452625a91.58.1796037988165;
        Mon, 30 Nov 2026 03:26:28 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:26:26 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 19:25:38 +0800
Subject: [PATCH v5 5/5] pinctrl: upboard: add device id INTC1055 & INTC1057
 & INTC105E based UP boards support
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-5-2ca1440b4e5c@gmail.com>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>
X-Mailer: b4 0.13.0

Add support "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
"UP Squared i12","UP 7000" and I2C/PWM/UART/SPI pins mapping data.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/pinctrl-upboard.c | 102 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 97 insertions(+), 5 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctrl-upboard.c
index bb0fd404f2b2..0f8ec9213b09 100644
--- a/drivers/pinctrl/pinctrl-upboard.c
+++ b/drivers/pinctrl/pinctrl-upboard.c
@@ -915,7 +915,7 @@ static const struct upboard_pinctrl_map upboard_pinctrl_map_apl01 = {
 	.nmaps = ARRAY_SIZE(pinctrl_map_apl01),
 };
 
-static const struct pinctrl_map pinctrl_map_adl[] = {
+static const struct pinctrl_map pinctrl_map_upxadlp[] = {
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "i2c0_grp", "i2c0"),
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "i2c1_grp", "i2c1"),
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "pwm0_grp", "pwm0"),
@@ -923,9 +923,61 @@ static const struct pinctrl_map pinctrl_map_adl[] = {
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "ssp2_grp", "ssp2"),
 };
 
-static const struct upboard_pinctrl_map upboard_pinctrl_map_adl = {
-	.maps = &pinctrl_map_adl[0],
-	.nmaps = ARRAY_SIZE(pinctrl_map_adl),
+static const struct upboard_pinctrl_map upboard_pinctrl_map_upxadlp = {
+	.maps = &pinctrl_map_upxadlp[0],
+	.nmaps = ARRAY_SIZE(pinctrl_map_upxadlp),
+};
+
+static const struct pinctrl_map pinctrl_map_upsadlp[] = {
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "i2c0_grp", "i2c0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "i2c1_grp", "i2c1"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "pwm0_grp", "pwm0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "ish_uart0_grp", "ish_uart0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "ssp2_grp", "ssp2"),
+};
+
+static const struct upboard_pinctrl_map upboard_pinctrl_map_upsadlp = {
+	.maps = &pinctrl_map_upsadlp[0],
+	.nmaps = ARRAY_SIZE(pinctrl_map_upsadlp),
+};
+
+static const struct pinctrl_map pinctrl_map_upadln[] = {
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "i2c0_grp", "i2c0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "i2c1_grp", "i2c1"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "pwm0_grp", "pwm0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "uart0_grp", "uart0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "ish_spi_grp", "ish_spi"),
+};
+
+static const struct upboard_pinctrl_map upboard_pinctrl_map_upadln = {
+	.maps = &pinctrl_map_upadln[0],
+	.nmaps = ARRAY_SIZE(pinctrl_map_upadln),
+};
+
+static const struct pinctrl_map pinctrl_map_upnadln[] = {
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "ish_i2c0_grp", "ish_i2c0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "ish_i2c1_grp", "ish_i2c1"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "pwm0_grp", "pwm0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "uart0_grp", "uart0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "ish_spi_grp", "ish_spi"),
+};
+
+static const struct upboard_pinctrl_map upboard_pinctrl_map_upnadln = {
+	.maps = &pinctrl_map_upnadln[0],
+	.nmaps = ARRAY_SIZE(pinctrl_map_upnadln),
+};
+
+static const struct pinctrl_map pinctrl_map_upxarl[] = {
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "i2c0_grp", "i2c0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "i2c1_grp", "i2c1"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "pwm0_grp", "pwm0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "uart0_grp", "uart0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "spi0_grp", "spi0"),
+};
+
+static const struct upboard_pinctrl_map upboard_pinctrl_map_upxarl = {
+	.maps = &pinctrl_map_upxarl[0],
+	.nmaps = ARRAY_SIZE(pinctrl_map_upxarl),
 };
 
 static const struct dmi_system_id dmi_platform_info[] = {
@@ -943,7 +995,47 @@ static const struct dmi_system_id dmi_platform_info[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
 			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPX-ADLP01"),
 		},
-		.driver_data = (void *)&upboard_pinctrl_map_adl,
+		.driver_data = (void *)&upboard_pinctrl_map_upxadlp,
+	},
+	{
+		/* UP Squared i12 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPS-ADLP01"),
+		},
+		.driver_data = (void *)&upboard_pinctrl_map_upsadlp,
+	},
+	{
+		/* UP Squared Pro 7000 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPN-ADLN01"),
+		},
+		.driver_data = (void *)&upboard_pinctrl_map_upnadln,
+	},
+	{
+		/* UP 7000 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UP-ADLN01"),
+		},
+		.driver_data = (void *)&upboard_pinctrl_map_upadln,
+	},
+	{
+		/* UP Xtreme i14  */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPX-MTL01"),
+		},
+		.driver_data = (void *)&upboard_pinctrl_map_upxarl,
+	},
+	{
+		/* UP Xtreme ARL  */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPX-ARL01"),
+		},
+		.driver_data = (void *)&upboard_pinctrl_map_upxarl,
 	},
 	{ }
 };

-- 
2.43.0

