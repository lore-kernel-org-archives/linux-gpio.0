Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959243;
	b=V6YvtPZcdFjcPp2tJeoz/vLv/eYfBB1EVAxYXG/uPLY2hFLp8+mfik18/xXjPeOnKXDl
	 DRatONdKQlSFgAXR1+6MbY2HOJ0q4/nyzxCqtn82zyr/HpRQYoTSK8MCa13tcL7+/8uvi
	 x3cmQ0apDphzzNyJekl+7rgDSk/dz7KBEwzmy12kRo6cqvOQx7/udkSKsvnaDZEr6efav
	 mMcBPlFEtnHgHmtiEXwCDZQVbMHv+SBEIs0Sx97tKTpXqOBXvOSAJrehPh8BBd+7EN/2N
	 j3hTaECD+MmpzSELlf4I2sJkQA93ii68zMkA0+g3K400GliTIxn9g6w+uw+tmQms6NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959243;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=ssYLZmdTre6w5lQzRJoOQyA3bzIxaUH7GtxYwDkskiM=;
	b=qRsk234EggrPmPyowIa1rZ76fh9U7/dg3So15Efp15r2TEWe/7h2zOqVcpOtFz/ODMuZ
	 co3JDnb7wygRBgD2jzaKF9+K90RA6lTmosuG4YkUL5kfufBzbQnqTrsspuahIFdgNe9Ai
	 U3xSOpJdcXCJcYpua5iO2LPApe7DE6i43Qla9OOKsYtiw/IYWeP/LvCoBIJ2rMkcFIaSW
	 mywYelfNzegsr44qYv9ClhGNqRyj3NXfx7JH/Mx/fgnNMPfdS+H9Bh10983yPoL/zF3dw
	 FQvpmu0yn2oEIBzyAp+5OjXFI6IvAKo+ej/usV/E7W3jqxLzA3CrV9tmLLu2DT1FrNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=dgpgMcpJ;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F78606A339
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 17:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F78606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=dgpgMcpJ
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261222170720euoutp01e79cf6d8c3d715d278c52d008ff7cdf2~zomcd105N0687106871euoutp01b
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 17:07:20 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261222170720euoutp01e79cf6d8c3d715d278c52d008ff7cdf2~zomcd105N0687106871euoutp01b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797959240;
	bh=ssYLZmdTre6w5lQzRJoOQyA3bzIxaUH7GtxYwDkskiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dgpgMcpJzAnNPtV0I7Sb8j7B5bmE6Ua9cZvcF2Lel2ocNpvP8z/lZhMH84a1WTZWs
	 qrwPo+mNF9FfAT3NdfN5CR/WyaFqOtJX4j0pt4GNhLhyX0Gb/H96yK+sFDkytal/gT
	 HyVIDJ2nGNhdeCISVCiTzKmlVimD+2trZhGDsVfM=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261222170719eucas1p14dddd22235ad73830a1e00407f67a22e~zomcMzfqM1971919719eucas1p1S;
	Tue, 22 Dec 2026 17:07:19 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261222170718eusmtip2bfcddf3678d4fc7ea0529adb9f1ced7b~zombg6pmz0249102491eusmtip2k;
	Tue, 22 Dec 2026 17:07:18 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Srinivas Kandagatla
	<srini@kernel.org>, Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Liam Girdwood <lgirdwood@gmail.com>, Mark
	Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai
	<tiwai@suse.com>, Bartosz Golaszewski <brgl@kernel.org>, Bjorn Andersson
	<andersson@kernel.org>, Linus Walleij <linusw@kernel.org>
Subject: [PATCH v1 3/4] pinctrl: qcom: lpass-lpi: Link to the clock
 providers
Date: Tue, 22 Dec 2026 18:07:09 +0100
Message-ID: <298211908e3eeecce9ac7bd594630ba337ff735f.1797612032.git.m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797612032.git.m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261222170719eucas1p14dddd22235ad73830a1e00407f67a22e
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261222170719eucas1p14dddd22235ad73830a1e00407f67a22e
X-EPHeader: CA
X-CMS-RootMailID: 20261222170719eucas1p14dddd22235ad73830a1e00407f67a22e
References: <cover.1797612032.git.m.szyprowski@samsung.com>
	<CGME20261222170719eucas1p14dddd22235ad73830a1e00407f67a22e@eucas1p1.samsung.com>

On QCM2290 the LPI pin controller takes its clock from the q6afe clock
controller, which is a child of the APR service device and is removed
and registered again each time the audio DSP is restarted. fw_devlink
cannot track this, as the DT nodes between the remoteproc and the clock
controller are not devices, so it makes the pin controller a consumer of
the remoteproc device, which stays bound. The pin controller then keeps
using the clocks of the removed controller and fails to runtime resume:

  qcom-sm6115-lpass-lpi-pinctrl a7c0000.pinctrl: __pm_clk_enable: failed to enable clk ..., error -22

Add a device link to every platform device providing a clock. The driver
core then unbinds the pin controller and its consumers before the clock
controller goes away and probes them again once the new one is
registered.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 34 ++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index d855fa3bb3a6..566642238f52 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -9,6 +9,7 @@
 #include <linux/gpio/driver.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/seq_file.h>
@@ -563,6 +564,37 @@ static int lpi_build_pin_desc_groups(struct lpi_pinctrl *pctrl)
 	return ret;
 }
 
+/*
+ * The clocks of the LPI pinctrl can be provided by a controller, which is
+ * destroyed together with its parent (i.e. the q6afe clock controller below
+ * the APR service, when the ADSP is stopped). fw_devlink cannot track such
+ * a relation as the DT nodes in between are not devices, so make the clock
+ * providers explicit suppliers. This way the driver core unbinds the pin
+ * controller (and its users) before the clocks are gone and probes it again
+ * when the provider comes back.
+ */
+static void lpi_pinctrl_link_clk_providers(struct device *dev)
+{
+	struct of_phandle_args args;
+	struct platform_device *provider;
+	int i;
+
+	for (i = 0; !of_parse_phandle_with_args(dev->of_node, "clocks",
+						"#clock-cells", i, &args); i++) {
+		provider = of_find_device_by_node(args.np);
+		of_node_put(args.np);
+		if (!provider)
+			continue;
+
+		if (&provider->dev != dev &&
+		    !device_link_add(dev, &provider->dev, DL_FLAG_AUTOPROBE_CONSUMER))
+			dev_dbg(dev, "failed to link to clock provider %s\n",
+				dev_name(&provider->dev));
+
+		put_device(&provider->dev);
+	}
+}
+
 int lpi_pinctrl_probe(struct platform_device *pdev)
 {
 	const struct lpi_pinctrl_variant_data *data;
@@ -619,6 +651,8 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	if (ret < 0 && ret != -ENODEV)
 		return ret;
 
+	lpi_pinctrl_link_clk_providers(dev);
+
 	pm_runtime_set_autosuspend_delay(dev, 100);
 	pm_runtime_use_autosuspend(dev);
 	ret = devm_pm_runtime_enable(dev);
-- 
2.43.0

