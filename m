Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142527;
	b=w92RBKahUqP+BTlotWj2qweOOoDrjXzRR2U9C3V/UI6mPo2RkzQUFLjPeI23hBUnkaX4
	 4q5e0BcaLT4bOqJmKZrafA14bChT14aIOjr5aF6sAu5PDGPPwt+Hcc95lr4BIFIA7qI65
	 b0X0+gDChfW8RrreRY6XRbCcjiijCBozIKu2pT5UJxmgoSeiQCGjcQBYCKhqPz1/wdzSe
	 yt5/FzKPkm+/b7GzJ7euM9ICIqLYaoeSoFvocaBnqZLdutFJqWE9E3kPEvHQYPWO40KSt
	 wbHABmS2qsc1La4lRGJJqGbddoBTT3X/Rzm5Lf/cR2K19J/vSWSZWg+IdE3HsMU0rRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
	b=dr0udmts6lEmLKpyohrkTnw4fWZRNhkmAylf1+2v9yJ3GWT2PTH3bTVtos7OZXo9hsMT
	 pz/urRcG5kzC8Tnk2osw5XCBOYmlk+N2nWAq1UpurQ86PwbRI8GdpPZn0iOH+huW3PeW3
	 FeOBtlSIJxbi+vKrL0Iz/Trh3qIVIzyaE6hGqQENMvWAMhNxiGMLjAOlfWZPAX93B5kFR
	 oUT/dcHnRaXwOhmfPhQNWd6HCfNEyfNdIUU15SYnaY5mtvOkvyqpRd+judSnCiR7wXQSr
	 tcdKgXdt1qVyDGobv43g/eqMb0Ziyz48OPVdL25LA9nU6nHpqN0KT+cSy8diL/zHQyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfM1eMzJ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFC5606A339
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFC5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfM1eMzJ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso4202791eec.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142526; x=1797747326; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
        b=WfM1eMzJQKxLyrcN8pTlFeGqiCAhVGZwGB4kgbtT19ZAtGuWJIE5i2P2U5/ihuBvbc
         W8Euw2h1XCefwyjz+iRauH3bms2cS2/PwcaeenU0eEaYB989gHYmcF3DKHycQxk4Lw3v
         GVIfNT29sGYkylz/GSy7G4PRxQrqX2bF7/tgcYOteOBP7vbOaHQHCgubdM7ECB4n5oy4
         nY7pGKdcF32dZDrR3bHPMFgPG1JQ2vkjK4bjmbpJtuV83EYx/zCxZyd2nZhLDWGDRy20
         dRq0YKJ0TgtITTLZOHCQUY47d6XciofRqFX1OC/jeBsng7fMDMFB7yJn8HU5yl7Ps5Ez
         KHrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142526; x=1797747326;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
        b=PTLNmsFpVTd5l/+uGJw7WRx9eGrcw1l3zix5xw2U+VCJMO2fzrivm1BAdj22/BzEE1
         FtvYuVsDFeoMPo3M3S68zALLsEU+Fvv4oqJm1lL1jZkD4dAllTELBYzpduFIZ9MCXUlq
         APuj1UcUyg540d812AP3Bb7/WYZbcJXKLKFI7w279XTITgMe7rq2Cycy4n4iV/s+Mxfa
         UF59wAvQqfE2vwq21FRY+hzKZyLDciiasL4VyIimop5g6Zyi50jPUIpTFS94bMRwzwgK
         HUu9i1ppcR8xx/tSloFaD7zpiVRiQnm/Ng/TziKIQBeArWhD3JTlb09fO42gzBrEeawn
         PkwQ==
X-Forwarded-Encrypted: i=1; AL+hErHj+eKbQpTnS42PCCDW9VxVzodlt2Bp5wkfjeff1sbhdCsB0ZNhvVhgGBW4eIa5PE10yiLiOJEfTzMW@vger.kernel.org
X-Gm-Message-State: AB4q+uF/c8guudt8dBTDg8qO1pruTiHR5vR8WNoT1q1y3V2OEcivI8Un
	fTGQyClNvKGKCbyjdPALm4pGSBK7mALKF6hFhGdCeAmv8bKqgZ4F8Bht
X-Gm-Gg: AZFdTZfQktsDr4ZP0s1jiF5mTiakCi0IsBOiCo0/fjWPcw9qwx+W4X8y9npCI1rOnad
	yTGfkCmhfeSABd/t/TFIYJtg7zY0IOhuEs7hs4p5+moDDKymA8kNUu3QfrgoJ2u1tE6aqs/32CE
	lYPfsG0PO9I8lgHqWHkZsXRsU7UnrgsDxfc4B8uUtJMR5F/dhZFlQiW7i7YiwAYaE6HZpXaEDer
	2skXOSO/nk0QrbxkzECHH8RcLUofrDEn0XbOqtWGD6MPDUTpLZdJQ7fKrpdMXAbuYQWLrfW9W7S
	q5w1MlJvTIv0rQQSn37Enbiu/n9A2Lb91FBtJbZrw88G4PvNPGaAH3fMvF8+fqSar2vlWxcKzLX
	aqBCdx7IdXOBCfVdKfaAnhtT/o7asvBdFIWI6KJDZUHq2r2WsOaR6z+vfFDujKbuQrcx5Q7wjmJ
	KuqQyymNvvz+B2laptjizhKh5FB4/KQxrUSQBojL9zGhN1Ga4gGskgAW3cpac1nPpstLLnuwxsn
	EbNnRG9O2LTiLyRU2R6nfT9QrX5ILfLnBNMDsLcbWJxEOx5tsR/TeD6G3XFf3O3x9Hk7GEmYXdh
	xTEC0RD9e4sJtwFn4J8LGqSd1ikCg84PiEUrlu+zwwdAgPU/rjVn8GmLOSKjc3MuLpRTY9h+/uX
	eI7FgtqTFZ3kC76SoCQ==
X-Received: by 2002:a05:7300:7b92:b0:387:4814:2c64 with SMTP id 5a478bee46e88-389f6428ca1mr3990453eec.24.1797142525836;
        Sat, 12 Dec 2026 22:15:25 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:25 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:57 -0800
Subject: [PATCH v2 8/9] pinctrl: max7360: Pass parent fwnode via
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-8-f5c24be62f67@gmail.com>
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

Fixes: b4b993c0e394 ("pinctrl: Add MAX7360 pinctrl driver")
Reviewed-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-max7360.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-max7360.c b/drivers/pinctrl/pinctrl-max7360.c
index abfaff468bad..9532d4612cdf 100644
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

