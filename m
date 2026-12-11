Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997428;
	b=bACNHMhDLO/1VpCA/xJaZ+YDUbRAYs0WKCdXkY4BnZTvFGLYl4/+yi8zjj3IjUkLFaw8
	 ajMGvbPgTOZTNvhWPLE1lITtZmhTMgVZppKaDjNiUF0+SWNGrr4HoWsB4Rezc82m2NJL7
	 GPLOLWxl+Es9sIOAz2kkY03ajvKaEwiTUIR2iVkma+3Hnl+PWF9xIhzdWMnX2Yt52/+dQ
	 JtkJUhwP2nR+0g11scaDKWnXB7hetTgrwJ22D0E9WNIiNOLHju9jq1AkvX17IkAx/ityL
	 i8Bwj0JoMNFGpTH4BRoJYZoe8X+qle58V9t4mcAMoaoqd3r92vzDbakU9015HqyEFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tXDSqjgvm0RgNR5WjoLOJ7JaoglpeBMulPaWFX4qTxM=;
	b=clygVaiTN3YvCpY940j5zsadx1LJ1Hita2Qu11+SDaBpbPkfU1CloVJbQQ9DmG1yMtH9
	 niDZ5p/IFf5FM8YuCA4nLriBSm6WgoeN7aaVPxxtJjek8TP7CieJqWOZuCssAcQvpumwp
	 id40v8aFq4uwCDHWXb34xz60CxAI/BqCP0KWS3HH+qekuAJL/S89mB+txTVADUXiARz65
	 efNB46RlRyMc34F24Uhzosdv2RRqx7TTkkiKTcAORgLMEY77+5ZWBVDEpKQT8MA21LMq1
	 qq/MbxRju5KcRVIeoBNWKywcHxG7JrJQYxqx+tqHcsqRxjs5F7/dUIAjvzhTBSosM5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=qCgwkd8Q;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6FA606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=qCgwkd8Q
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3edaso470739f8f.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 05:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796997426; x=1797602226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tXDSqjgvm0RgNR5WjoLOJ7JaoglpeBMulPaWFX4qTxM=;
        b=qCgwkd8QCY58KruB924gPc7lBw6Z2kTkYJB1g/3zxX+e4s8MkBsv86Br9sEuyzaaQA
         eRrA3nMNxe4wueS1JCQd9+G2lRex4pNmSHpcsT2VW3jEeCTC9fivZimbyrhqHZFHJtbZ
         AnvvCpmGWW1j4FeKHsK0J+uvvJXWBIE5pMyfI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997426; x=1797602226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tXDSqjgvm0RgNR5WjoLOJ7JaoglpeBMulPaWFX4qTxM=;
        b=dr5oANRgsmDLyRjFyYHTbFqq5to+g/tfgRmZ+kcR92ojHUYUe/vJC11dHMcMeHN4m2
         uL6f340PPL/VfwRyAdITprttIlxw6fWs5vDGjHj43xvKHqUx3Q8janFwNEQbV3G8Yhwh
         C5n+V1qORJthOEwLVs819KhrecL4/o94UpbA92IATNcFT6PjbrDu/V6kbmxP5P9Lazyt
         1iiKp3oPRDa1f088tgIQKGEuVdueUj+pmUC9wdxnvKciojG6C/c96D9+VCkXCBmFBdlf
         KZ5LZIDoKGcrNde0O0EflmUN+oAXTvi7Z2I9wq3bGm8hacoJb+ZzTFjN3WBPqphj2aiZ
         mW3Q==
X-Forwarded-Encrypted: i=1; AL+hErHQuXxdFvkDEJPJiQSbi20gyZD5NKu/2z3EQ54Oj7sgACg+mF1xIIV6kokQ17EsMdNrH0R10IpY88M/@vger.kernel.org
X-Gm-Message-State: AB4q+uFOfbThBuvakqseEadwMC6O8rkS3SZN1oXHv5Y4dAE/o3Xvv10N
	lFR2FPLdY0qlUc1INc13p0Gu5QuFJAZKvJIp5+zRDKMtF7PR8iTSrgkmmRJqAff4SVY=
X-Gm-Gg: AZFdTZeXKOHrDt7oKf1WoOZW3DIrN6IHSUOrJvpYODOX9kLTLsiuICRlZ5YflX3liM5
	OycE5drI4SrNnrrm23PozlpMe4Zy+dtbwT1lzbRcSpV2L0/7DKEnTTcStj3QPa8PiSZcT6w3UeM
	N+7zbFEQqdQnNwgIXVO1wqLzodkIoGuhIx41m+E8UbYlawLGmXpRW/Gq4X709KpbWJdvgRsBiJD
	9/Wq3t70VroAxOmv4LnII6W/ckv1ImP1aBT2NQjjejRfxLz8wTllPssurXA5xWx4Xk7FFat1i6I
	koqT6US7bF834SOmFgd5KfVRQEhALPg0zdKFup96epyHSu9AQ1LzixXtF/jmRYDUzp+CSXdCPyp
	X18hlfCIEH9n9A9O8s3d9Ud8hW5xDbeu2crXClre3qSwRexyYcN/bCrjjLWWSSgnKMsivfMOBsV
	O29B8i0FvltrbLWWm9l/3frV+dAHoKKOU/mSLbniABwt6CsKeaMvgn2YdzSxLB1os4KjERcpD65
	M008vjyxnvjNXvhynJH7rGlfC1u9GaZYM0IJrXSQJPv7kF8HcCWCj7Hs9E5D8fx9saJ4v9hSAZb
	EHR2S7EVJykgZLuwrj3DtiOJt5rzkmzak89LK2bdcoqytn1u23G9tZMzoPoeozK3Npc/xe+fZoP
	SCBE5g5HF0aELy56t+h5Qvxkh00NvR7T6yeXIYebTXGzQyt0P68dHS7+k171kKbuZgB90So9sAB
	KRYCRHpc7wRgGo5RpZ7LJCGlQ7Gw==
X-Received: by 2002:a05:6000:2912:b0:4a4:da59:aa60 with SMTP id ffacd0b85a97d-4e3967353d5mr3352735f8f.3.1796997426294;
        Fri, 11 Dec 2026 05:57:06 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:05 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] drm/panel: synaptics-r63353: Fix the reset GPIO polarity
Date: Fri, 11 Dec 2026 14:56:53 +0100
Message-ID: <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
References: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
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

The reset line of the panel is active low, but the driver sets the
GPIO to 0 to hold the panel in reset and to 1 to release it, so it
only works with a device tree that declares the line as active high.

Invert the values, so that 1 asserts the reset, and add a polarity
quirk to gpiolib-of for the existing device trees.

Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- Add the polarity quirk for the existing device trees

 drivers/gpio/gpiolib-of.c                      | 8 ++++++++
 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 8 ++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
index f36e4b171fa7..77d0bb08ddea 100644
--- a/drivers/gpio/gpiolib-of.c
+++ b/drivers/gpio/gpiolib-of.c
@@ -248,6 +248,14 @@ static void of_gpio_try_fixup_polarity(const struct device_node *np,
 		 * compatible.
 		 */
 		{ "sdw10217201000",	"powerdown-gpios", false },
+#endif
+#if IS_ENABLED(CONFIG_DRM_PANEL_SYNAPTICS_R63353)
+		/*
+		 * The reset line of the Sharp LS068B3SX02 panel is active
+		 * low, but the DTS of the BSH SMM S2 boards incorrectly
+		 * specified it as active high.
+		 */
+		{ "sharp,ls068b3sx02",	"reset-gpios",	false },
 #endif
 	};
 	unsigned int i;
diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index d7f2499c961e..4992bffb923c 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -88,7 +88,7 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
 	}
 
 	usleep_range(300000, 350000);
-	gpiod_set_value(rpanel->reset_gpio, 1);
+	gpiod_set_value(rpanel->reset_gpio, 0);
 	usleep_range(15000, 25000);
 
 	return 0;
@@ -96,7 +96,7 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
 
 static int r63353_panel_power_off(struct r63353_panel *rpanel)
 {
-	gpiod_set_value(rpanel->reset_gpio, 0);
+	gpiod_set_value(rpanel->reset_gpio, 1);
 
 	/*
 	 * Sharp requires 300 ms after the reset and 300 ms more
@@ -138,7 +138,7 @@ static int r63353_panel_activate(struct r63353_panel *rpanel)
 	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 
 	if (dsi_ctx.accum_err)
-		gpiod_set_value(rpanel->reset_gpio, 0);
+		gpiod_set_value(rpanel->reset_gpio, 1);
 
 	return dsi_ctx.accum_err;
 }
@@ -261,7 +261,7 @@ static int r63353_panel_probe(struct mipi_dsi_device *dsi)
 	if (IS_ERR(panel->avdd))
 		return PTR_ERR(panel->avdd);
 
-	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
+	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(panel->reset_gpio)) {
 		dev_err(dev, "failed to get RESET GPIO\n");
 		return PTR_ERR(panel->reset_gpio);
-- 
2.43.0

