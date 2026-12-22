Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959243;
	b=kwFE/anY8KpriuHa93dmZesexnOu0qnIkwWb18uWKNmeri6mfKCx2sEJpLw8rH2SSE3/
	 P9F0m1rTLdIWwy5kr+FhgnAkGRB+50oT0PuR70xMCesldvHpqT2LFzO/F6tUxlwESy62B
	 jH5xw5ntXpq+k4xEJrp8y8d8yaRB77XKUyIT9zw+TTE7lYFPu8Bq9cdaLm561WvVgp6HJ
	 s9uEsci3LeoUe3TdN9RI6Q6l+o8MoiTEL+qmt/2fKEDo0jz90dVD8XC3BblW/vIKzHhPR
	 ed1n4GqcNTGF+R0V80C59oOENwW2+6hN3kds5NCVEGWLRxnjfhpnVr0G51yHD09JY+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959243;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=hT6+P7ROZ2axk0cKjUmPbaxl1FFdq06yAgn3QYXpy1c=;
	b=MEDtb6wsgYInopNybfKubid3b6n6bivwBCu3iQYPyDSFctC+MkVozFK9UbXJUCx42+zv
	 0bHF/cFBE1w4rKJNqc8VNLvEqfn3FfJkp2eI6dUphI5N4lRUh9GcRNDbk3MFwGnxS+JU3
	 z03brzEjbCBHS9bkKjhs1GUB0JvPUsNDw3XDq/aTepClcDt/8wXlQO1Cr5GoUV7rIEjj0
	 HJzpJbdqXvqou7EVpZn7BJSxWwM0XZygNI2zqVJ6aYbgN55aZx08zEsdm/sNQ8w+tIYHe
	 XXd8SNdVRPEETtBiR6bhB1geYgFctwp+4gXuDESiyfTgmkx6S3VF82ugijsIH7uj4Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Z+w2sqUn;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33B3606A698
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 17:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33B3606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Z+w2sqUn
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261222170720euoutp01cc111f01d4184ad41100091982b57d92~zomdYU36-1448014480euoutp01D
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 17:07:20 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261222170720euoutp01cc111f01d4184ad41100091982b57d92~zomdYU36-1448014480euoutp01D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797959241;
	bh=hT6+P7ROZ2axk0cKjUmPbaxl1FFdq06yAgn3QYXpy1c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Z+w2sqUnI7MUxy4jijuqEp7SE4i/hsvdxgrO0fnqgdaTM7hO3pWTWzJY6OKAar7t0
	 QYbwiHc8HrdBhZkJiM/1nljGg2M92PhN8oLkMWQCr+w3H7b9yPlxsnjPY4PTbA/p5E
	 hmMf1nJnHmrdwX1osi9CF5xH6wYBh2TgOEj9fe4g=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261222170720eucas1p183a6d80ed1ce4035e2cc8781125d3f05~zomc90BrA2005920059eucas1p1X;
	Tue, 22 Dec 2026 17:07:20 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261222170719eusmtip219a1f64ce1def6c16e095d1e37e4b63d~zomcSB_g00192301923eusmtip29;
	Tue, 22 Dec 2026 17:07:19 +0000 (GMT)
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
Subject: [PATCH v1 4/4] ASoC: codecs: lpass-macro: Link to the clock
 providers
Date: Tue, 22 Dec 2026 18:07:10 +0100
Message-ID: <fced5ac0d8bb68e894e4849865d684c2ed6fb84d.1797612032.git.m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261222170720eucas1p183a6d80ed1ce4035e2cc8781125d3f05
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261222170720eucas1p183a6d80ed1ce4035e2cc8781125d3f05
X-EPHeader: CA
X-CMS-RootMailID: 20261222170720eucas1p183a6d80ed1ce4035e2cc8781125d3f05
References: <cover.1797612032.git.m.szyprowski@samsung.com>
	<CGME20261222170720eucas1p183a6d80ed1ce4035e2cc8781125d3f05@eucas1p1.samsung.com>

The LPASS macros take their clocks from the q6afe clock controller on
QCM2290, which is a child of the APR service device and is removed and
registered again each time the audio DSP is restarted. fw_devlink cannot
track this, as the DT nodes between the remoteproc and the clock
controller are not devices, so it makes the macros consumers of the
remoteproc device, which stays bound. The macros then keep using the
clocks of the removed controller and runtime PM warns:

  clk_unregister: unregistering prepared clock: LPASS_CLK_ID_TX_CORE_MCLK
  WARNING: drivers/clk/clk.c:1269 at clk_core_disable+0x318/0x320
  LPASS_CLK_ID_TX_CORE_NPL_MCLK already disabled
  WARNING: drivers/clk/clk.c:4598 at clk_nodrv_disable_unprepare+0x4/0xc

Add a device link to every platform device providing a clock to the va,
rx and tx macros. The driver core then unbinds the macros and everything
depending on them before the clock controller goes away and probes them
again once the new one is registered.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 sound/soc/codecs/lpass-macro-common.c | 40 +++++++++++++++++++++++++++
 sound/soc/codecs/lpass-macro-common.h |  3 ++
 sound/soc/codecs/lpass-rx-macro.c     |  2 ++
 sound/soc/codecs/lpass-tx-macro.c     |  2 ++
 sound/soc/codecs/lpass-va-macro.c     |  2 ++
 5 files changed, 49 insertions(+)

diff --git a/sound/soc/codecs/lpass-macro-common.c b/sound/soc/codecs/lpass-macro-common.c
index 7f3c43763c97..476595ed30d3 100644
--- a/sound/soc/codecs/lpass-macro-common.c
+++ b/sound/soc/codecs/lpass-macro-common.c
@@ -2,10 +2,12 @@
 // Copyright (c) 2022, The Linux Foundation. All rights reserved.
 
 #include <linux/cleanup.h>
+#include <linux/device.h>
 #include <linux/export.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
@@ -85,5 +87,43 @@ enum lpass_codec_version lpass_macro_get_codec_version(void)
 }
 EXPORT_SYMBOL_GPL(lpass_macro_get_codec_version);
 
+/**
+ * lpass_macro_link_clk_providers() - make clock providers real suppliers
+ * @dev: LPASS macro device
+ *
+ * The clocks of the LPASS macros are provided by the q6afe clock controller,
+ * which lives below the APR service device and is destroyed every time the
+ * ADSP is stopped. fw_devlink cannot track that relation, because the DT
+ * nodes in between are not devices, so it links the macros to the remoteproc
+ * device instead, which never gets unbound. As a result the macros stay bound
+ * and keep using clocks, which were unregistered together with their provider.
+ *
+ * Add an explicit device link to every platform device providing a clock to
+ * @dev, so the driver core unbinds the macros (and everything depending on
+ * them) before the provider goes away and probes them again once it is back.
+ */
+void lpass_macro_link_clk_providers(struct device *dev)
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
+EXPORT_SYMBOL_GPL(lpass_macro_link_clk_providers);
+
 MODULE_DESCRIPTION("Common macro driver");
 MODULE_LICENSE("GPL");
diff --git a/sound/soc/codecs/lpass-macro-common.h b/sound/soc/codecs/lpass-macro-common.h
index 93d9b0ad165b..7102d196d274 100644
--- a/sound/soc/codecs/lpass-macro-common.h
+++ b/sound/soc/codecs/lpass-macro-common.h
@@ -41,8 +41,11 @@ struct lpass_macro {
 	struct device *dcodec_pd;
 };
 
+struct device;
+
 struct lpass_macro *lpass_macro_pds_init(struct device *dev);
 void lpass_macro_pds_exit(struct lpass_macro *pds);
+void lpass_macro_link_clk_providers(struct device *dev);
 void lpass_macro_set_codec_version(enum lpass_codec_version version);
 enum lpass_codec_version lpass_macro_get_codec_version(void);
 
diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-rx-macro.c
index ded0cb1c2dfb..cf89affe41e9 100644
--- a/sound/soc/codecs/lpass-rx-macro.c
+++ b/sound/soc/codecs/lpass-rx-macro.c
@@ -3873,6 +3873,8 @@ static int rx_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(rx->fsgen))
 		return dev_err_probe(dev, PTR_ERR(rx->fsgen), "unable to get fsgen clock\n");
 
+	lpass_macro_link_clk_providers(dev);
+
 	rx->pds = lpass_macro_pds_init(dev);
 	if (IS_ERR(rx->pds))
 		return PTR_ERR(rx->pds);
diff --git a/sound/soc/codecs/lpass-tx-macro.c b/sound/soc/codecs/lpass-tx-macro.c
index 313b783de995..29d3917ad10a 100644
--- a/sound/soc/codecs/lpass-tx-macro.c
+++ b/sound/soc/codecs/lpass-tx-macro.c
@@ -2878,6 +2878,8 @@ static int tx_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(tx->fsgen))
 		return dev_err_probe(dev, PTR_ERR(tx->fsgen), "unable to get fsgen clock\n");
 
+	lpass_macro_link_clk_providers(dev);
+
 	tx->pds = lpass_macro_pds_init(dev);
 	if (IS_ERR(tx->pds))
 		return PTR_ERR(tx->pds);
diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-va-macro.c
index ee279a21afe1..ee89c54c14cd 100644
--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -2064,6 +2064,8 @@ static int va_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(va->mclk))
 		return dev_err_probe(dev, PTR_ERR(va->mclk), "unable to get mclk clock\n");
 
+	lpass_macro_link_clk_providers(dev);
+
 	va->pds = lpass_macro_pds_init(dev);
 	if (IS_ERR(va->pds))
 		return PTR_ERR(va->pds);
-- 
2.43.0

