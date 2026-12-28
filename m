Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453229;
	b=BMaaw6RI23gx/X+/DI+LBFWn4DDPw/rtshCQVzAUcQNg56025sS5Z6CZTO8l2ePZN+zu
	 GDdfS576ljdp+jAxahRTO1On6lGmiknQavmomB9xnG4M19qdOGF+DQp4r5CG0YiI0FZxI
	 Cd9nx11Kdu0hRHitVRvgKEpA3QJgqMnoZQ6+h2wnkTw+657XioLU+/yqcb5Ci2p4cnebr
	 Wo5s1WFfdym70EmGij79UrBYxRcLnyRFLzrGZVwDBVTBfeY6uncUfwYMVEnO2IRIAvRcE
	 3SgrnLeX4QRj4Zt8a+TO3booGvoAdPcFvx3fTCxMgLDCA1mHHVrkN26vULTSy+InGRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AqiWQUd3igelOyu4lkrVBRWQgemH2sFmOsNjOv5bKv4=;
	b=v2aU1sxImYiCiEEGK4mzV7DrgLVbZY46HEOMYqGjsGMMFIoXb9tjet+hKUXvyootxADQ
	 GLBV1gjXLG972vRppy1LUFmy1Z9uWClroX72vFL7HcHOSgZyBgaEUf4/XWL3mmY3loOf8
	 2oYWsGTWKVl4pYtCb/J/JTFn5TDyyXFJeK8P3WxgftfBOPqRcLGeZ1Ld2Xvz7mO3iiRTK
	 N7KKGqQudwXKzOU9ymiT/xdMOcPp1jThRPd9gyd29D5b18raWb8pllC6CeFYS+KJahNqC
	 H36xVY1/ivkMhQ0MYjQ625k509fjv185Zl/auSJ3HIZsMOnDOi39FuRYF34/YcJJrbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ml6W8ur+;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0B5606A68C
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0B5606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ml6W8ur+
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso2989728f8f.0
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453227; x=1799058027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AqiWQUd3igelOyu4lkrVBRWQgemH2sFmOsNjOv5bKv4=;
        b=Ml6W8ur+/F71XJ8nTmDBT546cxB+2qXMMP6QFBgY3laNydGmkdGdb/27JZ4q4FWIBV
         7TUdb92rhiNJn3MpMyA0uh7PLxHxtmH6bSmYTyjOIV6imh9tQzE1HGsRVF7AoVHff2Pb
         OixG/evHWw/m1fCghUaOmVgfm3yu3/pHCklk6x2VTFly3sVApQAtln3YdGBs+9UHojsl
         n/htCn11lNFPCzVmoBuY8Ce0/4Sx9V1Sc+6JpE84dX7eFjQ3KcCOqd5UTCN9d9UPkPyE
         fjINGADTNSmTw3fNuuue0/mTzWR+kOoDldTWeN95EkXtx42tJjI96QBYDIINHCvJ3gd/
         qK4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453227; x=1799058027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AqiWQUd3igelOyu4lkrVBRWQgemH2sFmOsNjOv5bKv4=;
        b=x7s66HXrgAq73f7Kj2rNbL+zQbxNR/bTDL7TuXsq98uptdGG/Y5xdTwAHHjMW9N2TH
         mdbrgPz4Ynwlqv1+zcmt/Exr1FC97mCdvRTZxBA0EVmeFL/tl3U9nFYY/FRowpoWA6BK
         j8Tpc16+z3YPqvl80elsbNiXb67lpk46tOU6eiQzX0SAdnu8LiXtyMHnfUB5aB9bQLmo
         DMVfUDVMtNVLtWLU5XmI+QD3uryHaWD6MFEX5Uvqlfx0Q+QSrZaHP3ti891EtLTqLFSm
         QkzLElp+1uP5G3FB0YzwfszQenr5nvGlmX/H83M0weL9c4JR4o4LHPT4B88T4TBmAIb8
         h2AA==
X-Forwarded-Encrypted: i=1; AL+hErGgawXolJFcP86hk/YIlnp4xqGjjH8D4dpivDgg+9wyY7iwvm/fWCsI1mxQOp21yjksOYb3+6tTkfmU@vger.kernel.org
X-Gm-Message-State: AB4q+uHdt+wa7zkQTVo3dI6nz+W80Ggi6nCQlb4mBvQhPlZTFF3jxjmI
	lrqzLSvlwM0hIgOPLWx7EsujJcjJxwUGe7k0/jNX2eK72arYqG0mtOtKW/CiqGIG03Lf1dKJ+Xj
	Qs0LRWZA=
X-Gm-Gg: AZFdTZe1QtfArMhpacuEJCZP35zaHUazpZGanDIiSJJVhl5+WzfeLxwxGDs7WXmPv6Y
	acNdKbu+USkKlM8jvmQOCJc4hwWHI/vZdhP+IjdUlWZN8leTaXcPZDXfdQeFKttYLzfjAE3zCOy
	G9okuxu7ghijAtH9Rmj24lGa9ruAbNV/99MX5gxlg/pn83r5qTkC6fCUOk6MyB172adFdSKW7lc
	0siYL5moGppaWLI2vJ9mMFzpJO0FYPbbyYAuC7/IJYl2SuAD9rlQW9pbJ2dbzRkHajJ9FSP/kxl
	asJCXs1a2lSaUO6FHxGzld8kDUmrxtO4QaiOFdhNtKYDdKCSK4OL2DGHgJex5kygJJ8OhymdpFi
	2mIlNmbWLzAOc8Y6XBGWjEUzA3FCc23MqdDKlYOM2c7j2kk22oK6uhznq5MoUYnXBZP70M48AWv
	txUTaL35TUGqe0JtT9H4TehyAKO4BjrknplsK+RBjyiSTXiINDlU+ET1wiini6G3NK3FGYVIR6l
	jSeUDmrR7+x3Rsrq8iItVdbSKTuHBDdlFxvXo8XbJ9/sQgd7B3zK6Uicjfd4CA1VW8NigYRE1Jg
	wkPblKoxrx7QvlEoqcgMP4mKALRP1N0FH5TfMqfaYnV0NCQPq6DRU3tueMLgDZGtjE54aGI4DjJ
	ZjWFqeg==
X-Received: by 2002:a05:6000:186c:b0:4f1:61ad:ab43 with SMTP id ffacd0b85a97d-4f161adad03mr11613904f8f.15.1798453227489;
        Mon, 28 Dec 2026 02:20:27 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:27 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:38 +0100
Subject: [PATCH 1/9] pinctrl: qcom: spmi-mpp: Correct parent irqspec
 translation
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-spmi-mpp-fixes-v1-1-6892b3a73c69@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
In-Reply-To: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: "Ivan T. Ivanov" <iivanov@mm-sol.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

The parent interrupt of an MPP is described to the SPMI controller with a
hardcoded SPMI slave ID of 0 and a peripheral ID starting at 0xc0, which is
where the GPIOs are usually located. The MPPs of the supported PMICs are at
0xa000, so MPP interrupts are mapped to the wrong peripheral. PMICs with a
slave ID other than 0 are not handled either.

On PM8019, requesting the interrupt of MPP6 enables the interrupt of GPIO6
instead, so edges on MPP6 are never reported.

Use the slave ID of the parent SPMI device and derive the peripheral ID
base from the "reg" property, like commit d36a97736b2c ("pinctrl: qcom:
spmi-gpio: correct parent irqspec translation") does for the GPIOs.

Cc: stable@vger.kernel.org
Fixes: afe6777f2ebc ("pinctrl: qcom: spmi-mpp: add support for hierarchical IRQ chip")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 32 ++++++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 9ad07bb28eeb..b429957c2ce9 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -11,6 +11,7 @@
 #include <linux/regmap.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
+#include <linux/spmi.h>
 #include <linux/string_choices.h>
 #include <linux/types.h>
 
@@ -144,6 +145,8 @@ struct pmic_mpp_state {
 	struct regmap	*map;
 	struct pinctrl_dev *ctrl;
 	struct gpio_chip chip;
+	u8 usid;
+	u8 pid_base;
 };
 
 static const struct pinconf_generic_params pmic_mpp_bindings[] = {
@@ -817,12 +820,33 @@ static int pmic_mpp_child_to_parent_hwirq(struct gpio_chip *chip,
 					   unsigned int *parent_hwirq,
 					   unsigned int *parent_type)
 {
-	*parent_hwirq = child_hwirq + 0xc0;
+	struct pmic_mpp_state *state = gpiochip_get_data(chip);
+
+	*parent_hwirq = child_hwirq + state->pid_base;
 	*parent_type = child_type;
 
 	return 0;
 }
 
+static int pmic_mpp_populate_parent_fwspec(struct gpio_chip *chip,
+					   union gpio_irq_fwspec *gfwspec,
+					   unsigned int parent_hwirq,
+					   unsigned int parent_type)
+{
+	struct pmic_mpp_state *state = gpiochip_get_data(chip);
+	struct irq_fwspec *fwspec = &gfwspec->fwspec;
+
+	fwspec->fwnode = chip->irq.parent_domain->fwnode;
+
+	fwspec->param_count = 4;
+	fwspec->param[0] = state->usid;
+	fwspec->param[1] = parent_hwirq;
+	/* param[2] must be left as 0 */
+	fwspec->param[3] = parent_type;
+
+	return 0;
+}
+
 static void pmic_mpp_irq_mask(struct irq_data *d)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -852,6 +876,7 @@ static const struct irq_chip pmic_mpp_irq_chip = {
 
 static int pmic_mpp_probe(struct platform_device *pdev)
 {
+	const struct spmi_device *parent_spmi_dev;
 	struct irq_domain *parent_domain;
 	struct device_node *parent_node;
 	struct device *dev = &pdev->dev;
@@ -881,6 +906,9 @@ static int pmic_mpp_probe(struct platform_device *pdev)
 
 	state->dev = &pdev->dev;
 	state->map = dev_get_regmap(dev->parent, NULL);
+	parent_spmi_dev = to_spmi_device(dev->parent);
+	state->usid = parent_spmi_dev->usid;
+	state->pid_base = reg >> 8;
 
 	pindesc = devm_kzalloc_objs(dev, *pindesc, npins);
 	if (!pindesc)
@@ -949,7 +977,7 @@ static int pmic_mpp_probe(struct platform_device *pdev)
 	girq->fwnode = dev_fwnode(state->dev);
 	girq->parent_domain = parent_domain;
 	girq->child_to_parent_hwirq = pmic_mpp_child_to_parent_hwirq;
-	girq->populate_parent_alloc_arg = gpiochip_populate_parent_fwspec_fourcell;
+	girq->populate_parent_alloc_arg = pmic_mpp_populate_parent_fwspec;
 	girq->child_offset_to_irq = pmic_mpp_child_offset_to_irq;
 	girq->child_irq_domain_ops.translate = pmic_mpp_domain_translate;
 

-- 
2.56.1

