Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145176;
	b=uyjaogbm8rewCebhLr5z6Hav48mtUip2bG17tTEgNv5Y4GYpyXLc/aTt1XuIjsRHpmse
	 XKNWhI+Y8yJcvLVA0X86fXl5KZBvE34lsPphgM2GnXT0ojSAtM/Diy2Czk7kXYtvKGENz
	 GJeqA3IUfsf3MEhcLxz4nr+P3+lHAumPstJj0IRV905WmnOoppeDsIMjimsezn21Q7Or8
	 zCDQ3vtjryLhYZCJzYAc1KSRwYQJ4pJv2/I5rXBIwkHWu/eS5NetUl1ulMpTRrnxhwCo3
	 IufmCQ0vZMnBYfyaPoHcfAfv5iL2CwkDfaaZOaJlTN17wvKixfjYBekdERaWFkosl2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4CNZGsR10hKK4CKyPCNVUNA+4JhlbmQ5ejD7OlBTH8Y=;
	b=1z6rzrmw2yvx39lFxKPbWnHBbYtN23FTlprWYZ6VcMCXwh1JLy/FyvMabqAAbOdjulxy
	 PB4L6lxCHP9kFDZDIbpEne4BrKSLaa3qnCGhpZb97ShC/cSShEU2yYYeM/okJ8/pxaRXR
	 bDIp9RtNRf6+EhZJO3Hw49fCsESZVnb5fTcezkxL7vy9/2bAjdhCXTVRFAQCzEvBAuG1E
	 8isgtzZ7CBBDo6tOQ3Y4DsMgGkkhztzf45qn4fzDPkNTHBpxBa/8CCq7J2H8+g3b4lOm5
	 Mgy/VzRUh8uxDpf/BuQKvL/WXCEjMMD4KiM9M93MgDoeNxelB6MtbjazB1veikdCyFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5HaMtex;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107F5606A692
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 107F5606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5HaMtex
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso4229485eec.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145175; x=1797749975; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4CNZGsR10hKK4CKyPCNVUNA+4JhlbmQ5ejD7OlBTH8Y=;
        b=G5HaMtexptMG7aC8RdEorhy2IWQrA4u1nlQRBBr1d+Wo8lDVNK8WaXwkCgYUou31jc
         uVNCBb1GqaRgMbUxaCnKqUXceTGEmE6dTyJ8+7SSq0gsmehetR8k8lDiDBMtOVsLBRxe
         5jJUFjWAm013FMu53x9/IGcG8tUTdMCg0uWmT84oUVWoph6AGZo/buZ/5iSUc948M6A5
         HrBZ1haZV5f1/0NCeZrKoxGHQSNI4lFBPzTwquXQQJ7ARbCGBAlBG1o3HkTORdUw6mAY
         U6iS9q09ISfIzu6ETudh0UClw4PYkGPixqRnf2xq3bEpcTDTO8ithMPSBnGsr/or3F4J
         jqBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145175; x=1797749975;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CNZGsR10hKK4CKyPCNVUNA+4JhlbmQ5ejD7OlBTH8Y=;
        b=wDU11o3JMo0hk+GcDmfBeaPUNssVRmdnrPOwOThYnrOW/ZAf0sD5EkKpMOWlYTAUON
         PBc1frcEvUzy/X9yp419Ajs8VIy+oIix3c+d69vgYGZHOL/C8naGj/v6AvTOR+A7gyBz
         09+yCeg40lOT2R8y5EuoG8tzuQsa26UiA1gDAGmRerar0chl4bhXSvf+Ilc0laVJ0uxr
         hrgiQFoZN1F8etUw3fvpFR7SPaQU1bjet9DFIHAWeD2DRUfIvGGCILWwfK6qS9Z64LMH
         6QxmKBura1t4md/ZDSQuLvi5km+i2xj+NwRNU0q/SNldl+rinmHEVl2v8wMYP2I2t/pJ
         GuVQ==
X-Forwarded-Encrypted: i=1; AL+hErGTnpKyYW+luagFxKEz2/1Y7UF4uOILJIHsvkQtMUGWBcev5fscH/uLDf/FEEa9Z8U+xPu+brQa9YCP@vger.kernel.org
X-Gm-Message-State: AB4q+uFdrFvr8aTBaQsUZyqVM+9Pz1GPExtx2AKZkcV7QP9SOihOxdBz
	VYGHADz/v1ocM42+nfC82BaaoqQ/LqMDZKZYW/LB6HCtzCONcAEEh88NjQA6Yw==
X-Gm-Gg: AZFdTZdgFwa6c/H/GUxfdUShbqWGk2L7JCzZaqXDgc++jb/VYaI/MPkyEboBB7fzp+v
	uxbYYl3KGXcWOzRVf0mwnk0P3+7qKnasyJrdABYmry8MGYEXuXcMB8Kb7JHNqm7gNJk2++5W3VN
	05vk6xm6ZXGrFUw2pqHSbXV8dIF6v+Mnd1ac26zPRHXG75bcTsGwD9iB8fYzzoK+lJTBlVZZB0f
	YT60sRBRizEOw7j4Jrq5BV5Ki9FH08/EOrE3JHPjSBbhInxSmxV8VWAhBDBx4Haprha3qcH0A8i
	w1qnqO0EnpSNAkZuUMRrrmvBxGuid0EZNCYUEOuAVvvW5qP4RpWw1o+3DBLsNZB9B6UaYzbNx6V
	QJt9lhSHYgSWeNyTMUc5+cZSntqYqzYG2MxqsAswmfW+QoeVzOMSv4mScccjOsMS0zmEzKyg3Ki
	6Ybo84L41t9qUakN4VCed6IeWZYt/tKzbvFuvqJrJXIdzkI42BOmgs9kND05H+/9qJ6ztFFs7pW
	kacslRJfEGDjXTCzaHO5ibzmmai0pj80r1OErW9XEb8LoAhz38tT3eegOAhkv0TWy+OhxZhGAVj
	wcZ+1l+t7Jh4/eKHKlL5LTE2ewHFHHTlvEpmHRPddur8p8Kd6t1l+ZD9pL4AluAr4mPW1nyMjCJ
	UMy4QihBWChhWgKWGVQ==
X-Received: by 2002:a05:7300:6416:b0:387:4409:ae3 with SMTP id 5a478bee46e88-389f648114cmr3819888eec.39.1797145175262;
        Sat, 12 Dec 2026 22:59:35 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:34 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:15 -0800
Subject: [PATCH v3 9/9] pinctrl: ep93xx: Pass parent fwnode via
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-9-17b2f02d030a@gmail.com>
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

ep93xx_pmx_probe() calls device_set_node() to copy the parent device's
firmware node onto the auxiliary device so
get_pinctrl_dev_from_fwnode() can match it.

Drop device_set_node() and supply the parent device's firmware node
directly via a per-instance pinctrl_desc embedded in ep93xx_pmx
(avoiding concurrent mutation of a shared static pinctrl_desc template
across probes) instead of mutating the registered auxiliary device.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-ep93xx.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-ep93xx.c b/drivers/pinctrl/pinctrl-ep93xx.c
index abafbbb8fd6a..d10af7c1b644 100644
--- a/drivers/pinctrl/pinctrl-ep93xx.c
+++ b/drivers/pinctrl/pinctrl-ep93xx.c
@@ -38,6 +38,7 @@ enum ep93xx_pinctrl_model {
 struct ep93xx_pmx {
 	struct device *dev;
 	struct pinctrl_dev *pctl;
+	struct pinctrl_desc pctl_desc;
 	struct ep93xx_regmap_adev *aux_dev;
 	struct regmap *map;
 	enum ep93xx_pinctrl_model model;
@@ -1358,7 +1359,7 @@ static const struct pinmux_ops ep93xx_pmx_ops = {
 	.set_mux = ep93xx_pmx_set_mux,
 };
 
-static struct pinctrl_desc ep93xx_pmx_desc = {
+static const struct pinctrl_desc ep93xx_pmx_desc = {
 	.name = DRIVER_NAME,
 	.pctlops = &ep93xx_pctrl_ops,
 	.pmxops = &ep93xx_pmx_ops,
@@ -1381,29 +1382,30 @@ static int ep93xx_pmx_probe(struct auxiliary_device *adev,
 	pmx->map = rdev->map;
 	pmx->aux_dev = rdev;
 	pmx->model = (enum ep93xx_pinctrl_model)(uintptr_t)id->driver_data;
+	pmx->pctl_desc = ep93xx_pmx_desc;
 	switch (pmx->model) {
 	case EP93XX_9301_PINCTRL:
-		ep93xx_pmx_desc.pins = ep9301_pins;
-		ep93xx_pmx_desc.npins = ARRAY_SIZE(ep9301_pins);
+		pmx->pctl_desc.pins = ep9301_pins;
+		pmx->pctl_desc.npins = ARRAY_SIZE(ep9301_pins);
 		dev_info(dev, "detected 9301/9302 chip variant\n");
 		break;
 	case EP93XX_9307_PINCTRL:
-		ep93xx_pmx_desc.pins = ep9307_pins;
-		ep93xx_pmx_desc.npins = ARRAY_SIZE(ep9307_pins);
+		pmx->pctl_desc.pins = ep9307_pins;
+		pmx->pctl_desc.npins = ARRAY_SIZE(ep9307_pins);
 		dev_info(dev, "detected 9307 chip variant\n");
 		break;
 	case EP93XX_9312_PINCTRL:
-		ep93xx_pmx_desc.pins = ep9312_pins;
-		ep93xx_pmx_desc.npins = ARRAY_SIZE(ep9312_pins);
+		pmx->pctl_desc.pins = ep9312_pins;
+		pmx->pctl_desc.npins = ARRAY_SIZE(ep9312_pins);
 		dev_info(dev, "detected 9312/9315 chip variant\n");
 		break;
 	default:
 		return dev_err_probe(dev, -EINVAL, "unknown pin control model: %u\n", pmx->model);
 	}
 
-	/* using parent of_node to match in get_pinctrl_dev_from_of_node() */
-	device_set_node(dev, dev_fwnode(adev->dev.parent));
-	pmx->pctl = devm_pinctrl_register(dev, &ep93xx_pmx_desc, pmx);
+	/* Use parent fwnode to match in get_pinctrl_dev_from_fwnode() */
+	pmx->pctl_desc.fwnode = dev_fwnode(dev->parent);
+	pmx->pctl = devm_pinctrl_register(dev, &pmx->pctl_desc, pmx);
 	if (IS_ERR(pmx->pctl))
 		return dev_err_probe(dev, PTR_ERR(pmx->pctl), "could not register pinmux driver\n");
 

-- 
2.56.1.987.g2ec0ab4260-goog

