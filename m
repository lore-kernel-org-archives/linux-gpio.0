Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452771;
	b=vG12QwkYCgtkArKb+5XkcB25D88OJuhYjDDr4BROBNt/HUXdkasxNKrrzTJQW63VWeun
	 I9NfmnfWqLobkIPb8yl1/ABLIzN+oLk7EEtz5M7Nf+PkOTJy97L6I8N4LLjpaCaY+MM0Q
	 CNRpU3ln1v0vsG9evj2DVSc15AfaQXAdziohRxpj7xWnd8Cp1v1X5aMOvTZ1mO+tcddxW
	 xkpKtnP673iME1cIB8RXvIAzgfeukWeFNhstbBR8lcr72HihyT+saoK7RmGDkhVs1vumu
	 k9mz62tPMUd0y5Z1zXaZhIb1MdZbm19D3BgCkcuOv7QLIHtZTZbZ7+F/G9cueTn8tng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=g5ypEyZKMM1hdZoPnY32LivfCR8+D/IENh6YnZxGJ40=;
	b=jvYw6JuYPFhH8Epbi8+1mn5Th7c4uFSKs4JUaFCAjlN/qvjAT75H1iHp62LIFE1+Z3XX
	 UaevE8cL/NT8QfGwDzprP9LjlHhp6BnGJKjwMP94d6Yzb39ln8LL5XiovOERRW2XfJ6fh
	 3glrBBEgWNWdKqHbVjSWLr4wSJ21DIl8sAXBJGVEUq8R8Y3RQM9CERmVGB5jbTaSPFOFM
	 55y0Ayn4QejtA1mwkUBUtZH+cEDRdzscaWvSj1mnPtp7xZ1YFmU42z0DtoNhunVzlKpSH
	 v4x3gsO4RyjGwAnJ7XA/tmEhFzdXakCyVVoglBu1mOKQqHHZmw7hao3qXvtKdjNEe1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Eoc94Wp/";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9229960A2624
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9229960A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eoc94Wp/
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so12786eec.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452770; x=1797057570; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g5ypEyZKMM1hdZoPnY32LivfCR8+D/IENh6YnZxGJ40=;
        b=Eoc94Wp/CSrLPykw4AAPNUZjSIxdtd7hmoURnhy0D3n2FvDkDPzu39JGggOUGu8i5r
         t0RgCSq4to02g9mjb4ACvSViyhZvGnWhGjq/ebiJI04kHtnd3VtqAZoPvzJkT1jnCqYm
         lPsKRXN28WFw/HOuyzVkFjefwaImT8sGhKLBJt9O6K982OFh9szUH/mdJs+kHvMbldJT
         kqC2bomfTwYIVCmysSrgrVPWQ+A5vuHjmC5Y1hRuJ2FJGii8yEH4u01O0iUAA4zUmVsN
         TpW56z+Pk/4YKMEqh6gBMRce0TAgi3v2n9FcTZ9EeklIyTFeJTa+FzxgxSDQXKHcvE9x
         /SXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452770; x=1797057570;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g5ypEyZKMM1hdZoPnY32LivfCR8+D/IENh6YnZxGJ40=;
        b=f0Y01elkf5PlDk7jJgD9YQz+N+zKGcvUX94vXXkVxRCZtuFCLkZj9m3uZz5HAbQpH+
         Vmgjo3RIIifvkWn82wYQCBEKQHqMfcfMx8FoM/hjcGWjDJE3dSYSlTZT+C4Px66vRetl
         2TOuegMz4pgOu+CLibJqzf31cE0/AhaRKWR0wEu8ZxEnsHFBauhkGx3jN7epzK5nvcdk
         rn25xApabsuv89ERcYondUGJ/I7gAgJAriteeboj28einy+JyTA7/Dq9RQz9WIRIbFw1
         yxIRWL2dS8eV4UzadPOGOTTwzDQPnqVUZ5KUDVDpUPifP5HG5l0tbc5LE592fskbQ6xS
         2L0w==
X-Forwarded-Encrypted: i=1; AL+hErFyGbjh0A43KwRz1pBhU8/t4pZsqAjrH/8zaVfZhvX4Itj0ikD/ndwAInu5dt/7Fe+pOxhno3vIsYk9@vger.kernel.org
X-Gm-Message-State: AB4q+uEtK9XBAII3qIcbHgMZJXDhRkwJI86G6K+BGghuc/4NFmsAtdGP
	i5C3+QYfvCgn2fkSe+mjsSkpqeMcjFDal0WHz4Q6QCSGr2ytHFsMDFmJ
X-Gm-Gg: AZFdTZf47sF/+rv9bPkyuYz1GUHx3nweSXy7Re72Os0WrwXlEUf6gpmc16du4kvygGK
	FRfeoyzpNsZQZWhQKHFPCtbOYUW9PVf5OGlYTSAKjHsfbHsGSgw8anyXnSBE2ogU36Tiw9jDjiF
	ePkbVyxg2ejki6Wwnr/D+A78JHAICOs3rXAyCBCOta0I1/WzuH29NQNEbmjyCk+3ITzh7NuIlFD
	LRo57FG9IU8GY/LTnf2RIqyjqRaeVuvtQ67XH4gjwRrnxzdKkIRaVKhdLQ++qrCk7WHVgGg9V6V
	Ca6lUsvMolJCp45/8Q4nYuPCfbYQWlbg6oDpRgvZ4u529mESeBtCjyNkJu/ZT2uwwquzDv72NCT
	Ek5CvXOAlrl19Lx7+syA10pGGiGYrH4S5btrOeWZ80pQ1wetJDj112JvEkxeG5x3JC12wDF4Ysv
	G6RAR6ntKKbs9cJh4BjLh6BAxJWDRTFwbwdfvk16msLgSCTKp1JTau4ChkJX729B/FsPdwQJPBR
	MKr8XT0xDhLfM/6Bvz/TPVSyiseRLBomUJxicOnwTSPXNOTCzATG5Sq0iWuONhUxOZpPJKCVe6R
	NUO0+ku6TOFzGKGLILnOaa9oZMusoOn2vo3OX643TK5NhI2NJiadfLwvbhbKZSLkRJDbUom+OVn
	dJH9KYsNJWmsAYU5wMQ==
X-Received: by 2002:a05:7300:6789:b0:386:b826:3f9 with SMTP id 5a478bee46e88-387520e2571mr4618256eec.7.1796452769766;
        Fri, 04 Dec 2026 22:39:29 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:29 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:36 -0800
Subject: [PATCH 08/12] pinctrl: rk805: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-8-8589cbd35fb2@gmail.com>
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
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-rk805.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-rk805.c b/drivers/pinctrl/pinctrl-rk805.c
index ff446e29ab0b..b704781c9a32 100644
--- a/drivers/pinctrl/pinctrl-rk805.c
+++ b/drivers/pinctrl/pinctrl-rk805.c
@@ -605,8 +605,6 @@ static int rk805_pinctrl_probe(struct platform_device *pdev)
 	struct rk805_pctrl_info *pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pci = devm_kzalloc_obj(&pdev->dev, *pci);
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

