Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142523;
	b=4OG95FcMNiq+lxljRahaI7LkIB+gB9vvTZAr4aVw8SqojxGtJyM0JHeTooem3fRmZIdg
	 0IF0hs2yIUlONMoA7KvdZN2Zla3CopQ5P9xc7rjwGlrvVA1NZH3R3fcdI2PxU+Q4f/9mw
	 VBm9HD1V19Kup6o8XiqevgeqBCweg+1nJ9d+73mSv+zJWs4uFty3EU4A+Ecchvf8INa4L
	 8ScCuroPgTUS/loKTVkEcwNGAEwmUfq2ph0dG+PVn3wa48i1o6T4SM9gN7Sd63s8FjDT2
	 E4mkjKyZIFlIoClzbq74kDr4ZK3hKerzMs2jx+AJhm1A7ubFjUcPkPCMld+xB5gVHQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
	b=vCDakI12CsQgUb0ga3YfdJrh39XAVPzwBiUbYwCQEmAsGGSBIQoK/Wp9KK2R3BX0Mwjx
	 5/H5VacYnyvMWnWWMXEZkaid1EYTlHVtTBDIAKcT3OE4ur1ACfbEMoYEFx8Eesj8PItpe
	 aj6ILQpzYxtdt2tSmVq5SKjS3lsyMQsb/dwY7pkoS02Tr0xHJaxU/UTA2WRPKQBVWk87a
	 OqlqS+uJEZ+9mIR5y9nzShwirNXVFVfw2hei0Vk7WY+TzYMz9U8zI/1OJCLkSCvoS8DRa
	 aIaXIqJ0yhbZ65jEgGT/nYJ2CnFze0BZOZ2XA4bRJlNjinKJBp1Sxp7/uuUMwQOIb3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WgRqzp3o;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B46606A6A9
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B46606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WgRqzp3o
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385c497bf94so4903478eec.1
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142522; x=1797747322; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
        b=WgRqzp3oONGSCkANRZ1xRwJgtV2nQ4GnuquB94BGwHN5GkHuHti6oKjc1EDkXmdIxD
         Etzp2OfsPzdPEAg5a9W7VGqqf471WrxGTyMYNmlDMl6y6q+qTMmnhB00llYgg/ecwYQe
         J+dT/QbWDp1Lt6cO2QUt2QWUSMkQLw+kJ+A4nmM2Yt1iJrIAgiuEW3DvCXpXP7p+372k
         YPpCwnAjiW0DSzZpAye57V78EkVFEj/ructzWljHAjqdPFkgwHeYEZH2iAyp/rYvCqOU
         LE6a1yr+WK7gGIaGaXAhg45nyWRNApyVpqBgEl0i5SGOMaYXJDYj75DnQfBRIKiBRqos
         DALg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142522; x=1797747322;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
        b=K4OdPAsDUDBQWDKK1nKREpngzWk4oKwcyL37GcvVAsirTICAinaINKshvmOJYe7UQj
         4fsbGwMLVDyAx1ga/m4BwwI/igfaRpX/NihyS+B21gnC7NX1xdEunJDokoUarUgFrMPA
         s0UYYrQJPhEFkRbZyb8Cy2HYWRDiugoiyEQOAC9+2psoFI/i2847zT4V226SRJtaow2e
         j4sIIh4WawqNKIGCqZEGqTGZpot9jXSLTjbF5Vi8q2mLTg88NCypMZtuAGN34WR35A6N
         YdgaAh7eblLO6uFsLCD2TXkmJFVSbmAk9WFeQIcnsRtcaS/2zQKSKp6V8gejWSM+jaTn
         zsfA==
X-Forwarded-Encrypted: i=1; AL+hErEUXvU72oXYm8SDQzvNfqRimvhaKWtyQjx257tcoRegPUXsR2jL1EwDrjWVPZGYkWbgZURnZx9C78uc@vger.kernel.org
X-Gm-Message-State: AB4q+uGM9BkN/I9OudU8r4jkakICr6Dvj43ez/w5kRqLDidFbyVOYe7E
	ATVZTgZPBLk7SV55qgrH2J8ROv93A8j9eACyK/lBS4lNSJHnoVw9dp/m
X-Gm-Gg: AZFdTZfkn47jo476f8wRRzyAoBL5S7pw58MKJhYOe9lkGIUqzayPj2eOfsMrK8Gf1T2
	2ALaiBrGNfmaIGhdPgvETFYA+BlLoju8bFCFWuEpYWvmaLcj+quQbkF+kkTfwItRqzE/t7QrVT1
	cKk6x56qvhTYHNROHXuns2G76aiofhaSfV+AYqDhu7oaoVqv3y9Pimk9CiVTlebZf4UNlF/V/7p
	rkFusdwjFJuliY8j4r8z96s4nizD7gPPwv7Pn5zPJLk4i8TZOxh+hfOgPuxq6Ww2DTGEm1LWgfO
	uFpgvoDKjjsx23LpuVNp+Ff+mytgQsTICbun0RHHbUFkAkmc5XN77qXsK4Plu7q2u+eZ1S/eVop
	y4wKFHYQKsZMqLILGCGDOkPRrtjYNyC+ITFBysK1QlHVECKuPFHiEnaMQJfeJ8G4m0+t0qn4k4t
	+m4mp1SMpKLrrBbMqSXdCRtjLMu3WM58Eb+A5vio1HlgZRsC8KuStSKrZ7sd6FrH9D3Q6+j18x1
	om8fBxWkpRoE0LSkc6s+ukJWQkhGhLJscHEQVfkEGUZ5GL9PQlJZDpVu1Tv7vYcTgvLn3qSZ8mZ
	ntHK5aWUnjQhqNxi2QsUFtTAx+5kHDi+qIIAUM3y2ovaxYaZkmQOBRvWnAvP6tvWGoZsfrI6eI+
	UNgz8Tef/MYKN3TgqLQ/K0uzvYBKVcCQlhBNFUnw=
X-Received: by 2002:a05:7301:290b:b0:386:a554:1074 with SMTP id 5a478bee46e88-389f63a9669mr4091491eec.25.1797142522253;
        Sat, 12 Dec 2026 22:15:22 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:21 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:55 -0800
Subject: [PATCH v2 6/9] pinctrl: pef2256: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-6-f5c24be62f67@gmail.com>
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

pef2256_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
platform device during probe.

Fixes: 37c646dc515a ("pinctrl: Add support for the Lantic PEF2256 pinmux")
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-pef2256.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-pef2256.c b/drivers/pinctrl/pinctrl-pef2256.c
index 868ea33bec3c..38b23282d04a 100644
--- a/drivers/pinctrl/pinctrl-pef2256.c
+++ b/drivers/pinctrl/pinctrl-pef2256.c
@@ -15,6 +15,7 @@
 #include <linux/pinctrl/pinconf-generic.h>
 #include <linux/pinctrl/pinmux.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 
@@ -277,6 +278,7 @@ static int pef2256_register_pinctrl(struct pef2256_pinctrl *pef2256)
 	pef2256->pctrl_desc.owner   = THIS_MODULE;
 	pef2256->pctrl_desc.pctlops = &pef2256_pctlops;
 	pef2256->pctrl_desc.pmxops  = &pef2256_pmxops;
+	pef2256->pctrl_desc.fwnode  = dev_fwnode(pef2256->dev->parent);
 	if (pef2256->version == PEF2256_VERSION_1_2) {
 		pef2256->pctrl_desc.pins  = pef2256_v12_pins;
 		pef2256->pctrl_desc.npins = ARRAY_SIZE(pef2256_v12_pins);
@@ -327,8 +329,6 @@ static int pef2256_pinctrl_probe(struct platform_device *pdev)
 	if (!pef2256_pinctrl)
 		return -ENOMEM;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pef2256 = dev_get_drvdata(pdev->dev.parent);
 
 	pef2256_pinctrl->dev = &pdev->dev;

-- 
2.56.1.987.g2ec0ab4260-goog

