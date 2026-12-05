Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452775;
	b=PdjDdYJAH3BrpEuaYXm5+veoldajr8edcDvCyaRQ4yrRQ5zqcl6e8v5oKxI/XMLGnYLa
	 1FjBbMuqFC5dj+c/vV4GR7wVnhoI0cGfg3KuA9tAJYwwJYehTPQ0V2voEQ3db6nFoYo7t
	 PKx1HrWGeyowjnKS/S4bl5IhGYP+sEEb9xWbTzxZwjh5AfNsyunVlR4W0lFrcnEtvfkNy
	 eRtjBhspNMVhziWe0dY/MVbbZ0ErM6T+QLx7cXIxjr9F+JcknoMWZ//JnERZL4L++X7ld
	 cwXczo8+hdxiz0viUek+kn6CyUsPj4SzpYl5eyR43RnByMI8+iA13piTxU8UNfU+KFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wBEEqsG3VFl3WQBm4Ab09468IAII0dqwu0zj8usG3zk=;
	b=q+vJheHCaM3RgbKHFcanR2l+vUyXet53sP+JJOqZpUQb7rsI+2Sf9qY3g18tUQiaksdC
	 t0E+ACtKANDEVexz3zss9N9nHCTIlJMWhn59Cn+SRtLfd9EcDsXNyOoTR/ZdBcS3KAQ7d
	 VFyuXcwoVLbOje1s6wBkWUS1q6uEZ3q6vTwkznlFurAfFWaNdrfXCSLOU0uOLLf1LAs14
	 al9pdvH9LBDtCdyY+o/3oCFBc55o27fbJISVWpO+8V0tLoXRFp2jU/MIOFDeYFUY7agB3
	 g9Xo7c0/oM7/NKIejYsfg/pGfuPMCN1dg7Qdir5blaf6FE05Jrum+UhZWQxp0C/mg0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3scDI6u;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F35360A381E
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F35360A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3scDI6u
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so12886eec.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452775; x=1797057575; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBEEqsG3VFl3WQBm4Ab09468IAII0dqwu0zj8usG3zk=;
        b=X3scDI6uyxeAeI/z6FUpHWMXAn9yJEsZIlmUQzmuaZ5R8FA0uaOWXOfZIQSxR/nKHs
         pxDzpxTZP3cHrz9uCcEpDYJUw54fVjV13iypN8QHOQ1Gl+SrvwJY2kNnHuR3j0mdrPwB
         2pZiNAoibJ0FbJ+71FXetOj9tBErqA32PkJSZAU+PEQklBaObHX/0LIMmQfOnWGlvOey
         8Ry1oMcHFeOsLZnXnFXLR2RHRg9eKkhuATZcTwF9qU1Co3akQ1L0mWjP/0/uCWWmysN4
         kgdCPd5SsUNKUz/RFqVBCyawIu7yj+fgW9N07CDzrFK6yaMFu6lo8CWyEVbRxGGauoM9
         TPng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452775; x=1797057575;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wBEEqsG3VFl3WQBm4Ab09468IAII0dqwu0zj8usG3zk=;
        b=YZzRKtQvceOPpKZ4vQ5eoMVHtXPyutqQGQY8gxZg7W6zsg7CJakyuKcWmCMA6d6eBV
         NTYlXkfcssPaKQT7MfdDRGPK791p/n15/ykBptOEjZ122jiwxIz7jNbH1MDVjWUUhYig
         uVCrPOWP/dW6VeCa7nLpPNunSerlYDd+xToJA5js0QR5jFxiXAcHOzo0gSvl5r4UINCa
         104WDyDqpmZkzJzuOXErOaOZX9MqjDTghwQ5/adcs+9tuRjgn8CIhx853yrYEvkQLkHG
         FCQxzFYmja9B+TgeKcoP0G3Z734CRH20uMYKGvA+GjfaaBfzYcEnIbObG7DV0cC48+f/
         hbGw==
X-Forwarded-Encrypted: i=1; AL+hErHdONYufbbeF1vP0gSYhbYGjALSeJySJPyYbjMxALDRjkrmTXOGbvNEqscVsgi0NNm3yQIJ4cBP7AoJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEKO7UUkOSTBZFDXvi6LCWnee//W8ZHtFEeuyaBF1LENHGy4boz
	RZw3JdRbai/G+ZsNGCvY0/DYStEVY7cQrnm7cvXBw7dNWrSdDgL6+iWs
X-Gm-Gg: AZFdTZelOCOgEiiIeBNyXO8bKew46amYfw18XWlBJnp57o3YWSItbSzw/p3k59G4ikh
	yxTwQId9I3tom9ukUzAhVVBJY1TblQxEe9lO1OVyj0A6PPXkP/5EX/CBVRDZOVR5B7gUbhYTkiX
	LzbEuO2ZoULZi8eKESbh9fcm4uBYCQ1mLlwg0WLmx2aV3f57cCGlTsKm0iJNGBLwT4AtjwerQlV
	y70GVTgh8keLrIDOIQg27QhbUWadmH72XJFiteuxyDcewpvy0DU7+1lxqR00DTtQLxg5GEhM1XF
	X7xYVHNeHL6hd6LGHy1a+8cNappqBkGNCm1lqK0hvkkltSYlsXZTTJZAeC7lCltLxvEqU8IZCIn
	kFTII3fYOxa3zYVJeSGOUD8cTY+EtjO0IlmXsft4OXl1nsd083SN6H1QfQIfwyxL1l+n8oOw030
	BEkQx5NIkFW+zFik0cyp3O3txiuGUTLEB21IPIryyKc1hEclbgY7liz0v1/b6JGkaDOnmTFcwBe
	yy1vj2+OsuLe4t+rki8lehMWlZN3KTBNHalVVMENEgvOsQ1GEiOrUk8Ue3uAEz3y/1jPsIEJKuJ
	Sjs/XzEsGAadSfecUG4OsUTDY+mh43DwWxhvBRD0VyA9oQjFd55bDSlRh9ExLgU10zMhCyRm+VS
	IalagQ5pMrW0Hbyzu6Q==
X-Received: by 2002:a05:7300:ff42:b0:377:678:2309 with SMTP id 5a478bee46e88-387521142a7mr3830681eec.15.1796452774633;
        Fri, 04 Dec 2026 22:39:34 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:34 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:39 -0800
Subject: [PATCH 11/12] pinctrl: max7360: Pass parent fwnode via
 pinctrl_desc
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-11-8589cbd35fb2@gmail.com>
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

max7360_pinctrl_probe() calls device_set_of_node_from_dev() to copy the
parent MFD device's OF node onto the child platform device. That
mutates a live registered platform device during probe and leaves
dev->of_node and dev->fwnode out of sync, which leaked the OF node
reference on kernels between commit 7b5b51b2b05c ("driver core:
platform: count references to all kinds of firmware nodes") and
commit ff4e64e69415 ("software node: ignore primary nodes in
device_remove_software_node()"), and underflows any secondary software
node attached to the parent OF node during platform_device_release().

Drop device_set_of_node_from_dev() and pass the parent device's firmware
node directly via pinctrl_desc.fwnode.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-max7360.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-max7360.c b/drivers/pinctrl/pinctrl-max7360.c
index fdf2ac8276af..dd2ad55b78c6 100644
--- a/drivers/pinctrl/pinctrl-max7360.c
+++ b/drivers/pinctrl/pinctrl-max7360.c
@@ -14,6 +14,7 @@
 #include <linux/mfd/max7360.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/stddef.h>
 
@@ -190,10 +191,10 @@ static int max7360_pinctrl_probe(struct platform_device *pdev)
 	 * This MFD sub-device does not have any associated device tree node:
 	 * properties are stored in the device node of the parent (MFD) device
 	 * and this same node is used in phandles of client devices.
-	 * Reuse this device tree node here, as otherwise the pinctrl subsystem
-	 * would be confused by this topology.
+	 * Pass this firmware node to the pinctrl core, as otherwise the
+	 * pinctrl subsystem would be confused by this topology.
 	 */
-	device_set_of_node_from_dev(dev, dev->parent);
+	pd->fwnode = dev_fwnode(dev->parent);
 
 	chip->pctldev = devm_pinctrl_register(dev, pd, chip);
 	if (IS_ERR(chip->pctldev))

-- 
2.56.1.987.g2ec0ab4260-goog

