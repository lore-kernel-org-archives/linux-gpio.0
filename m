Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452769;
	b=3HcQ0EFOIJwmZ8+XFRoRy5oMYZSAq1QeufKuEKnqReVZF/QfJGKSMTWbO0QuPf/6wdbJ
	 dCP3d32W5GH0DN/2Hy/826aC0Yj2qk792hjmkpIhwr6WTqeSaGqHeE2bDdyIxb+DXa7sK
	 2vZOK3GhW4TmL2V41JhZcUdsFckTTqgcbzijehhIJgAhCoKoVMSbY/8Bq+NJIt9T/vKm/
	 1RyaIzkbdpFSgQRcTlBf4WeVVcrggIusKOYm4KsJeituQ8gLxduzw3VHPYo94xVF9BP/A
	 ce837VreSO1k75M8AhmaXkuPFiYfqE1GwzFqtayaeWLoYeT6kZSed5fVlEgyxjPT4uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JLai1rdKGltWYmQR9vR9qSiHI6Ge/eI9O8y4gfM9P94=;
	b=qn599JXhnC3ExqGA0WzR5ELd7a7uYuxAsDaxLOQSehAS+5DRQ5CbP7oTyzkenwQSeaqO
	 izGdBTi3V5rLd+08yVzdTVtCuslBPkPd/EGt54AneeQPH/NscQ1Ur9tUtOUpSSKq3QRwK
	 EOrDbwsBU8N7N6/pzhkk9lZbcRfSBCjbMFHau07twy2WUdbBIcmKZcsZmhz+xFN1aSuBU
	 2KTW5pZ78VSntZOUA9IJ0jmgoGB8ND8KnHLYL6TmmPYuMGrUcr3H/ycg5ToiqmNBHSohH
	 UnU1jKp3+/3UJshou08P8giKopIFC9AS7azo+js+FBghkf+dnH5Pjdu/HwhE7wu/q4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHhSWT+g;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F43606A69F
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F43606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHhSWT+g
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so3442199eec.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452768; x=1797057568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JLai1rdKGltWYmQR9vR9qSiHI6Ge/eI9O8y4gfM9P94=;
        b=EHhSWT+gDInjGwF4y2nFi9l2ve3u0uG17mEg/AHNw2ZAGsUP+wkiN7GcYuUMLKAYbv
         Srtwr1G9H2/hu9/+9oW5BxxalTwyXYRkVOxDcnfqZHsmMNoiDnuXrimedUSBluGh+Jxa
         z/B6GcPG1lY617DXyZQnjh3iuDFmH2Ige1qM0Tbpd+290GsZvSPYw5RFchx7IpBQhNjg
         GOEF7bAoGMwkX80rBOGkx4bliul3WDqmGKz+GzmimFGAwKKpb3qKEGrkTXEDAllMMUer
         pQ1nFTH/tcqGqNrGfWH26s0K6KckyMY855p3O54f6K+hTcP5yWK47MZoJqC5Y4JOIhLw
         bY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452768; x=1797057568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLai1rdKGltWYmQR9vR9qSiHI6Ge/eI9O8y4gfM9P94=;
        b=xrAyDQpyPfgXcF2KknOiMJcw6W4Jfl28PgiOtWpe2fw2iSxAs9bCVJhJEuSUD5T7n5
         CHgTDKQeZVqEzG1vK8wty34399ep/TUCir0alROSpErx2PAm7aRwx5VCTrHrjl1XehHI
         PnvwdqUfMH5BWGxMxIut5q8C6STSxHVo5OjoTP07a+Gdsb0iPydvfvyWfffN8rs2K4Ys
         CbY7bTgbQG2tEhg4bbBfIgcHqa36eHVwksGJ5iyWENozM372pgtT/wMn3daBWHuXOfVi
         JJumeJxKSMNrtUC/hZIhWCDh4BrjPf1CzojUxAPqulD+8cUOI1eCTEE4fqZFjQpswG/3
         +c5g==
X-Forwarded-Encrypted: i=1; AL+hErG+AvvpfETPy4ijg/iKvq0d7gFmk2SkjrjV/FcJfCXIxt1RuYRA18TMFDKWjTOsM+tVtc6UHtEtTY/m@vger.kernel.org
X-Gm-Message-State: AB4q+uE5+bbGzaN9+gJ4n4PIsNmbnDgu10gq4AbUt788ptaRmUmTG86R
	t6YSFtQPfD4x+NkqVseVN2Lc07mdw7GX57qWkwZFCUZTjkdPIafI/iwc
X-Gm-Gg: AZFdTZeCSC1JAchvUnGkhs4vExYXmOoY3/upS0b2FVtkY5Uy2nNy0KcUYGTF5nM+bpP
	iCveQAtgZKDfsSJ0ZzTlnAxCydudLxn6lsGxsD4bnwY4uocue5W5IDxZwOffbnrD8iPGHSUfzB4
	zKc3Z39GXSvuj5kwZl/UPP8Jx0b/ByvmegdZFPGF7ooICNbuTbfRAz9CdQZtJQqQ+6G+z3et6R3
	MaYekbpHOhiEAGQvuk470sx8GXJYMQnEfiZKBp5UsfyT2KzhF8cUmnRpS5p3reWvcuzLHiHG2iF
	oY1wsekzCexXIJMDueXNyFOfOVtTxFURXoyLcwM/HMBHdsu3N1HXVoXz0WuE6iYeigKMNZ/uI3+
	i3CW2NPw7v9mJOA87mQTYiBu/0xQ7YNzeK2kR9Mtxkeoi8gkK5uB8rcSYQiZijseafQ3+ja1Iji
	xqCFO7WbGpRmjqncnnkiygQyA07NRrN2+XKJMEe9Ysqn4KotVc1M2Lz0szACL3ONYjt5Ird++Km
	uZrAAY2gRE0UMvddHCkecWooM3XDzhneqHeV/ExsUflToCHf4P6tfZAZYQ5WaV2/9hYa8BuwLhg
	vLoEiZQTmul4htgk4XmbjnqvVzzMMqaUxHQCLDm7HmunYDCVRnKsq4yIo6xZr0ilzZ9wG6aRrWP
	Q62ikga/VLeBnyTf2zA==
X-Received: by 2002:a05:693c:8804:20b0:387:5be7:7a7 with SMTP id 5a478bee46e88-3875be70b80mr2207349eec.12.1796452768106;
        Fri, 04 Dec 2026 22:39:28 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:27 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:35 -0800
Subject: [PATCH 07/12] pinctrl: madera: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-7-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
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

madera_pin_probe() attaches the parent MFD device's firmware node to the
child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
platform device during probe.

Fixes: 218d72a77b0b ("pinctrl: madera: Add driver for Cirrus Logic Madera codecs")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-madera-core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-madera-core.c b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
index 61a84e9b07ed..35624208a564 100644
--- a/drivers/pinctrl/cirrus/pinctrl-madera-core.c
+++ b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
@@ -1007,8 +1007,6 @@ static int madera_pin_probe(struct platform_device *pdev)
 
 	dev_dbg(&pdev->dev, "%s\n", __func__);
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	priv = devm_kzalloc_obj(&pdev->dev, *priv);
 	if (!priv)
 		return -ENOMEM;
@@ -1049,6 +1047,7 @@ static int madera_pin_probe(struct platform_device *pdev)
 		return -ENODEV;
 
 	madera_pin_desc.npins = priv->chip->n_pins;
+	madera_pin_desc.fwnode = dev_fwnode(pdev->dev.parent);
 
 	ret = devm_pinctrl_register_and_init(&pdev->dev,
 					     &madera_pin_desc,

-- 
2.56.1.987.g2ec0ab4260-goog

