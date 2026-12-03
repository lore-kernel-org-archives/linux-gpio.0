Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280416;
	b=rhqt+l7myOjVMu+QHppOdGo/kgasI0D7PIvWpyQRicj7jqJrXmtquNtOw0bVyF2KolY7
	 sR1DCJZI2J0zGnyY3lJriPBcPQdHQ2xN/6NKdFCYpiwzrj38XhefNkumkUDse/8Uq6u2o
	 4svbryVPnitRekJ5mAf5hyoAJGOEujO3gQERbLU6o7tF7HERI7qPjmxfeWkZIRgfkwZVC
	 WUqgnbibSeo0LFh81YX+3wsWr69+fIrLJn29qBdEbuHi+fxuMLxed9Xj1eWUGVeGiE0+2
	 3epHmtkgPy0RS8pMMV/vJDw4fN7Q1ZSAv4p8fhwKdR/+CGlmds447/7h25RRC7XL1LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LaIRgBKfBdlJPCUFIGV9mJBqi1YTsBZ2D1/kOyi4diw=;
	b=UQ2FjldMwsD30WumKhbcMRiwE3VcgDY2bIT+mxdu+A2eAIXkngxQU0byNGoVeZsTEpy1
	 gweKH1L76AhSAroEqj6O8MAZn6kiHCxGBC8jnv68VLV4HlJd73mM6o85T80Hbtel+RMfq
	 +cvgH/dpr3DVSZ7zXIHLYpPK4ry6xjuL4yFDBWy56J3ubbMjlweU5TNKYGntdZegSYaLN
	 LUs8xnxpznyV6uF9a5OmOHEkLdVgHpxeGIOSUsXewvScMmRbO3d899wsVRtDWyTTwmjuJ
	 Mk+Z/T9R7xzml6eRzQv17eON2o1Uc7ouw3dqQBDoxYCYiPciuZTLvt2kQqlsMFltEZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAbXGd8s;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F728606A32C
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 06:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F728606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAbXGd8s
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b402824d07so8889302a91.1
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 22:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280415; x=1796885215; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaIRgBKfBdlJPCUFIGV9mJBqi1YTsBZ2D1/kOyi4diw=;
        b=jAbXGd8s0wglYN8KDa+ngonG1FxPLcwszQdhR2hR3t8mCliQGSaEFZAtfMtSAAq7U9
         +Nl/bfJrzFKN6vqDf9Hgq8z0AKADfWXaoke8cVZMHC0AzmY0MpJi67520U9+UUJAcExU
         6K6bF9wh+Zq5AJ/PJ7G0VC4ps0FxwKCTPU7boWJoMOwVgdE50FSFKaGshwmli5nOsoR0
         H0AyJqR4yj8rzT5uA92lfT0YARfMLjWxgz842ezbgftlrLwpiAwoW6AU73jh5E1ghrm9
         Bv5TyKFZTkTnW/cJG8g3kOeKg8keQNfeKVo21wad7WBLzdHKp+RfXE68uJC/2MMvHHJo
         SaLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280415; x=1796885215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LaIRgBKfBdlJPCUFIGV9mJBqi1YTsBZ2D1/kOyi4diw=;
        b=QbUyWfjvoU5w3j4Kt6/IXvBvaxbjRIkj8/ARxt7R/B/OSgZm4pZX0nWFN3WfJK2AuD
         MoN2oK+/radDaqVGWhqVVFW1BUzOxBafRkzgEcOPJmVpM7PfozlwTnF71fRe2Baqi9MJ
         XyU54Q7NnDEtgwok7X2WfhrYVsefPoYCRVO73KJQvFZhvCrgvzLkjXN1ByAe+lxInXNP
         Ai6c6c49eQrA9yPL7MmrOpbyUxrMttyacsJMbq03JjrR+2mmmnPzHqdrm4CIl5NTwhai
         eJUe+5aMqJmmpcHOeyK9qwQ5JdnKPIfPKmsmbz77A+GI0G5JL2lE58DEY+56UK8SKs7a
         GSDg==
X-Forwarded-Encrypted: i=1; AL+hErEPofqsxI+eB7eExUzGBOV35d+MQHyhJqJjF/Exz2/L8TAIWuWR2Ol88rc5HQx/5d5TI02Z7k8Zo2HC@vger.kernel.org
X-Gm-Message-State: APuU4Z8liQbTXPYJr2rN39CeTqVKlfj1cAurxHwRGgZJm13WmPEWZvY4
	TD+yJ8AsPFZuEQkjpPOi8MvuUiovlVd4rTtpCnClO3JphD8pwLKtCuio
X-Gm-Gg: AZFdTZfdQVDS3jSCA+FoynQ77RZSHkcUEqU4beDbqQPVqeeUNmlz77sQutliqzxzQVz
	p2rhO1dmSioGMi0fpXesnCs05AY7dOLQT2F/oWQyGS/Sc3g39KDupPyPPy3oJx7TVrmuuXLSW1A
	JHXRgumBtQkwOm5JVuoDSuvWzQfE7//TT5mS19sO5tNZEFk9kDMj4TIbMcR9MtsuI0AL3fv2A9c
	IbcI6ybVhDFpIAhzBjeSo0CDg+vhV6ut5IHgXh1mlCEfqKISVQj4tVffkO3Nv/Pe1cmuJwhsTj1
	gJePyAo8Hcc0J9f2ASujLQ5EiqvMcEZpdCbu+CFs6EoPEbiZzo0aEX4n8FB0oIG/eRPN4PZ966U
	hEinx9S80K+hEX0Ut461ya1eI+8vwbvslLDCwjwkW4N80u40+fKcRJRtErtV54W1blH2UwVJ76b
	tuHAJFZCuLRd6DIqJV/7mn3j1LRAsD/T8xQTjwKePyuwP27uEk8j3KOEf7SHPRSlY610GwyEFji
	3+ySBDWGjV8GrsEzMg+dH1iGWmr2+Zjdi6rwCfWNwtOa4NfsOlGJEeJGW0PqvER/3NXpEwCH0aQ
	RVBEdggvGtExkcHFisGrq6uzIElK9X3o0Gw2BJCY57zRqm/s72YskV6J+wCxNRsdYjhfRsAH6/V
	61+/stHkjy8/4jCN8
X-Received: by 2002:a17:90b:2d8a:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b41c95b7femr44654995a91.53.1796280415474;
        Wed, 02 Dec 2026 22:46:55 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:54 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:48 -0800
Subject: [PATCH 3/6] gpio: tps65910: Fix firmware node reference count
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-3-3899179bf9d1@gmail.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
 Stephen Boyd <swboyd@chromium.org>
Cc: patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, 
 chrome-platform@lists.linux.dev, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

tps65910_gpio_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Pass the parent device's firmware node directly via gpio_chip.fwnode
while keeping the platform device as the GPIO chip parent. This avoids
mutating the registered platform device during probe, preventing
re-probe reference leaks and platform_device_set_fwnode() warnings on
software or secondary nodes while remaining backportable to older stable
kernels.

Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/gpio/gpio-tps65910.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-tps65910.c b/drivers/gpio/gpio-tps65910.c
index 884ef70a1301..ca12035f452b 100644
--- a/drivers/gpio/gpio-tps65910.c
+++ b/drivers/gpio/gpio-tps65910.c
@@ -114,8 +114,6 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	int ret;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	tps65910_gpio = devm_kzalloc_obj(&pdev->dev, *tps65910_gpio);
 	if (!tps65910_gpio)
 		return -ENOMEM;
@@ -141,6 +139,7 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	tps65910_gpio->gpio_chip.set	= tps65910_gpio_set;
 	tps65910_gpio->gpio_chip.get	= tps65910_gpio_get;
 	tps65910_gpio->gpio_chip.parent = &pdev->dev;
+	tps65910_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	if (pdata && pdata->gpio_base)
 		tps65910_gpio->gpio_chip.base = pdata->gpio_base;

-- 
2.56.1.915.g69d5ec7298-goog

