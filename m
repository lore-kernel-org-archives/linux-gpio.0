Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145167;
	b=U83024Gj4OhgPNBH0pPlWqmKYnk7VsJT7XSbA0Z96vK226M311zNDqSL8SPveSWhjuhx
	 s5/F4IijFfesS/M4plnVQtm6tb9L7FH2pZQqOLfujjyjdWMScMl7/ykPUamB8TlNTmoad
	 10HTgqosVigGSwXZjmeCUZBkOjlyCMTB5D71nMdVx9DLStYtuyvE+7kTlmvmVl7YMyluW
	 ScdAkoIC0j8JElMPDDoqCEG5XVhIl1pgstdJMPy1Cjm6Dc7p7Uiv6YJzBPmeTRNN+L/A7
	 4h4hJzaS32K3Gzq9WNXSVGklFGsgHt2YLkMd5joOlfE8hOy2cH4C1xNl5ax4gmpHlfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TRreA9r6AafEeDKGQsAQodEoadjy/J5TdOiudIMDMwI=;
	b=nZLc6edvJBbsE5qRSkfMbA5oPTqHjBbyshXbrpPBTHydOvnqliI1Zos+7xU1jgFzrFhU
	 zjYdNcP5VeetWhAimTgtOKwnbno1d6PfD5MqFq9uMIkf0aA153IGiHAeDri+YysaxQtGa
	 zoswQ7O6Nqnvr2JB4aT1F7M8E9GekEoiZMIMAENnpARbnAyF6+UvdT+wBuq/JnRyZpQu3
	 OinwN97YyBqlUg5i/bzOE2Rn+PArNZmsR90v1Ej6s0c7ORX4aDiezSSNMdgB7ILQTGtEo
	 lRpvf89OMkI6aYxQ/EOMhnxIzTqLcdyPCs3PbqeHUVingvMKOFTo9GlQ5K+0K7L//rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9ybyK2H;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22324606A689
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22324606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9ybyK2H
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387609bc451so1971121eec.1
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145165; x=1797749965; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TRreA9r6AafEeDKGQsAQodEoadjy/J5TdOiudIMDMwI=;
        b=j9ybyK2Hf+r7HWUn2eAfYxvJhffO6gSIlTwSKMPcKzOhz6LMVq2WT6z9exmU3r6SuL
         uDQGPFzlWcRASDD47dyQ3Rye7YRcP+IFN/2wJ+YgDCkIyJAZtFunkFkEmRmP7AGYaqVM
         ODXliLjtkbGwf7SXgipzCXS5uouNEqS0hyRAs8lFg6XqialeYYAAPiCJhI9VOyZfjc38
         9pyHcnz3jEoyzKwIBI5U1WQg57EJONjaAGyPu6frgNXg13fftt3VI89OkC4FQ76ahyhf
         2R49PhJ1CyiLYLhpiFt8enjTbaQ3IudzGde3WUb8k25qF1huEOWdrRhPnxnC3ItsVfw7
         EMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145165; x=1797749965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TRreA9r6AafEeDKGQsAQodEoadjy/J5TdOiudIMDMwI=;
        b=YbfInHhiih6rEihlpll7tBS5FzFShazwk+JPMjAYbPv/x/ZbGFWYip4DdKvRN4u/zU
         lO9KvK56LSjgo9as0Qc5ThM/V92pe4ahH/4LFvyNYzmxjypxPOKKUJuYYxKfRd3u3HsV
         edCMl/Fe6fA4ltfNIzZh37zN0O02oxvcWmjwLhXYp7UuSh4vP8jznlrxAqq53JvgSX2F
         ijqD5T9snGDlKsIoJ1r4Gp1Y4sNMwiQkML668D/eaVFhVYbfh8xTDeJ7GULxS/6Ykg8J
         b/4y8GigJzSe8XcZszgRDeS1SuaSLFoIRc1R7vMbM+4SmWke3ixa8aUigxnsxwZ4rXgv
         KlFw==
X-Forwarded-Encrypted: i=1; AL+hErGIBbWfUmbwyzUQlZzbNZ14A4zV4OHVer7EmQcUrw2Zioe8Oz7KJPu+s4VKz4KEj8EAQrfvmX+cYRZy@vger.kernel.org
X-Gm-Message-State: AB4q+uE7Ama3G6O3SQsUUvq/mFAOD1vPtf/jFOuqD0ynPCMO8+lwolS7
	yWdMoibS6NLa34mKZJvVWTDhFc5dUyKLFZUABUVwZ2P/GDvmWq+rhedX
X-Gm-Gg: AZFdTZdghkdyiE49lJx8eXZhQRPubyW54BJi/t3K7rQRizssoWzGaocK1YskQMHCbpu
	ni4AuJYyIFNS0kYr6mjuWcWxrnRGqxjqkneMEgybFiZu6/uUOWgi1g5U9zcdPD8P5HK9rmxx8Nj
	vacFVOoA1vgno447C01Q3/Oy2hWajS45XDpkabxEk/FycdD4/6F9IMuGGqWc9gjHKcuMZvFocOL
	rb2IewcUxDXHWNKRTWPmb634EZOJRM2k09T3mPL+xxAXM4lbvS4AbkKmzMRAeb+RcVOxt6BmwLO
	iaz0KV2UGqIZQXnbF0OQesrjOBCdaBeNkOz5l9JnOU6T/DKtvrDb2Mpcpdb+ryW+yCaOEJhKQjK
	DE4u2CXQhI5urM//tI0mZ8t+7Mqswiq1/CTJGWIJtH6NEfsIZG3fQC5XABjZ156Jdpt1K9qr7je
	MIS2NxZMWRff+FjU6ggPkwU2Veecf7qpGpKkMxSV+ZaV8cM06CNOKJzRUDGcA5buMyg/Mb+8f6g
	vUBjHoLUBc+cP9mtjgSiYqughAB+q0vg2M2RaqqtlawBGUkO1ITa8c1BIzgS52y+IpnyMlPspd6
	jmMikarV3W2oTW8h8fNF0y8q6LPJj2NhMRNj6GQjg7b06JamANqHynI6tlYxbqpiy+ZDoStY0m6
	f7a3Wo6LEb195naZT6A==
X-Received: by 2002:a05:7300:190c:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389f4c1c5b2mr5207972eec.7.1797145165181;
        Sat, 12 Dec 2026 22:59:25 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:24 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:08 -0800
Subject: [PATCH v3 2/9] pinctrl: as3722: Fix firmware node reference count
 underflow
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-2-17b2f02d030a@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

as3722_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via a per-instance pinctrl_desc embedded in as3722_pctrl_info
(avoiding concurrent mutation of a shared static pinctrl_desc template
across probes) and gpio_chip.fwnode instead of mutating the registered
platform device.

Fixes: c8ce87820607 ("pincntrl: add support for ams AS3722 pin control driver")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-as3722.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-as3722.c b/drivers/pinctrl/pinctrl-as3722.c
index 3d2f477aac9e..2d10332d9b0c 100644
--- a/drivers/pinctrl/pinctrl-as3722.c
+++ b/drivers/pinctrl/pinctrl-as3722.c
@@ -64,6 +64,7 @@ struct as3722_pingroup {
 struct as3722_pctrl_info {
 	struct device *dev;
 	struct pinctrl_dev *pctl;
+	struct pinctrl_desc pctl_desc;
 	struct as3722 *as3722;
 	struct gpio_chip gpio_chip;
 	int pins_current_opt[AS3722_PIN_NUM];
@@ -416,7 +417,7 @@ static const struct pinconf_ops as3722_pinconf_ops = {
 	.pin_config_set = as3722_pinconf_set,
 };
 
-static struct pinctrl_desc as3722_pinctrl_desc = {
+static const struct pinctrl_desc as3722_pinctrl_desc = {
 	.pctlops = &as3722_pinctrl_ops,
 	.pmxops = &as3722_pinmux_ops,
 	.confops = &as3722_pinconf_ops,
@@ -542,8 +543,6 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	struct as3722_pctrl_info *as_pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	as_pci = devm_kzalloc(&pdev->dev, sizeof(*as_pci), GFP_KERNEL);
 	if (!as_pci)
 		return -ENOMEM;
@@ -557,9 +556,10 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	as_pci->num_functions = ARRAY_SIZE(as3722_pin_function);
 	as_pci->pin_groups = as3722_pingroups;
 	as_pci->num_pin_groups = ARRAY_SIZE(as3722_pingroups);
-	as3722_pinctrl_desc.name = dev_name(&pdev->dev);
-	as_pci->pctl = devm_pinctrl_register(&pdev->dev, &as3722_pinctrl_desc,
-					     as_pci);
+	as_pci->pctl_desc = as3722_pinctrl_desc;
+	as_pci->pctl_desc.name = dev_name(&pdev->dev);
+	as_pci->pctl_desc.fwnode = dev_fwnode(pdev->dev.parent);
+	as_pci->pctl = devm_pinctrl_register(&pdev->dev, &as_pci->pctl_desc, as_pci);
 	if (IS_ERR(as_pci->pctl)) {
 		dev_err(&pdev->dev, "Couldn't register pinctrl driver\n");
 		return PTR_ERR(as_pci->pctl);
@@ -567,6 +567,7 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 
 	as_pci->gpio_chip = as3722_gpio_chip;
 	as_pci->gpio_chip.parent = &pdev->dev;
+	as_pci->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	ret = devm_gpiochip_add_data(&pdev->dev, &as_pci->gpio_chip, as_pci);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Couldn't register gpiochip, %d\n", ret);

-- 
2.56.1.987.g2ec0ab4260-goog

