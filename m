Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145170;
	b=22lX+nwS3FANkQpomsmGbC/LeCOJcaOBOOAV1aqahhRhCO5Tdu65pPAnp7i3XXaLAIjS
	 KNwkpOdrvPFaMRkimhSNTjB4tWbwJ5cETorGAaitlyb0UZM1JAk4njdQRy6XYZPOKhc7Z
	 5WtxjcL8ZSmoXykNlgKTINgvJ3g0yuSdoykRdDzrDl9EDB7zUIMUO6vEns3J4O92LW5ZR
	 Jqh5/bhJnd6oyt1zlS0qNdBRlUXj0+gMlmnO7P6H30nfNZK9jq7DWmsPQUfUirtlkGq02
	 AOps8oidIvcDSS4yEZIskPs/cFcDv+ylDH2F9VEXMXuo89y6S5UJqxIt8MeNzvuWE4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
	b=JVmr5xKvJ5Rc/uXT7tzXH3vKcy06CETWbtQ2Vzwt+5an/m/by+CMc6b4OEFdyCe0KvkA
	 YCwUiwU1NprsHrDeQz2ZHcN5fGp15anozWzDsHgLrq3CMts8aKW1LUUnN22NcVVwy5PUH
	 iwwYrkVstmGQXELIoSjNidehx/+kuVjQHya2/SAU0TWiOVQUykSLRQSIAiW+mGZ1+prP1
	 wTCubN9bAAa/tYj2kKVfR17ugB4ULL+bZ91nPHsc8QebIfj/teSmonVX6tCGtSyw0zvTh
	 NnLADxSAaSBwCWezME+HtvYegMtKDd27SfzdbPPyukVIK+B5OcOxFPgMboZcwaWR6AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7NPcjJh;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DF5606A32F
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17DF5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7NPcjJh
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so3642198eec.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145169; x=1797749969; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
        b=Z7NPcjJhcYGg5qK+Dbtd45qlgswGXYextfbWIUO/Mwx8les60vin3qItPR5fVuE534
         9AhFiDUOEcqfqW1WlQWpSaMYs/V82UOjgK6FRxfTSwvU19R9CVEZuGv8J5cuq6IUEii+
         leKGG1t3crwxNotTEr5Rb4p0cRJege5lFgLrt/ECMDXqSReY1nTsVQSRcJDkDReXV4BT
         ZO8TybNm2wlQMChwWgQE6KDO6DOoESu50WRMy2d0dhp9NgPvwQNGjrMEM5bq1MZk4jZB
         3pTjCqA0d4KN7No9h8+4VFsnnCoB5Y1IhhS9VF3hu9rWpOeu5IS/sYUBABFyMfFhSbTw
         izUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145169; x=1797749969;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
        b=bjzzVmd85hHRzIPDD+fPzKKhHHeV7Q7h/N3Zhzd7E8i5pwOgrJIex/naxaeO4OyM+e
         /MUCxWSEL1Iiy1RmSgcj6nng+Eih6Lw+5Z/TCPTx8UGWZEgZSYor4dU0rs9BklLXYggj
         6y6jlPTPD26SrsN8iUczheKW6fVw1U/NKtAFEQJPhPBt/Q3cNnNspTD+/+Qots4FzKES
         OVnxo2Nrt1RYpN75rct/acLwrlxKxBvqxqZYKYNwdLXUMP11KieM7rwsK+y7uTNGFCS7
         gy96yzJLsrZn9+fVIm/5btS3YKWSekXzjRCnhNJfHzOc3u048L1m1wauIK+KkFsnZAuP
         e7kw==
X-Forwarded-Encrypted: i=1; AL+hErF9O5KsScASNRUEa0nuGOq9HcHsYv5ZK8yuOtCc/q6mhAxpJEBmTQMy3lXsni+lrpdoGZfXw4O28rp8@vger.kernel.org
X-Gm-Message-State: AB4q+uEn4MNDpSjWLT/ZAr1E4HUOLd1WR+5alsyO18Bi2R00KTQLCTOn
	WPuKDQS0Rrow/DsSXNeg8tmBsVk1E9xJFIUcfNh8YXk3Tu24amwxnnX+
X-Gm-Gg: AZFdTZev/W3zDCAkbEdgSO1KDNtNTJSoxYXmul8gtg5PYo3ImwZ5st5LXZlPvkWxPv8
	rZjA3EDU6bxkGrdGjeK7YEIhcmpMz/FB3hn680SL9PakwxInMkpPDj2S+1a64EVja19HQ2TPNke
	xe81d7AGIKlmlQTj9DFcxiLQyH8jm+8MNfjWYNzUkY1bVOkBDwkHgNN9gWqtcXhgBr5XxQD7Kyo
	RC4/56oR1hrf8CIc3lrFsbFu6bIgXdI5wjv1PFtks/NY8nCp0lYrZk2YfAfePS0zVEMOXFZ6MpS
	kCRQaAVQmOUUgBH8cpDhf4XbWWjVWShQmIbuPEwvTbie5khbtYBJmE4+JPC4+AMgMxtsiCHeG7M
	eBYaQ9VRWzHX9tJCvQzCsAjrvZ1U5AxH9WxsI7e+Gn7IwOXqtbyuPD/5sSbJLhbye8AhNHT3lyb
	ncCaj1Pyna6oxQgu609kV9Zj52qOu0etw//uKx1dBewbyfnYiv5JMW9trq6lhVI5lRcCtFTurWO
	OmMLOszCj2CbChlpbKxjJxE7Q4AeDJvcxu68Usd4KtTmJP/vSYXZLcPe4KTlePRNPcCd8O5ojT5
	sV9P1RMr/ziOxufQzGHFEauEq8E0iISjsH/VrV9x3MmkWrpHgqTxEg5PmGucg7IDyJAEuXtdpIy
	Vev0MIvzGNRmAxJHnOg==
X-Received: by 2002:a05:7300:7b81:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-389f63b1d06mr4224525eec.28.1797145169320;
        Sat, 12 Dec 2026 22:59:29 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:28 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:11 -0800
Subject: [PATCH v3 5/9] pinctrl: rk805: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-5-17b2f02d030a@gmail.com>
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

rk805_pinctrl_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode and gpio_chip.fwnode instead of
mutating the registered platform device during probe.

Fixes: ea479996c79b ("pinctrl: Add pinctrl driver for the RK805 PMIC")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Acked-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-rk805.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-rk805.c b/drivers/pinctrl/pinctrl-rk805.c
index 694a47d95e17..092c0f0e82ec 100644
--- a/drivers/pinctrl/pinctrl-rk805.c
+++ b/drivers/pinctrl/pinctrl-rk805.c
@@ -605,8 +605,6 @@ static int rk805_pinctrl_probe(struct platform_device *pdev)
 	struct rk805_pctrl_info *pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pci = devm_kzalloc(&pdev->dev, sizeof(*pci), GFP_KERNEL);
 	if (!pci)
 		return -ENOMEM;
@@ -615,8 +613,10 @@ static int rk805_pinctrl_probe(struct platform_device *pdev)
 	pci->rk808 = dev_get_drvdata(pdev->dev.parent);
 
 	pci->pinctrl_desc = rk805_pinctrl_desc;
+	pci->pinctrl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 	pci->gpio_chip = rk805_gpio_chip;
 	pci->gpio_chip.parent = &pdev->dev;
+	pci->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	platform_set_drvdata(pdev, pci);
 

-- 
2.56.1.987.g2ec0ab4260-goog

