Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452764;
	b=4cmlSOi4xfYpKwRDi0HpEaJi7yB3yW3YGrXcaRJKPpw4PPrwFBOY2on6v9ajAqinPM1N
	 iufHcVDgkOvFIE+Irr/vkAqq20LHhs2KV8QKflIyfw4iGLcyP4CUEBvDgrF3iTiiRTIpO
	 JwBA3DXRTenzyk5gOdeg8c4B3Mf/39JtFg9wRshI8JlKOesYYKUqbEXU4ydFZ3b+wjAI5
	 TUgpCYZSg4rhPiNDz3BrJWbb6kDBP8C1dNw5cloysYBd5vN0AKPYvMdWZ0MoZfVXxAgnM
	 BPFhETbeumWRC3vFg7lBxlUlYcOvYZMGSFBT1iNrR62BEQkEqvoQV0tAjK432VX3X1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=juaZnxbU+BFRRDNa5bmZ0GUJbnr7VdIRbd34DoEH5pA=;
	b=vmpphzITyiP8AnHqJDJkKViIsDUFgeg/3lbS1TNvcjUp/5IIsEpKEa7pjyOj4P6fSalp
	 bueqPE+j5bi8Qe73k6FAdL/yGCXbfmczAhR3GWDSP3dgC48EzEh2OK6Jn7l+hEDfuAuul
	 3ZFG2rQY1Bg7miiT2tBejYybDbk/6hPMP3OrxPg9+3I2bn/r2S1XdEtEUZ5mmGE37GlpW
	 RC79H6Y8/xXXnD9CY1BzL+pfjP+Tl0FW37xn6JRgN3V3ZrsYshgEye1AgafaaeGYm0u/w
	 UOb8hJ5SrcyBroHaPx/FWHMgmp9BFh8B8H8O1cIe9Nqebe+Wbwr/J5QL89M61dPtJew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKw6cpZB;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295D6606A68A
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 295D6606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKw6cpZB
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-170135e43c7so3939083c88.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452763; x=1797057563; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=juaZnxbU+BFRRDNa5bmZ0GUJbnr7VdIRbd34DoEH5pA=;
        b=IKw6cpZBnxbPdLAIARDqQZmtLO75eunikm9y4pmgD0Acj7n2Dmylb+syo58nFh/XIx
         rdXmt12kaQVjkAjWNlYaiIDXCVkxSlAtp9nZJ00ASXoCsrwsc8MVFiLvnGoum+d2Ra0F
         P4mbZPSQG6GUmFxqMyZfa2qFBPs3/uKKZffPqU5LDbzk1SwShKRFAiozg3GZ2RJUmCZG
         FG4hazx/VbNQMrrTYRhL9kuvHy5zuMglD/Wlm/BWZy78G3SlHMr4++XQ4d5YBGZoV1gs
         vIx/U4hC+tvp5MqHBnV37Iez7mHIR3u0jgpzEIyesKaPXyNUFNlUr5JQnS5UHcDLugzf
         RcMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452763; x=1797057563;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=juaZnxbU+BFRRDNa5bmZ0GUJbnr7VdIRbd34DoEH5pA=;
        b=yvERQdON2QKxoaJYRZk4Y2N6fQNDMD2ZhDEDuVfFDUV7An0gUSlF4wcZw9rEw/uYwJ
         q/Je/cWt6w8f8zqcHGfxsXhOGIH/GvlIbmrSXvl0n9FIWatidFZXDVrfkgm9777Ow1+m
         pQIZtUdodI41tuZVvHmy9AWtTeyeXc/2QDADX9RNTKHmZebOsou/dpKWwfpQI+wRASXE
         P74Q+7G0LJBNB1DpiD72+iSpjRls1MXpUE/TevKvZ1jM6d4Jni09iM/etfiWxJkC4lKM
         Q7sjaGMOyjM3ykW0MJu1TXJn3q52qaQBVoiotRPOk3MRKHPp4TbtYTs8h7nJbvG8TeZl
         TFIA==
X-Forwarded-Encrypted: i=1; AL+hErGhZzCM+kSg5VYGMJLBjoa96smvtFzxXBRY+2ms4ojeoerjXcuoy8z2Xe+DMyMwYLUnVNEWhA/cE+jQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHioFP/R6+zATJWjsBSVWkQZ/Yvr3BJOJMN97vxEXOpbYzhRbpz
	mItlVeVCfDWmA13UEZLAp+WrQofDqa3UY0C1qsQNodRqwXjaFY1SR/O1
X-Gm-Gg: AZFdTZfO7NFhYX1Et78RO8MbaFRnbB8K6zejGvRRmHre3p1hFrI8mDKRwq3ZDiK0yYj
	f3KlPASxm+JziOkN67+in4742f5aMwEvXN+n1q5AUJdxsTG6vzdzk+GQgUy+136ou5hPAqG+srh
	X/XA5IzQD75y3fUWLh0V2G4OBF0Fj5C0ZQgdS8ajtiXZQL4XnYCurWX/6DqecFX5PIoS8+2JNqQ
	x61wO5JPDm+CjlhL0UkFmO9n67yK7HSRxcybxFNs45qjshlTDsLz7ngnIf64KW8HtWaqQzCTNcE
	qGyAH0U9FbZn39b8OBKWiiDIEakTl6mmT+vVmxeTW8IxTGeHKj8DDN/SEZF/ig+sBFpOKMt/1BG
	x4ZqZUrcnQOVF/OYPasuaCsBIWvUYx0uzBpgoAq8oEIqZ3gZkyYLBLES6C/lNg10TNI2aVTx9VO
	D1TotFe55RzjXUfc3iZn9WY7CNA50BsUJFlhLS5gqI3qLO1SY3cvcjVJqYt0UezO6NaLBqREgde
	kzl0mkK8UXNW96Q9Y23RS/P2F7KwYzGK1hEcO2gltoVhVcS5csnAAxEVTiv/6onnLasdQUgdABI
	AOx9zXUA5lYDesslT7Y5tJ5F/YEM9ncysv4WKPi5r2BjsAZi9Zp+83WHvYE55VB+LXFl6maIZB3
	fumtHSdIjSuqQNnmizA==
X-Received: by 2002:a05:7300:cf0f:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-387520d05d0mr4414928eec.8.1796452763237;
        Fri, 04 Dec 2026 22:39:23 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:22 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:32 -0800
Subject: [PATCH 04/12] pinctrl: da9062: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-4-8589cbd35fb2@gmail.com>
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

da9062_pctl_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node. When MFD matches a "dlg,da9062-gpio" child DT node via
MFD_CELL_OF, overwriting the platform device's node also leaks that
child node's reference because mfd-core relies on
platform_device_release() to release it.

Since this driver only registers a GPIO chip and not a pin controller,
drop device_set_node() and pass the parent device's firmware node
directly via gpio_chip.fwnode while keeping the platform device as the
GPIO chip parent. Using gpio_chip.fwnode avoids mutating the registered
platform device during probe, preventing re-probe leaks and
platform_device_set_fwnode() warnings on software or secondary nodes.

Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-da9062.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-da9062.c b/drivers/pinctrl/pinctrl-da9062.c
index ab62b802bae3..40a2535dbb41 100644
--- a/drivers/pinctrl/pinctrl-da9062.c
+++ b/drivers/pinctrl/pinctrl-da9062.c
@@ -250,8 +250,6 @@ static int da9062_pctl_probe(struct platform_device *pdev)
 	struct da9062_pctl *pctl;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pctl = devm_kzalloc_obj(&pdev->dev, *pctl);
 	if (!pctl)
 		return -ENOMEM;
@@ -273,6 +271,7 @@ static int da9062_pctl_probe(struct platform_device *pdev)
 	pctl->gc = reference_gc;
 	pctl->gc.label = dev_name(&pdev->dev);
 	pctl->gc.parent = &pdev->dev;
+	pctl->gc.fwnode = dev_fwnode(parent);
 
 	platform_set_drvdata(pdev, pctl);
 

-- 
2.56.1.987.g2ec0ab4260-goog

