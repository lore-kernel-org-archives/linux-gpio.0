Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453060;
	b=xyWEshqN2WNAcA7NIicxuG4gBS/otJobs7c8qHJie4qTDrHvZ346eBv96wpg8c4dYoW8
	 X7a9y5hD/vDambsUA5YL5M7/ehM8XOggH4A3ZA+78KLckSkD72ofh8ZtlullqSK4OeNRr
	 UKiUCBqux3503+XUPRU+Q2vO3zVwxOMWzdbG5HsIWj+IS/YNyxZL06AvmYAy0DOMzseXf
	 1Lid8Q+lvflbRcMEzUnn3UrLvyBl7MsHi2Zy3c+aSMbhJvfZ1WL6wx6tZirI9/TfZJ+ap
	 bRbanOjQXsh7sZzg/wZbacOeYoCFnC9fBbhjDg/uK2MRehgbaRwb/ojp8y2Z4GFgAFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YrfRtXIkwl5+6NMdVgXF42nNcxIh1JawTrvxr2MHpBc=;
	b=gcAq6OoLuXth6ffDjxAO3O5B6bzvKLVWdn6Qk9JHRbiqESD3k7+G9fjAm97qmtIeC1N0
	 Bk/iRhSh15F2CSX7LrDgcouILec/s67O5TOpwRK6tQRqaSVVel2UtsgnXbmTawRHxPcPR
	 FEd+qn29Lqoom1O7YIytdBzPASOFj4TVVhEXhkSNpxL3Q3thP6epdQR89qFSE90yJdrIV
	 REvBNPhzcluk7CetahLqg2iCV3vmT+WgrGu5mkKaeWtE94AnTHK+k645Q1LjOzyIF3v2y
	 9yJvTYrlbBEsXuMRi1HHFbnb8oqTjvChh8c9m2k7yFbfG87TrphkHnkMn6/84RYQ6iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrLUQ1VW;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F49B606A333
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F49B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrLUQ1VW
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso6741695ad.1
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453059; x=1797057859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YrfRtXIkwl5+6NMdVgXF42nNcxIh1JawTrvxr2MHpBc=;
        b=nrLUQ1VW9D6CHsVaZ7pDBDujBGyllsxtG5LWWPYr3gU02af6CB+hLyT2cG8/DV9Z9u
         GZZmplTgGS/23ToU6zheyCRxyYOlDSZreoOAsdG2AB0OTMKghwx79Wc4u5pgL6kPLZnm
         tvZ7i+LX/W0yzQQAzaxJjzsfXhgyV7OehN+J/s883vPus6iKc3kJzXLNsC0JM4jv/ePI
         VvJRah4+QZW4fF0SeVT5fcf2646vUr8I5j80TQ6HH0Qjm12mhfCXWFCVl24upLS0wNiI
         fn9kS+1zhtBVZd1u6wO1d9u75xWmdoipOGpF9wvpkQJH2lZK09IYIF0kPUj8IX0duZoy
         rlqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453059; x=1797057859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YrfRtXIkwl5+6NMdVgXF42nNcxIh1JawTrvxr2MHpBc=;
        b=V7uKDFnc8TVjN4vIO6p3q2At7Aq9Oj0N1qAT+/56E8nVbGVcX5Hy8PlLwhbLcdh2ic
         R9yx1GxcZIgoD+mWdYieB07jgGpr10XDmMQJd5V0teNXe92zkOThjDrxeBmiPxrTdvKw
         s1raNVMYkEfmSsrN6uDgWtNUecT5GcdPARO7QWKqfFfarXPdv7xmTzPrzt7qg79cIVqC
         xQtXKWnM7k7+PZthBiOQy5rySXPwlbHYbcL8CzoyNcwC6h1FZHmLX0xHXzezqcfz7n3b
         1ghWQJ9Jtje1wJXEYvbedDijPE3UK6FxgdcsnTG7Ut6zLlV9kgWOiBYklKsydgIT9GHa
         h4Cw==
X-Forwarded-Encrypted: i=1; AL+hErGed2DdgTMNzVaOHwMSKw40GKPrHwvqmYnlQwGbZSFGsYjdmCB9cytDWO+ChXgMeyXrCekgeiBdhtJv@vger.kernel.org
X-Gm-Message-State: APuU4Z84f9XxX5Ws9TUgRuku9DPkx1mZ16FLFAWJ/mAI8dQbDEhW5F6W
	5WiyYMNcb6m4q+cxpiTkzmjCDwpQdeDzwZjN4ETAGMYwtdGzNVtkGmh0
X-Gm-Gg: AZFdTZdqFjGAEXF5Jz1cVsokcUsdJ14VtU/g3s3pvIkV0nTnjbzVGe+Nn0SGkCDy87P
	4Mm5OKZBm1Q5dHX99fraq2WoOIxDwiRkh/WgP9Nvb4hU/Vw6dFDyNSJ4hYfAKj4qRhU7ARl1gu+
	cZDMpXKf66y7C3M674dpGIFvmH92c5tQYqPFAiedGX4oHmHMkSzdMxEzXzj43VYZr9DpwTC5K29
	uiL5fB9g7uX4sWpAWjFNUPwMP1RV242aDkLngJS693Xarz0RtzWNarnxoAgHuWGE0n1C1FWHMNh
	+wV1sFkI7ug2ArtBkhuAlgUSz5KaPRbgLxu2D0rK14LoFPrtbx7jOE5e8Vwy9C0HhE1ns59RVaZ
	WMigQZaOz1qBHP/RQLBnNHQFHFcCh0M8NGhEOp0jvpyvnq1B588uj+AjmGpiw0DHIFJuNxBZYCV
	p3FHXhRqVJGMM0TMDRT1slgHEQpUTMx8AXq93UHDGtSOVU/JuueASv4bB7M1NCIqUFMTGeOw7yz
	RLrCFEtPR1efDIVqV70P/Efv0qyWRrIRuDqTfOgNqrvZtuHWNrMcBivpe8wi8Qk2uRmEhqq1wgO
	6RgOSL77W0hcb6oN/O/VNB7OpJcKJFicWn7PfRv7rySnK0tMbf8=
X-Received: by 2002:a17:902:e752:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f1ba10967cmr39156875ad.31.1796453058735;
        Fri, 04 Dec 2026 22:44:18 -0800 (PST)
Received: from AERO17.orionisli.com ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9d99sm23235125ad.16.2026.12.04.22.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:44:18 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/5] reset: gpio: derive fwnode_reset_n_cells from platform data
Date: Sat,  5 Dec 2026 14:43:54 +0800
Message-ID: <20261205064355.137581-5-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205064355.137581-1-cyan2254650260@gmail.com>
References: <20261205064355.137581-1-cyan2254650260@gmail.com>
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

reset_gpio_probe() sets priv->rc.fwnode_reset_n_cells = 2. When
drivers/reset/core.c supports devicetree GPIO controllers with cell
counts other than 2, __fwnode_reset_control_get() hits
WARN_ON(args.nargs != rcdev->fwnode_reset_n_cells).

__reset_add_reset_gpio_device() passes &rgpio_dev->ref_args via
adev->dev.platform_data. Set fwnode_reset_n_cells from platdata->nargs,
falling back to 2 if platform_data is NULL, and guard
reset_gpio_fwnode_xlate() when nargs is 0.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/reset-gpio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/reset/reset-gpio.c b/drivers/reset/reset-gpio.c
index d11d1d6de4..661ab672b1 100644
--- a/drivers/reset/reset-gpio.c
+++ b/drivers/reset/reset-gpio.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <linux/auxiliary_bus.h>
+#include <linux/fwnode.h>
 #include <linux/gpio/consumer.h>
 #include <linux/module.h>
 #include <linux/property.h>
@@ -48,12 +49,13 @@ static const struct reset_control_ops reset_gpio_ops = {
 static int reset_gpio_fwnode_xlate(struct reset_controller_dev *rcdev,
 				   const struct fwnode_reference_args *reset_spec)
 {
-	return reset_spec->args[0];
+	return reset_spec->nargs ? reset_spec->args[0] : 0;
 }
 
 static int reset_gpio_probe(struct auxiliary_device *adev,
 			    const struct auxiliary_device_id *id)
 {
+	struct fwnode_reference_args *platdata = dev_get_platdata(&adev->dev);
 	struct device *dev = &adev->dev;
 	struct reset_gpio_priv *priv;
 
@@ -71,7 +73,7 @@ static int reset_gpio_probe(struct auxiliary_device *adev,
 	priv->rc.dev = dev;
 
 	/* Cells to match GPIO specifier, but it's not really used */
-	priv->rc.fwnode_reset_n_cells = 2;
+	priv->rc.fwnode_reset_n_cells = platdata ? platdata->nargs : 2;
 	priv->rc.fwnode_xlate = reset_gpio_fwnode_xlate;
 	priv->rc.nr_resets = 1;
 
-- 
2.56.1

