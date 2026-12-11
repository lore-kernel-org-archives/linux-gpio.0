Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996305;
	b=2ARYWsjpDcnFp4scEA6fE+QLOCej06300dqoSnRrgiP7kcjvHqzLwcow9D3I6qt8zqza
	 87hRJQVx3yifRzY17kw+lS3ABBnvWmVdlMobYn64aZlybno72Ud+DPd2d+gMBlJsSIp3r
	 nJuYdgSxQ1OupoPK0cFxhVkj36x821njVPoGwZNU0JnC9aJFN7KBJXrkzT91g/8AZyT2W
	 3nN6UGdX63JCMCcfe9yfMBe4vrQbqwQdC0xUrXyXFmIxxo27Xca0+mR2+U9lt+/ZqQWgJ
	 rTlHCktufSwsB6a1Ya5jsYmPOzDZfygMl6X0CCCVev7ho3PXqJld0jXSuth2sCybcGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996305;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=UPeJ7NTb3CZOfuHDL1O2VrTqbbT+7pmzp2pfw4Lv964=;
	b=TEiYllwpeVvwhECNWc61XTU9rm2ZML4WZKzT/R0wFCd+eUDoHpArYAyoDAVpcj4f83Us
	 uITQtbViNfZyh66Fbu/S8m+vYEDJDL029RaAtkmWRJqhaisp3Oslbae3NgEE2ing9kdR/
	 tReSCTXejWCZnj+CTbEYfi9YdtKtwk4EGl80dDm9+4IKqAjWncMSOytz+pB3h6yVXsZ1j
	 CKaOYkDOwZ8zRAu7kG2o+fPZsm6wr2Vo9I76WSaGWTTRH/DsZIRWVXWiNVLf8cApR2WJl
	 uPajseozCz39WpjSOPWRrTSXmWs+2v5CW/7ltfKGR8mKgzBcnNuzq/vrLN5x5zMImrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dAsfuEtI;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBF6606A327
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EBF6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dAsfuEtI
Received: from lgs.. (unknown [101.76.247.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709d348b2;
	Fri, 11 Dec 2026 21:38:20 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: linusw@kernel.org
Cc: antonio.borneo@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	linux-gpio@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] pinctrl: stm32: Unregister GPIO banks before releasing them
Date: Fri, 11 Dec 2026 21:38:19 +0800
Message-ID: <20261211133819.20263-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa265537db703a1kunme743399fdf72c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUpOVktDSxpLHhoaQh4ZQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9MVUpOQ1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NCSlVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=dAsfuEtIEOfjPjENQEiptdpoLKcxcgwRkYrjmo1SppSx7tjS1a8yVwOcJApo8Zb1mEB9TH3AcbxdmRneN3UY+I5H83T1IQha5CqOfF7pcEIK3Qgex3KSbN2zIfVJk2aW5ar5a7+981xSnAQO+FNiYL0YFZ3kUwZ2w4oGqqDgnkY=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=UPeJ7NTb3CZOfuHDL1O2VrTqbbT+7pmzp2pfw4Lv964=;
	h=date:mime-version:subject:message-id:from;

GPIO banks registered at probe remain accessible after unbind, when
devres releases the banks and their register mappings. Unregister the
banks while their IRQ domains and legacy pin ranges are still usable.
Dispose of both after removing each GPIO chip, including during probe
failure.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: aceb16dc2da5 ("pinctrl: Add STM32 MCUs support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/pinctrl/stm32/pinctrl-stm32.c | 68 +++++++++++++++++++--------
 1 file changed, 49 insertions(+), 19 deletions(-)

diff --git a/drivers/pinctrl/stm32/pinctrl-stm32.c b/drivers/pinctrl/stm32/pinctrl-stm32.c
index 405ebb22c9ea..9c1561485b1f 100644
--- a/drivers/pinctrl/stm32/pinctrl-stm32.c
+++ b/drivers/pinctrl/stm32/pinctrl-stm32.c
@@ -1625,6 +1625,34 @@ static struct stm32_desc_pin *stm32_pctrl_get_desc_pin_from_gpio(struct stm32_pi
 	return NULL;
 }
 
+static void stm32_gpiolib_release_bank(struct stm32_pinctrl *pctl,
+				       struct stm32_gpio_bank *bank)
+{
+	unsigned int i;
+
+	if (bank->range.gc)
+		pinctrl_remove_gpio_range(pctl->pctl_dev, &bank->range);
+
+	if (bank->domain) {
+		for (i = 0; i < STM32_GPIO_IRQ_LINE; i++)
+			irq_dispose_mapping(irq_find_mapping(bank->domain, i));
+		irq_domain_remove(bank->domain);
+	}
+}
+
+static void stm32_gpiolib_unregister_banks(void *data)
+{
+	struct stm32_pinctrl *pctl = data;
+	unsigned int i = pctl->nbanks;
+
+	while (i--) {
+		struct stm32_gpio_bank *bank = &pctl->banks[i];
+
+		gpiochip_remove(&bank->gpio_chip);
+		stm32_gpiolib_release_bank(pctl, bank);
+	}
+}
+
 static int stm32_gpiolib_register_bank(struct stm32_pinctrl *pctl, struct fwnode_handle *fwnode)
 {
 	struct stm32_gpio_bank *bank = &pctl->banks[pctl->nbanks];
@@ -1673,8 +1701,6 @@ static int stm32_gpiolib_register_bank(struct stm32_pinctrl *pctl, struct fwnode
 		range->base = range->id * STM32_GPIO_PINS_PER_BANK;
 		range->npins = npins;
 		range->gc = &bank->gpio_chip;
-		pinctrl_add_gpio_range(pctl->pctl_dev,
-				       &pctl->banks[bank_nr].range);
 	}
 
 	if (fwnode_property_read_u32(fwnode, "st,bank-ioport", &bank_ioport_nr))
@@ -1692,18 +1718,6 @@ static int stm32_gpiolib_register_bank(struct stm32_pinctrl *pctl, struct fwnode
 	bank->rif_control = pctl->match_data->rif_control;
 	spin_lock_init(&bank->lock);
 
-	if (pctl->domain) {
-		/* create irq hierarchical domain */
-		bank->fwnode = fwnode;
-
-		bank->domain = irq_domain_create_hierarchy(pctl->domain, 0, STM32_GPIO_IRQ_LINE,
-							   bank->fwnode, &stm32_gpio_domain_ops,
-							   bank);
-
-		if (!bank->domain)
-			return -ENODEV;
-	}
-
 	names = devm_kcalloc(dev, npins, sizeof(char *), GFP_KERNEL);
 	if (!names)
 		return -ENOMEM;
@@ -1721,8 +1735,24 @@ static int stm32_gpiolib_register_bank(struct stm32_pinctrl *pctl, struct fwnode
 
 	bank->gpio_chip.names = (const char * const *)names;
 
+	if (pctl->domain) {
+		/* create irq hierarchical domain */
+		bank->fwnode = fwnode;
+
+		bank->domain = irq_domain_create_hierarchy(pctl->domain, 0, STM32_GPIO_IRQ_LINE,
+							   bank->fwnode, &stm32_gpio_domain_ops,
+							   bank);
+
+		if (!bank->domain)
+			return -ENODEV;
+	}
+
+	if (range->gc)
+		pinctrl_add_gpio_range(pctl->pctl_dev, range);
+
 	err = gpiochip_add_data(&bank->gpio_chip, bank);
 	if (err) {
+		stm32_gpiolib_release_bank(pctl, bank);
 		dev_err(dev, "Failed to add gpiochip(%d)!\n", bank_nr);
 		return err;
 	}
@@ -1994,15 +2024,15 @@ int stm32_pctl_probe(struct platform_device *pdev)
 		pctl->nbanks++;
 	}
 
+	ret = devm_add_action(dev, stm32_gpiolib_unregister_banks, pctl);
+	if (ret)
+		goto err_register;
+
 	dev_info(dev, "Pinctrl STM32 initialized\n");
 
 	return 0;
 err_register:
-	for (i = 0; i < pctl->nbanks; i++) {
-		struct stm32_gpio_bank *bank = &pctl->banks[i];
-
-		gpiochip_remove(&bank->gpio_chip);
-	}
+	stm32_gpiolib_unregister_banks(pctl);
 
 	clk_bulk_disable_unprepare(banks, pctl->clks);
 	clk_bulk_put(banks, pctl->clks);

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
