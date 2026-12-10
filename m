Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888695;
	b=x+c7Xpg1NRzU2G7AEf5UMwmdntjNiOitnsPXsipH1DsysEqGbeQLLo6b5rZVZOzo7wRG
	 1IpNd5A1Kf84/A7vSmasE8Q5/BIvg2IKhtdAIooRqOd+PZ8Qfk5+vJJM2EUSjWeG863U5
	 LmvoGBMeSEFHtFcnvf0VDMF969pBiD0dqFj2O/7zB8Z3VmhbfqMX2YOk8LbstpXsdXBEi
	 KcK7gQ+dkHWRq2UR6onA4QmNrhO50H9NOzGmHjhRsKt/1o0Yz2TsmQaNqmYcxItLxO5n1
	 bEzG8kdH50cQZdmf2jlLQBukCpVGhHoFvg2wX+tMGdDvc0YiJAoLEkXt8u/eCECN06w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aiypjWXOJCoNrxJaXyM2mKMzrNE4aJhTaCgP03f2R8A=;
	b=pc3ZeX8wZEyIcEPqdD7acTrtR3luwCdfJsxXPpEZnbSvIfnyloxUuxpJWKqT6/oID7Q9
	 KKceK0cxsmBG9zr/fSpx6It5tX/RkMkiLTZJB+Luj1vRncxB8vMkpdYsPuZ81wtDpbQ5H
	 KkHE7PlbQQYQACHLMzS00ckso1W2V6QpzRWMW+kFdtk4ctNpgMjE67nHpIF2KQ2bXKCrR
	 oJ6PtWhoHbAGgUwWh0Xio/yViwif/O0K85c/P6TG0tZDMBAmKJuA/kHQIYkXeiG/P8Ufh
	 e/kiv0qQmSYfGjbvhe/qR1IiHzjlWkEH72L2U00gg7D0gaHmxEhqzac77RxUrNq9edw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I3/YSXg8";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533A2606A325
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 07:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533A2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3/YSXg8
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so48623a91.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 23:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888694; x=1797493494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aiypjWXOJCoNrxJaXyM2mKMzrNE4aJhTaCgP03f2R8A=;
        b=I3/YSXg8kupUg+PP+xvUDUikVdmqHkPoGjDwr0JWieUl1PFqfCTqc6ZU9a7E+Pd9EM
         HJCNLDvzH85VwpF4zzAKwxN2MQMCsTHweVP6D0tIw2QukUJECoQjsM+F66YYEde8YKO3
         oRWOhdnF+i0awmNdFeLpo4edBhLrPtrlJfq0o5SVJMsJLzfRpQ2r7TxQIoC+fgAlVW2U
         u3tpQmBEoHHpMQ3+dpEVyUJ41SshXFqK5SGheB0wVG7kpC3YDszp/yMBjm8nKEGPJdaI
         SdtOvvmYZFj+ArZiu12l781nGaUNyeocj7h0P3k0eErDuiIvNu2NqhUhlyBpOYLZOzY7
         Zthg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888694; x=1797493494;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aiypjWXOJCoNrxJaXyM2mKMzrNE4aJhTaCgP03f2R8A=;
        b=OsBd3oBBGbmJbTHp1E1NLYCTDOAQcq2y5t0TPmVJQel6oKjwJmUs3v7I3kCB3qdE8q
         I30H8KNyh+hP8na5mUOGSUUIf+5NZhyoDp2RB8lUStFsk8s1vhKO8K24Q5jbnz+cX06+
         mwG4oA/JDT6et0qoUgwIy+2zDS9uOXJhBNPPWDVMaAetcJQIiVdBtPoFZqxZyQzRdbAY
         gNKjuRHks3TsA3XR48Z6PHH5wRK37+HLzF3emTjG+9KSGYJu8nFR0mRPJrZ/mW+eWtId
         j0K8YkrA6YJSjmIeeTNq0KB1rp+NDEtYkhTMCXFC4tjhr9982Kycm5DwsNG/+w5wedPi
         H2Iw==
X-Forwarded-Encrypted: i=1; AL+hErHeLBRWeYqnBJapgzr/y9Cd5eVgbSMKPjQvQy+KUZ5asGGRei7jzd293x5hjLT/Gep0kaEfOeEg/tu6@vger.kernel.org
X-Gm-Message-State: AB4q+uG4RLqFoMh+q7NA3sVVvj2zI3enm32ABCT4R05sFGecHsKTjQFT
	byzTRMmE1QTZiL/r+UPWJPtFf20A6MJbsycgsugHRZp7bVfIq4rDlXK7
X-Gm-Gg: AZFdTZfmy+TboMtev7DALuvBGsepbiVbKwYXfpTzhI7jiAgjrkGdYuWAeMB3V5sxxW/
	tFX5uCSVPqrdnUcpC6me+k7nwvfhj7yMxbIvY8/7CIqDjjzxLGXKLG1T88dKYGftTppzbCJhLVq
	O34KTjtZDEgX79PJ0hfipDJiUQn00yI7F3Vj2RtUl5nNqUxzJu3kfMJgb3ok/H6B/ZIPtyltvec
	o/FbBqbE8qCka594rwIP9uE4ZadAqpZgqpn6/OI0Mt86+jL+yomoZ/h3hfg8BkrEGsVD1wrdnTX
	6xDcjas/ETXw6SYX/AHumCDulj66UFupWc2bH9bIWcfHZ62b0WbvG9Gz071iaSgBXpxS61/yZyX
	AAD27FLpxDbedGi54IlEGdGbaRlLaC40/YoB8LGiFOLDwolU4luTcfD5r7mhVCj3cNdNyr7JkVS
	cbBEqfj1kfEPRp2mLWi7vDRtr3gWgDOG7sfhPluD3TzKyHk2645NnBce2RcCwOQ+Bkr1mWY55oG
	B0ry9IbMFdzlDHoEoWZol8fd38FLP+0fWQ9E6bzzcT6NyqtjOFfuTVZJXsbaFgZkVimWC20Bwiy
	6e3aofbfU5gutCGKobqNUJN+V0GMm+BYDZKgaMghF3ymawUmENQwoL3OuVOc4J6bcgoZ3FxWBFt
	euQ6xMuI+2xAIjdnLOBU=
X-Received: by 2002:a17:90b:53c7:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b86f72739fmr4981436a91.43.1796888693354;
        Wed, 09 Dec 2026 23:44:53 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-18-166-118-38.ap-east-1.compute.amazonaws.com. [18.166.118.38])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc2760e3sm3369970b3a.38.2026.12.09.23.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:44:53 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	mfd@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] mfd: airoha: Add EN7581 GPIO system controller driver
Date: Thu, 10 Dec 2026 15:44:42 +0800
Message-ID: <20261210074442.386124-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209124817.322096-1-shanshanzhang711@gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The EN7581 GPIO system controller is described as a generic syscon.
The pinctrl and PWM children fetch their shared regmap from the parent
DT node. Child probe order therefore determines which driver creates
the regmap.

The pinctrl driver calls device_node_to_regmap() on its parent node.
The IRQ core holds the raw interrupt descriptor lock and then calls
the GPIO irq_chip callbacks. Those callbacks use regmap update, clear
and write helpers, so the access path is:

  raw desc->lock
    -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
      -> regmap helpers
        -> generic syscon regmap lock

The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
regmap only in the pinctrl probe is not robust: any child can create
the generic regmap first, in which case
of_syscon_register_regmap() fails with -EEXIST.

Add a dedicated provider driver and register a raw-spinlock regmap
before the pinctrl and PWM platform drivers probe. Force its probe to
be synchronous and select it from the EN7581 pinctrl so disabling the
provider cannot silently restore the broken generic map. Restrict the
driver to ARM64 Airoha platforms to avoid enabling it for unrelated
32-bit Airoha SoCs.

Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Select MFD_AIROHA_EN7581 from PINCTRL_AIROHA_AN7581 so disabling the
  provider cannot leave the generic sleeping syscon regmap in place.
- Force the provider probe to run synchronously to close the async probe
  race with children that may create a generic regmap.
- Restrict the EN7581-only provider to ARM64 Airoha platforms instead of
  defaulting it on every ARCH_AIROHA build, including 32-bit EN7523.
- Correct the consumer list to the pinctrl and PWM children and remove
  the inaccurate MDIO claim.
- Drop linux/mod_devicetable.h; linux/platform_device.h already provides
  of_device_id.
- Capitalize the patch subject per the MFD subtree convention.

Keep the sysctl provider under drivers/mfd for now. The parent binding is
an MFD/simple-mfd device and drivers/mfd/syscon.c is a precedent for a
regmap provider in this directory. A move to drivers/soc/airoha/ can be
discussed separately if the maintainers prefer it.

Leave support for other Airoha SoCs out of this EN7581-specific fix.

Link: https://lore.kernel.org/all/20261209124817.322096-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-258771@kernel.org/
Link: https://lore.kernel.org/all/axnG1S3C390grrCm@monoceros/
---
 drivers/mfd/Kconfig                     | 12 ++++
 drivers/mfd/Makefile                    |  1 +
 drivers/mfd/airoha-en7581-gpio-sysctl.c | 84 +++++++++++++++++++++++++
 drivers/pinctrl/airoha/Kconfig          |  1 +
 4 files changed, 98 insertions(+)
 create mode 100644 drivers/mfd/airoha-en7581-gpio-sysctl.c

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c155f0..411501640c8c 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -11,6 +11,18 @@ config MFD_CORE
 	select IRQ_DOMAIN
 	default n
 
+config MFD_AIROHA_EN7581
+	bool "Airoha EN7581 GPIO system controller"
+	depends on OF && ((ARM64 && ARCH_AIROHA) || COMPILE_TEST)
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARM64 && ARCH_AIROHA
+	help
+	  Register the EN7581 GPIO system controller as a regmap provider
+	  before the pinctrl and PWM child drivers probe. The shared regmap
+	  uses a raw spinlock so it can also be reached from GPIO interrupt
+	  callbacks on PREEMPT_RT kernels.
+
 config MFD_CS5535
 	tristate "AMD CS5535 and CS5536 southbridge core functions"
 	select MFD_CORE
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index f8101d2a9ce9..9579d0bd720f 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -8,6 +8,7 @@ obj-$(CONFIG_MFD_88PM860X)	+= 88pm860x.o
 obj-$(CONFIG_MFD_88PM800)	+= 88pm800.o 88pm80x.o
 obj-$(CONFIG_MFD_88PM805)	+= 88pm805.o 88pm80x.o
 obj-$(CONFIG_MFD_88PM886_PMIC)	+= 88pm886.o
+obj-$(CONFIG_MFD_AIROHA_EN7581)	+= airoha-en7581-gpio-sysctl.o
 obj-$(CONFIG_MFD_ACT8945A)	+= act8945a.o
 obj-$(CONFIG_MFD_SM501)		+= sm501.o
 obj-$(CONFIG_ARCH_BCM2835)	+= bcm2835-pm.o
diff --git a/drivers/mfd/airoha-en7581-gpio-sysctl.c b/drivers/mfd/airoha-en7581-gpio-sysctl.c
new file mode 100644
index 000000000000..4ed717bacfb4
--- /dev/null
+++ b/drivers/mfd/airoha-en7581-gpio-sysctl.c
@@ -0,0 +1,84 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Airoha EN7581 GPIO system controller
+ *
+ * Copyright (C) 2026 ShanShanZhang <shanshanzhang711@gmail.com>
+ */
+
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/resource.h>
+
+#define AIROHA_EN7581_GPIO_SYSCTL_SIZE	0xc0
+
+static const struct regmap_config airoha_en7581_regmap_base_config = {
+	.name = "airoha-gpio-sysctl",
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.max_register = AIROHA_EN7581_GPIO_SYSCTL_SIZE - 4,
+	.fast_io = true,
+	.use_raw_spinlock = true,
+};
+
+static int airoha_en7581_gpio_sysctl_probe(struct platform_device *pdev)
+{
+	const struct resource *res;
+	struct regmap *regmap;
+	void __iomem *base;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	base = devm_ioremap_resource(&pdev->dev, res);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	if (resource_size(res) != AIROHA_EN7581_GPIO_SYSCTL_SIZE)
+		return -EINVAL;
+
+	regmap = devm_regmap_init_mmio(&pdev->dev, base,
+				       &airoha_en7581_regmap_base_config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	/*
+	 * The pinctrl and PWM children fetch the parent regmap. Registering
+	 * it here makes the lock type independent of child probe order and
+	 * lets the GPIO interrupt callbacks run on PREEMPT_RT.
+	 */
+	return of_syscon_register_regmap(pdev->dev.of_node, regmap);
+}
+
+static const struct of_device_id airoha_en7581_gpio_sysctl_of_match[] = {
+	{ .compatible = "airoha,en7581-gpio-sysctl" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, airoha_en7581_gpio_sysctl_of_match);
+
+static struct platform_driver airoha_en7581_gpio_sysctl_driver = {
+	.probe = airoha_en7581_gpio_sysctl_probe,
+	.driver = {
+		.name = "airoha-en7581-gpio-sysctl",
+		.probe_type = PROBE_FORCE_SYNCHRONOUS,
+		.of_match_table = airoha_en7581_gpio_sysctl_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+
+static int __init airoha_en7581_gpio_sysctl_init(void)
+{
+	return platform_driver_register(&airoha_en7581_gpio_sysctl_driver);
+}
+subsys_initcall(airoha_en7581_gpio_sysctl_init);
+
+/*
+ * Register before the pinctrl and PWM platform drivers probe. The forced
+ * synchronous probe type keeps the provider ahead of any child that can
+ * create a generic regmap for the same node.
+ */
+MODULE_DESCRIPTION("Airoha EN7581 GPIO system controller");
+MODULE_AUTHOR("ShanShanZhang <shanshanzhang711@gmail.com>");
+MODULE_LICENSE("GPL");
diff --git a/drivers/pinctrl/airoha/Kconfig b/drivers/pinctrl/airoha/Kconfig
index 0f0986c81219..51e62707c41e 100644
--- a/drivers/pinctrl/airoha/Kconfig
+++ b/drivers/pinctrl/airoha/Kconfig
@@ -34,6 +34,7 @@ config PINCTRL_AIROHA_AN7581
 	tristate "AN7581 pinctrl"
 	depends on ARM64 || COMPILE_TEST
 	depends on PINCTRL_AIROHA
+	select MFD_AIROHA_EN7581
 	help
 	  Say yes here to support pin controller and gpio driver
 	  on Airoha AN7581, AN7566, AN7551 and other compatible SoCs.
-- 
2.43.0

