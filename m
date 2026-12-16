Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413554;
	b=NXKjXFaMJj7Mysey2nlP5LtIx2xeR/pDC9Gvb5E2DZzxoqGadDoDi+8kY1JKsguRB1ZS
	 ME4LfwFA4QuFvhjCa3wtGpQ+9F8clqz3IZBPW2ZsVzo6rMunLPYEcamp22qijh50wyqyT
	 jqWO7ZurFzCjGLZYU7L368PsRdJmeT72aDSwtldQSopXUia/Cv/wfcLGQNVcoD2Zozt5z
	 nIjtPbuDaejaLnTGYVSt+QzI24IQQ4pUW5ZtHmxOTAzh76/pDhWvxOr3g0THWBTm/cZqH
	 3RevGONIUtFOk2GTX6apLIHKKLHoh1XdJ8PIyimnaeJkoZ/UPbxw2D86GZpSntmBK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3BHr9znBbWq6FL1kw5Tj2zc9Q0WJGckQT1u0YiPyaQ=;
	b=wA3lrVv9RNXGhfRbQMBCfxxCL96TRHfNEICvEPbFJa2kRq2JxPycCFQ1Xr0guxtM4oTb
	 Hr7D+geXpiiMWDybKRvssYhcl/C7oVUrLKKJBluk+gAd/BnHYmrO1QAZ87osSogoVU6wd
	 o0xZo0fXLnXsP+p48HTUJHR1uH5pYDR1SLKJ3lSVBHArDhlSeCtqEFmxoouSabQ+3rUIi
	 5XN5Qogl0oIs2yfhG9+sobs3IH2yl7cYBu+i4jjV1m9NxH60a+u/G4N2VQEGaG/tBYX9d
	 5ze0LSafd06EYkioLyLHfUhDAeuSMar5Gu0RqdaL+DPQkv+dtbxT2R/0jANnUQsyXfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAzKCrM7;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578C6606A33D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578C6606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAzKCrM7
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so17264905e9.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413552; x=1798018352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3BHr9znBbWq6FL1kw5Tj2zc9Q0WJGckQT1u0YiPyaQ=;
        b=GAzKCrM7cHusspyKt8cW7UAtal9P3qAfEVtZ1vGmFQ1OS0Vl6fUxK4lIZ6TrbHWOOc
         UzjO21Nq+Jwv32N1LYID2nglVJ28KRFB+gWKEnZMamyvJ4rXUHQ8hV16xbd0F9m0v/lP
         WQJOQxoe1/s4l+Hf94HISNCxPc7419FoX7ojK62I/f8jFNkDdyXBUNvKx/DbLptXvNUy
         eXZhmsNQtEctH/YhA38bRDg1ZnYs/6NgYLTStgG86rArCtIIldT0sePSrrb8SijAY2x+
         Bv7Z5mtoiotVji0wmcT+5wHnVe20cmOq8lggrevw63YK4rG5R5TlYBXAmXMLhJsFdAkI
         9spA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413552; x=1798018352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3BHr9znBbWq6FL1kw5Tj2zc9Q0WJGckQT1u0YiPyaQ=;
        b=dBUHjcWJg5bUh5nLfp7UXv/OpBv5yJDfbPjfyCWCNHwPJnbzjvsi5Tm1QASG2Socpc
         VgSs/VYV+xUsxjT6gzahcuZPu3JtP34SfJqC0KQkZ75umewlcUtHMmKMaC0OrBrvZsVS
         w1xO+dgYmXiSX02aYqWVpMd2CssjLb1lvqWgIWrkY6w6Yy4rS4gQGr1R5DvCfirCv90P
         9nO9jlC7uKd/Fl5f9w4nHJvLiSTludjrrcfDciJjv+POYEOof8fZv3HC4IkIF4WNys0J
         5yoDrmkYubkvAzTMzXdkRyh+BEqbpASd8POiSAcKgrCodBIdodJXkmGxfX2htW0sFT7q
         dZRQ==
X-Forwarded-Encrypted: i=1; AL+hErE1C+awFeXI15ZZChLlFYeTtRBHbNJPSqeu24HRIoH1CW95QSXBg1CS0R0aHmeD7w/TMW+MpqyaIcCX@vger.kernel.org
X-Gm-Message-State: AB4q+uHRygXcVu4EJ9MDAWTrdlQmDGWZYIw5jN47XcZV01Bo4idDDvVW
	eeFwlO2DKuQ8GZlt+dXu15XRATXKhvXuuguolQgPwFyWFpq9ApkPQtPr
X-Gm-Gg: AZFdTZdyBw1czbIIZzRXuUZ1mMjYTmk9o3ik/kguI/6jS41Y0N9HpOVIkpX2OMHbRcQ
	o1wMyHJWqP4Q3pt5X4zWBFwIzPFDFRzGeols7V8KfFoZVCmuvtcg41ZPy+RzCoAvWmQ8yo48R3u
	wPH0DEaBT7i1stusYfnPXKJ8dIPraPgggorQP0vPkwkMFxUrQDCDHBNfAd78bybQQxBQDyq+0VV
	5evlcIQK9VNH5vdVBGDHsXlQOI794xfZqGw8t3HlQ2e3IFdIdNGxol+ZD2rXLuAJ+dk0/IpKlgC
	DtpkwP1LFzbT7VhUj4TQLLdMUEU8X9nEQamH4grbIgpi7F/b+ewuOnYz9soDE/6lpj+5GSDYVGB
	I8G1C1X5Es3i7w8oGTOmCzFn1L80zBcVdKMXSG2/guCr/BDt8mPz/nZ0fBPGABt9fz26V5saefJ
	6PdPTPexE9A8JQPS5LRzcih5yCjSWAHs2x3YKmjsIA9RXJOU7xCrd1gfnPR2L+nm80D/uDYSH0y
	tRBLDJgW/cdkFcckkyWhXiWFMAVNfwPvipcAGTN8WRUIpDLhscZGWJiPfjYmN2gN2/JcHFw9gQQ
	bMXCPu1PrAn4lznSEsM9lP4afuZy0A/8CKEpa0CK36Bx2oMXrXjJlAvBci4rhkKtU16qtpS+eLE
	=
X-Received: by 2002:a05:600c:8710:b0:4bc:1ec2:10a5 with SMTP id 5b1f17b1804b1-4bd936cbce8mr26059845e9.27.1797413550413;
        Wed, 16 Dec 2026 01:32:30 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm45428235e9.6.2026.12.16.01.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] pinctrl: Add MStar/SigmaStar pin controller driver
Date: Wed, 16 Dec 2026 10:32:24 +0100
Message-ID: <20261216093224.1123412-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
References: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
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

Add a driver for the pin multiplexing in the CHIPTOP block of the MStar
and SigmaStar ARMv7 SoCs. It supports the SigmaStar SSD201 and SSD202D
for now.

- A function is a peripheral and a group is one value of its mode
  field. The groups and their pads come from the SigmaStar vendor
  kernel tables. The field positions match the datasheet.
- The chip data (pins, groups, functions) is match data, like in
  gpio-msc313, so other chips of the family only add tables.
- The first 58 SSD20xD pins are the pads of the gpio-msc313 SSD20xD
  controller, in the same order. Then come the UART2 pads, which
  gpio-msc313 does not drive.
- Modes that use pads not bonded on the SSD20xD package are left out.
- The mode fields are kept as the bootloader set them. Selecting a
  group, or requesting a GPIO on a pad, turns off the other functions
  whose current mode holds those pads, as the vendor code does.
- A pad goes either to a function or to the GPIO controller, so the
  pinmux is strict.

The pad pull and drive settings, also in CHIPTOP, are not supported
yet.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v2:
- Selecting a group turns off the other functions that hold its pads.
- Add gpio_request_enable, which does the same for a GPIO, and make
  the pinmux strict.
- Drop <linux/mod_devicetable.h> (Uwe).
- Use devm_kzalloc_obj() and devm_kzalloc_objs().
- Add the file to the ARM/MStar entry of MAINTAINERS, and the module
  name to the Kconfig help.

 MAINTAINERS                      |   1 +
 drivers/pinctrl/Kconfig          |  14 +
 drivers/pinctrl/Makefile         |   1 +
 drivers/pinctrl/pinctrl-msc313.c | 918 +++++++++++++++++++++++++++++++
 4 files changed, 934 insertions(+)
 create mode 100644 drivers/pinctrl/pinctrl-msc313.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 52b064c9bcc18..f081e44daa20b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3337,6 +3337,7 @@ F:	arch/arm/mach-mstar/
 F:	drivers/clk/mstar/
 F:	drivers/clocksource/timer-msc313e.c
 F:	drivers/gpio/gpio-msc313.c
+F:	drivers/pinctrl/pinctrl-msc313.c
 F:	drivers/rtc/rtc-msc313.c
 F:	drivers/watchdog/msc313e_wdt.c
 F:	include/dt-bindings/clock/mstar-*
diff --git a/drivers/pinctrl/Kconfig b/drivers/pinctrl/Kconfig
index 93df68259ca72..2d2618c5472a4 100644
--- a/drivers/pinctrl/Kconfig
+++ b/drivers/pinctrl/Kconfig
@@ -458,6 +458,20 @@ config PINCTRL_MICROCHIP_SGPIO
 	  If compiled as a module, the module name will be
 	  pinctrl-microchip-sgpio.
 
+config PINCTRL_MSC313
+	tristate "MStar/SigmaStar pin controller"
+	depends on ARCH_MSTARV7 || COMPILE_TEST
+	depends on OF
+	default ARCH_MSTARV7
+	select PINMUX
+	select GENERIC_PINCONF
+	help
+	  Support for the pin multiplexing of the MStar and SigmaStar
+	  ARMv7 SoCs. Only the SSD201 and SSD202D are supported for now.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called pinctrl-msc313.
+
 config PINCTRL_OCELOT
 	tristate "Pinctrl driver for the Microsemi Ocelot and Jaguar2 SoCs"
 	depends on OF
diff --git a/drivers/pinctrl/Makefile b/drivers/pinctrl/Makefile
index 0d8aad5ed1296..2e45997dcaf15 100644
--- a/drivers/pinctrl/Makefile
+++ b/drivers/pinctrl/Makefile
@@ -48,6 +48,7 @@ obj-$(CONFIG_PINCTRL_MCP23S08_SPI)	+= pinctrl-mcp23s08_spi.o
 obj-$(CONFIG_PINCTRL_MCP23S08)	+= pinctrl-mcp23s08.o
 obj-$(CONFIG_PINCTRL_MICROCHIP_SGPIO)	+= pinctrl-microchip-sgpio.o
 obj-$(CONFIG_PINCTRL_MLXBF3)	+= pinctrl-mlxbf3.o
+obj-$(CONFIG_PINCTRL_MSC313)	+= pinctrl-msc313.o
 obj-$(CONFIG_PINCTRL_OCELOT)	+= pinctrl-ocelot.o
 obj-$(CONFIG_PINCTRL_PALMAS)	+= pinctrl-palmas.o
 obj-$(CONFIG_PINCTRL_PEF2256)	+= pinctrl-pef2256.o
diff --git a/drivers/pinctrl/pinctrl-msc313.c b/drivers/pinctrl/pinctrl-msc313.c
new file mode 100644
index 0000000000000..b2a8850d5a1d3
--- /dev/null
+++ b/drivers/pinctrl/pinctrl-msc313.c
@@ -0,0 +1,918 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MStar/SigmaStar pin controller
+ *
+ * The CHIPTOP block routes each peripheral to one of a few sets of pads.
+ * Every peripheral has a mode field: 0 leaves its pads to the GPIO
+ * controller, any other value selects one set of pads. A function here
+ * is one mode field, and a group is one value of that field.
+ *
+ * The registers are 16 bits wide, at a 4 byte stride.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitops.h>
+#include <linux/cleanup.h>
+#include <linux/io.h>
+#include <linux/limits.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/spinlock.h>
+#include <linux/string.h>
+
+#include <linux/pinctrl/pinconf-generic.h>
+#include <linux/pinctrl/pinctrl.h>
+#include <linux/pinctrl/pinmux.h>
+
+#include "pinctrl-utils.h"
+
+struct msc313_group {
+	struct pingroup grp;
+	u8 mode;
+};
+
+struct msc313_function {
+	struct pinfunction func;
+	u16 reg;
+	u16 mask;
+};
+
+struct msc313_pinctrl_data {
+	const struct pinctrl_pin_desc *pins;
+	unsigned int npins;
+	const struct msc313_group *groups;
+	unsigned int ngroups;
+	const struct msc313_function *functions;
+	unsigned int nfunctions;
+};
+
+struct msc313_pinctrl {
+	void __iomem *base;
+	const struct msc313_pinctrl_data *data;
+	struct pinctrl_desc desc;
+	/* Index of the function of each group */
+	u8 *group_func;
+	/* Several mode fields share one register */
+	spinlock_t lock;
+};
+
+#define MSC313_GROUP(_name, _pins, _mode)					\
+	{									\
+		.grp = PINCTRL_PINGROUP(_name, _pins, ARRAY_SIZE(_pins)),	\
+		.mode = _mode,							\
+	}
+
+#define MSC313_FUNCTION(_name, _groups, _reg, _hi, _lo)				\
+	{									\
+		.func = PINCTRL_PINFUNCTION(_name, _groups,			\
+					    ARRAY_SIZE(_groups)),		\
+		.reg = _reg,							\
+		.mask = GENMASK(_hi, _lo),					\
+	}
+
+/* SigmaStar SSD201 and SSD202D */
+
+enum ssd20xd_pin {
+	SSD20XD_FUART_RX,
+	SSD20XD_FUART_TX,
+	SSD20XD_FUART_CTS,
+	SSD20XD_FUART_RTS,
+	SSD20XD_SD_CLK,
+	SSD20XD_SD_CMD,
+	SSD20XD_SD_D0,
+	SSD20XD_SD_D1,
+	SSD20XD_SD_D2,
+	SSD20XD_SD_D3,
+	SSD20XD_UART0_RX,
+	SSD20XD_UART0_TX,
+	SSD20XD_UART1_RX,
+	SSD20XD_UART1_TX,
+	SSD20XD_TTL0,
+	SSD20XD_TTL1,
+	SSD20XD_TTL2,
+	SSD20XD_TTL3,
+	SSD20XD_TTL4,
+	SSD20XD_TTL5,
+	SSD20XD_TTL6,
+	SSD20XD_TTL7,
+	SSD20XD_TTL8,
+	SSD20XD_TTL9,
+	SSD20XD_TTL10,
+	SSD20XD_TTL11,
+	SSD20XD_TTL12,
+	SSD20XD_TTL13,
+	SSD20XD_TTL14,
+	SSD20XD_TTL15,
+	SSD20XD_TTL16,
+	SSD20XD_TTL17,
+	SSD20XD_TTL18,
+	SSD20XD_TTL19,
+	SSD20XD_TTL20,
+	SSD20XD_TTL21,
+	SSD20XD_TTL22,
+	SSD20XD_TTL23,
+	SSD20XD_TTL24,
+	SSD20XD_TTL25,
+	SSD20XD_TTL26,
+	SSD20XD_TTL27,
+	SSD20XD_GPIO0,
+	SSD20XD_GPIO1,
+	SSD20XD_GPIO2,
+	SSD20XD_GPIO3,
+	SSD20XD_GPIO4,
+	SSD20XD_GPIO5,
+	SSD20XD_GPIO6,
+	SSD20XD_GPIO7,
+	SSD20XD_GPIO10,
+	SSD20XD_GPIO11,
+	SSD20XD_GPIO12,
+	SSD20XD_GPIO13,
+	SSD20XD_GPIO14,
+	SSD20XD_GPIO85,
+	SSD20XD_GPIO86,
+	SSD20XD_GPIO90,
+	SSD20XD_UART2_RX,
+	SSD20XD_UART2_TX,
+};
+
+static const struct pinctrl_pin_desc ssd20xd_pins[] = {
+	PINCTRL_PIN(SSD20XD_FUART_RX, "fuart_rx"),
+	PINCTRL_PIN(SSD20XD_FUART_TX, "fuart_tx"),
+	PINCTRL_PIN(SSD20XD_FUART_CTS, "fuart_cts"),
+	PINCTRL_PIN(SSD20XD_FUART_RTS, "fuart_rts"),
+	PINCTRL_PIN(SSD20XD_SD_CLK, "sd_clk"),
+	PINCTRL_PIN(SSD20XD_SD_CMD, "sd_cmd"),
+	PINCTRL_PIN(SSD20XD_SD_D0, "sd_d0"),
+	PINCTRL_PIN(SSD20XD_SD_D1, "sd_d1"),
+	PINCTRL_PIN(SSD20XD_SD_D2, "sd_d2"),
+	PINCTRL_PIN(SSD20XD_SD_D3, "sd_d3"),
+	PINCTRL_PIN(SSD20XD_UART0_RX, "uart0_rx"),
+	PINCTRL_PIN(SSD20XD_UART0_TX, "uart0_tx"),
+	PINCTRL_PIN(SSD20XD_UART1_RX, "uart1_rx"),
+	PINCTRL_PIN(SSD20XD_UART1_TX, "uart1_tx"),
+	PINCTRL_PIN(SSD20XD_TTL0, "ttl0"),
+	PINCTRL_PIN(SSD20XD_TTL1, "ttl1"),
+	PINCTRL_PIN(SSD20XD_TTL2, "ttl2"),
+	PINCTRL_PIN(SSD20XD_TTL3, "ttl3"),
+	PINCTRL_PIN(SSD20XD_TTL4, "ttl4"),
+	PINCTRL_PIN(SSD20XD_TTL5, "ttl5"),
+	PINCTRL_PIN(SSD20XD_TTL6, "ttl6"),
+	PINCTRL_PIN(SSD20XD_TTL7, "ttl7"),
+	PINCTRL_PIN(SSD20XD_TTL8, "ttl8"),
+	PINCTRL_PIN(SSD20XD_TTL9, "ttl9"),
+	PINCTRL_PIN(SSD20XD_TTL10, "ttl10"),
+	PINCTRL_PIN(SSD20XD_TTL11, "ttl11"),
+	PINCTRL_PIN(SSD20XD_TTL12, "ttl12"),
+	PINCTRL_PIN(SSD20XD_TTL13, "ttl13"),
+	PINCTRL_PIN(SSD20XD_TTL14, "ttl14"),
+	PINCTRL_PIN(SSD20XD_TTL15, "ttl15"),
+	PINCTRL_PIN(SSD20XD_TTL16, "ttl16"),
+	PINCTRL_PIN(SSD20XD_TTL17, "ttl17"),
+	PINCTRL_PIN(SSD20XD_TTL18, "ttl18"),
+	PINCTRL_PIN(SSD20XD_TTL19, "ttl19"),
+	PINCTRL_PIN(SSD20XD_TTL20, "ttl20"),
+	PINCTRL_PIN(SSD20XD_TTL21, "ttl21"),
+	PINCTRL_PIN(SSD20XD_TTL22, "ttl22"),
+	PINCTRL_PIN(SSD20XD_TTL23, "ttl23"),
+	PINCTRL_PIN(SSD20XD_TTL24, "ttl24"),
+	PINCTRL_PIN(SSD20XD_TTL25, "ttl25"),
+	PINCTRL_PIN(SSD20XD_TTL26, "ttl26"),
+	PINCTRL_PIN(SSD20XD_TTL27, "ttl27"),
+	PINCTRL_PIN(SSD20XD_GPIO0, "gpio0"),
+	PINCTRL_PIN(SSD20XD_GPIO1, "gpio1"),
+	PINCTRL_PIN(SSD20XD_GPIO2, "gpio2"),
+	PINCTRL_PIN(SSD20XD_GPIO3, "gpio3"),
+	PINCTRL_PIN(SSD20XD_GPIO4, "gpio4"),
+	PINCTRL_PIN(SSD20XD_GPIO5, "gpio5"),
+	PINCTRL_PIN(SSD20XD_GPIO6, "gpio6"),
+	PINCTRL_PIN(SSD20XD_GPIO7, "gpio7"),
+	PINCTRL_PIN(SSD20XD_GPIO10, "gpio10"),
+	PINCTRL_PIN(SSD20XD_GPIO11, "gpio11"),
+	PINCTRL_PIN(SSD20XD_GPIO12, "gpio12"),
+	PINCTRL_PIN(SSD20XD_GPIO13, "gpio13"),
+	PINCTRL_PIN(SSD20XD_GPIO14, "gpio14"),
+	PINCTRL_PIN(SSD20XD_GPIO85, "gpio85"),
+	PINCTRL_PIN(SSD20XD_GPIO86, "gpio86"),
+	PINCTRL_PIN(SSD20XD_GPIO90, "gpio90"),
+	PINCTRL_PIN(SSD20XD_UART2_RX, "uart2_rx"),
+	PINCTRL_PIN(SSD20XD_UART2_TX, "uart2_tx"),
+};
+
+static const unsigned int ssd20xd_fuart_mode1_pins[] = {
+	SSD20XD_FUART_RX, SSD20XD_FUART_TX, SSD20XD_FUART_CTS, SSD20XD_FUART_RTS,
+};
+
+static const unsigned int ssd20xd_fuart_mode2_pins[] = { SSD20XD_FUART_RX, SSD20XD_FUART_TX };
+static const unsigned int ssd20xd_fuart_mode3_pins[] = { SSD20XD_TTL0, SSD20XD_TTL1 };
+static const unsigned int ssd20xd_fuart_mode4_pins[] = { SSD20XD_TTL20, SSD20XD_TTL21 };
+static const unsigned int ssd20xd_fuart_mode5_pins[] = {
+	SSD20XD_GPIO0, SSD20XD_GPIO1, SSD20XD_GPIO2, SSD20XD_GPIO3,
+};
+
+static const unsigned int ssd20xd_fuart_mode6_pins[] = {
+	SSD20XD_GPIO4, SSD20XD_GPIO5, SSD20XD_TTL16,
+};
+
+static const unsigned int ssd20xd_fuart_mode7_pins[] = { SSD20XD_SD_D0, SSD20XD_SD_D1 };
+static const unsigned int ssd20xd_uart0_mode1_pins[] = { SSD20XD_UART0_RX, SSD20XD_UART0_TX };
+static const unsigned int ssd20xd_uart0_mode2_pins[] = { SSD20XD_FUART_CTS, SSD20XD_FUART_RTS };
+static const unsigned int ssd20xd_uart0_mode3_pins[] = { SSD20XD_TTL12, SSD20XD_TTL13 };
+static const unsigned int ssd20xd_uart0_mode4_pins[] = { SSD20XD_UART2_RX, SSD20XD_UART2_TX };
+static const unsigned int ssd20xd_uart1_mode1_pins[] = { SSD20XD_UART1_RX, SSD20XD_UART1_TX };
+static const unsigned int ssd20xd_uart1_mode2_pins[] = { SSD20XD_TTL14, SSD20XD_TTL15 };
+static const unsigned int ssd20xd_uart1_mode3_pins[] = { SSD20XD_GPIO13, SSD20XD_GPIO14 };
+static const unsigned int ssd20xd_uart1_mode4_pins[] = { SSD20XD_GPIO10, SSD20XD_GPIO11 };
+static const unsigned int ssd20xd_uart2_mode1_pins[] = { SSD20XD_FUART_RX, SSD20XD_FUART_TX };
+static const unsigned int ssd20xd_uart2_mode2_pins[] = { SSD20XD_UART2_RX, SSD20XD_UART2_TX };
+static const unsigned int ssd20xd_uart2_mode4_pins[] = { SSD20XD_SD_D2, SSD20XD_SD_D3 };
+static const unsigned int ssd20xd_pwm0_mode1_pins[] = { SSD20XD_GPIO0 };
+static const unsigned int ssd20xd_pwm0_mode2_pins[] = { SSD20XD_TTL23 };
+static const unsigned int ssd20xd_pwm0_mode3_pins[] = { SSD20XD_GPIO4 };
+static const unsigned int ssd20xd_pwm0_mode4_pins[] = { SSD20XD_GPIO14 };
+static const unsigned int ssd20xd_pwm0_mode5_pins[] = { SSD20XD_TTL0 };
+static const unsigned int ssd20xd_pwm1_mode1_pins[] = { SSD20XD_GPIO1 };
+static const unsigned int ssd20xd_pwm1_mode2_pins[] = { SSD20XD_TTL12 };
+static const unsigned int ssd20xd_pwm1_mode3_pins[] = { SSD20XD_TTL22 };
+static const unsigned int ssd20xd_pwm1_mode4_pins[] = { SSD20XD_GPIO5 };
+static const unsigned int ssd20xd_pwm2_mode1_pins[] = { SSD20XD_GPIO2 };
+static const unsigned int ssd20xd_pwm2_mode2_pins[] = { SSD20XD_GPIO11 };
+static const unsigned int ssd20xd_pwm2_mode4_pins[] = { SSD20XD_TTL21 };
+static const unsigned int ssd20xd_pwm2_mode5_pins[] = { SSD20XD_FUART_TX };
+static const unsigned int ssd20xd_pwm2_mode6_pins[] = { SSD20XD_SD_D1 };
+static const unsigned int ssd20xd_pwm3_mode1_pins[] = { SSD20XD_GPIO3 };
+static const unsigned int ssd20xd_pwm3_mode2_pins[] = { SSD20XD_GPIO7 };
+static const unsigned int ssd20xd_pwm3_mode3_pins[] = { SSD20XD_GPIO12 };
+static const unsigned int ssd20xd_pwm3_mode4_pins[] = { SSD20XD_TTL20 };
+static const unsigned int ssd20xd_pwm3_mode5_pins[] = { SSD20XD_FUART_RX };
+static const unsigned int ssd20xd_sdio_mode1_pins[] = {
+	SSD20XD_SD_CLK, SSD20XD_SD_CMD, SSD20XD_SD_D0, SSD20XD_SD_D1, SSD20XD_SD_D2,
+	SSD20XD_SD_D3,
+};
+
+static const unsigned int ssd20xd_sdio_mode2_pins[] = {
+	SSD20XD_GPIO4, SSD20XD_GPIO5, SSD20XD_GPIO6, SSD20XD_GPIO7, SSD20XD_UART2_RX,
+	SSD20XD_UART2_TX,
+};
+
+static const unsigned int ssd20xd_i2c0_mode2_pins[] = { SSD20XD_TTL1, SSD20XD_TTL2 };
+static const unsigned int ssd20xd_i2c0_mode3_pins[] = { SSD20XD_TTL14, SSD20XD_TTL15 };
+static const unsigned int ssd20xd_i2c0_mode4_pins[] = { SSD20XD_GPIO6, SSD20XD_GPIO7 };
+static const unsigned int ssd20xd_i2c1_mode1_pins[] = { SSD20XD_GPIO2, SSD20XD_GPIO3 };
+static const unsigned int ssd20xd_i2c1_mode3_pins[] = { SSD20XD_FUART_CTS, SSD20XD_FUART_RTS };
+static const unsigned int ssd20xd_i2c1_mode4_pins[] = { SSD20XD_TTL22, SSD20XD_TTL23 };
+static const unsigned int ssd20xd_i2c1_mode5_pins[] = { SSD20XD_SD_CLK, SSD20XD_SD_CMD };
+static const unsigned int ssd20xd_pm_spicz2_mode1_pins[] = { SSD20XD_GPIO4 };
+static const unsigned int ssd20xd_pm_spicz2_mode2_pins[] = { SSD20XD_FUART_RTS };
+static const unsigned int ssd20xd_spi0_mode1_pins[] = {
+	SSD20XD_SD_CLK, SSD20XD_SD_CMD, SSD20XD_SD_D0, SSD20XD_SD_D1,
+};
+
+static const unsigned int ssd20xd_spi0_mode2_pins[] = {
+	SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19,
+};
+
+static const unsigned int ssd20xd_spi0_mode3_pins[] = {
+	SSD20XD_GPIO4, SSD20XD_GPIO5, SSD20XD_GPIO6, SSD20XD_GPIO7,
+};
+
+static const unsigned int ssd20xd_spi0_mode4_pins[] = {
+	SSD20XD_FUART_RX, SSD20XD_FUART_TX, SSD20XD_FUART_CTS, SSD20XD_FUART_RTS,
+};
+
+static const unsigned int ssd20xd_spi0_mode5_pins[] = {
+	SSD20XD_UART2_RX, SSD20XD_UART2_TX, SSD20XD_GPIO10, SSD20XD_GPIO11,
+};
+
+static const unsigned int ssd20xd_spi0_mode6_pins[] = {
+	SSD20XD_GPIO0, SSD20XD_GPIO1, SSD20XD_GPIO2, SSD20XD_GPIO3,
+};
+
+static const unsigned int ssd20xd_bt1120_mode1_pins[] = {
+	SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9, SSD20XD_TTL10,
+	SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14, SSD20XD_TTL15,
+	SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19, SSD20XD_TTL20,
+	SSD20XD_TTL21, SSD20XD_TTL25,
+};
+
+static const unsigned int ssd20xd_bt1120_mode2_pins[] = {
+	SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9, SSD20XD_TTL10,
+	SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL25,
+};
+
+static const unsigned int ssd20xd_ttl_mode1_pins[] = {
+	SSD20XD_TTL0, SSD20XD_TTL1, SSD20XD_TTL2, SSD20XD_TTL3, SSD20XD_TTL4,
+	SSD20XD_TTL5, SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9,
+	SSD20XD_TTL10, SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14,
+	SSD20XD_TTL15, SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19,
+	SSD20XD_TTL20, SSD20XD_TTL21, SSD20XD_TTL22, SSD20XD_TTL23, SSD20XD_TTL24,
+	SSD20XD_TTL25, SSD20XD_TTL26, SSD20XD_TTL27,
+};
+
+static const unsigned int ssd20xd_ttl_mode2_pins[] = {
+	SSD20XD_TTL3, SSD20XD_TTL4, SSD20XD_TTL5, SSD20XD_TTL6, SSD20XD_TTL7,
+	SSD20XD_TTL10, SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14,
+	SSD20XD_TTL15, SSD20XD_TTL19, SSD20XD_TTL20, SSD20XD_TTL21, SSD20XD_TTL22,
+	SSD20XD_TTL23, SSD20XD_TTL24, SSD20XD_TTL25, SSD20XD_TTL26, SSD20XD_TTL27,
+};
+
+static const unsigned int ssd20xd_ttl_mode3_pins[] = {
+	SSD20XD_TTL0, SSD20XD_TTL1, SSD20XD_TTL2, SSD20XD_TTL3, SSD20XD_TTL4,
+	SSD20XD_TTL5, SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9,
+	SSD20XD_TTL10, SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14,
+	SSD20XD_TTL15, SSD20XD_TTL24, SSD20XD_TTL25, SSD20XD_TTL26, SSD20XD_TTL27,
+};
+
+static const unsigned int ssd20xd_ttl_mode4_pins[] = {
+	SSD20XD_TTL0, SSD20XD_TTL1, SSD20XD_TTL2, SSD20XD_TTL3, SSD20XD_TTL4,
+	SSD20XD_TTL5, SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9,
+	SSD20XD_TTL10, SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14,
+	SSD20XD_TTL15, SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL24, SSD20XD_TTL25,
+	SSD20XD_TTL26, SSD20XD_TTL27,
+};
+
+static const unsigned int ssd20xd_ttl_mode5_pins[] = {
+	SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9, SSD20XD_TTL10,
+	SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14, SSD20XD_TTL15,
+	SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19, SSD20XD_TTL20,
+	SSD20XD_TTL21, SSD20XD_TTL24, SSD20XD_TTL25, SSD20XD_TTL26, SSD20XD_TTL27,
+};
+
+static const unsigned int ssd20xd_ttl_mode6_pins[] = {
+	SSD20XD_FUART_RX, SSD20XD_FUART_TX, SSD20XD_FUART_CTS, SSD20XD_FUART_RTS,
+	SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9, SSD20XD_TTL10,
+	SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14, SSD20XD_TTL15,
+	SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19, SSD20XD_TTL20,
+	SSD20XD_TTL21,
+};
+
+static const unsigned int ssd20xd_ttl_mode7_pins[] = {
+	SSD20XD_TTL0, SSD20XD_TTL1, SSD20XD_TTL2, SSD20XD_TTL3, SSD20XD_TTL4,
+	SSD20XD_TTL5, SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9,
+	SSD20XD_TTL10, SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14,
+	SSD20XD_TTL15, SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19,
+	SSD20XD_TTL20, SSD20XD_TTL21, SSD20XD_TTL22, SSD20XD_TTL23, SSD20XD_TTL24,
+	SSD20XD_TTL25, SSD20XD_TTL26, SSD20XD_TTL27,
+};
+
+static const unsigned int ssd20xd_ttl_mode8_pins[] = {
+	SSD20XD_TTL0, SSD20XD_TTL1, SSD20XD_TTL2, SSD20XD_TTL3, SSD20XD_TTL7,
+	SSD20XD_TTL8, SSD20XD_TTL9, SSD20XD_TTL10, SSD20XD_TTL11, SSD20XD_TTL14,
+	SSD20XD_TTL15, SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19,
+	SSD20XD_TTL23, SSD20XD_TTL24, SSD20XD_TTL25, SSD20XD_TTL26, SSD20XD_TTL27,
+};
+
+static const unsigned int ssd20xd_ttl_mode9_pins[] = {
+	SSD20XD_TTL0, SSD20XD_TTL1, SSD20XD_TTL2, SSD20XD_TTL4, SSD20XD_TTL5,
+	SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9, SSD20XD_TTL10,
+	SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14, SSD20XD_TTL15,
+	SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19, SSD20XD_TTL20,
+	SSD20XD_TTL21, SSD20XD_TTL22, SSD20XD_TTL23, SSD20XD_TTL24, SSD20XD_TTL25,
+	SSD20XD_TTL26, SSD20XD_TTL27,
+};
+
+static const unsigned int ssd20xd_ttl_mode10_pins[] = {
+	SSD20XD_TTL0, SSD20XD_TTL1, SSD20XD_TTL2, SSD20XD_TTL3, SSD20XD_TTL4,
+	SSD20XD_TTL5, SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9,
+	SSD20XD_TTL10, SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14,
+	SSD20XD_TTL15, SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19,
+};
+
+static const unsigned int ssd20xd_ttl_mode11_pins[] = {
+	SSD20XD_TTL0, SSD20XD_TTL1, SSD20XD_TTL2, SSD20XD_TTL3, SSD20XD_TTL4,
+	SSD20XD_TTL5, SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9,
+	SSD20XD_TTL10, SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14,
+	SSD20XD_TTL15, SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19,
+	SSD20XD_TTL20, SSD20XD_TTL21,
+};
+
+static const unsigned int ssd20xd_ttl_mode12_pins[] = {
+	SSD20XD_FUART_RX, SSD20XD_FUART_TX, SSD20XD_FUART_CTS, SSD20XD_FUART_RTS,
+	SSD20XD_TTL0, SSD20XD_TTL1, SSD20XD_TTL2, SSD20XD_TTL6, SSD20XD_TTL7,
+	SSD20XD_TTL8, SSD20XD_TTL9, SSD20XD_TTL10, SSD20XD_TTL11, SSD20XD_TTL12,
+	SSD20XD_TTL13, SSD20XD_TTL14, SSD20XD_TTL15, SSD20XD_TTL16, SSD20XD_TTL17,
+	SSD20XD_TTL18, SSD20XD_TTL19, SSD20XD_TTL20, SSD20XD_TTL21, SSD20XD_TTL22,
+	SSD20XD_TTL23, SSD20XD_TTL24, SSD20XD_TTL25, SSD20XD_UART1_TX,
+};
+
+static const unsigned int ssd20xd_ttl_mode13_pins[] = {
+	SSD20XD_FUART_RX, SSD20XD_FUART_TX, SSD20XD_FUART_CTS, SSD20XD_FUART_RTS,
+	SSD20XD_TTL0, SSD20XD_TTL1, SSD20XD_TTL2, SSD20XD_TTL6, SSD20XD_TTL7,
+	SSD20XD_TTL8, SSD20XD_TTL9, SSD20XD_TTL10, SSD20XD_TTL11, SSD20XD_TTL12,
+	SSD20XD_TTL13, SSD20XD_TTL14, SSD20XD_TTL15, SSD20XD_TTL16, SSD20XD_TTL17,
+	SSD20XD_UART1_TX,
+};
+
+static const unsigned int ssd20xd_tx_mipi_mode1_pins[] = {
+	SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9, SSD20XD_TTL10,
+	SSD20XD_TTL11, SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14, SSD20XD_TTL15,
+};
+
+static const unsigned int ssd20xd_tx_mipi_mode2_pins[] = {
+	SSD20XD_TTL6, SSD20XD_TTL7, SSD20XD_TTL8, SSD20XD_TTL9, SSD20XD_TTL10,
+	SSD20XD_TTL11,
+};
+
+static const unsigned int ssd20xd_eth0_mode1_pins[] = {
+	SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19, SSD20XD_TTL20,
+	SSD20XD_TTL21, SSD20XD_TTL22, SSD20XD_TTL23, SSD20XD_TTL24,
+};
+
+static const unsigned int ssd20xd_eth1_mode1_pins[] = {
+	SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19, SSD20XD_TTL20,
+	SSD20XD_TTL21, SSD20XD_TTL22, SSD20XD_TTL23, SSD20XD_TTL24,
+};
+
+static const unsigned int ssd20xd_eth1_mode2_pins[] = {
+	SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19, SSD20XD_TTL20,
+	SSD20XD_TTL21, SSD20XD_TTL22, SSD20XD_TTL23, SSD20XD_TTL24,
+};
+
+static const unsigned int ssd20xd_eth1_mode3_pins[] = {
+	SSD20XD_TTL16, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19, SSD20XD_TTL20,
+	SSD20XD_TTL21, SSD20XD_TTL22, SSD20XD_TTL23, SSD20XD_TTL24,
+};
+
+static const unsigned int ssd20xd_eth1_mode4_pins[] = {
+	SSD20XD_GPIO0, SSD20XD_GPIO1, SSD20XD_TTL17, SSD20XD_TTL18, SSD20XD_TTL19,
+	SSD20XD_TTL20, SSD20XD_TTL21, SSD20XD_TTL22, SSD20XD_TTL23,
+};
+
+static const unsigned int ssd20xd_eth1_mode5_pins[] = {
+	SSD20XD_GPIO0, SSD20XD_GPIO1, SSD20XD_TTL21, SSD20XD_TTL22, SSD20XD_TTL23,
+	SSD20XD_TTL24, SSD20XD_TTL25, SSD20XD_TTL26, SSD20XD_TTL27,
+};
+
+static const unsigned int ssd20xd_eth1_mode6_pins[] = { SSD20XD_TTL22, SSD20XD_TTL23 };
+static const unsigned int ssd20xd_eth1_mode7_pins[] = { SSD20XD_TTL1, SSD20XD_TTL2 };
+static const unsigned int ssd20xd_eth1_mode8_pins[] = { SSD20XD_GPIO0, SSD20XD_GPIO1 };
+static const unsigned int ssd20xd_eth1_mode9_pins[] = { SSD20XD_UART0_RX, SSD20XD_UART0_TX };
+static const unsigned int ssd20xd_ej_mode1_pins[] = {
+	SSD20XD_FUART_RX, SSD20XD_FUART_TX, SSD20XD_FUART_CTS, SSD20XD_FUART_RTS,
+};
+
+static const unsigned int ssd20xd_ej_mode2_pins[] = {
+	SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14, SSD20XD_TTL15,
+};
+
+static const unsigned int ssd20xd_ej_mode3_pins[] = {
+	SSD20XD_GPIO4, SSD20XD_GPIO5, SSD20XD_GPIO6, SSD20XD_GPIO7,
+};
+
+static const unsigned int ssd20xd_dmic_mode1_pins[] = { SSD20XD_TTL0, SSD20XD_TTL1, SSD20XD_TTL2 };
+static const unsigned int ssd20xd_dmic_mode3_pins[] = {
+	SSD20XD_GPIO4, SSD20XD_GPIO5, SSD20XD_GPIO6,
+};
+
+static const unsigned int ssd20xd_dmic_mode4_pins[] = { SSD20XD_UART1_RX, SSD20XD_UART1_TX };
+static const unsigned int ssd20xd_i2s_mode1_pins[] = {
+	SSD20XD_GPIO0, SSD20XD_GPIO1, SSD20XD_GPIO2, SSD20XD_GPIO3,
+};
+
+static const unsigned int ssd20xd_i2s_mode2_pins[] = {
+	SSD20XD_TTL12, SSD20XD_TTL13, SSD20XD_TTL14, SSD20XD_TTL15,
+};
+
+static const unsigned int ssd20xd_i2s_mode3_pins[] = {
+	SSD20XD_SD_CLK, SSD20XD_SD_CMD, SSD20XD_SD_D0, SSD20XD_SD_D3,
+};
+
+static const struct msc313_group ssd20xd_groups[] = {
+	MSC313_GROUP("fuart_mode1", ssd20xd_fuart_mode1_pins, 1),
+	MSC313_GROUP("fuart_mode2", ssd20xd_fuart_mode2_pins, 2),
+	MSC313_GROUP("fuart_mode3", ssd20xd_fuart_mode3_pins, 3),
+	MSC313_GROUP("fuart_mode4", ssd20xd_fuart_mode4_pins, 4),
+	MSC313_GROUP("fuart_mode5", ssd20xd_fuart_mode5_pins, 5),
+	MSC313_GROUP("fuart_mode6", ssd20xd_fuart_mode6_pins, 6),
+	MSC313_GROUP("fuart_mode7", ssd20xd_fuart_mode7_pins, 7),
+	MSC313_GROUP("uart0_mode1", ssd20xd_uart0_mode1_pins, 1),
+	MSC313_GROUP("uart0_mode2", ssd20xd_uart0_mode2_pins, 2),
+	MSC313_GROUP("uart0_mode3", ssd20xd_uart0_mode3_pins, 3),
+	MSC313_GROUP("uart0_mode4", ssd20xd_uart0_mode4_pins, 4),
+	MSC313_GROUP("uart1_mode1", ssd20xd_uart1_mode1_pins, 1),
+	MSC313_GROUP("uart1_mode2", ssd20xd_uart1_mode2_pins, 2),
+	MSC313_GROUP("uart1_mode3", ssd20xd_uart1_mode3_pins, 3),
+	MSC313_GROUP("uart1_mode4", ssd20xd_uart1_mode4_pins, 4),
+	MSC313_GROUP("uart2_mode1", ssd20xd_uart2_mode1_pins, 1),
+	MSC313_GROUP("uart2_mode2", ssd20xd_uart2_mode2_pins, 2),
+	MSC313_GROUP("uart2_mode4", ssd20xd_uart2_mode4_pins, 4),
+	MSC313_GROUP("pwm0_mode1", ssd20xd_pwm0_mode1_pins, 1),
+	MSC313_GROUP("pwm0_mode2", ssd20xd_pwm0_mode2_pins, 2),
+	MSC313_GROUP("pwm0_mode3", ssd20xd_pwm0_mode3_pins, 3),
+	MSC313_GROUP("pwm0_mode4", ssd20xd_pwm0_mode4_pins, 4),
+	MSC313_GROUP("pwm0_mode5", ssd20xd_pwm0_mode5_pins, 5),
+	MSC313_GROUP("pwm1_mode1", ssd20xd_pwm1_mode1_pins, 1),
+	MSC313_GROUP("pwm1_mode2", ssd20xd_pwm1_mode2_pins, 2),
+	MSC313_GROUP("pwm1_mode3", ssd20xd_pwm1_mode3_pins, 3),
+	MSC313_GROUP("pwm1_mode4", ssd20xd_pwm1_mode4_pins, 4),
+	MSC313_GROUP("pwm2_mode1", ssd20xd_pwm2_mode1_pins, 1),
+	MSC313_GROUP("pwm2_mode2", ssd20xd_pwm2_mode2_pins, 2),
+	MSC313_GROUP("pwm2_mode4", ssd20xd_pwm2_mode4_pins, 4),
+	MSC313_GROUP("pwm2_mode5", ssd20xd_pwm2_mode5_pins, 5),
+	MSC313_GROUP("pwm2_mode6", ssd20xd_pwm2_mode6_pins, 6),
+	MSC313_GROUP("pwm3_mode1", ssd20xd_pwm3_mode1_pins, 1),
+	MSC313_GROUP("pwm3_mode2", ssd20xd_pwm3_mode2_pins, 2),
+	MSC313_GROUP("pwm3_mode3", ssd20xd_pwm3_mode3_pins, 3),
+	MSC313_GROUP("pwm3_mode4", ssd20xd_pwm3_mode4_pins, 4),
+	MSC313_GROUP("pwm3_mode5", ssd20xd_pwm3_mode5_pins, 5),
+	MSC313_GROUP("sdio_mode1", ssd20xd_sdio_mode1_pins, 1),
+	MSC313_GROUP("sdio_mode2", ssd20xd_sdio_mode2_pins, 2),
+	MSC313_GROUP("i2c0_mode2", ssd20xd_i2c0_mode2_pins, 2),
+	MSC313_GROUP("i2c0_mode3", ssd20xd_i2c0_mode3_pins, 3),
+	MSC313_GROUP("i2c0_mode4", ssd20xd_i2c0_mode4_pins, 4),
+	MSC313_GROUP("i2c1_mode1", ssd20xd_i2c1_mode1_pins, 1),
+	MSC313_GROUP("i2c1_mode3", ssd20xd_i2c1_mode3_pins, 3),
+	MSC313_GROUP("i2c1_mode4", ssd20xd_i2c1_mode4_pins, 4),
+	MSC313_GROUP("i2c1_mode5", ssd20xd_i2c1_mode5_pins, 5),
+	MSC313_GROUP("pm_spicz2_mode1", ssd20xd_pm_spicz2_mode1_pins, 1),
+	MSC313_GROUP("pm_spicz2_mode2", ssd20xd_pm_spicz2_mode2_pins, 2),
+	MSC313_GROUP("spi0_mode1", ssd20xd_spi0_mode1_pins, 1),
+	MSC313_GROUP("spi0_mode2", ssd20xd_spi0_mode2_pins, 2),
+	MSC313_GROUP("spi0_mode3", ssd20xd_spi0_mode3_pins, 3),
+	MSC313_GROUP("spi0_mode4", ssd20xd_spi0_mode4_pins, 4),
+	MSC313_GROUP("spi0_mode5", ssd20xd_spi0_mode5_pins, 5),
+	MSC313_GROUP("spi0_mode6", ssd20xd_spi0_mode6_pins, 6),
+	MSC313_GROUP("bt1120_mode1", ssd20xd_bt1120_mode1_pins, 1),
+	MSC313_GROUP("bt1120_mode2", ssd20xd_bt1120_mode2_pins, 2),
+	MSC313_GROUP("ttl_mode1", ssd20xd_ttl_mode1_pins, 1),
+	MSC313_GROUP("ttl_mode2", ssd20xd_ttl_mode2_pins, 2),
+	MSC313_GROUP("ttl_mode3", ssd20xd_ttl_mode3_pins, 3),
+	MSC313_GROUP("ttl_mode4", ssd20xd_ttl_mode4_pins, 4),
+	MSC313_GROUP("ttl_mode5", ssd20xd_ttl_mode5_pins, 5),
+	MSC313_GROUP("ttl_mode6", ssd20xd_ttl_mode6_pins, 6),
+	MSC313_GROUP("ttl_mode7", ssd20xd_ttl_mode7_pins, 7),
+	MSC313_GROUP("ttl_mode8", ssd20xd_ttl_mode8_pins, 8),
+	MSC313_GROUP("ttl_mode9", ssd20xd_ttl_mode9_pins, 9),
+	MSC313_GROUP("ttl_mode10", ssd20xd_ttl_mode10_pins, 10),
+	MSC313_GROUP("ttl_mode11", ssd20xd_ttl_mode11_pins, 11),
+	MSC313_GROUP("ttl_mode12", ssd20xd_ttl_mode12_pins, 12),
+	MSC313_GROUP("ttl_mode13", ssd20xd_ttl_mode13_pins, 13),
+	MSC313_GROUP("tx_mipi_mode1", ssd20xd_tx_mipi_mode1_pins, 1),
+	MSC313_GROUP("tx_mipi_mode2", ssd20xd_tx_mipi_mode2_pins, 2),
+	MSC313_GROUP("eth0_mode1", ssd20xd_eth0_mode1_pins, 1),
+	MSC313_GROUP("eth1_mode1", ssd20xd_eth1_mode1_pins, 1),
+	MSC313_GROUP("eth1_mode2", ssd20xd_eth1_mode2_pins, 2),
+	MSC313_GROUP("eth1_mode3", ssd20xd_eth1_mode3_pins, 3),
+	MSC313_GROUP("eth1_mode4", ssd20xd_eth1_mode4_pins, 4),
+	MSC313_GROUP("eth1_mode5", ssd20xd_eth1_mode5_pins, 5),
+	MSC313_GROUP("eth1_mode6", ssd20xd_eth1_mode6_pins, 6),
+	MSC313_GROUP("eth1_mode7", ssd20xd_eth1_mode7_pins, 7),
+	MSC313_GROUP("eth1_mode8", ssd20xd_eth1_mode8_pins, 8),
+	MSC313_GROUP("eth1_mode9", ssd20xd_eth1_mode9_pins, 9),
+	MSC313_GROUP("ej_mode1", ssd20xd_ej_mode1_pins, 1),
+	MSC313_GROUP("ej_mode2", ssd20xd_ej_mode2_pins, 2),
+	MSC313_GROUP("ej_mode3", ssd20xd_ej_mode3_pins, 3),
+	MSC313_GROUP("dmic_mode1", ssd20xd_dmic_mode1_pins, 1),
+	MSC313_GROUP("dmic_mode3", ssd20xd_dmic_mode3_pins, 3),
+	MSC313_GROUP("dmic_mode4", ssd20xd_dmic_mode4_pins, 4),
+	MSC313_GROUP("i2s_mode1", ssd20xd_i2s_mode1_pins, 1),
+	MSC313_GROUP("i2s_mode2", ssd20xd_i2s_mode2_pins, 2),
+	MSC313_GROUP("i2s_mode3", ssd20xd_i2s_mode3_pins, 3),
+};
+
+static const char * const ssd20xd_fuart_groups[] = {
+	"fuart_mode1", "fuart_mode2", "fuart_mode3", "fuart_mode4", "fuart_mode5",
+	"fuart_mode6", "fuart_mode7",
+};
+
+static const char * const ssd20xd_uart0_groups[] = {
+	"uart0_mode1", "uart0_mode2", "uart0_mode3", "uart0_mode4",
+};
+
+static const char * const ssd20xd_uart1_groups[] = {
+	"uart1_mode1", "uart1_mode2", "uart1_mode3", "uart1_mode4",
+};
+
+static const char * const ssd20xd_uart2_groups[] = { "uart2_mode1", "uart2_mode2", "uart2_mode4" };
+static const char * const ssd20xd_pwm0_groups[] = {
+	"pwm0_mode1", "pwm0_mode2", "pwm0_mode3", "pwm0_mode4", "pwm0_mode5",
+};
+
+static const char * const ssd20xd_pwm1_groups[] = {
+	"pwm1_mode1", "pwm1_mode2", "pwm1_mode3", "pwm1_mode4",
+};
+
+static const char * const ssd20xd_pwm2_groups[] = {
+	"pwm2_mode1", "pwm2_mode2", "pwm2_mode4", "pwm2_mode5", "pwm2_mode6",
+};
+
+static const char * const ssd20xd_pwm3_groups[] = {
+	"pwm3_mode1", "pwm3_mode2", "pwm3_mode3", "pwm3_mode4", "pwm3_mode5",
+};
+
+static const char * const ssd20xd_sdio_groups[] = { "sdio_mode1", "sdio_mode2" };
+static const char * const ssd20xd_i2c0_groups[] = { "i2c0_mode2", "i2c0_mode3", "i2c0_mode4" };
+static const char * const ssd20xd_i2c1_groups[] = {
+	"i2c1_mode1", "i2c1_mode3", "i2c1_mode4", "i2c1_mode5",
+};
+
+static const char * const ssd20xd_pm_spicz2_groups[] = { "pm_spicz2_mode1", "pm_spicz2_mode2" };
+static const char * const ssd20xd_spi0_groups[] = {
+	"spi0_mode1", "spi0_mode2", "spi0_mode3", "spi0_mode4", "spi0_mode5",
+	"spi0_mode6",
+};
+
+static const char * const ssd20xd_bt1120_groups[] = { "bt1120_mode1", "bt1120_mode2" };
+static const char * const ssd20xd_ttl_groups[] = {
+	"ttl_mode1", "ttl_mode2", "ttl_mode3", "ttl_mode4", "ttl_mode5", "ttl_mode6",
+	"ttl_mode7", "ttl_mode8", "ttl_mode9", "ttl_mode10", "ttl_mode11",
+	"ttl_mode12", "ttl_mode13",
+};
+
+static const char * const ssd20xd_tx_mipi_groups[] = { "tx_mipi_mode1", "tx_mipi_mode2" };
+static const char * const ssd20xd_eth0_groups[] = { "eth0_mode1" };
+static const char * const ssd20xd_eth1_groups[] = {
+	"eth1_mode1", "eth1_mode2", "eth1_mode3", "eth1_mode4", "eth1_mode5",
+	"eth1_mode6", "eth1_mode7", "eth1_mode8", "eth1_mode9",
+};
+
+static const char * const ssd20xd_ej_groups[] = { "ej_mode1", "ej_mode2", "ej_mode3" };
+static const char * const ssd20xd_dmic_groups[] = { "dmic_mode1", "dmic_mode3", "dmic_mode4" };
+static const char * const ssd20xd_i2s_groups[] = { "i2s_mode1", "i2s_mode2", "i2s_mode3" };
+
+static const struct msc313_function ssd20xd_functions[] = {
+	MSC313_FUNCTION("fuart", ssd20xd_fuart_groups, 0x0c, 2, 0),
+	MSC313_FUNCTION("uart0", ssd20xd_uart0_groups, 0x0c, 6, 4),
+	MSC313_FUNCTION("uart1", ssd20xd_uart1_groups, 0x0c, 10, 8),
+	MSC313_FUNCTION("uart2", ssd20xd_uart2_groups, 0x0c, 14, 12),
+	MSC313_FUNCTION("pwm0", ssd20xd_pwm0_groups, 0x1c, 2, 0),
+	MSC313_FUNCTION("pwm1", ssd20xd_pwm1_groups, 0x1c, 5, 3),
+	MSC313_FUNCTION("pwm2", ssd20xd_pwm2_groups, 0x1c, 8, 6),
+	MSC313_FUNCTION("pwm3", ssd20xd_pwm3_groups, 0x1c, 11, 9),
+	MSC313_FUNCTION("sdio", ssd20xd_sdio_groups, 0x20, 9, 8),
+	MSC313_FUNCTION("i2c0", ssd20xd_i2c0_groups, 0x24, 2, 0),
+	MSC313_FUNCTION("i2c1", ssd20xd_i2c1_groups, 0x24, 6, 4),
+	MSC313_FUNCTION("pm_spicz2", ssd20xd_pm_spicz2_groups, 0x28, 5, 4),
+	MSC313_FUNCTION("spi0", ssd20xd_spi0_groups, 0x30, 2, 0),
+	MSC313_FUNCTION("bt1120", ssd20xd_bt1120_groups, 0x34, 1, 0),
+	MSC313_FUNCTION("ttl", ssd20xd_ttl_groups, 0x34, 11, 8),
+	MSC313_FUNCTION("tx_mipi", ssd20xd_tx_mipi_groups, 0x34, 13, 12),
+	MSC313_FUNCTION("eth0", ssd20xd_eth0_groups, 0x38, 0, 0),
+	MSC313_FUNCTION("eth1", ssd20xd_eth1_groups, 0x38, 11, 8),
+	MSC313_FUNCTION("ej", ssd20xd_ej_groups, 0x3c, 1, 0),
+	MSC313_FUNCTION("dmic", ssd20xd_dmic_groups, 0x3c, 10, 8),
+	MSC313_FUNCTION("i2s", ssd20xd_i2s_groups, 0x3c, 13, 12),
+};
+
+static const struct msc313_pinctrl_data ssd20xd_data = {
+	.pins = ssd20xd_pins,
+	.npins = ARRAY_SIZE(ssd20xd_pins),
+	.groups = ssd20xd_groups,
+	.ngroups = ARRAY_SIZE(ssd20xd_groups),
+	.functions = ssd20xd_functions,
+	.nfunctions = ARRAY_SIZE(ssd20xd_functions),
+};
+
+static int msc313_get_groups_count(struct pinctrl_dev *pctldev)
+{
+	struct msc313_pinctrl *pctl = pinctrl_dev_get_drvdata(pctldev);
+
+	return pctl->data->ngroups;
+}
+
+static const char *msc313_get_group_name(struct pinctrl_dev *pctldev,
+					 unsigned int selector)
+{
+	struct msc313_pinctrl *pctl = pinctrl_dev_get_drvdata(pctldev);
+
+	return pctl->data->groups[selector].grp.name;
+}
+
+static int msc313_get_group_pins(struct pinctrl_dev *pctldev,
+				 unsigned int selector,
+				 const unsigned int **pins,
+				 unsigned int *npins)
+{
+	struct msc313_pinctrl *pctl = pinctrl_dev_get_drvdata(pctldev);
+
+	*pins = pctl->data->groups[selector].grp.pins;
+	*npins = pctl->data->groups[selector].grp.npins;
+
+	return 0;
+}
+
+static const struct pinctrl_ops msc313_pctl_ops = {
+	.get_groups_count = msc313_get_groups_count,
+	.get_group_name = msc313_get_group_name,
+	.get_group_pins = msc313_get_group_pins,
+	.dt_node_to_map = pinconf_generic_dt_node_to_map_all,
+	.dt_free_map = pinctrl_utils_free_map,
+};
+
+static int msc313_get_functions_count(struct pinctrl_dev *pctldev)
+{
+	struct msc313_pinctrl *pctl = pinctrl_dev_get_drvdata(pctldev);
+
+	return pctl->data->nfunctions;
+}
+
+static const char *msc313_get_function_name(struct pinctrl_dev *pctldev,
+					    unsigned int selector)
+{
+	struct msc313_pinctrl *pctl = pinctrl_dev_get_drvdata(pctldev);
+
+	return pctl->data->functions[selector].func.name;
+}
+
+static int msc313_get_function_groups(struct pinctrl_dev *pctldev,
+				      unsigned int selector,
+				      const char * const **groups,
+				      unsigned int * const ngroups)
+{
+	struct msc313_pinctrl *pctl = pinctrl_dev_get_drvdata(pctldev);
+
+	*groups = pctl->data->functions[selector].func.groups;
+	*ngroups = pctl->data->functions[selector].func.ngroups;
+
+	return 0;
+}
+
+static bool msc313_group_has_pins(const struct pingroup *grp,
+				  const unsigned int *pins, unsigned int npins)
+{
+	unsigned int i, j;
+
+	for (i = 0; i < grp->npins; i++)
+		for (j = 0; j < npins; j++)
+			if (grp->pins[i] == pins[j])
+				return true;
+
+	return false;
+}
+
+static unsigned int msc313_get_mode(struct msc313_pinctrl *pctl,
+				    const struct msc313_function *func)
+{
+	return (readw(pctl->base + func->reg) & func->mask) >> __ffs(func->mask);
+}
+
+static void msc313_set_mode(struct msc313_pinctrl *pctl,
+			    const struct msc313_function *func,
+			    unsigned int mode)
+{
+	u16 val;
+
+	val = readw(pctl->base + func->reg);
+	val &= ~func->mask;
+	val |= (mode << __ffs(func->mask)) & func->mask;
+	writew(val, pctl->base + func->reg);
+}
+
+/*
+ * Another function can still hold some of the pads, for example one set
+ * by the bootloader: turn it off, as the vendor code does. Called with
+ * the lock held.
+ */
+static void msc313_release_pins(struct msc313_pinctrl *pctl,
+				const unsigned int *pins, unsigned int npins,
+				unsigned int keep_func)
+{
+	const struct msc313_pinctrl_data *data = pctl->data;
+	unsigned int i;
+
+	for (i = 0; i < data->ngroups; i++) {
+		const struct msc313_group *group = &data->groups[i];
+		const struct msc313_function *func;
+
+		if (pctl->group_func[i] == keep_func)
+			continue;
+
+		func = &data->functions[pctl->group_func[i]];
+		if (msc313_get_mode(pctl, func) != group->mode ||
+		    !msc313_group_has_pins(&group->grp, pins, npins))
+			continue;
+
+		msc313_set_mode(pctl, func, 0);
+	}
+}
+
+static int msc313_set_mux(struct pinctrl_dev *pctldev,
+			  unsigned int func_selector,
+			  unsigned int group_selector)
+{
+	struct msc313_pinctrl *pctl = pinctrl_dev_get_drvdata(pctldev);
+	const struct msc313_group *group = &pctl->data->groups[group_selector];
+
+	guard(spinlock_irqsave)(&pctl->lock);
+
+	msc313_release_pins(pctl, group->grp.pins, group->grp.npins, func_selector);
+	msc313_set_mode(pctl, &pctl->data->functions[func_selector], group->mode);
+
+	return 0;
+}
+
+/* A pad goes back to the GPIO controller when no function holds it */
+static int msc313_gpio_request_enable(struct pinctrl_dev *pctldev,
+				      struct pinctrl_gpio_range *range,
+				      unsigned int offset)
+{
+	struct msc313_pinctrl *pctl = pinctrl_dev_get_drvdata(pctldev);
+
+	guard(spinlock_irqsave)(&pctl->lock);
+
+	msc313_release_pins(pctl, &offset, 1, UINT_MAX);
+
+	return 0;
+}
+
+static const struct pinmux_ops msc313_pmx_ops = {
+	.get_functions_count = msc313_get_functions_count,
+	.get_function_name = msc313_get_function_name,
+	.get_function_groups = msc313_get_function_groups,
+	.set_mux = msc313_set_mux,
+	.gpio_request_enable = msc313_gpio_request_enable,
+	.strict = true,
+};
+
+static int msc313_map_groups(struct device *dev, struct msc313_pinctrl *pctl)
+{
+	const struct msc313_pinctrl_data *data = pctl->data;
+	unsigned int f, i, g, mapped = 0;
+
+	pctl->group_func = devm_kzalloc_objs(dev, *pctl->group_func, data->ngroups);
+	if (!pctl->group_func)
+		return -ENOMEM;
+
+	for (f = 0; f < data->nfunctions; f++) {
+		const struct pinfunction *func = &data->functions[f].func;
+
+		for (i = 0; i < func->ngroups; i++) {
+			for (g = 0; g < data->ngroups; g++)
+				if (!strcmp(func->groups[i], data->groups[g].grp.name))
+					break;
+
+			if (g == data->ngroups)
+				return -EINVAL;
+
+			pctl->group_func[g] = f;
+			mapped++;
+		}
+	}
+
+	/* Every group belongs to exactly one function */
+	return mapped == data->ngroups ? 0 : -EINVAL;
+}
+
+static int msc313_pinctrl_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct msc313_pinctrl *pctl;
+	struct pinctrl_dev *pctldev;
+	int ret;
+
+	pctl = devm_kzalloc_obj(dev, *pctl);
+	if (!pctl)
+		return -ENOMEM;
+
+	spin_lock_init(&pctl->lock);
+
+	pctl->data = device_get_match_data(dev);
+	if (!pctl->data)
+		return -EINVAL;
+
+	pctl->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(pctl->base))
+		return PTR_ERR(pctl->base);
+
+	ret = msc313_map_groups(dev, pctl);
+	if (ret)
+		return dev_err_probe(dev, ret, "invalid pin tables\n");
+
+	pctl->desc.name = dev_name(dev);
+	pctl->desc.pins = pctl->data->pins;
+	pctl->desc.npins = pctl->data->npins;
+	pctl->desc.pctlops = &msc313_pctl_ops;
+	pctl->desc.pmxops = &msc313_pmx_ops;
+	pctl->desc.owner = THIS_MODULE;
+
+	/*
+	 * The mode fields are left as the bootloader set them: the pads
+	 * that it routed keep working until a driver selects a state.
+	 * Selecting a state turns off the functions that hold its pads.
+	 */
+	ret = devm_pinctrl_register_and_init(dev, &pctl->desc, pctl, &pctldev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to register pinctrl\n");
+
+	return pinctrl_enable(pctldev);
+}
+
+static const struct of_device_id msc313_pinctrl_of_match[] = {
+	{ .compatible = "sstar,ssd20xd-pinctrl", .data = &ssd20xd_data },
+	{ }
+};
+
+MODULE_DEVICE_TABLE(of, msc313_pinctrl_of_match);
+
+static struct platform_driver msc313_pinctrl_driver = {
+	.driver = {
+		.name = "msc313-pinctrl",
+		.of_match_table = msc313_pinctrl_of_match,
+	},
+	.probe = msc313_pinctrl_probe,
+};
+
+module_platform_driver(msc313_pinctrl_driver);
+
+MODULE_DESCRIPTION("MStar/SigmaStar pin controller driver");
+MODULE_LICENSE("GPL");
-- 
2.53.0

