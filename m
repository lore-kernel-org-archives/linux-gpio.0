Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280415;
	b=An6iLWetNTYHhRsBAX1ei2/htbSFk4re9fi4ofubeduHUSsrgl7V5IQBkrgFMPzBkbm0
	 YGCx25jyxbs0q6h38qz6X0QluIL37kxYYF1eJVKtE2+Q7J7dbojRde6ZI59HXyEAInNCp
	 EpV6zNfF1nbKnr+Mx/Unu8+vQY47D12O6N0CBDQecvGbZrZC7OSC01MlSFvdjLyMTA9cg
	 GsBgZ5Bqw+fzVe3ImlADlTiVWU8BaedIEkyEdHyVXIwsNCmfz+batz8D2XpTlRjnELRfD
	 Wfdfkzt2DzeLCLdaY3AnNQ0C14h8hgF8JcDcCF2nR1pv87n7xnTXT2MUksrKdtQsZ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PWUQKzbdaz7siun0HwbRmIPOZ8Gswe5zpfEn6ncMsBo=;
	b=yARus3HKXd4FbSgkcWaaofWc/4ndKRglQkvMZb7kpPBZn/d96wlyM7pLbiLUo22HJo5w
	 +2HxRJo3BX0EP7l93BEQEVSdOFaBqM2Wy3PY7vyiXGL4t9QEjfPWDfqB/wJcKBmaX3V+J
	 kniYBxl7p3NoKiI++KkN+tcFDOpvfnIJ/pUqAGLA5y6CeFBsfcuo4NvluKzf/voTSp9VS
	 tmQZdg24gIaQm3fFZ5oZQ1ANsX+P4IoSoxucjKEiKIYQCskaEtyuNQNock3hb5nJEf4bk
	 WfvUkEqJYnsiQjkK00Xl0nZ4XphgFVir7J0eT94x2PviJRRe4ovwNfs7H3Uno3FxPGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRxAJJm1;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D660E606A334
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 06:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D660E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRxAJJm1
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so5674767a91.1
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 22:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280414; x=1796885214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PWUQKzbdaz7siun0HwbRmIPOZ8Gswe5zpfEn6ncMsBo=;
        b=nRxAJJm16gQQhROW+ZRZM7WbgoOlwFptrLgsEQPaO8NxVKLZoQxJmMaCAUUWJipf3s
         qDXQbtZk+IPP+8sS/dQJeZ2Du7nQ+e9Eq/ITpy3HzqlEEdLd8kpzJdSPsAl65sdotOiy
         Uej92cFlbnea51zRWNStr6PGDdDsATqWzQTk1BvXNHgbTTNQpB3eL8VVG2es4XLa9C/R
         HAeeQVgRF+cR0ooihXdG48xDlykyDMI2Os2gUBNwPJCS/lCep9cqbW25PibUhdnW2Qob
         0zwd1JcJi9kPP1utKn2KazcF0C1zmLmoJC8PKWa1I0cUD0XWkDBvQs/sRkO97OG4BMUK
         Ia1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280414; x=1796885214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PWUQKzbdaz7siun0HwbRmIPOZ8Gswe5zpfEn6ncMsBo=;
        b=IMASx/AiVZqoR+X9H+FUu52pIP5r/UFyfAXj59NFYX4ekM7qW5yfmqi+o0zSazYyWA
         olx74MrCWMMm+vvHUtk2YbHuKCUudyBorHMstRrJyh+6Ji3JJw/Ns5yMUlm3df3WSXVT
         QPLn2GXm1BUqAx12AZpHBT/Ub93CS0ugv9Aa+zINDQ6VsrwQtFxfoVHufAfZeVAAth07
         /C87o9a+oV3xZBe2JqyY5CFtt8lIKZDCVs4bcYUQx6xGUmtFcKV0XfIsvcMoB9IbobWi
         os4QYfbO2iyraqD7+VBxoqpAAjSYjtV1DMV/U5ssZJG5xsj5WptVXO6/alQ1hZVOw05n
         Jphg==
X-Forwarded-Encrypted: i=1; AL+hErEP8HgqUUyujusY0jPV3j6ffJXAiRpk/tdk6iYXeLFEj1h6veoqXPC2kTmYo/cpkZH20EKNapr63ejS@vger.kernel.org
X-Gm-Message-State: APuU4Z/85kBb5GSbIb3eNMQeUH6yrapDpulbxoVKwKZIcrFknCshrT7Y
	QhnA51LH54AjuyBs1pIQQxOvuV0GKLXgWZ59044wwpMT1wEwf7n11AY0
X-Gm-Gg: AZFdTZe0FPDEbW9rbhVuqyzgf3RTuIXi+5bpNExpsBMuA3W8r9oN2f/blxqAGr1YU85
	q8OAl9ekeY9wm3ob7D45BSD/PSjY+iucrFKLOfG5e+l/4L6OpNemDYxBDikOogSTXa0+W7LP/o4
	5MQH0obO43r+nnJJf0RqTrZiEOfer2HuP1eD1LWgp4eo2Q/ibJ/a7N7G3zXxibKY19yrQLGTwTC
	JBnbXE4UsHKBaGv93xgktBAgxKvtcu0vSLC2vhMB2s0pnbHDXl6YQKBf4PEBW1sGsJyxqwnrgKg
	804tzJa4viBWCaO+EUd68mtMRYrrETDr0yTiSZykrBocWTN4MAMHDRJaoTF7V3uCXaTLhwiJxEv
	uYm6oLb53NAlf0aWFWU2lUeIWNXBYr3AEhtpwbAzzXK/3F+S8hh0SfQS9Mv1nTsh08YLLyzg3oZ
	4KWqXT1g1XAlMzKp2dcL9qPH0UiYrXIe7HHJqX44VOZqlCrmgpuMb2z4+TDmk+Vya7syWbtc56v
	3+CKQxyTfnyTnYQvD3NsDgC1uBSYJNVwyzYvhPzEpn+E1rxNWZnzGhLn8cXYi9dcX9M0jAcOFA+
	4V9KEWxLYygDgPE27M1Oy+nXKeppMOXkGC2XPHkIG6GTQGmqztQ5Fc0BhHGSkobPfTBf33v2Gis
	HCFFnMazOIQzRnj5o
X-Received: by 2002:a17:90b:4d10:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b41c8e0c5dmr37156915a91.14.1796280414142;
        Wed, 02 Dec 2026 22:46:54 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:53 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:47 -0800
Subject: [PATCH 2/6] gpio: tps6586x: Fix firmware node reference count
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-2-3899179bf9d1@gmail.com>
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

tps6586x_gpio_probe() attaches the parent MFD device's firmware node to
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
 drivers/gpio/gpio-tps6586x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-tps6586x.c b/drivers/gpio/gpio-tps6586x.c
index 072557390cb2..cd2d13ac20db 100644
--- a/drivers/gpio/gpio-tps6586x.c
+++ b/drivers/gpio/gpio-tps6586x.c
@@ -80,8 +80,6 @@ static int tps6586x_gpio_probe(struct platform_device *pdev)
 	struct tps6586x_platform_data *pdata;
 	struct tps6586x_gpio *tps6586x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pdata = dev_get_platdata(pdev->dev.parent);
 	tps6586x_gpio = devm_kzalloc_obj(&pdev->dev, *tps6586x_gpio);
 	if (!tps6586x_gpio)
@@ -92,6 +90,7 @@ static int tps6586x_gpio_probe(struct platform_device *pdev)
 	tps6586x_gpio->gpio_chip.owner = THIS_MODULE;
 	tps6586x_gpio->gpio_chip.label = pdev->name;
 	tps6586x_gpio->gpio_chip.parent = &pdev->dev;
+	tps6586x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	tps6586x_gpio->gpio_chip.ngpio = 4;
 	tps6586x_gpio->gpio_chip.can_sleep = true;
 

-- 
2.56.1.915.g69d5ec7298-goog

