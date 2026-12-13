Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145172;
	b=n54flundNXRQHG+jMnsUofcE+tdscAfuK/rewp2TcCx+dn2dixHyPrxGJhex7kMPeaVN
	 H2KbO9cFoay0ZiNSPn2+Idi2c8+TDA+P465aARRTAVy37KqsnbJjoA469BnrRkWlptBfY
	 RYyhHFsXyFCsvd4Y5mCCkgq2rvlNytLRjBbHOzQKQZikkPPNf7YcyMGBdwTReXzhNzEYS
	 5dsNdcKoVhN505j3Axf77IxdvQYwCvqv626PAJ17dOkA5WSavER892iUSURdn9i1I0I96
	 mnM9giNj4ALozLJjOsNkafeY/28PtqtyONa2InDcnG7+oXyz77tNODVbCSXruA/MhAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
	b=ppIC9zjk/oAZzZVqCi9eMHR0AbI85nZL3hrq3UxmC58XcgVbc0vkxUkY0klJFakqKQMH
	 uOEGHFIC3g+h7zEtjyxXillVSqK9AT+t+t6Ac5c3qrvdtZBczBhxq0DDbsCk04F8PJkTj
	 NAjC72H6YiSx5IK2vpQ1K2OaOxtpx5vauxSpit1GBvpQczt//hlpmJ1cHDnzvNoChgbBS
	 OxMoWccBSY2gNfjY+8tjS4vAFpwnBIQgOUHQgL6lGsUjWPshk9OHQG42N1ml8a430BM4B
	 69XwaVy+fBRivfrNaox+JGMWdEDREfwnEIn5Rr0OXidAKfqJzqAwHiYNnUL+OfvvIhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK9eRn4e;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A30606A6A2
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A30606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK9eRn4e
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5872664eec.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145171; x=1797749971; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
        b=oK9eRn4emz1vsYoQsibsdMDrItmVTfS4FDIimnZM4AcnnY9CCe+TycHckYo2K3LNQi
         xl8RSaUUg2UOgeJP1/r8PgAUYWgAUy44d5uQKxvTJE7CJDRqwBZlGmxquKn58tNwzYPM
         IQKx8cCqir4yQb9RerbaoWJ51If+MV6egdWsDczB0yNVDS8R2oLECFFNRT2MAZfNJ21e
         yZ5eBW1aJwgrwte8ChgWq63GLso1Lobjkvikcr0Ckti5BidjDPkleIsLKw5FowvlMFnO
         CEFZdcTq1hVE78mR2+nDtFvexKDJAq7vqT9IGJYD+7N0OC/IM6p2m9TYB7WadZktkMv7
         RBNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145171; x=1797749971;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
        b=ze/s3U//vRcqVHAi7Mfi8zEBZ5OvCrPl2q+whyX5rmsDWUAsT8WlgjcBwTCLkUwmN5
         dl55iU3/C2yQE57E2TpMLNIGu2DBHbVl7DuBeiDwPAOc4gqCi/gRz/San7mkCo6er7jk
         OAjkiXYjzWArPuYnRIYHw4nEBHOAvpDLpX74PGHmPFmDBHFswWUGk9qhnuTBITraJ8x+
         rFbjiUDSkg31epd9T0NYxUPfOVzNglRrGcUlT1grvGvmvP9UxSkvR099u/7w6kOr2DlT
         QMDXdIlHkazUKik55x+LBO2vF2tOxDTw1AIydTjqUMP2AR+ChH6sSTjWm7pLYFR+TivL
         6boA==
X-Forwarded-Encrypted: i=1; AL+hErHAVU6Kth3bsA6caua+fVE+RNe6grOr8CXy/V7tWbOXzUy2AOQQaM7XH2K8FA0zQup7Yx0Q8nHMlGpp@vger.kernel.org
X-Gm-Message-State: AB4q+uGbsQvEr3EmhZcu0Lx6QFpGpAlwkLUGfuAm5BRojuLSSx/tNbWR
	Rch7VbQRU+Xa5b/ghnXpQYMQkNf7A5cWLPqkHRnQF4YlXMBcuuimwpBx
X-Gm-Gg: AZFdTZcl1Pov6FxQkvAa+CV/Td8RLrZDFK5t91GgFC5NuVvRv9ZV9al8zD7SHGDpg0H
	PWmDPbABb0v4bKxkI+xMd4qv1PxlqyYF94d+pzpDpUqHWO/7QRYBCkNHMD6WtltNX/2TTqVBl7F
	ohUJB7MSxoCBYStGWHdTJq9nLl2rOPzJcml7n5ax8RLY6V0sqtXUbztXY4oDQeE79H4rhFJfLIb
	oCVo1lusoPK/fGe6gPILijkQfW+jsJ5HLvMhb3x2Ee+B4QZ0sINTtIah7VZvD0fgFVASGQ7MS/y
	rUJqbYp0p2gFZYJ0JDeucB7A0AH5S/109VwT4WpA5xlFY1vfZbSKvkHdOXasLOzTQi/WMgQqX5M
	bncbG2TF/31usaLmroyP+rdeaVoLvIvCitAuMc2zPzZ2remKKTMBin2Uts6VX+nGEsHcnxYX7+o
	fcowYlG83FeS9Qj3SfMaKcQfRwqposWbDAO+kA3dgBwlHVIpy9KQxCb+CjcXcuGrJeccpHnCeQ1
	R/rOOobEzfFAcb35jXI6WbjItUdsyaxDzea2dmobAmdsw/I1x6GHcoms6paozTW3sC0kpfSJ5M/
	B+6NRSmUjjB+Rt5C/EA8Cc8K4YEtzV4ODgXL5ojKEUCaFll+OACRBh4w7w01Iz63qazPcXIeYt2
	fJ1p2cGx4YGkNfpnE1g==
X-Received: by 2002:a05:7300:190c:b0:387:5d44:942c with SMTP id 5a478bee46e88-389fc9365e4mr3312911eec.16.1797145171014;
        Sat, 12 Dec 2026 22:59:31 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:30 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:12 -0800
Subject: [PATCH v3 6/9] pinctrl: pef2256: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-6-17b2f02d030a@gmail.com>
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

