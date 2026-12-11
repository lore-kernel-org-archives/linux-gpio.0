Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993778;
	b=R/3KMK3YP0wwW81/IOA1FGnCmLxf8wsbT2gPlDeewcmg24SO9GnrJeyhJEkXPr6czGNm
	 cWI0YYZikihtsyJ73WwmsgbH6ROe7wmS6Gru6fxgrm8Q3hueEOTEVk3m0r49wfuV/Jv1l
	 4Dncd6sNyTG7ITUSRDM/c+HH6ktVqlGpL+Iuf/XD+FMUHprlm51rLbtnn5ozltp0TQi7I
	 gyuKKd4spr2F51dzRsRoe1LFn8WMG+MvnxQjNFHBUMcIngFnUz55/3d+jwRwRVdnZXUQq
	 axMAmeeiV5Va69heWhZatd9Ezu+2gTwYPfb008tPRZl3ncCFRy7C6qmKJG7sId09/sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ja5NseB2SCVUe3/EhR5spHWkhI+6kql889JaD/Qir5k=;
	b=DLrGzYq5xf8COQAH1+fnSf+FsmMAaZMBf10P80x70sByyfSXLLDdmWV5SMmVyMnNX1W3
	 HxsJctZFXO1cViKVLRv5g6cOkJ/15DzTWhATB7z1w1CJdOUqui/j2WvWCIT1v+Tubzq2O
	 6hL+ToZ06q+V/QIbjfTNRkm2dquoy0h8Gh5qWidK38kV8x8usH71UG4f4bXSVe4T/tyFF
	 Rgf/jA2K/Lo7D8XzBHrueKF/9AW6eGq+Io8dQI1SengojAAXwEcOn4cC70MruYCWVMkRP
	 9rTKwUbnlIMW6xL99qFiUX6GKB74yR9aOsMJRY6niH/+k+FLdjm4kzMiXqq/exBf+GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1p2WmJb;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569B4606A6A4
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 12:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569B4606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1p2WmJb
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0621eec70so7932495ad.2
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 04:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993768; x=1797598568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ja5NseB2SCVUe3/EhR5spHWkhI+6kql889JaD/Qir5k=;
        b=F1p2WmJbtw0/u4P0rx64qp4+fgkjVCdfuqDqF2tvS0EAtnOg5k/D44R0fBWFOwfoqj
         VkomE2V3ViT/fV9Hp7BcuhA0JBWPRdEt3PDKSwjSaRTHKQk0ai7v/W7/cnf2ng09zytP
         PzjLbbjt94P32bi3J1BVGVvkhOq57FVQS9pVrOavBLGivAfRkV9Q0meLP1YpXEhWepcx
         5B7jnisd8FMganVr704j1TCL/5OT6Z5xNaFtoRMBqRMbTImnj2xarCcV7IV93KIcjlRr
         fgqpnedjBKKnPv+IGuFyXjfYunNCD7QGVQHwLyyzGnLvZo9QThqI/lm5eeOpk80mMNmd
         9kAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993768; x=1797598568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ja5NseB2SCVUe3/EhR5spHWkhI+6kql889JaD/Qir5k=;
        b=Vx4U4cETo8v8Q6U3mI1lt9/1HjyxLQloxx1OEXG0DwETjhV9ax1dT+/hl9qWG+mNmK
         pq13fHRFmZPFeP/UBneDLCHn1M9P+guZV7t5V8OwYnwbtiHFD4YBMH1TJGUBMOWXtkD5
         L+f04YnZGCHpBvQV4VZAmTG9fc4LvvAJ6jvdNUhkXJABdEx0EV/cTcSUvVqcAwktKLHz
         l4XL31XNoWYUZfmueFwamHVwQ2RpSfgkeIVlc1zXRNbVVr+d95bgeCMsLiw0UwVNbeOG
         E6V4lDN+4QAg1CXU2JajJvmqk0lIWGGhrV5FkZBZB0uUHXcOV9+ryVOj0WYTJSRd9aIQ
         Bu4A==
X-Forwarded-Encrypted: i=1; AL+hErF6l8+yL6lW4+U4/KqNlKhXhKuqqnxMhgFJbNUvxZtohOfMWzsRVMfHxq0dRDQRRFNQPTQH9trGah4P@vger.kernel.org
X-Gm-Message-State: AB4q+uEK1MsB9Z9wEOko8RCg17j9EFIhC9CD3Ah7tuQvq+9wWVXrZjtS
	YZ4+vzm/7wG9LKQkqHHUZ/ww7DtATTo8JFJ/pa+stW7gx2EOlhQwEspX
X-Gm-Gg: AZFdTZdYMyIjuecmJdvCWr5xnkMc0S9rZ+OXUSCAlx+XecAlR+/L5DCnV5qVps2ny72
	iqJjmPk3vxZL53scRvepGo7CxJCiqJOF14SlyAnExldVRKFO4sN+vsmEM9aDkAKtr68nkUHDWTX
	OG+htbChtS9Y2UIScukciZjCCIZWFYKrc4kJ47S61F9xo+Blt3KEPgMXVC7UocMwm89bDoiFqYm
	zdBNBpW/nz12ZperDQvmqP0UYFNOUxuZa2953cXAxPHSuk+wiP9St76p6BKORAZiI24OYGuE375
	7hJyvIi47Uz9ktWDO8whXHfHUyTb5jq8GKRQaQV1t6mKPs+jTaRFz1f+GfiiSHXHMlzTcrt3uIx
	PkUqLJ5qy27rvj3DmU3c1z2dk6KDDJ3bL/pSC/zVkkBjz7AEJCAv5/7CIdkmyxCUfW/DXB6yOXR
	EUXjcwAIuLshvIgh1Dix3XdCOs7iNCsJEf4uAajJRzjPRYuZ3Q3wl3pKpCdFF0FpfRstxvMupXE
	SV0maf5q3t6pYkVqO9ID2TnY4UmvokTkVKNLoPZ5zEVzKaVTbfPLITI2pJGUv21OEud+VLpbl4f
	rFIM+Kkz80Olivi8PJf++HZIbGDaRcmFHzRnVMq8yKVQONOeIT4=
X-Received: by 2002:a17:903:2c6:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f47b9fba26mr28312115ad.28.1796993767592;
        Fri, 11 Dec 2026 04:56:07 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9909d8sm17664545ad.29.2026.12.11.04.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:56:07 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Fri, 11 Dec 2026 20:55:32 +0800
Subject: [PATCH v6 3/3] pinctrl: upboard: add device id INTC1055 & INTC1057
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
Message-Id: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-3-fbc3c9808073@gmail.com>
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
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
 drivers/pinctrl/pinctrl-upboard.c | 92 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctrl-upboard.c
index 4df4a9e20e5d..0f8ec9213b09 100644
--- a/drivers/pinctrl/pinctrl-upboard.c
+++ b/drivers/pinctrl/pinctrl-upboard.c
@@ -928,6 +928,58 @@ static const struct upboard_pinctrl_map upboard_pinctrl_map_upxadlp = {
 	.nmaps = ARRAY_SIZE(pinctrl_map_upxadlp),
 };
 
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
+};
+
 static const struct dmi_system_id dmi_platform_info[] = {
 	{
 		/* UP Squared */
@@ -945,6 +997,46 @@ static const struct dmi_system_id dmi_platform_info[] = {
 		},
 		.driver_data = (void *)&upboard_pinctrl_map_upxadlp,
 	},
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
+	},
 	{ }
 };
 

-- 
2.43.0

