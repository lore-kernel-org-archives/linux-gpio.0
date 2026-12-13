Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142521;
	b=TgnxKUB8e8lnC/E9jc1fb0q+FIjung+NGp9f/2GV7K3xCDHYwNLbRcJJfauirnARtQJ6
	 8Kw6mlsT7/NMwKDX9fjvSZYPOt/AOyxeRH5ISyMXQagvkujt83diMx0SdYbS3Kn0gmljC
	 +VPf9J8L36iM/VfjtK6FVxZLJY9a8/qk68tJ2XzN8QtBWcpbyA/oPDL01JWZDo2NFBBlf
	 okk59I9LXOXCDU6nOMw+405RAIoitLC2MKPTtJFmlGtKhVzh48uPwrfAiUM+tytyhmHtQ
	 3mJXnNaYMDpDc7ncuBZ0UmDfgU0W8+ejOOqtAbr7xbEcWSrnTylQsV2E4Fuj5oj4cow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9w7+yLCE7U3KNB7W4cG8TDfgTwKGNHbvtBoejRMCZIU=;
	b=AwRO8/LNJoLCpw3O5FrzMTfUof7f87xjKjh1eBdZXboYZom9Uyhe8zd0aRIAdsxc7I/r
	 IIk8AG6s7gY73bTdvP46O0gaj2jMCgC1DAZLc84ly9IUWxaVfgJlCg7Di/vHDDupZbKc3
	 ggQIELmwgBJjRNPJPUcEH7Sc5mrbVI9pHr2uS0dt8LBzGKCg3lDmzfMSinA/NPyW33XHh
	 Z5dLM4rpMSxvIN46IuCssA5Sl5hmbbcZFw6TKJlWwU1FgWNSdGyZaLbovdPsnpjkR6KQS
	 11k1S6x5QHEnL2zwHUrtIRUtmOFMRLg+kTcRvBqY6w3P6Rm+HlMK0tyd/B1Up71/xwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egnojfZR;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D29606A687
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D29606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egnojfZR
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389b2887035so2429316eec.1
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142519; x=1797747319; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9w7+yLCE7U3KNB7W4cG8TDfgTwKGNHbvtBoejRMCZIU=;
        b=egnojfZR4FSJx5fcidEgW0S1TKesV4g3XfSZXejWBSfwcjBbzG7jB40oA/FDZteIPx
         v35qV57odxaPip3Rjv/gkJcd9N/mfN3lB3rcgpAcz/0YuT068r6gDChyPuqQoulaD0tS
         AudIS7m8eskfZFQPYgfZFROYRmWKDGt8o0dSmvWN9OU28vdRpiQDB7gadE36Sui0WY1e
         2zmJ8seInYJWWnbJBoSTXCoKfy5EnbGQ/2+N6mEzRTCjSc5r2EZyx614vjIWC5jh6Hv1
         FB5uGg01NFyDOmBW+pngsFF8LAW2xneln1Bs01r3DZTfkvZPJ7B5dgza+1AuoUxhMX+a
         VKRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142519; x=1797747319;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9w7+yLCE7U3KNB7W4cG8TDfgTwKGNHbvtBoejRMCZIU=;
        b=01CzyqhoEftF+o8aHCOM2dvqow67Y2Wb0nvVslyvdnHA4DEZ6K/SfcxvxAAP2gl4Dt
         z1O/L8LEsrIGgFDa8R5EmjSf3eKETtr/4eW1Ub6mqi2GltfjtTCTdbCX7neMkol22ewe
         cio8SQ4wgqW1x8rZS5vnuh0HT1dD4HYGCR27ZL0b5/w/Fve38Q0Jkw5ZC4LV0A7dyTIX
         xMffx7wGdL0/9yV5x+wPAM3123h9PtmLllj9dv+iu/SFDTfe7tNlqkVoglCBi0c6D5pI
         +iM9SD4/YmrWAexYRr4cEmaZizruLwh2DAu7HHOGQXYsflc5yyVvhvv24h0+2532E9t8
         dgJg==
X-Forwarded-Encrypted: i=1; AL+hErHKcr41lONwevVcZLU78IZEeHpybB/fHqUgOwHUfVFvw4RTaw5amliTNm36+k5BiTDPY3jDY6k9j29m@vger.kernel.org
X-Gm-Message-State: AB4q+uHOluh0cD5Vk0k9asin88c/lL13I8oEV10+p8mSwpFfYTISQPym
	DZUnK99KHKxmPaAOVruVTjZUv57GBDb2v4P7IrtsiQIlTVrLbhmuBrs+
X-Gm-Gg: AZFdTZc0rL9acEvApGgFXA+bmYttxbW8s1NL9+dggpBz1DcH9de62ak1WoCbOGrz5QV
	N39GV4mNCE4lgw4Dd2UdUPYp50VwMxwq638l/gJSB5U/FFD/qCKE6GZ5aeprpBoH46MxTv8wWx6
	CD0BWBqXEQwU3sTPj7QnUx96PIOtIVfsFr/VIklDYobEuo+lAP7yieUiGeH1PMJ4rGHJbdSDOjd
	zzMto8SxAtOOpEmhEUOtT9tk8b3MlVXqv0Erwd/a6KliOJGeXlnU8/Dyt/z7PrpwE+VmagzMzZ0
	xD8P+nzxwLuoJZ8dIpLAfCp5I7KkzbjZuRnw62lWK2Ff88toSzeidA/WoP2UWlqS7LKgsIYMwQK
	Z1vnQRcuoh2IJw3zhwAbX1cQebJYrSGbjkQqqd5lTam1t9NVdZYONI8TjqqeNQA7EXRlsdZqhO+
	XiWJpX5N8TvyHeN1B7JGCst8q0T5FSh1JujSiT2NgiH4Gxu1oDahSwNVmRde0Etbdh2vIeIvHQm
	g6SZaP5EC8dM9MA0Ix8IOw8x5UZ8b1Wq+jzj4M+d2TzyMDkqgSwmMMVk0uISPYsRA4p7rfXrBLN
	m7Y89FsvL56KH5rR1N2GKe2vPeBhtgiCCsoOJLWpM/z7HJifIDCggWAOmRUJOPwK8jV+1aFlG39
	vnCGE+BHnsHHzYsn96Q==
X-Received: by 2002:a05:7300:72c8:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-389fc945249mr3115149eec.20.1797142519136;
        Sat, 12 Dec 2026 22:15:19 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:18 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:53 -0800
Subject: [PATCH v2 4/9] pinctrl: madera: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-4-f5c24be62f67@gmail.com>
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
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-madera-core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-madera-core.c b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
index 1d9481b17091..ad49ae87ebce 100644
--- a/drivers/pinctrl/cirrus/pinctrl-madera-core.c
+++ b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
@@ -1007,8 +1007,6 @@ static int madera_pin_probe(struct platform_device *pdev)
 
 	dev_dbg(&pdev->dev, "%s\n", __func__);
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	priv = devm_kzalloc(&pdev->dev, sizeof(*priv), GFP_KERNEL);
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

