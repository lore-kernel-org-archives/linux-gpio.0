Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043033;
	b=1mjuDYazWb1jhocAU2yPydR9m4p80Vigxp291Df5qWwLlaV0AzFHoaoTH4TSbxm+sOkx
	 SEUl/C0CZ66a7d0KQx6vbRoW/9ElIC2Tz2Qga8mQVOLtfLi4TAL50Vkt+xnQGRSYMjryP
	 3WW82W1JRNkuAPpJHgMBhYMyzcgcMNd0IA4mSz+Cg1wkZuF4hZdy3xHWk4BxvCGiW4C+H
	 yOanQOrZ1lHWbG6N3SxeaiZCuDl8fbMzFy9fr7eoa68+yIBv/Nv/3q6os+nHWDHDLOkKO
	 V7p9zZOgdkQd1OBj43ghKAASdy8LFs+jgWjRvIlg/N+k5FC/1YWwUlqq3iYXi+ByPKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043033;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CdLhQf5nr8ZEn9Tn89LaBGvsq58P/NQB/UeVaYDROAY=;
	b=ppSy78TL8Yt7cWIjpl7u3o27rcHfwLrorfegoQp31kZAbykOXlwhYLVYuV0oLRbjGxiH
	 /uJyL8wzpkX2FJNwn3JuxvKoVrD+48JRlm9gpHSTbRJQBqeJ+nlZxavDjN0Ao3MAjpqm/
	 Huy5kGJgkoDfsTZHCEWSq90EgCm8O2xXc2Tm41AMCGgCtWql+O9XlzEK9jpd2NYDjYYLS
	 kpdMzvmmtxBeMgcpONnewP41yxOcohej2nMvJ3eJT6dFILFBuLJVPS1ZUqVUX+xDXz8WH
	 4DYE0c2KuX1h/iwyOEdZobMi8m9qAqFbd9NfNKkPnWIznZUi3E4UKEbnRj0Cavlg5eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=byI+VwWQ;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B935D606A31A
	for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 16:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B935D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=byI+VwWQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798043033; x=1829579033;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=CdLhQf5nr8ZEn9Tn89LaBGvsq58P/NQB/UeVaYDROAY=;
  b=byI+VwWQ9FrriFzVDHoD6k2cV1iuLygzfxUi7UnZVeRuWHgpjRrTwwHZ
   SBWlb1dIVo5Iom9DdOKxMS0pIH/eN/LnxcEXWjDe6iTqxq0uKiijR5Q+A
   SgsIRM1YCXaFFecAmX9r2r8bBDTEo2L7+k4n8Mkt1st4wH5vipXo4cIaN
   Fn5QXDLGtuv9hwVziHMW6Ep+eGXhHGtotx8sfmhi9n9Cq/g30H1c9i7jO
   KCXcITjKmYPn0HgKvPZyXmyqhG5vk3BuxRFzPPcGg3BVeiGOvMw72q3X/
   uJXbgwLvk26Hu0Ne9UQkkintFjKwmk2ZS2k5vDIA8aJCXiFXzsz0rbdXV
   w==;
X-CSE-ConnectionGUID: 4MSdAYsoTn2qyGQGv8MqOQ==
X-CSE-MsgGUID: pmRBARf3RBq2QmPb9fMbrA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7157940"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7157940"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:23:51 -0800
X-CSE-ConnectionGUID: xMCNTCinT8GBGEOAaTfHPQ==
X-CSE-MsgGUID: KuYq02UoTdiQ48DDEG4IFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="15975480"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa002.fm.intel.com with ESMTP; 23 Dec 2026 08:23:50 -0800
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Andy Shevchenko <andy@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org
Subject: [PATCH v1] pinctrl: intel: Quirk for the pins used as GpioInt() in Direct IRQ mode
Date: Wed, 23 Dec 2026 17:23:49 +0100
Message-ID: <20261223162349.3521134-1-heikki.krogerus@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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

The Direct IRQ mode can be cleared up front for the GPIO pins that are
referenced in the ACPI GpioInt() resources simply by finding them
during probe. That will stop the interrupt storm caused by the GPIO pin
being routed to an IOxAPIC line (that's what the Direct IRQ mode
means) used by other devices. This way the interrupt storm will stop
even when there is no consumer (driver) for the GpioInt().

Other GPIO pins in Direct IRQ mode are not affected.

Signed-off-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
 drivers/pinctrl/intel/pinctrl-intel.c | 130 ++++++++++++++++++++++++--
 drivers/pinctrl/intel/pinctrl-intel.h |   1 +
 2 files changed, 124 insertions(+), 7 deletions(-)

diff --git a/drivers/pinctrl/intel/pinctrl-intel.c b/drivers/pinctrl/intel/pinctrl-intel.c
index dcf61fd8a17a2..b591ddbc5354f 100644
--- a/drivers/pinctrl/intel/pinctrl-intel.c
+++ b/drivers/pinctrl/intel/pinctrl-intel.c
@@ -8,6 +8,7 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/bitmap.h>
 #include <linux/cleanup.h>
 #include <linux/export.h>
 #include <linux/gpio/driver.h>
@@ -515,6 +516,13 @@ static int __intel_gpio_get_gpio_mode(u32 value)
 	return (value & PADCFG0_PMODE_MASK) >> PADCFG0_PMODE_SHIFT;
 }
 
+static bool __intel_gpio_is_direct_irq(u32 value)
+{
+	return (value & PADCFG0_GPIROUTIOXAPIC) &&
+	       (__intel_gpio_get_direction(value) == PAD_CONNECT_INPUT) &&
+	       (__intel_gpio_get_gpio_mode(value) == PADCFG0_PMODE_GPIO);
+}
+
 static int intel_gpio_get_gpio_mode(void __iomem *padcfg0)
 {
 	return __intel_gpio_get_gpio_mode(readl(padcfg0));
@@ -1544,6 +1552,107 @@ static int intel_pinctrl_pm_init(struct intel_pinctrl *pctrl)
 	return 0;
 }
 
+#ifdef CONFIG_ACPI
+static bool intel_pinctrl_clear_direct_irq_mode(struct intel_pinctrl *pctrl, unsigned int pin)
+{
+	void __iomem *padcfg0;
+	bool direct;
+	u32 value;
+
+	if (!intel_pad_usable(pctrl, pin))
+		return false;
+
+	scoped_guard(raw_spinlock_irqsave, &pctrl->lock) {
+		padcfg0 = intel_get_padcfg(pctrl, pin, PADCFG0);
+		value = readl(padcfg0);
+		direct = __intel_gpio_is_direct_irq(value);
+		if (direct)
+			writel(value & ~PADCFG0_GPIROUTIOXAPIC, padcfg0);
+	}
+
+	return direct;
+}
+
+static int intel_pinctrl_gpioint_collect(struct acpi_resource *ares, void *data)
+{
+	struct intel_pinctrl *pctrl = data;
+	struct acpi_resource_gpio *agpio;
+	acpi_handle handle;
+	unsigned int i;
+	int pin;
+
+	if (!acpi_gpio_get_irq_resource(ares, &agpio))
+		return 1;
+
+	if (!agpio->resource_source.string_length)
+		return 1;
+
+	if (ACPI_FAILURE(acpi_get_handle(NULL, agpio->resource_source.string_ptr, &handle)))
+		return 1;
+
+	if (handle != ACPI_HANDLE(pctrl->dev))
+		return 1;
+
+	for (i = 0; i < agpio->pin_table_length; i++) {
+		pin = intel_gpio_to_pin(pctrl, agpio->pin_table[i], NULL, NULL);
+		if (pin < 0 || pin >= pctrl->soc->npins)
+			continue;
+
+		if (intel_pinctrl_clear_direct_irq_mode(pctrl, pin)) {
+			__set_bit(pin, pctrl->direct_irq_cleared);
+			dev_info(pctrl->dev, FW_BUG "pin %u: GpioInt() in Direct IRQ mode, disabling\n",
+				 pin);
+		}
+	}
+
+	/* Don't add to the resource list */
+	return 1;
+}
+
+static acpi_status intel_pinctrl_gpioint_lookup(acpi_handle handle, u32 level,
+						void *data, void **retval)
+{
+	struct acpi_device *adev = acpi_fetch_acpi_dev(handle);
+	LIST_HEAD(res_list);
+
+	if (!adev || !adev->status.present)
+		return AE_OK;
+
+	if (acpi_dev_get_resources(adev, &res_list, intel_pinctrl_gpioint_collect, data) >= 0)
+		acpi_dev_free_resource_list(&res_list);
+
+	return AE_OK;
+}
+
+/*
+ * Some firmware leaves pads used as GpioInt() in Direct IRQ mode, routing
+ * them also to an IOxAPIC line that may be shared with other devices, such
+ * as the LPSS I2C host controller. The idle level of such a pad then causes
+ * an interrupt storm on that line until the GpioInt() consumer requests the
+ * pin, which clears the routing. Clear it up front.
+ */
+static int intel_pinctrl_acpi_init(struct intel_pinctrl *pctrl)
+{
+	if (!ACPI_HANDLE(pctrl->dev))
+		return 0;
+
+	pctrl->direct_irq_cleared = devm_bitmap_zalloc(pctrl->dev, pctrl->soc->npins, GFP_KERNEL);
+	if (!pctrl->direct_irq_cleared)
+		return -ENOMEM;
+
+	/* Find the GpioInt() pins and clear their Direct IRQ routing */
+	acpi_walk_namespace(ACPI_TYPE_DEVICE, ACPI_ROOT_OBJECT, ACPI_UINT32_MAX,
+			    intel_pinctrl_gpioint_lookup, NULL, pctrl, NULL);
+
+	return 0;
+}
+#else
+static int intel_pinctrl_acpi_init(struct intel_pinctrl *pctrl)
+{
+	return 0;
+}
+#endif /* CONFIG_ACPI */
+
 static int intel_pinctrl_probe_pwm(struct intel_pinctrl *pctrl,
 				   struct intel_community *community,
 				   unsigned short capability_offset)
@@ -1684,6 +1793,10 @@ int intel_pinctrl_probe(struct platform_device *pdev,
 	if (IS_ERR(pctrl->pctldev))
 		return PTR_ERR(pctrl->pctldev);
 
+	ret = intel_pinctrl_acpi_init(pctrl);
+	if (ret)
+		return ret;
+
 	ret = intel_gpio_probe(pctrl, irq);
 	if (ret)
 		return ret;
@@ -1768,13 +1881,6 @@ int intel_pinctrl_probe_by_uid(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_NS_GPL(intel_pinctrl_probe_by_uid, "PINCTRL_INTEL");
 
-static bool __intel_gpio_is_direct_irq(u32 value)
-{
-	return (value & PADCFG0_GPIROUTIOXAPIC) &&
-	       (__intel_gpio_get_direction(value) == PAD_CONNECT_INPUT) &&
-	       (__intel_gpio_get_gpio_mode(value) == PADCFG0_PMODE_GPIO);
-}
-
 static bool intel_pinctrl_should_save(struct intel_pinctrl *pctrl, unsigned int pin)
 {
 	const struct pin_desc *pd = pin_desc_get(pctrl->pctldev, pin);
@@ -1793,6 +1899,16 @@ static bool intel_pinctrl_should_save(struct intel_pinctrl *pctrl, unsigned int
 	    gpiochip_line_is_irq(&pctrl->chip, intel_pin_to_gpio(pctrl, pin)))
 		return true;
 
+	/*
+	 * The pins referenced by ACPI GpioInt() resources had the Direct IRQ
+	 * routing disabled during probe. Save and restore them regardless of
+	 * the ownership so that firmware can't re-enable the routing during
+	 * resume.
+	 */
+	if (pctrl->direct_irq_cleared && pin < pctrl->soc->npins &&
+	    test_bit(pin, pctrl->direct_irq_cleared))
+		return true;
+
 	/*
 	 * The firmware on some systems may configure GPIO pins to be
 	 * an interrupt source in so called "direct IRQ" mode. In such
diff --git a/drivers/pinctrl/intel/pinctrl-intel.h b/drivers/pinctrl/intel/pinctrl-intel.h
index b7ee7fd0c5f26..558af4df9e4e7 100644
--- a/drivers/pinctrl/intel/pinctrl-intel.h
+++ b/drivers/pinctrl/intel/pinctrl-intel.h
@@ -263,6 +263,7 @@ struct intel_pinctrl {
 	struct intel_community *communities;
 	size_t ncommunities;
 	struct intel_pinctrl_context context;
+	unsigned long *direct_irq_cleared;
 	int irq;
 };
 
-- 
2.50.1

