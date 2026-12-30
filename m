Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.10.4.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614962;
	b=q/H6jVZrzQeHBJjsqpHo6KzHzdrmgWWH/JdErAnrkmxr4m+ghmchPLU3p/ED7fLaPTfJ
	 oK4v1mdafU5LAI0IOnEaT51W84AOvxBaIM647jxoEgAU8kg5uny4W+ty0l9IozaSIF4Br
	 nO/TGZXL4mq5NAKjTkPTQFlDn133E1QxNrLpWcRfmhOT4kEycmavruJmNjMORL7KSta2x
	 wu50WLcfupDhZtB8uglKpcX8OTjlZi1SmTvIcuAs/UUYM2ZOjNMo4ff2X+eo/FteMsM6J
	 a5WifnBwjs2V4NBXIqDXdX9eWHe2hEYDXrRdg7JQhNjka6nQVyNXdxjJKUN+KPN7OkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614962;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-TM-AS-Product-Ver:X-TM-AS-Result:
	 X-TMASE-MatchedRID:X-TM-AS-User-Approved-Sender:
	 X-TM-AS-User-Blocked-Sender:X-TMASE-Result:X-TMASE-Version:
	 X-TM-SNTS-SMTP;
	bh=bxGjOR0GaRvWXNY51bVNCs+WyGF+vUy5Sy87/5LnDW4=;
	b=mNgQ60SzPiVymkd78UTa4sMZZ4BpEG71SK9G+3mtNuCla62zLnZOJJLCBMKTpylqoKTS
	 F9uZanyEwQefPBSHu69OlR5qgq/Edhkhrd2tccK2IHUFICoIHs2J7H8TrLZE4I4wza5nm
	 txUAld3edouabJ5P0PB1IqH1Pv0FTtMjanOtGzGitZ31gpRJQg2Eq3sfo2ieboV4eGd5a
	 pyszgWnsVy/l5bak4QrFAg844oNKeuB4vV6U3n+wAzA/L8oJZ18HJgyk4B9HIv4lOvAWK
	 jV6oru94Sqdt3igiJ4u+V79loqyqS5uIX3Gy/IeZs04w24J9aG5hMUE2P2Fe0pJpr9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asmedia.com.tw;
	spf=pass smtp.mailfrom=asmedia.com.tw;
	dkim=pass header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=En+RdBNy;
	arc=none smtp.remote-ip=103.10.4.13
Received: from ms.asus.com (ms.asus.com [103.10.4.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AAB606A31F;
	Wed, 30 Dec 2026 07:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30AAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=En+RdBNy
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=asmedia.com.tw; i=@asmedia.com.tw; q=dns/txt;
  s=asmediacomtw; t=1798614960; x=1830150960;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Wb9wBR1GTcqROz2q/bP/+9LpZepVE7dkU6Ht7ZouUPM=;
  b=En+RdBNy6QnhCeG7sg7UlGE8fKdsYCGN0XjSs+MhzIJuMKZPZ0n+Nyy/
   b/RggZuhQLO2Fzl/a9TBsnGwrVvlbsZdis0GHaLx09QFBGhXnB0bG2fTI
   IsNtTCRIDTvlFiLqzXKaLxZsTnQiCQeWa9B64QzffLj52vm9fnk1edNYb
   E=;
X-CSE-ConnectionGUID: rc/9KQzTR7CArjGXjrABcA==
X-CSE-MsgGUID: VQhN7FVXTjayVOONfhFnVA==
Received: from unknown (HELO APZA006TMD.corpnet.asus) ([172.22.47.66])
  by ms.asus.com with ESMTP; 30 Dec 2026 15:15:49 +0800
Received: from mymail.asus.com (42.70.221.125) by APZA006TMD.corpnet.asus
 (172.22.47.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 15:15:47 +0800
From: Szuying Chen <Chloe_Chen@asmedia.com.tw>
To: <brgl@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-gpio@vger.kernel.org>
CC: <Markus.Elfring@web.de>, <linusw@kernel.org>, <Yd_Tseng@asmedia.com.tw>,
	<Jesse1_Chang@asmedia.com.tw>, <Richard_Hsu@asmedia.com.tw>,
	<Chloe_Chen@asmedia.com.tw>
Subject: [PATCH v6] gpio: amdptpci: add support for AMD PT PCI controller
Date: Wed, 30 Dec 2026 15:15:28 +0800
Message-ID: <20261230071528.6015-1-Chloe_Chen@asmedia.com.tw>
X-Mailer: git-send-email 2.48.1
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
Content-Type: text/plain
X-ClientProxiedBy: APZA003MDI.corpnet.asus (172.22.47.31) To
 APZA006TMD.corpnet.asus (172.22.47.66)
X-TM-AS-Product-Ver: SMEX-14.0.0.3239-9.1.2019-30412.004
X-TM-AS-Result: No-10--20.915900-8.000000
X-TMASE-MatchedRID: 2kGot8vQMiODE1gnwKWGushQ2ZMNvRp3yeAmy1uygLnlbwjdfEVENL+I
	ScJnXnqYcuWpm6G6Xunma/wXZpfjXgUTW+/SpSPA8RcXD+rQ7sFSJdgFmaKbIySt1u56pOfAWiY
	Jb0MO1BmV9hb259sFN+OTOe/sTQobXV7SCcp2kYvXIza/NEqjldDDQ0JNLQ+qVFodoZqZmkHDdN
	cpgibzlIreEEt+3sOTbNAOzkVDVLUVwa9o24XPwfSTRsdvWn1oDIRn9iXTiYVzMwsmijNJxcgvw
	b6+mssxwyG8J881CHX6xgdq/6M9yRW01c+t8bYgxxh6MdbXuKDvzXgPRwNu0PKRRDf7VCkpCBjo
	dZULPVBXiBKAUwL46AXijwwvTVq2y1C2A7vhW+wZD7bjq+6lMGzY00haS8QoYcKx85MjSJVoVZg
	alxlsbpMgmvUQU/w2ftTV5S2xLn0yxlgWcGNdNdKNestz3zsC2sWpv5CJQJEXuFtI8RQMebzV19
	9+Ntv1X4NAPGTQZpMpVO7GWI4tVybVpOwR1zMFAbPIuj8krRDdXycy6rwHosfGmiPsaK3tizq/+
	KnjF25SccXcez+Ql/7IiRGiDhsEl53V2UnR5nM7cxOrTsG6RE1PNCqyOwZW7RTT/1Z0YZwxph1v
	VgKbMQObIzLs3GAWEgg3cwDHl/2jYFSFiWs3onGDuy8y1qkusB15x1ZALMXLih9+nHaiyAb9wcB
	d7K6H
X-TM-AS-User-Approved-Sender: No
X-TM-AS-User-Blocked-Sender: No
X-TMASE-Result: 10--20.915900-8.000000
X-TMASE-Version: SMEX-14.0.0.3239-9.1.2019-30412.004
X-TM-SNTS-SMTP:
	42B7F8545A0EBBADD09849B673961AEC8CDEE2F73FB616AC6EF94CB3732CCBE52000:8

The GPIO controller on AMD PT PCI platforms currently has no in-tree
driver, so its pins cannot be used from Linux.

The existing gpio-amdpt driver cannot be reused. Setting aside ACPI
vs. PCI probing, the hardware differs significantly:

 - Register semantics conflict: offset 0x0C controls the clock rate
   in gpio-amdpt but enables interrupts in this controller.
 - Interrupt controller: gpio-amdpt has no interrupt support, while
   this controller has its own INT_LVL, INT_STAT and INT_MASK
   registers that require a full irq_chip implementation.
 - Wakeup: this controller can wake the system from GPIO interrupts,
   which gpio-amdpt does not support.

Only the basic data registers are common, and they are handled
through gpio-generic, so little code is left to share.

Add the gpio-amdptpci driver to support the GPIO functionality on
AMD PT PCI platforms.

The controller has two independent interrupt paths: the GPIO interrupt
registers (INT_*) and a separate wake block (WAKE_*) for GPIO0-11.

Co-developed-by: YD Tseng <Yd_Tseng@asmedia.com.tw>
Signed-off-by: YD Tseng <Yd_Tseng@asmedia.com.tw>
Signed-off-by: Szuying Chen <Chloe_Chen@asmedia.com.tw>
---
V5-> V6:
	- Set gc->can_sleep to true.
	- Check device_may_wakeup() for wake handling.
	- Clear stale WAKE_STAT bits when enabling wake.
	- Replay only enabled wake lines, after IRQs are re-enabled.
	- Reject IRQ_TYPE_EDGE_BOTH for wake lines.
	- Update the wake trigger in irq_set_type().
	- Clear INT_STAT before unmasking on restore.
	- Do not MMIO on irq_ack/mask/unmask while suspended.
	- Release remaining runtime PM references on unbind.
	- Re-read INT_STAT until nothing is pending.
	- Flush posted writes before synchronize_irq().
	- Remove unused wake_mask and use resume_wake_status.
	- Use the gpio_generic_lock_irqsave guard.
V4-> v5:
	- Register hw_clear and the gpiochip before the IRQ handler,
	and keep GPIO interrupts disabled until the handler is installed.
	- Take a runtime PM reference in irq_bus_lock/unlock and in
	direction_input/get_direction.
	- Remove the runtime PM calls from the interrupt handler.
	- Use NOIRQ_SYSTEM_SLEEP_PM_OPS() for the system sleep callbacks.
	- Disable WAKE_EN at suspend if the device is not allowed to wake
	the system.
V3->V4:
	- Kconfig: select GPIO_GENERIC & GPIO_GPIOLIB_IRQCHIP.
	- Use Chip->gen.lock for all register accesses.
	- Keep the controller in D0 while a GPIO IRQ is requested.
	- prode: reorder devres for a safe unbind sequence.
	- Fix build error.
V2->V3:
	- Rework the driver to use gpio-generic.
	- Move runtime PM handling to gpio_chip request() and
	free() callbacks.
	- Simplify locking with guard() and scoped_guard().
	- Use devm_add_action_or_reset() for resource cleanup.
	- Add rationale for a separate driver to the commit message.
	- Regmap was evaluated but not used: the registers are mix of
	8/16/32 bit and it would need more callbacks to define, which
	complicates the code.
v1->v2:
	- Add .irq_request/release_resources to set irq_pm_held flag.
	- switch to devres in probe/remove.
	- Add synchronize_irq().
---
 drivers/gpio/Kconfig         |   8 +
 drivers/gpio/Makefile        |   1 +
 drivers/gpio/gpio-amdptpci.c | 751 +++++++++++++++++++++++++++++++++++
 3 files changed, 760 insertions(+)
 create mode 100644 drivers/gpio/gpio-amdptpci.c

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index a48586bb8edb..a10e96b5295f 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -1833,6 +1833,14 @@ endmenu
 menu "PCI GPIO expanders"
 	depends on PCI

+config GPIO_AMDPTPCI
+	tristate "AMD Promontory PCI GPIO support"
+	depends on X86
+	select GPIO_GENERIC
+	select GPIOLIB_IRQCHIP
+	help
+	  Driver for Promontory IOHub PCI GPIO functionality.
+
 config GPIO_AMD8111
 	tristate "AMD 8111 GPIO driver"
 	depends on X86 || COMPILE_TEST
diff --git a/drivers/gpio/Makefile b/drivers/gpio/Makefile
index dc9e6d643b5b..ca26e98fc8e8 100644
--- a/drivers/gpio/Makefile
+++ b/drivers/gpio/Makefile
@@ -36,6 +36,7 @@ obj-$(CONFIG_GPIO_ALTERA)  		+= gpio-altera.o
 obj-$(CONFIG_GPIO_AMD8111)		+= gpio-amd8111.o
 obj-$(CONFIG_GPIO_AMD_FCH)		+= gpio-amd-fch.o
 obj-$(CONFIG_GPIO_AMDPT)		+= gpio-amdpt.o
+obj-$(CONFIG_GPIO_AMDPTPCI)		+= gpio-amdptpci.o
 obj-$(CONFIG_GPIO_ARIZONA)		+= gpio-arizona.o
 obj-$(CONFIG_GPIO_ASPEED)		+= gpio-aspeed.o
 obj-$(CONFIG_GPIO_ASPEED_SGPIO)		+= gpio-aspeed-sgpio.o
diff --git a/drivers/gpio/gpio-amdptpci.c b/drivers/gpio/gpio-amdptpci.c
new file mode 100644
index 000000000000..d79bd84f4154
--- /dev/null
+++ b/drivers/gpio/gpio-amdptpci.c
@@ -0,0 +1,751 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * gpio-amdptpci.c - AMD Promontory PCI GPIO Controller Driver
+ *
+ * INT_* and WAKE_* are independent paths. INT is configured by
+ * irq_set_type() and disabled across suspend; WAKE is configured only
+ * by irq_set_wake() and reports events in WAKE_STAT during sleep.
+ *
+ * Copyright (C) 2026 ASMedia Technology Inc.
+ * Author:	Chloe Chen <chloe_chen@asmedia.com.tw>
+ *		YD Tseng <yd_tseng@asmedia.com.tw>
+ */
+
+#include <linux/bits.h>
+#include <linux/gpio/driver.h>
+#include <linux/gpio/generic.h>
+#include <linux/interrupt.h>
+#include <linux/irq.h>
+#include <linux/module.h>
+#include <linux/pci.h>
+#include <linux/pm.h>
+#include <linux/pm_runtime.h>
+#include <linux/pm_wakeup.h>
+#include <linux/spinlock.h>
+#include <linux/types.h>
+#include <linux/bitops.h>
+#include <linux/atomic.h>
+
+#define PT27_NUM_GPIOS          24
+#define PT27_WAKE_GPIOS         12
+#define PT27_GPIO_MASK          GENMASK(PT27_NUM_GPIOS - 1, 0)
+#define PT27_WAKE_MASK          GENMASK(PT27_WAKE_GPIOS - 1, 0)
+
+#define PT27_REG_DIR            0x0000
+#define PT27_REG_IN             0x0004
+#define PT27_REG_OUT            0x0008
+#define PT27_REG_INT_EN         0x000C
+#define PT27_REG_INT_LVL        0x0010
+#define PT27_REG_INT_MODE0      0x0014
+#define PT27_REG_INT_MODE1      0x0018
+#define PT27_REG_INT_STAT       0x001C
+#define PT27_REG_INT_MASK       0x0020
+#define PT27_REG_INT_CTL        0x0024
+
+#define PT27_REG_WAKE_EN        0x0034
+#define PT27_REG_WAKE_LVL       0x0036
+#define PT27_REG_WAKE_MODE      0x0038
+#define PT27_REG_WAKE_STAT      0x003A
+
+#define PT27_INT_MODE_MASK      0x3U
+#define PT27_MODE_LEVEL         0x0U
+#define PT27_MODE_RISING        0x1U
+#define PT27_MODE_FALLING       0x2U
+#define PT27_MODE_BOTH          0x3U
+
+#define PT27_INT_CTL_MODE       BIT(0)
+#define PT27_INT_CTL_PAD_EN     BIT(2)
+
+#define PT27_AUTOSUSPEND_DELAY_MS   2000
+
+struct pt27_saved_regs {
+	u32 dir;
+	u32 out;
+	u32 int_en;
+	u32 int_lvl;
+	u32 int_mode0;
+	u16 int_mode1;
+	u32 int_mask;
+	u8  int_ctl;
+	u16 wake_en;
+	u16 wake_lvl;
+	u16 wake_mode;
+};
+
+struct pt27_gpio {
+	struct device			*dev;
+	struct gpio_generic_chip	gen;
+	void __iomem			*base;
+
+	int (*orig_dir_in)(struct gpio_chip *gc, unsigned int gpio);
+	int (*orig_get_dir)(struct gpio_chip *gc, unsigned int gpio);
+
+	struct pt27_saved_regs		saved;
+	atomic_t			pm_refs;
+	u16				resume_wake_status;
+	int				irq;
+};
+
+static void pt27_save_regs(struct pt27_gpio *chip)
+{
+	chip->saved.dir       = ioread32(chip->base + PT27_REG_DIR);
+	chip->saved.out       = ioread32(chip->base + PT27_REG_OUT);
+
+	chip->saved.int_en    = ioread32(chip->base + PT27_REG_INT_EN);
+	chip->saved.int_lvl   = ioread32(chip->base + PT27_REG_INT_LVL);
+	chip->saved.int_mode0 = ioread32(chip->base + PT27_REG_INT_MODE0);
+	chip->saved.int_mode1 = ioread16(chip->base + PT27_REG_INT_MODE1);
+	chip->saved.int_mask  = ioread32(chip->base + PT27_REG_INT_MASK);
+	chip->saved.int_ctl   = ioread8(chip->base + PT27_REG_INT_CTL);
+
+	chip->saved.wake_en   = ioread16(chip->base + PT27_REG_WAKE_EN);
+	chip->saved.wake_lvl  = ioread16(chip->base + PT27_REG_WAKE_LVL);
+	chip->saved.wake_mode = ioread16(chip->base + PT27_REG_WAKE_MODE);
+}
+
+static void pt27_restore_regs(struct pt27_gpio *chip)
+{
+
+	iowrite32(0,              chip->base + PT27_REG_INT_EN);
+	iowrite32(PT27_GPIO_MASK, chip->base + PT27_REG_INT_MASK);
+
+	iowrite32(chip->saved.out,       chip->base + PT27_REG_OUT);
+	iowrite32(chip->saved.dir,       chip->base + PT27_REG_DIR);
+
+	iowrite32(chip->saved.int_lvl,   chip->base + PT27_REG_INT_LVL);
+	iowrite32(chip->saved.int_mode0, chip->base + PT27_REG_INT_MODE0);
+	iowrite16(chip->saved.int_mode1, chip->base + PT27_REG_INT_MODE1);
+	iowrite8(chip->saved.int_ctl,    chip->base + PT27_REG_INT_CTL);
+
+	iowrite16(chip->saved.wake_lvl,  chip->base + PT27_REG_WAKE_LVL);
+	iowrite16(chip->saved.wake_mode, chip->base + PT27_REG_WAKE_MODE);
+	iowrite16(chip->saved.wake_en,   chip->base + PT27_REG_WAKE_EN);
+
+	iowrite32(PT27_GPIO_MASK,  chip->base + PT27_REG_INT_STAT);
+
+	iowrite32(chip->saved.int_mask, chip->base + PT27_REG_INT_MASK);
+	iowrite32(chip->saved.int_en,   chip->base + PT27_REG_INT_EN);
+	ioread32(chip->base + PT27_REG_INT_EN);
+}
+
+static int pt27_gpio_request(struct gpio_chip *gc, unsigned int offset)
+{
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+	int   ret;
+
+	ret = pm_runtime_resume_and_get(chip->dev);
+	if (ret < 0) {
+		dev_err(gc->parent, "%s: cannot resume for GPIO%u: %d\n",  __func__, offset, ret);
+		return ret;
+	}
+
+	atomic_inc(&chip->pm_refs);
+	return 0;
+}
+
+static void pt27_gpio_free(struct gpio_chip *gc, unsigned int offset)
+{
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+
+	atomic_dec(&chip->pm_refs);
+	pm_runtime_put_autosuspend(chip->dev);
+}
+
+static int pt27_irq_reqres(struct irq_data *d)
+{
+	struct gpio_chip *gc   = irq_data_get_irq_chip_data(d);
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+	int   ret;
+
+	ret = pm_runtime_resume_and_get(chip->dev);
+	if (ret < 0) {
+		dev_err(gc->parent, "%s: Fail to resume controller for IRQ: %d\n",  __func__, ret);
+		return ret;
+	}
+
+	ret = gpiochip_reqres_irq(gc, irqd_to_hwirq(d));
+	if (ret) {
+		pm_runtime_put_autosuspend(chip->dev);
+		return ret;
+	}
+
+	atomic_inc(&chip->pm_refs);
+	return 0;
+}
+
+static void pt27_irq_relres(struct irq_data *d)
+{
+	struct gpio_chip *gc   = irq_data_get_irq_chip_data(d);
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+
+	gpiochip_relres_irq(gc, irqd_to_hwirq(d));
+	atomic_dec(&chip->pm_refs);
+	pm_runtime_put_autosuspend(chip->dev);
+}
+
+static void pt27_irq_lock(struct irq_data *d)
+{
+	struct gpio_chip *gc   = irq_data_get_irq_chip_data(d);
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+	int   ret;
+
+	ret = pm_runtime_resume_and_get(chip->dev);
+	if (ret < 0) {
+		dev_err(gc->parent, "irq_bus_lock: resume failed: %d\n", ret);
+		pm_runtime_get_noresume(chip->dev);
+	}
+}
+
+static void pt27_irq_unlock(struct irq_data *d)
+{
+	struct gpio_chip *gc   = irq_data_get_irq_chip_data(d);
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+
+	pm_runtime_put_autosuspend(chip->dev);
+}
+
+static int pt27_dir_in(struct gpio_chip *gc, unsigned int gpio)
+{
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(chip->dev);
+	if (ret)
+		return ret;
+
+	ret = chip->orig_dir_in(gc, gpio);
+
+	pm_runtime_put_autosuspend(chip->dev);
+	return ret;
+}
+
+static int pt27_get_dir(struct gpio_chip *gc, unsigned int gpio)
+{
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(chip->dev);
+	if (ret)
+		return ret;
+
+	ret = chip->orig_get_dir(gc, gpio);
+
+	pm_runtime_put_autosuspend(chip->dev);
+	return ret;
+}
+
+static void pt27_irq_mask(struct irq_data *d)
+{
+	struct gpio_chip *gc   = irq_data_get_irq_chip_data(d);
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+	irq_hw_number_t   hwirq = irqd_to_hwirq(d);
+
+	guard(gpio_generic_lock_irqsave)(&chip->gen);
+
+	chip->saved.int_mask |= BIT(hwirq);
+	if (!pm_runtime_status_suspended(chip->dev))
+		iowrite32(chip->saved.int_mask, chip->base + PT27_REG_INT_MASK);
+
+	gpiochip_disable_irq(gc, hwirq);
+}
+
+static void pt27_irq_unmask(struct irq_data *d)
+{
+	struct gpio_chip *gc   = irq_data_get_irq_chip_data(d);
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+	irq_hw_number_t   hwirq = irqd_to_hwirq(d);
+
+	gpiochip_enable_irq(gc, hwirq);
+
+	guard(gpio_generic_lock_irqsave)(&chip->gen);
+	chip->saved.int_mask &= ~BIT(hwirq);
+
+	if (!pm_runtime_status_suspended(chip->dev))
+		iowrite32(chip->saved.int_mask, chip->base + PT27_REG_INT_MASK);
+}
+
+static void pt27_irq_ack(struct irq_data *d)
+{
+	struct gpio_chip *gc   = irq_data_get_irq_chip_data(d);
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+
+	guard(gpio_generic_lock_irqsave)(&chip->gen);
+
+	if (!pm_runtime_status_suspended(chip->dev))
+		iowrite32(BIT(irqd_to_hwirq(d)), chip->base + PT27_REG_INT_STAT);
+}
+
+static int pt27_irq_set_type(struct irq_data *d, unsigned int type)
+{
+	struct gpio_chip *gc   = irq_data_get_irq_chip_data(d);
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+	irq_hw_number_t   hwirq = irqd_to_hwirq(d);
+	bool wake_enabled = irqd_is_wakeup_set(d);
+	u16 wake_lvl, wake_mode;
+	u8  lvl_bit, mode_val;
+	unsigned int shift;
+
+	switch (type) {
+	case IRQ_TYPE_LEVEL_HIGH:
+		lvl_bit = 1;
+		mode_val = PT27_MODE_LEVEL;
+		break;
+
+	case IRQ_TYPE_LEVEL_LOW:
+		lvl_bit = 0;
+		mode_val = PT27_MODE_LEVEL;
+		break;
+
+	case IRQ_TYPE_EDGE_RISING:
+		lvl_bit = 1;
+		mode_val = PT27_MODE_RISING;
+		break;
+
+	case IRQ_TYPE_EDGE_FALLING:
+		lvl_bit = 0;
+		mode_val = PT27_MODE_FALLING;
+		break;
+
+	case IRQ_TYPE_EDGE_BOTH:
+		if (wake_enabled)
+			return -EOPNOTSUPP;
+		lvl_bit = 0;
+		mode_val = PT27_MODE_BOTH;
+		break;
+
+	default:
+		return -EINVAL;
+
+	}
+
+	scoped_guard(gpio_generic_lock_irqsave, &chip->gen) {
+		if (wake_enabled && pm_runtime_status_suspended(chip->dev))
+			return -EIO;
+
+		if (lvl_bit)
+			chip->saved.int_lvl |= BIT(hwirq);
+		else
+			chip->saved.int_lvl &= ~BIT(hwirq);
+
+		if (hwirq < 16) {
+			shift = hwirq * 2;
+			chip->saved.int_mode0 &= ~(PT27_INT_MODE_MASK << shift);
+			chip->saved.int_mode0 |= (u32)mode_val << shift;
+		} else {
+			shift = (hwirq - 16) * 2;
+			chip->saved.int_mode1 &= (u16)~(PT27_INT_MODE_MASK << shift);
+			chip->saved.int_mode1 |= (u16)((u16)mode_val << shift);
+		}
+
+		if (!pm_runtime_status_suspended(chip->dev)) {
+
+			iowrite32(chip->saved.int_lvl,   chip->base + PT27_REG_INT_LVL);
+			iowrite32(chip->saved.int_mode0, chip->base + PT27_REG_INT_MODE0);
+			iowrite16(chip->saved.int_mode1, chip->base + PT27_REG_INT_MODE1);
+			iowrite32(BIT(hwirq), chip->base + PT27_REG_INT_STAT);
+
+			if (wake_enabled) {
+				wake_lvl = ioread16(chip->base + PT27_REG_WAKE_LVL);
+				wake_mode = ioread16(chip->base + PT27_REG_WAKE_MODE);
+				if (type & IRQ_TYPE_LEVEL_MASK)
+					wake_mode |= BIT(hwirq);
+				else
+					wake_mode &= ~BIT(hwirq);
+				if (type == IRQ_TYPE_LEVEL_HIGH || type == IRQ_TYPE_EDGE_RISING)
+					wake_lvl |= BIT(hwirq);
+				else
+					wake_lvl &= ~BIT(hwirq);
+
+				iowrite16(wake_lvl, chip->base + PT27_REG_WAKE_LVL);
+				iowrite16(wake_mode, chip->base + PT27_REG_WAKE_MODE);
+			}
+		}
+	}
+
+	if (type & IRQ_TYPE_LEVEL_MASK)
+		irq_set_handler_locked(d, handle_level_irq);
+	else
+		irq_set_handler_locked(d, handle_edge_irq);
+
+	return 0;
+}
+
+static int pt27_irq_set_wake(struct irq_data *d, unsigned int on)
+{
+	struct gpio_chip *gc   = irq_data_get_irq_chip_data(d);
+	struct pt27_gpio *chip = gpiochip_get_data(gc);
+	irq_hw_number_t   hwirq = irqd_to_hwirq(d);
+	unsigned int trig = irqd_get_trigger_type(d);
+	u16     wake_en, wake_lvl, wake_mode;
+
+	if (hwirq >= PT27_WAKE_GPIOS) {
+		dev_dbg(chip->dev, "%s: GPIO%lu does not support wake (max GPIO%u)\n", __func__, hwirq, PT27_WAKE_GPIOS - 1);
+		return -EINVAL;
+	}
+
+	if (on && trig == IRQ_TYPE_NONE)
+		return -EINVAL;
+
+	if (on && trig == IRQ_TYPE_EDGE_BOTH)
+		return -EOPNOTSUPP;
+
+	if (pm_runtime_status_suspended(chip->dev))
+		return -EIO;
+
+	guard(gpio_generic_lock_irqsave)(&chip->gen);
+
+	wake_en   = ioread16(chip->base + PT27_REG_WAKE_EN);
+	wake_lvl  = ioread16(chip->base + PT27_REG_WAKE_LVL);
+	wake_mode = ioread16(chip->base + PT27_REG_WAKE_MODE);
+
+	if (on) {
+		wake_en |= BIT(hwirq);
+		if (trig & IRQ_TYPE_LEVEL_MASK) {
+			wake_mode |= BIT(hwirq);
+			if (trig == IRQ_TYPE_LEVEL_HIGH)
+				wake_lvl |= BIT(hwirq);
+			else
+				wake_lvl &= ~BIT(hwirq);
+		} else {
+			wake_mode &= ~BIT(hwirq);
+			if (trig == IRQ_TYPE_EDGE_RISING)
+				wake_lvl |= BIT(hwirq);
+			else
+				wake_lvl &= ~BIT(hwirq);
+		}
+	} else {
+		wake_en &= ~BIT(hwirq);
+	}
+
+	iowrite16(wake_lvl,  chip->base + PT27_REG_WAKE_LVL);
+	iowrite16(wake_mode, chip->base + PT27_REG_WAKE_MODE);
+	if (on)
+		iowrite16(BIT(hwirq), chip->base + PT27_REG_WAKE_STAT);
+	iowrite16(wake_en,   chip->base + PT27_REG_WAKE_EN);
+	return 0;
+}
+
+static const struct irq_chip pt27_gpio_irq_chip = {
+	.name				= "pt27_gpio",
+	.irq_ack				= pt27_irq_ack,
+	.irq_mask			= pt27_irq_mask,
+	.irq_unmask			= pt27_irq_unmask,
+	.irq_set_type			= pt27_irq_set_type,
+	.irq_set_wake			= pt27_irq_set_wake,
+	.irq_request_resources		= pt27_irq_reqres,
+	.irq_release_resources		= pt27_irq_relres,
+	.irq_bus_lock			= pt27_irq_lock,
+	.irq_bus_sync_unlock		= pt27_irq_unlock,
+	.flags				= IRQCHIP_IMMUTABLE,
+};
+
+static irqreturn_t pt27_gpio_isr(int irq, void *data)
+{
+	struct pt27_gpio *chip = data;
+	irqreturn_t ret = IRQ_NONE;
+	unsigned long pending;
+	unsigned int hwirq;
+
+	do {
+		scoped_guard(gpio_generic_lock_irqsave, &chip->gen) {
+			pending = ioread32(chip->base + PT27_REG_INT_STAT) &
+				  ~ioread32(chip->base + PT27_REG_INT_MASK) &
+				  ioread32(chip->base + PT27_REG_INT_EN) &
+				  PT27_GPIO_MASK;
+		}
+
+		for_each_set_bit(hwirq, &pending, PT27_NUM_GPIOS) {
+			ret = IRQ_HANDLED;
+
+			if (generic_handle_domain_irq(chip->gen.gc.irq.domain, hwirq)) {
+				dev_warn_ratelimited(chip->dev, "unhandled GPIO%u IRQ, masking\n", hwirq);
+
+				guard(gpio_generic_lock_irqsave)(&chip->gen);
+				chip->saved.int_mask |= BIT(hwirq);
+				iowrite32(chip->saved.int_mask, chip->base + PT27_REG_INT_MASK);
+				iowrite32(BIT(hwirq), chip->base + PT27_REG_INT_STAT);
+			}
+		}
+	} while (pending);
+
+	return ret;
+}
+
+static void pt27_hw_clear(void *data)
+{
+	struct pt27_gpio *chip = data;
+
+	iowrite32(0, chip->base + PT27_REG_INT_EN);
+	iowrite32(PT27_GPIO_MASK, chip->base + PT27_REG_INT_MASK);
+	iowrite32(PT27_GPIO_MASK, chip->base + PT27_REG_INT_STAT);
+	iowrite16(0, chip->base + PT27_REG_WAKE_EN);
+	iowrite16(PT27_WAKE_MASK, chip->base + PT27_REG_WAKE_STAT);
+
+	while (atomic_dec_if_positive(&chip->pm_refs) >= 0)
+		pm_runtime_put_autosuspend(chip->dev);
+}
+
+static void pt27_hw_init(struct pt27_gpio *chip)
+{
+	u8 int_ctl;
+
+	int_ctl  = ioread8(chip->base + PT27_REG_INT_CTL);
+	int_ctl |=  PT27_INT_CTL_MODE;
+	int_ctl &= ~PT27_INT_CTL_PAD_EN;
+	iowrite8(int_ctl, chip->base + PT27_REG_INT_CTL);
+
+	pt27_hw_clear(chip);
+}
+
+static int pt27_gpio_probe(struct pci_dev *pdev, const struct pci_device_id *id)
+{
+	struct device *dev = &pdev->dev;
+	struct gpio_generic_chip_config config = { };
+	struct pt27_gpio *chip;
+	struct gpio_chip *gc;
+	struct gpio_irq_chip *girq;
+	int ret;
+
+	chip = devm_kzalloc(dev, sizeof(*chip), GFP_KERNEL);
+	if (!chip)
+		return -ENOMEM;
+
+	chip->dev = dev;
+	pci_set_drvdata(pdev, chip);
+
+	ret = pcim_enable_device(pdev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable PCI device\n");
+
+	chip->base = pcim_iomap_region(pdev, 0, "pt27_gpio");
+	if (IS_ERR(chip->base))
+		return dev_err_probe(dev, PTR_ERR(chip->base), "failed to claim and map BAR0\n");
+
+	pci_set_master(pdev);
+
+	ret = pci_alloc_irq_vectors(pdev, 1, 1, PCI_IRQ_MSI | PCI_IRQ_MSIX);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "failed to allocate MSI/MSI-X vector\n");
+
+	chip->irq = pci_irq_vector(pdev, 0);
+
+	pt27_hw_init(chip);
+	pt27_save_regs(chip);
+
+	ret = devm_add_action_or_reset(dev, pt27_hw_clear, chip);
+	if (ret)
+		return ret;
+
+	config.dev    = dev;
+	config.sz     = 4;
+	config.dat    = chip->base + PT27_REG_IN;
+	config.set    = chip->base + PT27_REG_OUT;
+	config.dirout = chip->base + PT27_REG_DIR;
+	config.flags  = GPIO_GENERIC_READ_OUTPUT_REG_SET;
+
+	ret = gpio_generic_chip_init(&chip->gen, &config);
+	if (ret)
+		return dev_err_probe(dev, ret, "generic chip init failed\n");
+
+	gc = &chip->gen.gc;
+	gc->label     = dev_name(dev);
+	gc->parent    = dev;
+	gc->owner     = THIS_MODULE;
+	gc->base      = -1;
+	gc->ngpio     = PT27_NUM_GPIOS;
+	gc->can_sleep = true;
+	gc->request   = pt27_gpio_request;
+	gc->free      = pt27_gpio_free;
+
+	chip->orig_dir_in  = chip->gen.gc.direction_input;
+	chip->orig_get_dir = chip->gen.gc.get_direction;
+	gc->direction_input  = pt27_dir_in;
+	gc->get_direction = pt27_get_dir;
+
+	girq = &gc->irq;
+	gpio_irq_chip_set_chip(girq, &pt27_gpio_irq_chip);
+	girq->parent_handler = NULL;
+	girq->num_parents    = 0;
+	girq->parents        = NULL;
+	girq->default_type   = IRQ_TYPE_NONE;
+	girq->handler        = handle_bad_irq;
+
+	ret = devm_device_init_wakeup(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable wake capability\n");
+
+	dev_pm_set_driver_flags(dev, DPM_FLAG_SMART_SUSPEND);
+
+	pm_runtime_set_autosuspend_delay(dev, PT27_AUTOSUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(dev);
+
+	/* Disable GPIO interrupts. */
+	iowrite32(0, chip->base + PT27_REG_INT_EN);
+
+	ret = devm_gpiochip_add_data(dev, gc, chip);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to register GPIO chip\n");
+		goto err_pm_disable;
+	}
+
+	ret = devm_request_irq(dev, chip->irq, pt27_gpio_isr, IRQF_NO_THREAD, dev_name(dev), chip);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to request IRQ %d\n", chip->irq);
+		goto err_pm_disable;
+	}
+
+	/* Enable GPIO interrupts. */
+	iowrite32(PT27_GPIO_MASK, chip->base + PT27_REG_INT_EN);
+
+	dev_info(dev,
+		"PT27 GPIO controller: %u GPIOs (%u wake-capable), IRQ=%d (%s)\n",
+		PT27_NUM_GPIOS, PT27_WAKE_GPIOS,
+		chip->irq,
+		pdev->msix_enabled ? "MSI-X" : "MSI");
+
+	pm_runtime_put_noidle(dev);
+	pm_runtime_allow(dev);
+	return 0;
+
+err_pm_disable:
+	pm_runtime_dont_use_autosuspend(dev);
+	return ret;
+}
+
+static void pt27_gpio_remove(struct pci_dev *pdev)
+{
+	struct device *dev = &pdev->dev;
+
+	pm_runtime_forbid(dev);
+	pm_runtime_get_noresume(dev);
+	pm_runtime_dont_use_autosuspend(dev);
+
+}
+
+static int __maybe_unused pt27_gpio_suspend__noirq(struct device *dev)
+{
+	struct pt27_gpio *chip = dev_get_drvdata(dev);
+
+	if (pm_runtime_status_suspended(dev))
+		return 0;
+
+	scoped_guard(gpio_generic_lock_irqsave, &chip->gen) {
+		pt27_save_regs(chip);
+
+		iowrite32(0, chip->base + PT27_REG_INT_EN);
+		iowrite16(0, chip->base + PT27_REG_WAKE_EN);
+		iowrite16(PT27_WAKE_MASK, chip->base + PT27_REG_WAKE_STAT);
+
+		if (device_may_wakeup(dev))
+			iowrite16(chip->saved.wake_en & PT27_WAKE_MASK, chip->base + PT27_REG_WAKE_EN);
+
+		/* Flush posted PCI writes. */
+		ioread16(chip->base + PT27_REG_WAKE_EN);
+	}
+
+	synchronize_irq(chip->irq);
+	return 0;
+}
+
+static int __maybe_unused pt27_gpio_resume__noirq(struct device *dev)
+{
+	struct pt27_gpio *chip = dev_get_drvdata(dev);
+	u16 wake_status;
+
+	if (pm_runtime_status_suspended(dev))
+		return 0;
+
+	scoped_guard(gpio_generic_lock_irqsave, &chip->gen) {
+		wake_status = ioread16(chip->base + PT27_REG_WAKE_STAT) & PT27_WAKE_MASK;
+		if (wake_status)
+			iowrite16(wake_status, chip->base + PT27_REG_WAKE_STAT);
+
+		if (device_may_wakeup(dev))
+			chip->resume_wake_status = wake_status & chip->saved.wake_en;
+
+		pt27_restore_regs(chip);
+	}
+	return 0;
+}
+
+static int __maybe_unused pt27_gpio_resume(struct device *dev)
+{
+	struct pt27_gpio *chip = dev_get_drvdata(dev);
+	unsigned long replay;
+	unsigned int hwirq;
+
+	scoped_guard(gpio_generic_lock_irqsave, &chip->gen) {
+		replay = chip->resume_wake_status;
+		chip->resume_wake_status = 0;
+	}
+
+	if (!replay)
+		return 0;
+
+	pm_wakeup_event(dev, 0);
+
+	for_each_set_bit(hwirq, &replay, PT27_WAKE_GPIOS)
+		generic_handle_domain_irq_safe(chip->gen.gc.irq.domain, hwirq);
+
+	return 0;
+}
+
+static int __maybe_unused pt27_gpio_runtime_suspend(struct device *dev)
+{
+	struct pt27_gpio *chip = dev_get_drvdata(dev);
+
+	scoped_guard(gpio_generic_lock_irqsave, &chip->gen) {
+		pt27_save_regs(chip);
+		iowrite32(0, chip->base + PT27_REG_INT_EN);
+		ioread32(chip->base + PT27_REG_INT_EN);
+	}
+
+	synchronize_irq(chip->irq);
+	return 0;
+}
+
+static int __maybe_unused pt27_gpio_runtime_resume(struct device *dev)
+{
+	struct pt27_gpio *chip = dev_get_drvdata(dev);
+	u16 wake_status;
+
+	wake_status = ioread16(chip->base + PT27_REG_WAKE_STAT) & PT27_WAKE_MASK;
+	if (wake_status)
+		iowrite16(wake_status, chip->base + PT27_REG_WAKE_STAT);
+
+	guard(gpio_generic_lock_irqsave)(&chip->gen);
+		pt27_restore_regs(chip);
+
+	return 0;
+}
+
+static const struct dev_pm_ops pt27_gpio_pm_ops __maybe_unused = {
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(pt27_gpio_suspend__noirq, pt27_gpio_resume__noirq)
+	SYSTEM_SLEEP_PM_OPS(NULL, pt27_gpio_resume)
+	RUNTIME_PM_OPS(pt27_gpio_runtime_suspend, pt27_gpio_runtime_resume, NULL)
+};
+
+#define PCI_DEVICE_ID_PT27	0x444b
+
+static const struct pci_device_id pt27_gpio_pci_ids[] = {
+	{ PCI_DEVICE(PCI_VENDOR_ID_AMD, PCI_DEVICE_ID_PT27) },
+	{ }
+};
+MODULE_DEVICE_TABLE(pci, pt27_gpio_pci_ids);
+
+static struct pci_driver pt27_gpio_pci_driver = {
+	.name     = "ptpci-gpio",
+	.id_table = pt27_gpio_pci_ids,
+	.probe    = pt27_gpio_probe,
+	.remove   = pt27_gpio_remove,
+	.driver   = {
+		.pm = pm_ptr(&pt27_gpio_pm_ops),
+	},
+};
+
+module_pci_driver(pt27_gpio_pci_driver);
+
+MODULE_AUTHOR("Chloe Chen <chloe_chen@asmedia.com.tw>");
+MODULE_AUTHOR("YD Tseng <yd_tseng@asmedia.com.tw>");
+MODULE_DESCRIPTION("AMD Promontory PCI GPIO Driver");
+MODULE_LICENSE("GPL");
--
2.48.1

