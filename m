Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142522;
	b=x9AqSjsWueZhb0nIQDCgNJEl6SWPUDcpfU1EttaWAR7EOjRBmFwn4j0IfZrnA18ZD9Ql
	 hAtumvZ8f1KIhpN6Bb1G+X+CFz6cUid2NVFS/T6YxNleZ/qhDJcDfPBGIUHGpkVzEZ0Gv
	 PxhT8p4Kr9JSmXvt2O3jKuAaBW8g9HEDCQhDK747lXtvDxWsxE6qX/cOt68l/P8Pc8OQG
	 w7+lv4JfRIl7KOQpiPh6o3ev2TK8ZFApu6j3arwlzRJhv8xgvJCbN5KNg1WT8i2kIBisr
	 v/d5keuxjsWuEoGDx+DZowbTsDA0pm4AGCSU2NNWWUM4swmiZqTRz8qoEsTln1VSPQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
	b=MmPoft3uw7eiiZDitCdyLgkO2Pi0aBQSfag+0/EsfkU7PSLSzv/6uMST9NpA6GAPJXaw
	 e9FOMzpaeGHJ5dG2uQ4gQMc87S9PLy3ZQOiybuoQWmVEGC47Dms1YJ1N2yvUAS8pFskDy
	 3H+YWFKZg//oG2XHRBN3ztfXUE6QLlRkB6f98R1o2amlVdL9A5QZQxcnhX8jIy6gnETZu
	 LRZRMiqkz/I70rfbFCUimPcwOKww/2Ov9jP37Pdpn70xEc71h/X4uy2yCl0R/f1bk6HVQ
	 wFNnbGnHhiz9aCKpjFuiJxFoTgWtVXpSviFCR3IBc4cS+3bs3E8YxOUcOUxKXrwLllw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSI66GJa;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DB3606A69E
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08DB3606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSI66GJa
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso4202733eec.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142521; x=1797747321; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
        b=FSI66GJa+tN8u7vcq8FDv+oeCUKkDbWGssVF1jymVUJqIME9qbK2ERuZVh+4mQ/26c
         oWVa55UsEX+rKQGWaVhgNjXsCAg+/6Z/Vc40JF1CY64gG1NX17nHf9wWBilYEkl6g4/C
         kd/ybOWw3E0zoG6yF6AyhMkbdq/fePXkEavvpqGhctY4w6lqhfnTgmXdgIU5Aq5IYwkg
         pP7JKzACFbtw4maa2Fby9Uhpmi+IY3Y1+MjDEwPcxXIgEng/MNT0UbRZRP1rF0d93Art
         Wsn/nScKR/fHJC3m5KPZp/loKQwn0+wX6JEzu/0KddKoxgqrxQGvmvLksqjsYQrzPOjW
         Aqjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142521; x=1797747321;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
        b=O8FAMjPUc+oezeBSmuaJ2MTUFy9083yAyUVqi02fvg6iQl3UaeqefEBh/oX/yW5UdL
         W/UGtJjtK0xVUheElRohHbK09EJ0wgn/aOwOEmbhLipwtKWp6AICixGOwtjmFftfV/XX
         33botsK6fNXKBn9oZQXpvXmZRx+Ep93fF7zMYXukNYMGho5z+bAEBfC65lvK2yKLZQ6o
         4In6mwYYUNs4sZ0asL4KLQB4v+xVoRQSP1BxjWOfhq0MCzrPjn9JiC88N2tQsT3VptZ2
         5WI4SlvQGjLhAdayhqSl5ael3Zeu23yVjxe83mZ5PmiqPxaJPDZTWDUrIq/nPa4J3vbt
         1fXQ==
X-Forwarded-Encrypted: i=1; AL+hErFd9lMlKp+oqgsnO2DKfY9HiaYGs0dw+4ARe3j0u0JeDL+1bHB+xdmq3J1nAVdylm6Jbfj55SlTCmOn@vger.kernel.org
X-Gm-Message-State: AB4q+uFLMGI39557/NFyC/RNgUpMwFIPRuDwkFq62rZwPkdEl3mWRlHD
	MRWhvLWrhC+CygnRecSwjulgTdZ3SSGlgMc/y347aYN4ByOdBJ3O5QaR
X-Gm-Gg: AZFdTZdnmbLaYa+Zn+RNRXiY+go8yjPZ8y0xjhthNPaa6sauXoj+VseWrtjmBGFC7Ud
	ievzU/IsqzXfPy6QJZFJDDpGsxOanmew/FDHqw0ud9D6jg0IU0rC7NWyorShwofv6E1BCGZD00A
	dw+v3+vuCxXIAtLW/talBysTGPXZQ0++zZ19D1aH5JVmQKpUcHZh9y3RFi13rrg0ynnvfqw6nmO
	H2T7qBNLQGDry1GKY3hWLkH8DaZ124Ic6hMa2ZFku1lQn8owvJro3QeqWoxFYMFKSpP8Z8dBBzr
	A/G/FSV2rOrN4E5n0z+7iPxHRTEeJN26yC1liCqQIcrwZ25Sb71jjmIuVfbGPmAyP/c2XkScm/c
	W7FTJjH4BU8T18ubIMvKcqDdw42AwnPQVFz7rGUsEABOCMmFIUXLZvKVmFXJhBk+Ua6i1JkqNUm
	mukRnUtPq+e6BzFh5tICg/oNlJmom5UwOV3Cwk2KxdNcogw4H7wGk5QagFwjFdrdpifYneIDPkR
	VjNMhEBH1WvNlmsX48Il1kWk51DGcBqi1erW4THnmX8Ml1pYZeQSd6aXck9jfdL28sQ0P28pf6/
	Q4hS+oOGg9jC9LZiHVcFPR3p1LSlOUYS3iAp1649dO29PDSsCwxT5n2nCOe38pgK7Fh1CT/henR
	NMWtv2F1x2PhwX7vPZQ==
X-Received: by 2002:a05:7300:ec09:b0:386:b950:6ed with SMTP id 5a478bee46e88-389f6479526mr4339872eec.38.1797142520968;
        Sat, 12 Dec 2026 22:15:20 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:20 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:54 -0800
Subject: [PATCH v2 5/9] pinctrl: rk805: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-5-f5c24be62f67@gmail.com>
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

