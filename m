Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412962;
	b=43V7+1cqsAZqVtqz2a0CTcmrEH6WKLdzL3/QJfh9SWvMee64U2uCXHUzIbpsdKDaZpj6
	 ooaaE6pkTUTPVkNhgDeYiitm3YAf8+ot05h6Mkxhqe6GeQqs1WQpBAAEF8MVOMEK5tf8K
	 x2mfvprPqc5lI6U4Ios7MgnQAvLBpO5qYgBHPF/f55ZgZUm7yTvAQ2Rqq/HJAJTjDwNgh
	 b/dMDWnBMPWCm9uQvxsSYgh821vSLhETxZuBz23QfTI/RWd+T7V+dNOMZCqwP3yun0IHS
	 J686mIuMETq5clGhgNrlEDJOzX3e2N/WvA6pGYR0y35DKFtBymkjF0I0oQr3Z6ATpvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
	b=tAp+rrUqShmKMVA0dXxa21d3ouSV0ri2WXSFOZvzrAdESIiazWIjShLk7LGyEeAa/Ahe
	 ZDPeYMJk0Ikidfa3ioaPlFS2t1QBcQoYXiZzhE7bLdpfb3wWXenSMVujDg9vghmGo7UX2
	 cRke+iwnrvykTJbWCntZIM/YQeDWnnyIKHm1uWccGlVnznYWoSAumGkJSwrg4WVCSKrqA
	 WBKHJm36muoA5QIEk40kHxrpA8YvWQsaY6fYexc9aYvNUBxMMAxnEoXQYQCf5W21GauWs
	 4t5RWYDTho3z/YdR8bHGm05aARG99IyrAkYCU3Aplj4MfoI4zi1BkTZTD6hQ24cb+Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNtOuc90;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05D5606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNtOuc90
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1133844b3a.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412961; x=1798017761; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
        b=SNtOuc90bdtm0IbGXPOTlajyTixoPJ+0iSlaW1oo1C4y2dqGe7l5dNksTbQFP0as9x
         tsIiPEvnYpbxcE3sDprLZMctEfLL8KktLMVpPPM18oS218URKAtY7Aj5hRXPF2vzyJhW
         ZvSrAFTwXGhhs+9ar3pLJr1F1rwyaa0qbTCy6+EVOGhZor4cJADe8RpDNhiWJ0IubVMz
         ExsG5Yxgzo1sUhNa4nTpKnTLy3hkWxV7MGMXnTcGnAySI5dBkY2K6xJZsc+WmTnIjo6L
         efkCOrYf2TyZ1Wkqxw8JGYS9OkKUm6e1QcFTUUK1OMe0sHrl8TYYPjqj+NMgrAIgCOcO
         B/AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412961; x=1798017761;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
        b=vKIWVmPREeqLAxcKsdqE4i93tU655m4NighTUnPLes+/dPlWBJofuCmoFz87u6w0Uo
         yuAwkrB1WDc3s+6FOz8ImTVGb0hiZdkEiirkNEBfz5dMLps13mU/CquFSSknJy87vov6
         aHpClKIkaab2Q9P0/BTqSER5KilkHAWtGKK6xeBTcWy2LbCbH1y2B9ZUMTyXE/1BxhMh
         Wn+jOm5NbjC8TlIp0xKrPBhWRBtjpRTRpg2ko8+4LChbw5dqQD9KeHd/PFxPMDP0uKTJ
         mMpX7Fe061SJak++pLLCGJRv6doObk6vEDVN6L8BLrc4UUFr/jV6IJmq8IEVQz7r3g4o
         +GQA==
X-Forwarded-Encrypted: i=1; AL+hErFO++HxKkE8qjom7mWgAGCVU39l8f/p7+CGoHiy+ry7G7iIG1X0me5KP+6rKxqFtOCREo71wGFt5PWb@vger.kernel.org
X-Gm-Message-State: AB4q+uEnJHCdTZcAx7TkTuuLMsguhRuUpAuTIfKQJss/bkr6jqGpMLGw
	Jjr+AvZmrKzhX1j+QA+eJyD+bE5WFcre4xk6TJusTeZYwb2e2Uv8pVQp
X-Gm-Gg: AZFdTZeOlFJKchdmfuRzq5TAlZ9lX7Fg5K7q+CuyfIPjia6Uj81MOT79f7p9qmNdwa5
	z2Ld19AQu5s/8C+VadBQoeYs27d2OPXktVnLCXDTwHj6v93Wex/9CIj/Dzx1YSjqys/5FJkTPpS
	csajbWYj1OH1ApW1s1ScUkekO9NaNtriaovKS3L8+6/kvDoMx/05srUmLhClqQ8iz3c9GkKJTkU
	1JOh1NkfhlOcUofYms898SiKovHlcq6GUBqaNGvRv5muJ2bwI863H1ah3Pm0Pyh5JaYBqcmb53g
	GkWI9vsrP57sPEoOs1uwd3oevM9khu0kRgBR3x+VWiE5YYQBRBCGYLXr0VWsIdKOsAgCfNvCida
	/ghXP8EpkiycfW2O2QHFMKn8NXQJia7/9Vk4zml4LPx4Pm/HXsNSZ8epH/GpARj7QjqqFFSt3UV
	CS68LzRHTCDbL1YVb8Gzfp4b11/vbzilwkh7eyesFvrgfS302UtINtGSEIF1XnRSL5mvNhc2ksg
	8ZcBqgvJ4IYhE07GLFFOpvDAq/y5bZmjpngwkFGHrt03zazNjR0b7XSb7YSDd5eOQuY/q9v0pnG
	Bd5KhZL6aj+CE731iu3FD/92vpKHvWo3S9SnZwhMhbsi9LjjsVBSK1QhRtdm
X-Received: by 2002:a05:6372:4587:b0:41d:e6f9:1d5c with SMTP id adf61e73a8af0-42831cc94f5mr2206546637.64.1797412960937;
        Wed, 16 Dec 2026 01:22:40 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8c3e9sm2039755a12.24.2026.12.16.01.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:22:40 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: shanshanzhang711@gmail.com
Cc: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	soc@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v4] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 17:22:22 +0800
Message-ID: <20261216092222.125513-1-shanshanzhang711@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The EN7581 GPIO system controller is described as a generic syscon and
simple-mfd device. Its pinctrl child fetches the regmap of the parent
DT node with device_node_to_regmap(), which creates a generic sleeping
syscon regmap on the first miss instead of returning -EPROBE_DEFER.
The PWM controller binding defines a second child of the same node, and
the driver fetches the regmap from its parent device node the same way.
Child probe order therefore determines the regmap lock type.

The IRQ core holds the raw interrupt descriptor lock and then calls the
GPIO irq_chip callbacks. Those callbacks use regmap update, clear and
write helpers, so the access path is:

  raw desc->lock
    -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
      -> regmap helpers
        -> generic syscon regmap lock

The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
regmap only in the pinctrl probe is not robust: any child can create
the generic regmap first, in which case
of_syscon_register_regmap() fails with -EEXIST.

Add a dedicated SoC provider driver and register a raw-spinlock regmap
before the pinctrl and PWM platform drivers probe. The simple-mfd
children are created at arch_initcall_sync time and both child drivers
use module_platform_driver(), which registers at device_initcall level.
This provider is registered at subsys_initcall level with
subsys_platform_driver(), so the shared raw regmap is published before
a child driver can create a generic regmap for the same node. A plain
builtin_platform_driver() registration would happen at device_initcall
level as well, and the built-in initcall order follows the
drivers/Makefile link order,
where pinctrl/ comes before soc/, so the pinctrl driver would probe
first and publish the sleeping regmap.

PROBE_FORCE_SYNCHRONOUS keeps the probe out of the asynchronous probe
workqueue. The probe only maps MMIO and registers the regmap, so it
never returns -EPROBE_DEFER.

Map the register window with devm_ioremap() rather than
devm_ioremap_resource(), like of_syscon_register() does with of_iomap().
devm_ioremap_resource() would take an exclusive request_mem_region() on
the whole window and lock out any future DT child whose reg falls
within it with -EBUSY, which is not the semantics of the generic syscon
this node claims to be.

The driver is built-in only and suppresses bind attributes on purpose:
of_syscon_register_regmap() publishes the regmap in the global syscon
list and has no unregister counterpart, so an unbind after publication
would free the regmap through devres while the syscon list still
references it. The registration is the last operation in probe, so no
failure path can release a published regmap.

Make PINCTRL_AIROHA default y on ARM64 ARCH_AIROHA so that Airoha
arm64 platforms get their pin controller without extra configuration,
as requested during review. imply is a weak select: the implied child
drivers with satisfied dependencies then default to y and can still be
turned off by hand, so AN7581/AN7563/AN7583 default y on arm64, while
the EN7523/EN7528 entries depend on 32-bit arm/ECONET and stay n there.
The provider keeps its own default y for ARM64 ARCH_AIROHA, which is
why the select from the EN7581 pinctrl is no longer needed.

Keep the generic syscon DT ABI by accepting any reg window of at least
one 32-bit register and deriving max_register from its actual size
instead of requiring exactly 0xc0 bytes.

This was found by static analysis; no runtime trace is available and no
EN7581 hardware was available for runtime testing. The provider,
pinctrl-airoha, pinctrl-an7581 and pwm-airoha objects were built with
COMPILE_TEST=y and CONFIG_PREEMPT_RT=y under W=1 without warnings, and
checkpatch.pl --strict is clean.

Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v4:
- Start a new thread instead of replying to v3, as requested by Lee
  Jones.
- Remove Suggested-by: Uwe Kleine-König's review only asked to drop
  <linux/mod_devicetable.h>; the provider design was not his suggestion.
- Drop the pinctrl->sysctl select and make PINCTRL_AIROHA default y on
  ARM64 ARCH_AIROHA, as suggested by Linus Walleij.
- Use subsys_platform_driver() instead of a manual subsys_initcall
  registration, as suggested by Linus Walleij.
- Use devm_ioremap() instead of devm_ioremap_resource() to keep the
  generic syscon no-reservation mapping semantics.
- Drop MODULE_DEVICE_TABLE() and the MODULE_* macros from the built-in
  only driver.
- Drop Cc: stable: the fix uses subsys_platform_driver(), which only
  exists since v7.4; older trees need a manual subsys_initcall variant
  for a backport, so only Fixes: carries the reference.
- Add drivers/soc/airoha/ to the Airoha MAINTAINERS entry.
- Explain why the provider cannot be unbound and why a plain
  builtin_platform_driver() would publish the sleeping regmap first, as
  asked by Linus Walleij.

Link: https://lore.kernel.org/all/20261211051729.542007-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/axnG1S3C390grrCm@monoceros/
---
 MAINTAINERS                                   |  1 +
 drivers/pinctrl/airoha/Kconfig                |  1 +
 drivers/soc/Kconfig                           |  1 +
 drivers/soc/Makefile                          |  1 +
 drivers/soc/airoha/Kconfig                    | 13 +++
 drivers/soc/airoha/Makefile                   |  3 +
 .../soc/airoha/airoha-en7581-gpio-sysctl.c    | 87 +++++++++++++++++++
 7 files changed, 107 insertions(+)
 create mode 100644 drivers/soc/airoha/Kconfig
 create mode 100644 drivers/soc/airoha/Makefile
 create mode 100644 drivers/soc/airoha/airoha-en7581-gpio-sysctl.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0382e6e5f600..575fcae7b32e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2584,6 +2584,7 @@ L:	linux-mediatek@lists.infradead.org (moderated for non-subscribers)
 S:	Odd Fixes
 F:	arch/arm/boot/dts/airoha/
 F:	arch/arm64/boot/dts/airoha/
+F:	drivers/soc/airoha/
 
 ARM/Allwinner SoC Clock Support
 M:	Emilio López <emilio@elopez.com.ar>
diff --git a/drivers/pinctrl/airoha/Kconfig b/drivers/pinctrl/airoha/Kconfig
index 0f0986c81219..09f213dc7e26 100644
--- a/drivers/pinctrl/airoha/Kconfig
+++ b/drivers/pinctrl/airoha/Kconfig
@@ -6,6 +6,7 @@ config PINCTRL_AIROHA
 	tristate "Airoha pin control"
 	depends on OF
 	depends on ARCH_AIROHA || ECONET || COMPILE_TEST
+	default ARM64 && ARCH_AIROHA
 	select PINMUX
 	select GENERIC_PINCONF
 	select GENERIC_PINCTRL_GROUPS
diff --git a/drivers/soc/Kconfig b/drivers/soc/Kconfig
index 483cbdcae153..46f8d227dd48 100644
--- a/drivers/soc/Kconfig
+++ b/drivers/soc/Kconfig
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 menu "SOC (System On Chip) specific Drivers"
 
+source "drivers/soc/airoha/Kconfig"
 source "drivers/soc/amlogic/Kconfig"
 source "drivers/soc/apple/Kconfig"
 source "drivers/soc/aspeed/Kconfig"
diff --git a/drivers/soc/Makefile b/drivers/soc/Makefile
index 5a3efd68355c..a71f59b69b22 100644
--- a/drivers/soc/Makefile
+++ b/drivers/soc/Makefile
@@ -3,6 +3,7 @@
 # Makefile for the Linux Kernel SOC specific device drivers.
 #
 
+obj-y				+= airoha/
 obj-y				+= apple/
 obj-y				+= aspeed/
 obj-$(CONFIG_ARCH_AT91)		+= atmel/
diff --git a/drivers/soc/airoha/Kconfig b/drivers/soc/airoha/Kconfig
new file mode 100644
index 000000000000..587f805026fa
--- /dev/null
+++ b/drivers/soc/airoha/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config AIROHA_EN7581_SYSCTL
+	bool "Airoha EN7581 GPIO system controller"
+	depends on OF && HAS_IOMEM && ((ARM64 && ARCH_AIROHA) || COMPILE_TEST)
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARM64 && ARCH_AIROHA
+	help
+	  Register the EN7581 GPIO system controller as a regmap provider
+	  before the pinctrl and PWM child drivers probe. The shared regmap
+	  uses a raw spinlock so it can also be reached from GPIO interrupt
+	  callbacks on PREEMPT_RT kernels.
diff --git a/drivers/soc/airoha/Makefile b/drivers/soc/airoha/Makefile
new file mode 100644
index 000000000000..eecf06ec20de
--- /dev/null
+++ b/drivers/soc/airoha/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+obj-$(CONFIG_AIROHA_EN7581_SYSCTL) += airoha-en7581-gpio-sysctl.o
diff --git a/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c b/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c
new file mode 100644
index 000000000000..ca062244aab8
--- /dev/null
+++ b/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Airoha EN7581 GPIO system controller
+ *
+ * Copyright (C) 2026 ShanShanZhang <shanshanzhang711@gmail.com>
+ */
+
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+static int airoha_en7581_gpio_sysctl_probe(struct platform_device *pdev)
+{
+	const struct resource *res;
+	struct regmap *regmap;
+	void __iomem *base;
+	resource_size_t size;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -EINVAL;
+
+	size = resource_size(res);
+	if (size < sizeof(u32))
+		return -EINVAL;
+
+	/*
+	 * Use devm_ioremap() instead of devm_ioremap_resource() so, like
+	 * of_syscon_register(), no exclusive request_mem_region() is taken
+	 * and future DT children within this window are not locked out.
+	 */
+	base = devm_ioremap(&pdev->dev, res->start, size);
+	if (!base)
+		return -ENOMEM;
+
+	const struct regmap_config config = {
+		.name = "airoha-gpio-sysctl",
+		.reg_bits = 32,
+		.reg_stride = 4,
+		.val_bits = 32,
+		.max_register = size - sizeof(u32),
+		.max_register_is_0 = size == sizeof(u32),
+		.fast_io = true,
+		.use_raw_spinlock = true,
+	};
+
+	regmap = devm_regmap_init_mmio(&pdev->dev, base, &config);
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
+/*
+ * The simple-mfd children are created at arch_initcall_sync time and their
+ * drivers register at device_initcall level. Register this provider at
+ * subsys_initcall level so the raw regmap is published before any child
+ * driver can call device_node_to_regmap() and create a sleeping generic
+ * regmap for the same node. PROBE_FORCE_SYNCHRONOUS keeps the probe out of
+ * the asynchronous probe workqueue; the probe only maps MMIO and registers
+ * the regmap, so it never returns -EPROBE_DEFER.
+ */
+subsys_platform_driver(airoha_en7581_gpio_sysctl_driver);
-- 
2.43.0

