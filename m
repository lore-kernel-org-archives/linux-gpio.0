Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797863;
	b=sK6w1MXh+cbByvfGE4YGxOKUyUeAfFtXKPko0jNmJAHp1ZEINHBcGUHE7LO6ICN4lN5l
	 /IZvWI3D8Zzr79mpXECE+cQ3NDUtQgYLa9uWQ2SsW7K6FvQfL6VGMw/qXDREbVJ+kclQt
	 VhApcRQPIf2O9r/Y5XjTexPXWuJmE5HWU/NUpT6UhCSLV+RaUleBpLNQ7MpZgqBpDlaij
	 /AoCOhNz76YwKm0uBp3+RjvtM1C8qrhEs2ZTbcb0opOrXkRV6PatjTXPZ7o2B/yrjDqdj
	 o5OGHljodukWB9gmv9TewvtHjonwxKbTKJ4KyJBrKKSlilwaAKb33aKDQwkaZIBiSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XT2dwpJxfkTiS8X31vYn24APrl7mmhhn4OQR9e6NFpk=;
	b=kBhMq2hyAhQbUUkJqJXU1Xg8zF5v6MEdhcgaAgUKP9YFxjr3GzGW8hAsyexEfKL8Cuh1
	 lu6zYsNzS/Ryooq3Zx7nTaPIw4aulHNVoRYoQYqdoefsh4U5rsWHwY3L+Se+l9RK86moc
	 VQXqTb2N3S9OiwsjRyS1RQFCdd2Og3kP0PX8ZDflSdD+x5/REZxtO4UuiizfhUd7j1d+s
	 GiFeNWFqq139dMInKR4XoGEopQY3Y3nNeAe6NntKo1n7DfyjUz6kth/U6GIFpBCGWut6G
	 vXA8q94xGtZCYuCmpiZhpLXBWThxcqfXbCRmGTD5kudi92C88Imc7Mtzq2e8XUYRZWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=odzHxbmi;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D2C606A320
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 06:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D2C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=odzHxbmi
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 11DEE3FB7C
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 06:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796797860;
	bh=XT2dwpJxfkTiS8X31vYn24APrl7mmhhn4OQR9e6NFpk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=odzHxbmixHnho8gS5sCB+4CidNc6dbO14dV/YI/wzxWlRth++6zqZnB9cDR4ejYMk
	 eJrzLxzEBZoSxeRzwqnJDG5yVydowPtfkq1TCULT3nqMM26QFJd7o5BuQZk6JvRFOC
	 3YDgI3eStxIT7mZpNHZru+iPAK/uAnwNokoB+8/5Wrz5IDp5Lszwn9JZUDrCgjDXJh
	 GMIu19IYTjUYYji4oAj4ullQ/uAdXn7sYgK65e7c+W8Xmj7VhqIash8oD0rA1IgIjk
	 2UDN6yxk7rvip27lceoE11qUisEXqwO2KD4xH/D9dtWvpydvp4kBvCiddbRLghkSUw
	 j3tKwPYE/AdkVA98kXxoUvv5bIA6epbMoZTeNY7x+d0O9iJ9dSZiOSUztA1CmFjqyQ
	 3l8w2X4uzDOyn3+APHAtQq9JlBQOjinKJ5F0VRh9MLup/7b+SeaDmV9CPkk+sxCbDQ
	 zZD7yrdIVH1fq30PgEC/MCezqNCYugq35FMghOwSqEGXz0XuxHQbLZf17zJ7w7STcB
	 u8zA5j2fpOj7nKKb2kr/s0+hQ8VtOZAcaWhjealfr52rCMWgCasNQlBr1ttTwdVQGx
	 OPYTA0X3tAFMbvlYzFR+WQWA5LQ+OeLnfYITmZtFXXNGguDDewsRob/I2oSGqvxEyu
	 CD+CpYiH+tIwcwW8D5MMGRWU=
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so420232b3a.3
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 22:30:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797858; x=1797402658;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XT2dwpJxfkTiS8X31vYn24APrl7mmhhn4OQR9e6NFpk=;
        b=1HL8LvSgFepa0Pl3OTBSZInZHikaJ5BZGplI1O5c74gtVyQ9pTfa3xDzCMrPDiZpjq
         MK5jswxRt1bu/R7o4IsgT+FQtZQg/2Zeb/4VZYt2o7l2+giVdKjhRsJA2tYBgGyo4IgO
         HfX+zY10a0582MI+q/tI/3z9Igpp7dgh9HQdQ1zPthIl7k7TOO2PXcDrM0koNTv/KnAO
         dj4knLMhKJqGUswRErqOZ04DSrPJF4AVcQFe94vo7sMF0dQhHKGRqkSDb8vky+iAEwqi
         sZ9j94mqhpK5TizyvO6JuvJdyo+G8N4VVsrg/zZBqj4rgymqL6l/7q4QcOTABne7VD0t
         L5Vw==
X-Forwarded-Encrypted: i=1; AL+hErFbjX7rr7F9pj4iRgGbB65RkgbUbdzY17EK9BpZf9qBBi+T0WkUuEsEjNFfc1B0aVWFOGgtGvPppU5R@vger.kernel.org
X-Gm-Message-State: AB4q+uHo1X1QKYw+yiHYMz332WukNdW/I1MybMz75dTfCTmfjKZujHAx
	GKBhx8/W8WW94vWmsKc2ar7BnHWf6J3J6fLcyvU09ScCOj1pi8hytJvkgu8O+cQv5u+TnuL0igs
	Fn06ZefEwxKANzl6eAUazJZ1NdbyUBom/6b+C1iiF71pk0aJCSi0WYY2vwlBcUKItT3LfzuTi6G
	Yf7+E=
X-Gm-Gg: AZFdTZdFz0PW6pcd9f01mFaPwiuxVTix2tF2KiI2quW7v0nI/nhl8MzKcwNswv/xZMp
	YvwixW8Y8GKn+z3/Zb7aptv5REkstRUzgDIsDB3iwPxnTxe7hR27aWJeZ1ajt3u3PZcwn4sWgvN
	0lkSvwP4qYsYI79KGc9TUT0xx8chIuVeVQzsBfM8SBnRLTrby3hWav+ByGj8ADaSZqPo6s+uNIv
	joJQEn8UkPzr9RKvIRNITbNeqR4P29p2lBBaW7fwwwFR/Q2+M1RzDHJsut5TwRMn+AjMFhbzrCY
	vnplAn25eoDRpz+KpY+F5s6aH4s2vAfJii6idsayG+pc1B6OJImPZV9JcalXOYCSpoMzj9brlWC
	eAXVbMfN/DCgzCb68+/WpoCpPMT5OxhUFMTvno/3afwtpuvubPIY7RYaieybcdWEk/aGUtYPbz9
	y64OggezfdOu8HnPCxHwjwo7F0TaFOpE0bgVCZnJtRzT0KQKSKrDU=
X-Received: by 2002:a05:6a00:1caa:b0:880:5fe5:a818 with SMTP id d2e1a72fcca58-8e4fcb5cedbmr1854691b3a.59.1796797857943;
        Tue, 08 Dec 2026 22:30:57 -0800 (PST)
X-Received: by 2002:a05:6a00:1caa:b0:880:5fe5:a818 with SMTP id d2e1a72fcca58-8e4fcb5cedbmr1854675b3a.59.1796797857553;
        Tue, 08 Dec 2026 22:30:57 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc37f5aasm988952b3a.40.2026.12.08.22.30.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:30:57 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: oder_chiou@realtek.com,
	broonie@kernel.org,
	perex@perex.cz,
	linusw@kernel.org,
	brgl@kernel.org
Cc: linux-sound@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Wed,  9 Dec 2026 14:30:49 +0800
Message-ID: <20261209063049.4165404-1-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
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

Some laptops wire the mute and mic mute LEDs to GPIO3 and GPIO4 of the
RT712. The codec already exports these pins as a gpiochip, but nothing
registers LED class devices for them.

Read the board specific LED configuration from the SDCA function
expansion node (mipi-sdca-function-expansion-subproperties) of the
codec. The DisCo and SDCA tables describe the codec functions but
cannot express this board wiring, so it comes from ACPI _DSD (or DT)
vendor properties:

  realtek,speaker-mute-led-pin  RT712 GPIO number (3 or 4)
  realtek,mic-mute-led-pin      RT712 GPIO number (3 or 4)
  realtek,led-active-low        optional, the LEDs are lit by driving
                                the GPIO low

Register a "platform::mute" and a "platform::micmute" LED class device
with the audio-mute and audio-micmute default triggers. The ALSA
control LED layer (snd-ctl-led) drives these triggers when a mixer
control with the SPK_LED/MIC_LED access flag changes state; the flag
is set by the SOF topology (led_ctl tokens) or by attaching a control
through the ctl-led sysfs interface.

An LED is only registered when its property is present, so machines
that do not describe these LEDs are not affected. A failure to register
an LED does not fail the codec probe.

The LEDs access the GPIOs through the codec's own GPIO handlers. The
brightness requested before the codec is initialized is remembered and
applied once the hardware initialization is done; it is re-applied
whenever the codec re-initializes after a link detach, which also
restores the LED state after suspend/resume.

Select SND_CTL_LED for the audio triggers, imply LEDS_CLASS, and only
build the LED support when the LED class is reachable.

Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
 sound/soc/codecs/Kconfig      |   2 +
 sound/soc/codecs/rt712-sdca.c | 146 +++++++++++++++++++++++++++++++++-
 sound/soc/codecs/rt712-sdca.h |  14 ++++
 3 files changed, 158 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index 6239de3afa5a..695f54ba6a78 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -1991,6 +1991,8 @@ config SND_SOC_RT711_SDCA_SDW
 config SND_SOC_RT712_SDCA_SDW
 	tristate "Realtek RT712 SDCA Codec - SDW"
 	depends on SOUNDWIRE
+	imply LEDS_CLASS
+	select SND_CTL_LED
 	select REGMAP_SOUNDWIRE
 	select REGMAP_SOUNDWIRE_MBQ
 
diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index d15b1563b9ca..f7a107340292 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -14,9 +14,11 @@
 #include <sound/initval.h>
 #include <sound/jack.h>
 #include <linux/kernel.h>
+#include <linux/leds.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/sdca.h>
@@ -231,7 +233,7 @@ static const struct gpio_chip rt712_sdca_template_chip = {
 	.base = -1,
 };
 
-static void rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
+static int rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 {
 	int ret;
 
@@ -243,8 +245,141 @@ static void rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 	ret = devm_gpiochip_add_data(&rt712->slave->dev, &rt712->gpio_chip, rt712);
 	if (ret != 0)
 		dev_err(&rt712->slave->dev, "Failed to add GPIOs: %d\n", ret);
+
+	return ret;
+}
+
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
+static int rt712_sdca_led_set(struct led_classdev *cdev, enum led_brightness brightness)
+{
+	struct rt712_sdca_led *led = container_of(cdev, struct rt712_sdca_led, cdev);
+	struct rt712_sdca_priv *rt712 = led->rt712;
+	int ret;
+
+	/* Remember the request to replay it after codec (re-)initialization */
+	led->brightness = brightness;
+
+	/* The brightness is applied once the codec is initialized */
+	if (!rt712->hw_init)
+		return 0;
+
+	ret = rt712_sdca_gpio_request(&rt712->gpio_chip, led->offset);
+	if (ret)
+		return ret;
+
+	return rt712_sdca_gpio_direction_out(&rt712->gpio_chip, led->offset,
+					     (!!brightness) ^ led->active_low);
+}
+
+static int rt712_sdca_led_register(struct rt712_sdca_priv *rt712, struct rt712_sdca_led *led,
+				   struct fwnode_handle *fwnode, const char *prop,
+				   const char *label, const char *trigger, bool active_low)
+{
+	struct device *dev = &rt712->slave->dev;
+	struct led_init_data init_data = {
+		.devicename = "platform",
+		.default_label = label,
+	};
+	u32 pin;
+	int ret;
+
+	ret = fwnode_property_read_u32(fwnode, prop, &pin);
+	if (ret)
+		return ret;
+
+	if (pin < RT712_GPIO_FIRST_PIN || pin - RT712_GPIO_FIRST_PIN >= rt712->gpio_chip.ngpio)
+		return dev_err_probe(dev, -EINVAL, "%s: unsupported GPIO %u\n", prop, pin);
+
+	led->rt712 = rt712;
+	led->offset = pin - RT712_GPIO_FIRST_PIN;
+	led->active_low = active_low;
+	led->cdev.max_brightness = 1;
+	led->cdev.brightness_set_blocking = rt712_sdca_led_set;
+	led->cdev.default_trigger = trigger;
+
+	ret = devm_led_classdev_register_ext(dev, &led->cdev, &init_data);
+	if (ret)
+		led->rt712 = NULL;
+
+	return ret;
+}
+
+/* Look for the LED GPIOs in the SDCA function expansion node */
+static void rt712_sdca_leds_init(struct rt712_sdca_priv *rt712)
+{
+	struct device *dev = &rt712->slave->dev;
+	bool mute_done = false, micmute_done = false;
+	bool active_low;
+	int ret;
+
+	device_for_each_child_node_scoped(dev, function) {
+		struct fwnode_handle *ext __free(fwnode_handle) =
+			fwnode_get_named_child_node(function,
+						    "mipi-sdca-function-expansion-subproperties");
+		if (!ext)
+			continue;
+
+		active_low = fwnode_property_read_bool(ext, "realtek,led-active-low");
+
+		if (!mute_done) {
+			ret = rt712_sdca_led_register(rt712, &rt712->mute_led, ext,
+						      "realtek,speaker-mute-led-pin",
+						      ":" LED_FUNCTION_MUTE, "audio-mute",
+						      active_low);
+			if (ret != -ENOENT) {
+				if (ret)
+					dev_err(dev, "Failed to register speaker mute LED: %d\n",
+						ret);
+				mute_done = true;
+			}
+		}
+
+		if (!micmute_done) {
+			ret = rt712_sdca_led_register(rt712, &rt712->micmute_led, ext,
+						      "realtek,mic-mute-led-pin",
+						      ":" LED_FUNCTION_MICMUTE, "audio-micmute",
+						      active_low);
+			if (ret != -ENOENT) {
+				if (ret)
+					dev_err(dev, "Failed to register mic mute LED: %d\n",
+						ret);
+				micmute_done = true;
+			}
+		}
+
+		if (mute_done && micmute_done)
+			break;
+	}
 }
 
+static void rt712_sdca_led_apply(struct rt712_sdca_led *led)
+{
+	struct rt712_sdca_priv *rt712 = led->rt712;
+	int ret;
+
+	if (!rt712)
+		return;
+
+	ret = rt712_sdca_led_set(&led->cdev, led->brightness);
+	if (ret)
+		dev_err(&rt712->slave->dev, "Failed to apply LED state: %d\n", ret);
+}
+
+static void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712)
+{
+	rt712_sdca_led_apply(&rt712->mute_led);
+	rt712_sdca_led_apply(&rt712->micmute_led);
+}
+#else
+static void rt712_sdca_leds_init(struct rt712_sdca_priv *rt712)
+{
+}
+
+static void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712)
+{
+}
+#endif
+
 static int rt712_sdca_calibration(struct rt712_sdca_priv *rt712)
 {
 	unsigned int val, loop_rc = 0, loop_dc = 0;
@@ -1870,9 +2005,9 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	INIT_DELAYED_WORK(&rt712->jack_detect_work, rt712_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt712->jack_btn_check_work, rt712_sdca_btn_check_handler);
 
-	/* initialize GPIOs */
-	if (IS_ENABLED(CONFIG_GPIOLIB))
-		rt712_sdca_gpio_init(rt712);
+	/* initialize GPIOs and the LEDs wired to them */
+	if (IS_ENABLED(CONFIG_GPIOLIB) && !rt712_sdca_gpio_init(rt712))
+		rt712_sdca_leds_init(rt712);
 
 	/*
 	 * Mark hw_init to false
@@ -2148,6 +2283,9 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	/* Mark Slave initialization complete */
 	rt712->hw_init = true;
 
+	if (IS_ENABLED(CONFIG_GPIOLIB))
+		rt712_sdca_leds_apply(rt712);
+
 	dev_dbg(&slave->dev, "%s hw_init complete\n", __func__);
 
 suspend:
diff --git a/sound/soc/codecs/rt712-sdca.h b/sound/soc/codecs/rt712-sdca.h
index 80c50bf2dc90..bfd83aa05e1c 100644
--- a/sound/soc/codecs/rt712-sdca.h
+++ b/sound/soc/codecs/rt712-sdca.h
@@ -15,6 +15,17 @@
 #include <sound/soc.h>
 #include <linux/workqueue.h>
 #include <linux/gpio/driver.h>
+#include <linux/leds.h>
+
+struct rt712_sdca_priv;
+
+struct rt712_sdca_led {
+	struct led_classdev cdev;
+	struct rt712_sdca_priv *rt712;
+	unsigned int offset;
+	enum led_brightness brightness;
+	bool active_low;
+};
 
 struct  rt712_sdca_priv {
 	struct regmap *regmap;
@@ -48,6 +59,8 @@ struct  rt712_sdca_priv {
 	bool fu05_mixer_r_mute;
 	struct gpio_chip gpio_chip;
 	struct mutex gc_lock;
+	struct rt712_sdca_led mute_led;
+	struct rt712_sdca_led micmute_led;
 };
 
 struct rt712_dmic_kctrl_priv {
@@ -117,6 +130,7 @@ struct rt712_dmic_kctrl_priv {
 #define RT712_HDA_LEGACY_MUX_CTL0			0x00
 #define RT712_HDA_LEGACY_CONFIG_CTL0			0x06
 #define RT712_HDA_LEGACY_RESET_CTL			0x08
+#define RT712_GPIO_FIRST_PIN				3
 #define RT712_HDA_GPIO_EN_CTL				0x09
 #define RT712_HDA_GPIO_DIRECTION_CTL			0x0a
 #define RT712_HDA_GPIO_SET_CTL				0x0b
-- 
2.43.0

