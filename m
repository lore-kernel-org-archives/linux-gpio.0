Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452772;
	b=tQRCyZJLkOYEf0BBGeYyUg69438+jFy6PJZzdhTiPbzLhDbXU3SdF2fwzfEc9Czd6jqy
	 MCnd+tZgtu1DXGRdD7IsYcXF60UgZ4pBsrPvrJFqwDg/iVSjiS6eS8PMKELmnUQwsoXQG
	 JLuMTu/0JoBLYxYxePeZEjnZ/SL0wi7Cyj46q8Uf0tTwYw26hGCge7DNTsFITXh7ZBSfj
	 szS8IWmbmjKBPVht2ejlMaq+7v8ojautU31LnNe7CmEoX9QscpHhYh7p5OwyT0FFSMvCi
	 urRXWXJ5m64tKDJthyGJrNUMgp4HdUKHfUI5KpH63xNomriDxgNAStWUsH3CbwL74CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=58dzyVCaHYcl0ThWD2Yu/AOHUbDJocU3mIhWnZzoOXM=;
	b=GKER5iXDE1itsIouA4Eq/IRHhHujhzuo5ThrzIdtPOMZh/U81ejZR1l+P6x9ciCdcW83
	 C4iSGe0Q1+2JO/8JYI3B83d6/6O8/PMThr+pZAa4zadvwYcmE2gsCXZrLOA3fGGoIzf56
	 oma9/LOjWeUjpJte/UqM+nDxJt5naluIGdlX7gjDTatzRk2rjgb2HiMzvPCRb1y2qJ3+a
	 jAl6Fv1bHg7JCZSlJEvoaEKbA8Fn2W4Y0bpn6VsrLW+J2Nx/qtSQyvj4eE91pO9dIRxMx
	 l55pxkXjxGnEktCISbyu4SkRjTDO6XplXsjaD94SUoNGGHmLAecyLPBOgCiTcWonMHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LwbC/btP";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F56260A3801
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F56260A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwbC/btP
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf36e63so2354146eec.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452771; x=1797057571; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58dzyVCaHYcl0ThWD2Yu/AOHUbDJocU3mIhWnZzoOXM=;
        b=LwbC/btPZO0UNEUo4qHvXapGUlLDekKSwP+zNEw26ZXQp8+zUJrEfOiaIC5e+kF/lz
         vXWf0YxOgGhilMZW0hNj2MuSt+8pHGzsS5YqPoGfCZHRb7SOCkDmu/MUMc1QpRAMG1aF
         cCzLk8g9j9n1A2JotdLMMPo5PAkhoAPccHiMnsyWQtFauODNOqhaK7iADOJ40H5zlYD1
         3W+vtwUgNy10cIFx75SBX3lE/8DCNAlRoXHYmJd8e5LRb6VbxleKoOYa8JRM0Xhf/Bwt
         lPaQig03TJjhf34m7CH9wvBNTeO+/tEpl5aQZBE9TWQkASsYi8bBUP1DFiWJnFkYShSq
         ts3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452771; x=1797057571;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58dzyVCaHYcl0ThWD2Yu/AOHUbDJocU3mIhWnZzoOXM=;
        b=yby7pJJdkPEfhBMsS6cWVCppStYf5bMinH19F7CCBlmWRwtex7QyI2RlK39Rny0dvs
         30JwaPINAFcElGjJ3JDDVGUa1obOfC31woz13GecDME7aZGmKB2fcLiqZ/eKeoFzILVb
         9T+7PWnId4IHtO5zt8mkOy1IDrBnicfm4ewmic4WcGbl/lch3jX6cHf3E+LAg6GAUktZ
         y4JQxintsN/EKKy4sgiTgvGB8PpOsILAIdpdWQvIylxW7XudMWvvOaOfi7eQMf42a25i
         GttYDCUlZQq2yK4KdUtAc8LQGpPw+/tb797kz3Q73gxn3NsoFc+9PLYhwTvV7PWUO2qb
         HJSQ==
X-Forwarded-Encrypted: i=1; AL+hErHs+7OIKptDhL9b6shokWhl5gA6za3tx11FxW+ew/YOrvihax01BxqB2nyOGGLLFfpCczJusvCCG0Z8@vger.kernel.org
X-Gm-Message-State: AB4q+uEzI3Wws2x7LPC9L5mzWnMkogvdo9/ONRxWg0PBkfPjgGyQM2M9
	UEBmdvtVBrujI1s0XZl3VqEWJiW8qo8YyeR/uSRbF2kPqd4m7IBwfq7Q
X-Gm-Gg: AZFdTZclCZk7LRwfUeEV6rrYboyVudDJPrMkKIvdcgQy/uSqP2sq8y9OZEZTPaNK2zs
	kDrRsOOMorH8dta6A584jqOYRIEkFErPr/tsjvO2+1tGFrlG1amE34tlKAUF+9KWewo4i35shbv
	vhUt4SJSu2IIKuGlAzoZ2Ydy57vb2AzWR25SJSSag/nVuEhuOnY/qq99/3PNHq6i4vFJFlc0g39
	Ddr67LultmZieRLBBpy827quI44saAVPD/QBDu73FVzDOKlZMsT9JDQQ/XStg86HrdK27gGRK4I
	CdoWCycOnbi+2Nb66C/v3bzGQL+6IZG85g2GY5vNRxEfCoZD8tvLV4rptdFmkV6MZ/4f6yg1NIR
	H9fXb3yqAj02PIzdIhBvj3tQgKYpont1T+ynboqPWo1HuOHqfZxYxZnb+iPDOFyikwRuhZOa78O
	/PCIPYeyJeZDueR7iuQOa8gHtmvB8w0NkVKkHf0GwWDJWEpaxI5O1B9XLmIQb2ticu582RR0POu
	TQStsoyw0M+bep039UgHEWAuyK6HqpO/4I+9rBZdY4vieYYvyordjN03DNYy7aj0gJxCkNS4/T6
	PB2k3eODBfiqyYshmhfiun+7bkhXjQlj/VFV4Xa3er68lWLkFlkFr4HuBLupRgpBeqlN1DBE8eH
	stikFuZRzfHyS0xkpuQWiEYg5oQT4dM0L4aVjY44=
X-Received: by 2002:a05:7300:3aa5:b0:386:a728:6c11 with SMTP id 5a478bee46e88-3875211c357mr4360577eec.17.1796452771313;
        Fri, 04 Dec 2026 22:39:31 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:30 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:37 -0800
Subject: [PATCH 09/12] pinctrl: pef2256: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-9-8589cbd35fb2@gmail.com>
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
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-pef2256.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-pef2256.c b/drivers/pinctrl/pinctrl-pef2256.c
index 70101e3757db..53e64b85dfaf 100644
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

