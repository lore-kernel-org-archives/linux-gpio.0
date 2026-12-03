Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280413;
	b=ywbfmnyxC1NQbC1imteS8jTkhCJ8DPIaKvKkyaX9nmu6SD/XrkM44SBSI4L2F2i1+ehp
	 PkSJm91SiVJpvnUnVNgfnVUOHxwSYHk+r2iMdAxe4zoGcsD4MspI+WYlFTc+aA0yoUR0L
	 V+eqO4uS+LQ1TAWWvR4zMvkyBduWgY2VAJHDH1zHQBBFX589ndjW8nNTNw+F5fO3HmCRw
	 qE2SkGvA4zxAcmugSYzR/VKqg/AEV9OoijxSq+rT0uSfG/Qz/090VLx8yyIo3e7wsJsCw
	 aHMDjDgKRtlZpVE3KmMycEwJOOuK+vMSZ4FMrq82sx53wAQHoKcIfoFxHL++tIZ2CBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HuTueccY3JHlyziIko0dMP4qs91lF1NRx+l4e7aSkuc=;
	b=MFBsblR8qx52aCkIGS69hD941KIvPyv/fRTOBUA1cM/AhuF/wE08H/q9MxdPN5ebyqhB
	 ZaJahA+OPaNltS09HA9I3MvXMCKWN0kT6SnjFELOCEVIN+tyyqyBFTjCkt1JdJTn/DIzj
	 y9HiPqJBqfveZXYJwOz02QmSMzFnYMNhZviQFRjUQqSHNGwU9y+b0T22SrRMhoibXeLCV
	 TV3IoZ6x0nLarOF3becGU8iHPuoao90F/gz3nZzVvLCiincr8SRcD5ZVwiGrXPavnN6Ke
	 RwVw+I+RVhLIIBHNCWEUmb1j3rnozciZqlfqUb5JFfIPByV5YOCFHpAy8Tr2NzGsE+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJ2m9Dw6;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C5A606A32C
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 06:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C5A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJ2m9Dw6
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0458cc9easo108810385ad.3
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 22:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280413; x=1796885213; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuTueccY3JHlyziIko0dMP4qs91lF1NRx+l4e7aSkuc=;
        b=uJ2m9Dw6q1fmhwGcTIiw/O4CnPjHMebYzetMnxeF/Czgp3RKaEbXkO3O+ZJJoSgPkd
         BwfzAzEqHKrQLnchppj8ILC3wVCR5CUykw+iJtdWtTjBnUCIQovQAi0Lw4lfiK7IABjr
         E0l2fU8/t4O0cX24weqiPDDC3fDP/u0IYpLcNoUqSH/ky/gmCCPpfjgYSH2em4Oyu0AD
         q66SNXSt26wVRcpLMZM3j81quqoqCUFdnMFsxyH7wmW971ycWx28AFr3+pxFpFbDicPU
         kppBumUabHMAGFNJG939shR1vHNTPY8Z0XNC514Uq3OZFMYipckcxztm2wyuum67/Ebx
         6Kzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280413; x=1796885213;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HuTueccY3JHlyziIko0dMP4qs91lF1NRx+l4e7aSkuc=;
        b=ELPWeUA41XxbffnRV6b5fxd9KHayNlBGu++1MDLJJlXDyrDwQbuC4O2n3rfCZdJun8
         FUcyi0pLaF58GojaVRT8k61NXAZiQ9GDh5wW4N6C9g1dUgldVUD7snPoZKHPy69Xto88
         2f+XlaHHbCxW91+Zw/OWEXcDtgH03ykGbb4Uhu2kbhfLw5xIE/bu5p/aEokZ8+uA2e78
         mdNeztyuyGUEIoEB6i8a1Ys7OPV4sxtiQZvsAqv5TDXmQWyMT6swYc+0vayTCkG+XWOT
         oo9V3b689rklCP0IJrUHZ/OutsVFQ/BBrd/Sxceu50G5QjbcWZuEWz35nnwiz84wCKaD
         4jDw==
X-Forwarded-Encrypted: i=1; AL+hErGpelBlC2wJfTOEQ33Omp/zTeG3XqwqmyxWwCLtAfX8wJqh7Ijc722fAC207m0g6fyq+hdFMTT1sy0I@vger.kernel.org
X-Gm-Message-State: APuU4Z89/QHaZB7wzSzHZmwNpI+mQPRpSBF4fRNzpHbff2Zr+ffW45dC
	E/Xjff5pOlrbrJFLOqF+PzMlGH8zKbdE+0d2t56vtikG4k1QfFQNG1CL
X-Gm-Gg: AZFdTZfc0NumMFBdJy49ch2KSlK5FrzE0SZguoG1vrWudDRxxXYJP3TwNg0yyfcjeUA
	sp9878kezfc27CbX98lNEkVOHhbm5zXx1XzA9wlG0oYRkmtdHNyey8STLJo9ceJu1+16ZlvG7MC
	zedhUY3VLc7Pt11s7pmgExwQ098ocA6wA23CXgUuAIqVOYrp1kIMzV18GtNpnOVZm0qVLEm+wkB
	XT3YTcr2nPjOmbLPhq0vutzIaaKQNLHwyD6VuWtAjnRGduU2VqcSmeo+P+BPxcrRD6LpbnDReCS
	q7GRLSimq2YCeSY/LMd0HfDTpxgPBl+vOguVUdpSMJXnggaC9x4EAkQRzR3llGrx5W/PG3YWg6L
	2cBihI+kS9EkpzYnJkeYUBvhI7xtTBA1IJPwo91H8CbuOw9sD7e6BLs77J1AUzNC36RSxERtF/s
	Fre/8MexJhxzhYut3BJ7a41bvmhQBysBhPgCzuXWLZnTq3b6GyanZa6tV9JAAQs2ovOE92VVU+A
	v4TBzR5dsH+SLLw5zEn0dUoRfqOYiuXt7AsTP01z8IWHCx9f49EBZ09IRjupvAjzHoH7JJ3aSC7
	iRTtYEo0k5rnN0XdNsytNl73cSjcjDXIeLnKl2tMjXix/UHVoGB5uur4jGCGfw3eSwjgQswFQWW
	fnryNh9hFpQ6bKfhj
X-Received: by 2002:a17:90b:5745:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b535eb5fc5mr21892493a91.37.1796280412611;
        Wed, 02 Dec 2026 22:46:52 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:51 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:46 -0800
Subject: [PATCH 1/6] gpio: arizona: Fix firmware node reference count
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-1-3899179bf9d1@gmail.com>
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

arizona_gpio_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Pass the parent device's firmware node directly via gpio_chip.fwnode
while keeping the platform device as the GPIO chip parent for runtime
PM. This avoids mutating the registered platform device during probe,
preventing re-probe reference leaks and platform_device_set_fwnode()
warnings on software or secondary nodes while remaining backportable to
older stable kernels.

Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/gpio/gpio-arizona.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-arizona.c b/drivers/gpio/gpio-arizona.c
index 5a6182ad804b..a84360014a16 100644
--- a/drivers/gpio/gpio-arizona.c
+++ b/drivers/gpio/gpio-arizona.c
@@ -153,8 +153,6 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	struct arizona_gpio *arizona_gpio;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	arizona_gpio = devm_kzalloc_obj(&pdev->dev, *arizona_gpio);
 	if (!arizona_gpio)
 		return -ENOMEM;
@@ -162,6 +160,7 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	arizona_gpio->arizona = arizona;
 	arizona_gpio->gpio_chip = template_chip;
 	arizona_gpio->gpio_chip.parent = &pdev->dev;
+	arizona_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	switch (arizona->type) {
 	case WM5102:

-- 
2.56.1.915.g69d5ec7298-goog

