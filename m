Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280418;
	b=In47j7SMWail6HsCgb3iaaxDHIj0vj1VH9fdyjPUt0c07bs5z2s00TAIxfkm4HRLbBS3
	 JcpiTeAziFIc9pnqMrXtw1wWhOaCTve/IG8y0/79s5BM55S01Pvwjj66wgajfwGA/Rgzs
	 E2AfKdNetoARfJR1PqDdM4gRaMt+Ubqw7XCC4B9w/cz06PWamuKrEcRmIxkg/hMe5zOuG
	 B+9a9R6/sXoEUBkIXQu+7sHWelovYMkEQ3xmisEFY9NDgBggDTDU20eEOMvP31XzIeYKR
	 hYemZ3NqcNCpQLk6fBhswWol3wVZz3uJJ21abW5QPFaywCSzUSFe5Kxtk5I+eqGqp7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ufnxWLijZs4kfFdwX+QI8CO4BH5Ya5PdSksKPO2DSok=;
	b=FGyfrG6tnhC0r9o6lsfwF7D1XXJJNOyOtJfiQJGS4w+XlCk4QsXBQr7zAu48rfv7o/Vx
	 wRjNF2qYMiGtA37z6hWeG6Ur1IOB7sfIgk1VuIeK6wPVjahcIOBXWkdqauVCqUtFLbdHv
	 JoBi7jZ5Jje2I1iFwQKi9qabhTxYgGd66/yag0AWH0g0nXV1nhjSEv8S4LcV1xuDJysAV
	 IqBaWhlJpD+g7aQJ0lG7boTxWRbzD+A+xm5/FW9MnQNkbp27JcQF7/3gPgTGOvvz8pPSd
	 99O/vbx83jcA4Efsx8GCzk/KO5cg8hAvSIHLGMYLJpV/kT+V7HXproGfN+NwT/xU95A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEQlHGb1;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC705606A32D
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 06:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC705606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEQlHGb1
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so278869a12.1
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 22:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280417; x=1796885217; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ufnxWLijZs4kfFdwX+QI8CO4BH5Ya5PdSksKPO2DSok=;
        b=YEQlHGb18SVOdbsYxpkfM4MVB34GlvV62D4x1Kh6098/CClm7LuooypZhjvX9BeDA0
         oL/pV+JHqPm6G5Iwo3eOQLEM01oynE2etBJGEClS1BXV9cZYsvUDnmq5PY091ZEzbqc9
         nPT5cfvIreSrx2b5omgBsSrorNvhsNxVfUw59cyNhsztGwndp+8JkAloJ73CbE+J/8sB
         HdN2zXcKQCGwk+V62O/Q0qTLsXuy70+YEjB7OMzaKYBKwLudHfHLgwCsS2SolcxbGyqT
         wkF+XZ5071JADT2NWm6i62BIr+H4EX8cfEqBgtvQ8umqcbKoaXStPYarDy6WjUwqj+nM
         R6aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280417; x=1796885217;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ufnxWLijZs4kfFdwX+QI8CO4BH5Ya5PdSksKPO2DSok=;
        b=fmVEB+574o0iQgkHdyzwPzE7AgT/8rYd+r1PV42A7K34dGgSla+m+RzrmtG+7UzjeV
         IqmFnEhOTY4i3xoPIbPSRL2YR1o+phXEcy3GZLA1Mg69QZs0tzRM4fQqFMGgHClDA5Yh
         WEf19te2etVQGCJW+cT9HBvLVCgbhdLL/KsZiyUI4MjA4FiKAej/Re7sMYyHSNirV4Aw
         D+vnlmyxwx0cgvTrLYOoaWMDeoS9bLx7cpa+yMDOHklroeQI2JaDNyt2+vVXs5jqW0UE
         YT8Mhk69kwa+L997QMVAWD2OrXsaI1LdBrSemky3w71xe1KvsQ1wge/gLDamsG/5NL6R
         842g==
X-Forwarded-Encrypted: i=1; AL+hErGv4l16xQk8vCm327ZrgKHtRBwHoXWFWMgHoK/135DDtds/HxYYNyquJqB7l6Jo+L8wgllJfBKZY/aG@vger.kernel.org
X-Gm-Message-State: APuU4Z/aLcQxbHui1bAwNjckyGD9kBSLTiAeenhlKarZolnsZP1+lgTY
	VIfanXJIjkyM5EVtqk1hG1+Aj7CYaz6Dp9os3Wk5Kj+WELO9lzfNhLX+u4c6GQ==
X-Gm-Gg: AZFdTZenUe2L9ZP40HugDcJ+7nICV5Mna0BHAqTDxt7+GI06UT3tAmQO5RxW0ivF+/C
	uZysfTb1yg2g1KSoIurtbFr2l+8R+1tMincryQVAny/g54EC7gyd29ch3bKGinG2nVRierGZ+B+
	9P+mP8AyQBcJuqXc23oPuM5Sj5OQu9jtgwHawg6/FbfCRhGuC9/ePNfVKb/ghsCJJFsLWFxW2sR
	FtD9RkNCadGnfW7BGdUL15zQFWdJOKxOomuoMOPv9dSnD5l9Qexxt6GhnJIPpmxxasb6+9jr/rE
	bnvEFuc5fbuDSMUycj4XTWvAkToNGcY99Lu1wQdtf9dcPuhECqowZ6Cu/IzxIDt3SwyoP3eBW2j
	tOc3gySDxQZl+Kdo08UDLl5y5+Lb2VME6a+uWAr3i32p89NakT2pQMHNlm4t/0iBEgXu4l3+tgR
	Ut2ZcwCMW0cS/lovPJj7o1oaitLIU4jbg8grpAh1nmVa9TVUrz0XXO6NCQamNbhim0mI6pGLnVd
	Aw6FCFra+tHjV50KsyiyCROiR8sdbb8ipOGnxquOdZ0i9VfFEBXUHN8mdlq9smEbAYKZCHxJwnA
	B52NvaLSyuKA8OOYeXhA5fzZYHsH4WsW/Xo8NMt8bNrq3Z93hQVYMB4fupNiBSC8FjpP4BxzZQl
	FKhUZPqRxuci2il5m
X-Received: by 2002:a17:90b:4fc6:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b5cb6ee7a7mr730090a91.26.1796280416878;
        Wed, 02 Dec 2026 22:46:56 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:56 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:49 -0800
Subject: [PATCH 4/6] gpio: twl6040: Fix firmware node reference count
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-4-3899179bf9d1@gmail.com>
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

gpo_twl6040_probe() attaches the parent MFD device's firmware node to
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
 drivers/gpio/gpio-twl6040.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-twl6040.c b/drivers/gpio/gpio-twl6040.c
index 4ec9bcd40439..5d64d03344ff 100644
--- a/drivers/gpio/gpio-twl6040.c
+++ b/drivers/gpio/gpio-twl6040.c
@@ -81,8 +81,6 @@ static int gpo_twl6040_probe(struct platform_device *pdev)
 	struct twl6040 *twl6040 = dev_get_drvdata(twl6040_core_dev);
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	twl6040gpo_chip.base = -1;
 
 	if (twl6040_get_revid(twl6040) < TWL6041_REV_ES2_0)
@@ -91,6 +89,7 @@ static int gpo_twl6040_probe(struct platform_device *pdev)
 		twl6040gpo_chip.ngpio = 1; /* twl6041 have 1 GPO */
 
 	twl6040gpo_chip.parent = &pdev->dev;
+	twl6040gpo_chip.fwnode = dev_fwnode(twl6040_core_dev);
 
 	ret = devm_gpiochip_add_data(&pdev->dev, &twl6040gpo_chip, twl6040);
 	if (ret < 0) {

-- 
2.56.1.915.g69d5ec7298-goog

