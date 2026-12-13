Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145165;
	b=3bNUAmj+PAPQO/IwqHyZGMNG5/k+/xl5hQpL1LaeLe/o7RreWXU2F/Ju5jy+dvx8fppG
	 WfhU8rc6+rgdMDo0aNvYoe6MGLv2dN5pWzyX0pz9bV+rL1eTiASkjvavgt3xbOO3nXoK/
	 0NDl8sp7ph9+eBYoQoB8jVjdsFfyjSjfOdwWAtVnNUQ4fQp2MuqrUKKOKgG4BNtsk/tEe
	 NBbGcoyKwNc1AFQm1SdAtzWVRmL3wMNAIa08+5kx5QZFTvfha2GjU4zH50L+in4bTSWzc
	 wD6etPa6rTEpQ5TYZdemTIT0rv3yUOu+o+FWRVQ187PdK8g6SxM3Wxq/QOhjdW6PvDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
	b=j9wNmlpURxZeopHGZllFMlMnM44WV1JaK1L0c10FJOqYrhzrHRvnICrzUVv0v9j+MaeH
	 15h7VcAlrcj9MVEDdbOwLrX/kfOZ5XjSB9UnEU/PuGkyNV021CujsTw2r2geD3kZ+K9I5
	 5sVeoeFY6PQtgzNUZZw+ivE+Mlmo65nEkLvQFa3kEq2AtlfczMqUkBx4mwIRa9LrtyvmE
	 IZmrMA7FUo5zeSTf2MBhNUpSCgta35XPpTQQj0iwOmdgw5LW592nFyqPXe+V2Fw0VPKS9
	 w+2tEf/X47xTYzF3WLIDXoyFuwOXB7NfYZnwh6A4+tehK5H7Bcm/ilJ8IgEMcbERQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LyZ1eYo1;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C16606A32E
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C16606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LyZ1eYo1
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so3668385eec.1
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145164; x=1797749964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
        b=LyZ1eYo1MSGbpDp5jqWZg2pRjv0nLs+FyL0nFYOLvlffMVDYABJfWl8XZlYv2XjXF2
         pJI5MO8nHsvPcroGROoW8vym62FstJgvXU+bGm10aQMNczntW/GLDxjyYwxvy4ZTCOiP
         gCaWfrmzlgYfl8bNVem1KLGyV4K8ntfIuK84lS+LDRbPXiHvybBv8y5AbFmrVh/b6Of9
         hpgHi3hEsHKe9OfcNMLdKzKOHtRVw88iClXoO136LRKduiX+2r0zvGQJ+xGXq1rHgVHG
         Gkgk9Yg6yA7mzU1rwz3+j1Hul1gZST5LcusFr8AsGX8SnU8tSjC6kMhwQo1QM5UD44PZ
         gHHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145164; x=1797749964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
        b=0ZTjQ/hWbs+Gz+8bv89AGQUR91FFdwGWraxrPHCWsJH/QkKkPUNnBygVighxQnFZpL
         LRyG1nYoPZu4zUbREicF1w70Mn9X/cqRrOU9qQm2ic2cd8O1UQhROsUClMpayWRWV2n3
         0de6kqpFYNejKRfjT+YZVbGowxkJIals8j9vy3lyXeJt5nnWoef8P0VytrJVPZQ9epvt
         EloUuZ+9IdB5ZnpHPdONoCYMcUKstkbQWfD73/mLJ3XRuroMWdlDOACWe8qsnWSJp7Xz
         6JmoH8Vk7vFlpdRSKLiZSdLnHH23vFGBVcTF/rbiXzBts9HYr3AfW0KK2LPgnnF5GEK5
         x6vw==
X-Forwarded-Encrypted: i=1; AL+hErERi8WVFtY8kcEeDzbYXiCQZ+6uLjKeyOnf7h8Wnmka+uqh8b9cI/zOIJxJ0Gw0drLN4L7h9wf1lxEz@vger.kernel.org
X-Gm-Message-State: AB4q+uG2ribBS/ifTS417ZvviK06L/qWri06zGdMB+jKFaKnQE3pWP8x
	EFxJ2FpQxkK2R81foLRjjplW4U+1J0oKX9Hx8C71s/2PCS74pmEAtkGn
X-Gm-Gg: AZFdTZd78JM9vnpKCM8y6gikIpxrm9pSyNebzEXRdru/phKBvvHNKFwnJmZw921SmL+
	St0rlgoTuSn3Fg+4okZgR1PVeyhzkIM9aiqwyR+WrnaBvJtc+oA2q5Vn4ApZ5QBttgoWOWXNGPP
	NMxGqJmdUdEwwn7FlaUumQuTSDWyL2Uuj5utr3O4bnQ59ZoNi6TLeUhaP7Kgb4svOIYP8rB+W0M
	PBqp4PIYW6XqrvqaqSXRwZyV9l3OygIkgnnzxSZgSK5RgJkqDbf0In7ixm5MnK69e+BOitJG5OL
	qqqcJeAhvbFL3N6lZt9rnP1RbNdclWpwsuTUCc9h45hbkwUOTs8XOYzGZQfjxTxIwCnXNYq1QTp
	6KPhA9RuqjmbXyAQMffOPockd2xsmy9PXitCqds3aOOrHM0NCT7q/N93pSj5b1hQySfZgA/rVHq
	AfLc8TD2+gRIC4iG+HYHwcescLROhrf6GzvBtfD8ejy9AFm7Vz1a6en/r6KNxgv3SrfQmLj/t9y
	QqLbFTOjKCVRugaseJnKrtO7MVnGyne968GQzkfGNZL0b3fl2+Ag2Wj53vzbL5Wx1k7SYhAnKvU
	MwNf4iUeMcc2E6ILtbLB8G8TH6Kzfm3aQZ4vRSh/+ObWPRnkQLsJ0DfDhft4y10aA+9vDafV5U6
	hQGsCFyQMP8yqGHJ+FA==
X-Received: by 2002:a05:7300:30cb:b0:386:548e:e533 with SMTP id 5a478bee46e88-389f634911bmr4511059eec.18.1797145163797;
        Sat, 12 Dec 2026 22:59:23 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:23 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:07 -0800
Subject: [PATCH v3 1/9] pinctrl: da9062: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-1-17b2f02d030a@gmail.com>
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

