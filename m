Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142518;
	b=abvi/6YRp6W4lMNomKJXwgyoYV5iMed5qcfMWLzWF4MV8yfOzxe4+1eFBoGh4wdCeHgU
	 bqWQd46LGdsGUxGOmeT37SM+g5/pIgx4s5PDvkR4EAufc5xe7pfX8GVD7EKP71Z+tdoQH
	 O+MTbDfyxzW2gc46UerH50t91xa9rIHj2VHxZ68NBg5Rx50XkzfNa2gaD24ur/a8teuBh
	 QthXoZbhS1uorTHuhwI+hDCwRvGkneZFVxU1soo+eEBehfbJsw22i1vmI31xa0LYs4tKn
	 8zl0lGtnXT0HZ4N1wuSKSks+5F5xbFTKtTdHaRhl/WJxEWxNaqeb8LbdqofDwQarmLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HQggYHeSWYf6j2LA0+u2QcG3d74d5+Zt+1ysZ+6aLLA=;
	b=TuBvtRTWaOy8IXJPwxCqBWgPxuUm+NVqK8hyj8njRifd1tMyw9hYWS3reYkQgp+pjtVE
	 kgr0oEOECm4GnyK0XVyR1IhP300jwvER0mWb+ah0jC1ac12Cn7PBZoLZOtDhqIoLUIna9
	 JyXxCVdefkdQSjGrdZNut9geswL98wIYv906NXsbNLQJFn9PMcs1I/gni/aFaDcl1fo73
	 RdRzQwPWzU8BZaRH0/Qa49JXqV34Y4vAcCQqLuoWd9N9a7+F3ruZmzugbwkbtpGn4oJER
	 uQH9jaElTjm1akPwZ1iNX+/KUQcrZojI1SFOFuz7KnZWb5MRZmQJvlE5uLZSIjZVqTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDo6oOhK;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C004606A33C
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C004606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDo6oOhK
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-389b2887035so2429303eec.1
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142516; x=1797747316; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HQggYHeSWYf6j2LA0+u2QcG3d74d5+Zt+1ysZ+6aLLA=;
        b=RDo6oOhKGg3+tvurQ6fny2sv8usWQBLTRGsuKjx5NT/PaHfAf1/zFfAJiurL5SNhc5
         CXF/3znVrnphgVMTkqvsYMlvV7MLA25vMRRLHycfbf+dZUDBR0E2BkC6qOHdkBCrIghO
         7Tj5SzjKvDFfahAyn8RBavDhdlE0NyWryt+/YuB/M5w9qEK6V3Vc/DZb0xmcrZ05Rt93
         iGASh3bnE2Fb13k0JjYnYjci5PCxW3rfn5PrVXOp36Uvu9hWJ98M5L/zmYuy1qGN5ZAU
         BgZjf0+IbVfGydvOfp/CZGz7WZMqyxw3skDYTj9j4X4XttAChbbvU8UsXOOpR11aPgsr
         HXuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142516; x=1797747316;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQggYHeSWYf6j2LA0+u2QcG3d74d5+Zt+1ysZ+6aLLA=;
        b=lZzJeK5K8Ih4ZHou2stc7f99J08U5vEQN+ApnbbbDklbLE7WzLegFyBUh3exOYPD7D
         Whwd2wanYrq6vNRHivwVAWvVqdjhyLKnYJimdfCjwKeLOkD/yAr8KBHP7SBUwySG4ncp
         xEiK26InwpEag4J0TD1zWew8OlO8zD2jHdfQOTCDKM8RtEn/7fSLX/yUpScbC6W7UVSj
         31qyImhQMojBgT3lhY+1qAcx74G35nWrI0WDgqS9RiJkcAaGRqibLktsZ2s5cIZDDsu1
         0qDR1Dewt/lIVC5N+C6+FMVn0WjYzFqiYGWqucRDrYBzIFnKZ0SMWB5ycDayb73ztnN9
         HFlg==
X-Forwarded-Encrypted: i=1; AL+hErEQ84yvTrMhN1csF/uKfjE/lE/ks4sXw+MZOxj3mC9Ry076HZ4nA4glzWDzturwzslzkvy7+L8vESbc@vger.kernel.org
X-Gm-Message-State: AB4q+uHGcASXKwVH21cVKMvB10+yvSj38FLVglXEC38FViLwmlq1WpnD
	SyYxiYPBOsxllMEdvftnzKIMBg7ygeN0zRPzjveQup16tt8DTTqYFCyq
X-Gm-Gg: AZFdTZfxp8a5KA4gAYk23SQOgnAV+0bTrhFsbFhbqrqqwp5OHOfXD6daoLJXitV2emv
	0SMBvP7Jrp4SdBiV6AdmtVGCD6YpKhizPZmfAgZImWx+thJ0O57IlGaE2U4L8IuBFIf3vALqsr0
	ObjrdZM9VPWBx++RUd9d9yRddx8tr3Z0Zib1P+091p0KRjjn5j3ujGoGQf3gFYkuJqOPo6iEQ19
	XqSAdytWZ+Tn4S6zrGK5kZerWXOZHgTKxhU69zGU7Stq20KKlF2yiGWsCKc3pLegUrrPAx7PUFH
	5tN9EUWGWqtBz25nRP41YDoqqVdB6WXdgZyIb8vX26czNm98V10bN6arF8H3gfBISTqHRLin+jI
	iKVUL3pOCmkliKE3n0J3o4OFyytS8Fq4n+TYxIi3Oglnk8LJs6zelX60X6p+/UgVr6hxuNwQ/GR
	Qc1PQrpTA1jaRQOy8hWxBicZOoWFpc6IEM2YvIDqfWOtoKmDfZg3oOO/8/uQqeQ5d1U0aGdBlnC
	eKYEvXzG+dbElIlPok7UCpYEHcPDAGYjx1yCbvwYuEDd60f/73UHzT6gFv1OHquYY8OIkYs4R3i
	es9p9Vdc74y3Zv3uJBgZbgDW25yRsJgb6sFi7UCkw3dMWkqXhRcKE27UL7AMORThNVec8UirYS8
	hbjX0kO5LJ3rq/NaqyA==
X-Received: by 2002:a05:7300:5b83:b0:389:9f1e:2354 with SMTP id 5a478bee46e88-389fc98443amr2822972eec.34.1797142516445;
        Sat, 12 Dec 2026 22:15:16 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:16 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:51 -0800
Subject: [PATCH v2 2/9] pinctrl: as3722: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-2-f5c24be62f67@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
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
directly via pinctrl_desc.fwnode and gpio_chip.fwnode instead of
mutating the registered platform device during probe.

Fixes: c8ce87820607 ("pincntrl: add support for ams AS3722 pin control driver")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-as3722.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-as3722.c b/drivers/pinctrl/pinctrl-as3722.c
index 3d2f477aac9e..99c9fb9a7f67 100644
--- a/drivers/pinctrl/pinctrl-as3722.c
+++ b/drivers/pinctrl/pinctrl-as3722.c
@@ -542,8 +542,6 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	struct as3722_pctrl_info *as_pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	as_pci = devm_kzalloc(&pdev->dev, sizeof(*as_pci), GFP_KERNEL);
 	if (!as_pci)
 		return -ENOMEM;
@@ -558,6 +556,7 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	as_pci->pin_groups = as3722_pingroups;
 	as_pci->num_pin_groups = ARRAY_SIZE(as3722_pingroups);
 	as3722_pinctrl_desc.name = dev_name(&pdev->dev);
+	as3722_pinctrl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 	as_pci->pctl = devm_pinctrl_register(&pdev->dev, &as3722_pinctrl_desc,
 					     as_pci);
 	if (IS_ERR(as_pci->pctl)) {
@@ -567,6 +566,7 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 
 	as_pci->gpio_chip = as3722_gpio_chip;
 	as_pci->gpio_chip.parent = &pdev->dev;
+	as_pci->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	ret = devm_gpiochip_add_data(&pdev->dev, &as_pci->gpio_chip, as_pci);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Couldn't register gpiochip, %d\n", ret);

-- 
2.56.1.987.g2ec0ab4260-goog

