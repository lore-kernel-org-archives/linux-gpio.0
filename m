Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267981;
	b=Bug7Ie3PzOOeyhRcH8yBjmC+lT0in5SurVz0OBaO2MLnXT1nSWvCJRWR2Py7I4jBfnSy
	 /st4mCN3xk1VcGWhBVObfyWYNt0FtTeftd5ManraeAWVKDCggKutoxdWCkjAQ9vpEn20a
	 VBdD4D4RLKuNaq/wzK/vTEH22S5y1OZ5fMAUydm3EAUzkZYHkw1BXDUD6IgtqnW4bQYIO
	 BGubkDlaGSlQSCA0TqMY5m7jqjSbyzz76GJO7p2pdHWkfIUc3roej7BL02pTYpritxz7T
	 1WNnlWcZqi8MZ3y315SO504QmCZPxMUaApvmtF0WrCCiNhYHEBoyqc9ptRUwKBet4mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1OnUg7HU5AEmshJ/ka789dSErQnWiewuXr1vZZkWuqA=;
	b=r5+5q38az8piYUW5rtCvM1RHBik/QJevmSmfQCKbkC3doEq1ZEYyBLOpv/o8vt5pXMIJ
	 9YUl5Y6mczRgUNLv44NffG3lo9a8v9yK4d8njDgj4/yBcAjdTaLXduVvO1Rs7p2ae6IUg
	 BcJqq2MRicZsefZgp46BMYntJUSGIAviGSd+tRqmu/Qx5MDjwxAsJBohAYJPSJkBU4sDB
	 QAqHQsxsqTDQvH5tuQ9fPOnO+v9SCgGoq343Yx6lE98lV2PHPBTwZNcrAo4Zqwq6oz0U5
	 GPDlEZaFaTZaiM8Id5uxo6B2N3GfWp0KT60HgCZ30bvbCDIkMreFN2HYOLFwDDNIXag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eye4NQ40;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2521F606A681
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 17:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2521F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eye4NQ40
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so2052765e9.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267978; x=1797872778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1OnUg7HU5AEmshJ/ka789dSErQnWiewuXr1vZZkWuqA=;
        b=Eye4NQ40pHSsVNB0DOyCQpryTW9KiAIzjot9ZxX0MuZRMo/xgCiLtMcBOOW/peLFjv
         b5GbBM6YpeEUc1L4Uw+uRTSGwbW2/+HcwPSaZ0UMKvQUCP1VRUHKOQtTISTszSKY/LvX
         XWVspzYzdxZpfUQBPn0RnB7jy9beeTdBTBCTxITpPZTQDuUVceNaAE4MJHqZKjjCKTDP
         TonMirv2Sp8lnsdAGhYx49xG3xZyTQq4g1ZNNIeT0hUjGKxlbE0pfATJzU+gueP5i7F1
         z/BgznHaPQA2mdfYTwKhmuB1RDqtHQPIzNc16gWHK899C3wTCwpT1DR8DigMEP2ig/vr
         jyKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267978; x=1797872778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1OnUg7HU5AEmshJ/ka789dSErQnWiewuXr1vZZkWuqA=;
        b=AbYvk8J14xLmNvlleJRU7wTn+NQ8TTUmcMZ9NQLccfX7wSJGIsLGb8iW8xraX4NveE
         HTjPPow/4FDfowMTBc+b8Rkqxfr0pZxrsmlWq1qgMtGHAfYGreLeYyA/2UTvhdXPFWO6
         s6mIkpabxY1qmvbtRoEVBs+q5Xc8bFVf+miGN0uTx0LMESNeRczhT/r9pIdpPTi9IL1+
         hGw7w+t8oxlDWPhXZpcu7RevwZ6K9TcwKUcehnx2vOwUCTGw5unQ8rl6c2MxOhtzCWe8
         H1yEYC/l7HlrmMwxVBlpuSa/YP+jg1daFKjc9vYVcF86u6A4guWHZjrBNfzQJ2p8XQbT
         0Lbw==
X-Forwarded-Encrypted: i=1; AL+hErEmaPB6RhTSbP8EavItz5GQRjWmguoVZJ020LMtkYPQJzuEgBH53QnRrirNqWTQJuCpkJrUaT43irX0@vger.kernel.org
X-Gm-Message-State: APuU4Z9kcwAi0l/tQkm5H84vO83rkNl9nMdxykQKQyLOE2cEkvXdpBhQ
	A3USyeMwPmLyvG6Rh5pcj3X1FNQvxtZ2u6POdEtImYxnrSS6aTRg/4FrNhfQt4M=
X-Gm-Gg: AZFdTZd24emRo6hdYHOLe2ss3wg5sNyuwV8wC3O/OBb1rBJo2T+CazXvMKslbi18+R5
	9dncWhrMKS70i5XlcjqhB8gROAxj9L5VZfI+Zh7WxEI1/4opSdoMd/jPd3jrLNQu/vnfGW8cGcK
	2W/Ejpb2+LP8JHLGtQ4CeHONHRFaEN8qQxKucf9LLWMPeVuZgdH0YFi9ASMufjqjECNieUr5SrY
	Q1zh2t2E1xhU1QH6EsnhBtgSECQU0Dz4O3M0doquStoae+vDPHBhGHtB3vOMWTL1EpKo877Yg9b
	Dv1cu085nZa2tuj7XpOfVBvx4esFvw7NGE1kcm0jTG6nKFhgxh8vSqyPgCyrZFzYjjF4sd7iQAH
	26SgaBBnl8EsBrOaiOFx9Q515c0l8STN0NHraEEg7nYOeDRuDLSFlme0y5qGhiaBMUHC1wVt3Kb
	+a7SGa3jFQUEmtiJ6BNFoEkr8WEw9J9uVIMnNAod08pN3+klQd57EzQLDORIU7+BVdZQkb8WFBy
	EFK03qI2cjklzY2J6fecOMjpVQ0oHhDGvTMLtdurR5pJBQFKdqtJTgDY5YtD5gJ7um/hgw2va5o
	XD+63z9u/3PompSCMuyyOV7QWoNaILSOri8762LCmw3pV+sOv6PuLLZwmd5wBoIpCxbTLdi6efd
	cFLprfZmm79cgPF7W/Q==
X-Received: by 2002:a05:600c:4896:b0:4bd:8165:d03a with SMTP id 5b1f17b1804b1-4bd896dc3fbmr9187415e9.13.1797267978473;
        Mon, 14 Dec 2026 09:06:18 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:18 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
Date: Mon, 14 Dec 2026 18:06:02 +0100
Message-ID: <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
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

The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmable
pull-up / pull-down resistor selection (register 0x0d) and enable
control (register 0x0b).

Expose both registers in the regmap access tables and wire up the
gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpio/gpio-fxl6408.c | 47 +++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/drivers/gpio/gpio-fxl6408.c b/drivers/gpio/gpio-fxl6408.c
index 7a5b078c395b7..05fb0a0d1eade 100644
--- a/drivers/gpio/gpio-fxl6408.c
+++ b/drivers/gpio/gpio-fxl6408.c
@@ -7,6 +7,7 @@
  * Author: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
  */
 
+#include <linux/bits.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/gpio/consumer.h>
@@ -14,6 +15,7 @@
 #include <linux/i2c.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/pinctrl/pinconf-generic.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 
@@ -33,6 +35,12 @@
 /* Bits here make the output High-Z, instead of the OUTPUT value. */
 #define FXL6408_REG_OUTPUT_HIGH_Z	0x07
 
+/* Bits here enable either pull-up or pull-down according to FXL6408_REG_PULL_UP. */
+#define FXL6408_REG_PULL_ENABLE		0x0b
+
+/* Bits set here (when PULL_ENABLE is set) select pull-up instead of pull-down. */
+#define FXL6408_REG_PULL_UP		0x0d
+
 /* Returns the current status (1 = HIGH) of the input pins. */
 #define FXL6408_REG_INPUT_STATUS	0x0f
 
@@ -51,6 +59,8 @@ static const struct regmap_range rd_range[] = {
 	{ FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
 	{ FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
 	{ FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
+	{ FXL6408_REG_PULL_ENABLE, FXL6408_REG_PULL_ENABLE },
+	{ FXL6408_REG_PULL_UP, FXL6408_REG_PULL_UP },
 	{ FXL6408_REG_INPUT_STATUS, FXL6408_REG_INPUT_STATUS },
 };
 
@@ -59,6 +69,8 @@ static const struct regmap_range wr_range[] = {
 	{ FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
 	{ FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
 	{ FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
+	{ FXL6408_REG_PULL_ENABLE, FXL6408_REG_PULL_ENABLE },
+	{ FXL6408_REG_PULL_UP, FXL6408_REG_PULL_UP },
 };
 
 static const struct regmap_range volatile_range[] = {
@@ -95,6 +107,38 @@ static const struct regmap_config regmap = {
 	.cache_type = REGCACHE_MAPLE,
 };
 
+static int fxl6408_gpio_set_config(struct gpio_regmap *gpio,
+				   struct gpio_chip *chip,
+				   unsigned int offset, unsigned long config)
+{
+	struct regmap *regmap = gpio_regmap_get_drvdata(gpio);
+	unsigned int mask = BIT(offset);
+	unsigned int enable = 0, pullup = 0;
+	int ret;
+
+	switch (pinconf_to_config_param(config)) {
+	case PIN_CONFIG_BIAS_DISABLE:
+		break;
+	case PIN_CONFIG_BIAS_PULL_UP:
+		enable = mask;
+		pullup = mask;
+		break;
+	case PIN_CONFIG_BIAS_PULL_DOWN:
+		enable = mask;
+		break;
+	default:
+		return -ENOTSUPP;
+	}
+
+	if (enable) {
+		ret = regmap_update_bits(regmap, FXL6408_REG_PULL_UP, mask, pullup);
+		if (ret)
+			return ret;
+	}
+
+	return regmap_update_bits(regmap, FXL6408_REG_PULL_ENABLE, mask, enable);
+}
+
 static int fxl6408_identify(struct device *dev, struct regmap *regmap)
 {
 	int val, ret;
@@ -126,6 +170,7 @@ static int fxl6408_probe(struct i2c_client *client)
 		.reg_set_base = GPIO_REGMAP_ADDR(FXL6408_REG_OUTPUT),
 		.reg_dir_out_base = GPIO_REGMAP_ADDR(FXL6408_REG_IO_DIR),
 		.ngpio_per_reg = FXL6408_NGPIO,
+		.set_config = fxl6408_gpio_set_config,
 	};
 
 	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(fxl6408_supplies),
@@ -148,6 +193,8 @@ static int fxl6408_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(gpio_config.regmap),
 				     "failed to allocate register map\n");
 
+	gpio_config.drvdata = gpio_config.regmap;
+
 	ret = fxl6408_identify(dev, gpio_config.regmap);
 	if (ret)
 		return ret;
-- 
2.50.1

