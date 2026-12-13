Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142516;
	b=jIcklwaViOY4WlZLJxAJ8Cdl45/s3Ohjl3BTaZ9bAEcIoVsUuacXWc99nfMSml+T9VLW
	 5xKZg0EOESuDawGks7uXEj8+6EylOJJHL3cgfvVodPjLTh66hYUtQS0apR0uHWRQ/HUyq
	 18/ko62R5OsieH0VZMI3v9PW+arwatz+F5R3Juk6hIiBMRDdNz024/EuvQ2rmMPw6LMjC
	 hbKF6EDjVNJ9rN3GpnIZTO3vCWEE7IbGlueNB6EalHpA2vMyjHtW12hR8n4nozsxgs0ni
	 cjWwBK4SYFZYUG9hA7b3GE8Ml/Lf8Q2I+WYSqZppAX/P7g/RLjSQUDVresceEsIwgeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
	b=SDYDuMg04R2b001TMA3PQH07qqAqxYkXQJgopTKcxTm6x0n/27q0/04LGMXidxf3nz4S
	 X+xEapNMnyRemJF9EZasaz5bWz7F45rwCaNXBJz0dVrcQxRVZfhPx1i2UnODkHweIpQTZ
	 sx89ZliqVExj8B5UYTtXj7OhyHgfJsU5bP4GX/5SLrjVld0e6Fc+Czam941qE76K390yB
	 4AC4cJ3TVWYRkEpbCkz1mOu/3E/4eYxu+LJoooFYiUjKtDJCLfcnL7vO7YOWr9jfowMRa
	 e590otXDGzi4J90a5SGJDouHJzGV76syYY0SYiqltMVpbMwNcNV/nhocNkkxlFIkjyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpbhcVgh;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EFF606A32F
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20EFF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpbhcVgh
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso4202671eec.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142515; x=1797747315; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
        b=FpbhcVghxeKb3P4tUuINzAwNY+u2DS/Hwk3f4HSAe7X35TLvhvILrcLeDF3W974xiD
         nXnJ+0y9rjsOEpXo5v1Tt9J3O44LU9gsJClyuGnSLWXukDeSTAkHPSzKjjpcfuTqUHZ4
         uBx8NjA1fv1m+2jXnskliZvs6tfI4VL+/E7/hXaDmjx3SZ2jCLPn2xesHV7mWnrAV6XG
         /TYOKcexGvAoeMOl/dnoADkdAz1fv9Z6t15qO7hPf2sd8M5p0z6mlHGX9f2ps1InKxuo
         kZVHJMlQPyGlFleLXaUixWWAlD1j+d5/l22szPnTCWzFAJVqVJMvMFgP+UxDNJeqbof9
         jPpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142515; x=1797747315;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
        b=fefW4CDHOckKWXSeoqG+TRv+q8Kf+4Uw2mrQW0c56w8UV9m5GxLs6iHC6UXzEXomEw
         8+MIb8dJznzS4uwjDs0mzapvpfZjyoWxkutzBoQla/IoP/3cCIk+5qI6shBwb9E1fqQT
         tHvzlXOC2Ijg3EK8PNBJqbJy2ol+5jlFMR/FmbHf4D+zd/TCo/xlxj+jF4lAP16sL+k0
         EYQZI5A1cfhoHQsUiLJAhCJOIBueBXKkQ+BdpkHwOXiNqC/36NzwKpqvgRX09884UmYz
         SW75/VIK7BvVLW7FN9PU10MMEC9BImRPnGQCpZTzKBFlalLKpbQzW4kvoxKge7LRjaKk
         2BJw==
X-Forwarded-Encrypted: i=1; AL+hErHtWbagR7C3XgG+w6DKfOENNwKtR37KE2FPFuDmS6GkrrFTzxch3SHSRRL9tP/N49QuhFpJuITz0GlM@vger.kernel.org
X-Gm-Message-State: AB4q+uHiLjVm2wW7CP1VZ8iODndlCrvLI6EfyzO3gInR1G7jC7vI7TNw
	RvabvbIq+vgrl3j3ETR9fcnmrR3IdNwPF5bT1sERPrN0aR7sAKvdl+J4
X-Gm-Gg: AZFdTZeBLhuSQBGT0Exu+PmAwteNaoFxj/bb06S5ifPPXkMEcz9Y067O5Zy/exoy0aI
	zkrE/14xCK+zuqGJECWktEUKdQF6VIcblZaq27nikplJMjj9KTAZVb3/vryzhJz0k6dEfmUnjSP
	v+/oy7+ONg5As6u5yQDHNfcgXLnHOJ80YIQQCq1UkCUz93MHjgwO72fexDw9PF+MNtDXXDWdimk
	oJ+amuHFYffaEkZ5me5U8xe81bCz92jmNnZq/4KRy9NFP7qDXtceH7ETN5e65A10h4ECoH9IIL8
	z/Eb1fbzJGzSpIkj38Y5btkBboIpVADQW8dHRmHfhqMGb/+IjyPFi579yHTielz/4aoSzXB0rRq
	Zi7YshdWTFvJCc6er9/1MRbxA7Z/yoO3sjMOL/tiFJgE4b8AscUwIdt4m8KEdWCXkPEjdB3STUi
	AaYcwUE+Tacd5d3y2CvXt914yezXJr9wKMqSYA6SwiAGy9QKuIzu2lYUmOUxmVJejaR5v0nv37Y
	t4o9OjYlsA0KlFu6Hwht+OD5ahuumhYhABuEvTOJQtsxtKLq4XAljjLtYzLFhdjscgt2YosYeNy
	oMIyNReypakRfb0QV+sLPH96THuIkss2AxUd1xE4ltGBP/meddC2/pRQikxefw0lvobdgnGtPV7
	6ia1bS564vt5ZSsSQ/WKGkenZew1iQ4Fj5+A84CQ=
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389f6452f4dmr4010280eec.30.1797142515198;
        Sat, 12 Dec 2026 22:15:15 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:14 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:50 -0800
Subject: [PATCH v2 1/9] pinctrl: da9062: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-1-f5c24be62f67@gmail.com>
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

da9062_pctl_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node. When MFD matches a "dlg,da9062-gpio" child DT node via
MFD_CELL_OF, overwriting the platform device's node also leaks that
child node's reference because mfd-core relies on
platform_device_release() to release it.

Since this driver only registers a GPIO chip and not a pin controller,
drop device_set_node() and pass the parent device's firmware node
directly via gpio_chip.fwnode while keeping the platform device as the
GPIO chip parent. Using gpio_chip.fwnode avoids mutating the registered
platform device during probe, preventing re-probe leaks and
platform_device_set_fwnode() warnings on software or secondary nodes.

Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-da9062.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-da9062.c b/drivers/pinctrl/pinctrl-da9062.c
index 53298cbcc5cf..587378d4bc72 100644
--- a/drivers/pinctrl/pinctrl-da9062.c
+++ b/drivers/pinctrl/pinctrl-da9062.c
@@ -250,8 +250,6 @@ static int da9062_pctl_probe(struct platform_device *pdev)
 	struct da9062_pctl *pctl;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pctl = devm_kzalloc(&pdev->dev, sizeof(*pctl), GFP_KERNEL);
 	if (!pctl)
 		return -ENOMEM;
@@ -273,6 +271,7 @@ static int da9062_pctl_probe(struct platform_device *pdev)
 	pctl->gc = reference_gc;
 	pctl->gc.label = dev_name(&pdev->dev);
 	pctl->gc.parent = &pdev->dev;
+	pctl->gc.fwnode = dev_fwnode(parent);
 
 	platform_set_drvdata(pdev, pctl);
 

-- 
2.56.1.987.g2ec0ab4260-goog

