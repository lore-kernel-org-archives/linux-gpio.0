Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188240;
	b=CkdbPzCGgonzwH7svcYB5qWJK35XMJ3tutdfIDydJ02Jl1gfZ4fVo0yllxyotu8kvAKR
	 N+vGLir0mMlvdL3DCakH9Aub/lQicS93SuMpO7dRBpF6IBbTpIbvum2EMlGB0IduNVoNZ
	 uX7Q/nLe+YUIXqWU2JbUBaUMsT3k19Wdln4FUCq3wDf3ivQMPbRhg8aNg5yLJuyOh7LBg
	 n7NfXO4tSl5wFsTWFi9R0O5sNgU5rboPHo8IoFD5qQNtsG9ZNr6P++ukYn1IzouDa/IV1
	 xzPSZVVtOSYgstbzKwjN1EGmLv6lnijvHd8dbThjCRhoSv/JPp8Fq4wBgS2hOOc8+iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
	b=JUS6rByG7WHQ6IMVu1PI5vNENhHr42JEcNCNo6xyCDYq7JC5+vGj3M57DzE5XD96z2Gt
	 3AHxyzHhztRRNOJDBVfrd1baXwYUUevbwx+lFcrRjgcnQfqW6BdcbjiUDDPr75JIt7s+L
	 z6jDMdlsqnHx771p6dy4EU7P1eq8EhIpEJkZY3oKj+c5fhL9GmQhKhzSVAXWxUgAGEhwm
	 7kv658K/OJ2/DPdBxxGuVPlHeHYxhg35FGEq6jpmjBBgGsO9nBHxqszMtSz5T7U/BqKUU
	 4AT+9NHx/QHxumwBJSAiDCNANtu8PJHNuiz3kpDnsRmoCYMecjk4jnnQ49ku25aM9TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnJhgvy5;
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181CC606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 18:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 181CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnJhgvy5
Received: by mail-oo2-f5.google.com with SMTP id 46e09a7af769-8643cc4b31cso1303705a34.0
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 10:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188239; x=1797793039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
        b=YnJhgvy54NDWu4qxMjBAEl0cetCj1iLozZOOHNHa5xxzGik20baRZOLIXNVyx4QP+o
         LnBxkCYftTW452nzybMKAaKJcN9+zR97m/iYfvKHZe81cbLJRml9LGxWU81hSrwGHIC4
         MwwyzWdFkfr8I04cT1iHEaVkr1lMz9xWA18/70ZwAB2xw6aXEXoKvvMokhaMSn29Bqia
         oQlTwrEfHOhIbw7N5z/XPZFCc3Fswt1L2ytWeNXdkRSXYxN5bA+l/lxTFCdNABXikC5W
         E+5RRAxTlkWoRQ1P5Iz41j04LDPtAyE0+JE5JD93ikctygBLXJQ12W42zDDAFQLTX6kz
         x57A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188239; x=1797793039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
        b=a6wmwxChg8Ogx+PAAg3dLUS3ur5LsDbJNkri74cQ6nLlznUNPR0xXx5AyjW6pKACBS
         GbOiN8Jr2ckna0rbMSpTt1NjDZNRTqDl6+XXHn59ikQpiPmVRjMPZWVL1SEXTNaEoAGM
         qOqLFpLI+9ZHX1ykh7IRdw88twRgYTUWyNPSJmkeHp1llTOeA91xPSGgsfwf9/RiLOL7
         LWoDqA1EMss2734/AKcTt0aeoKjyAsFtMJzz3hnb1qyfE05MCkDiAg0pKo+9FlboT2ur
         7lQ6QwFmzL2w/NkYdprSTj2vJDFQ3Qg+0viCOb4DfvRXasx6yWCUTNA8tVjizMWqnNnA
         Du7A==
X-Forwarded-Encrypted: i=1; AL+hErHE6KxaiuVYPAu0yxYmBe+/3HfRKAo+aY5o2iCD8kBUrejMXksahNgnIQHquOttG/eydBZgRaNXbSfp@vger.kernel.org
X-Gm-Message-State: APuU4Z+CTIhqNSKxFXLfnY6A2LsLHK8gsSwk5E2mFpDJOghmKpoNnNAp
	vzgIVWrTjt9FoX1SF48eGPseIic4kx8Aat4HBeSnZ+CO6qQXMRi4Xd46
X-Gm-Gg: AZFdTZcCMz5f57mF/PxpM5gcKFBFNhHpmtv/ifpRe6Rr1s7Ong1MYi9Mcc8gnAHiAAh
	nwVLbFlvMjEFb6IoOTWw2MAc6hTHELcZKL0voomKhazT8jVqr7ZgGTW36WgFNMQjnQBXw87BBX1
	NTVEpy7ifQlOC3DUjTLOLH4gW6OU63f2tD21Wvb8tc/3yKNOX1WYR/N8pQDxg8HU4LGd72mmb3U
	XXEvYLAPENuaNBce+BB3aCiuTmLgd0YnBAsbtQHb4eWCbibf4P/El8ldhip5VlZIQDlnhlYjF4W
	jcG/az5WMhFsmfDMmryR7qyW8Frv/vAs3EOWrWNleeFGzjbWyae8yIg6Nlun8IjdsRlviru2Jyk
	fHVeq7aSMzd1c+IzR1tn00CyPIo7Q6tMXFbTpqmXILiN3FSbknPt1/dgtExouFUEPEzGtan6qIA
	EuIpCncdCJv2J60ohi1gQrq21TsA07l9uvYL0g/Hm3tZo2hdI+H4b+R7D3ZFilHyHfIFSFiGlqk
	DRr+Wad0nusxM5vktiX383gvfvjYgrdirOyA/+d5ihhmqminF1m2uPYG16CXzf1o9fjk7jCWtFM
	Qw1PEYvSoGcxTBhXOp8CU4ilng==
X-Received: by 2002:a05:6808:e82:b0:4b9:a8ac:479 with SMTP id 5614622812f47-57fe9a6f195mr5318757b6e.23.1797188239028;
        Sun, 13 Dec 2026 10:57:19 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236f8fsm4356287b6e.17.2026.12.13.10.57.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:57:18 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/6] reset: gpio: derive fwnode_reset_n_cells from platform data
Date: Mon, 14 Dec 2026 02:56:54 +0800
Message-ID: <20261213185656.204894-5-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213185656.204894-1-cyan2254650260@gmail.com>
References: <20261213185656.204894-1-cyan2254650260@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

reset_gpio_probe() hardcodes fwnode_reset_n_cells to 2, which triggers
WARN_ON(args.nargs != rcdev->fwnode_reset_n_cells) in
__fwnode_reset_control_get() for GPIO controllers whose #gpio-cells is
not 2.

Read fwnode_reset_n_cells from the struct fwnode_reference_args passed
via platform_data, falling back to 2 if absent. Return 0 directly from
reset_gpio_fwnode_xlate(), since each reset-gpio controller exposes a
single reset line and its ops ignore the id argument. This also avoids
narrowing reset_spec->args[0] from u64 to int or indexing args[0] when
nargs is 0.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/reset-gpio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/reset/reset-gpio.c b/drivers/reset/reset-gpio.c
index d11d1d6de4..34020b0f55 100644
--- a/drivers/reset/reset-gpio.c
+++ b/drivers/reset/reset-gpio.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <linux/auxiliary_bus.h>
+#include <linux/fwnode.h>
 #include <linux/gpio/consumer.h>
 #include <linux/module.h>
 #include <linux/property.h>
@@ -48,12 +49,13 @@ static const struct reset_control_ops reset_gpio_ops = {
 static int reset_gpio_fwnode_xlate(struct reset_controller_dev *rcdev,
 				   const struct fwnode_reference_args *reset_spec)
 {
-	return reset_spec->args[0];
+	return 0;
 }
 
 static int reset_gpio_probe(struct auxiliary_device *adev,
 			    const struct auxiliary_device_id *id)
 {
+	struct fwnode_reference_args *platdata = dev_get_platdata(&adev->dev);
 	struct device *dev = &adev->dev;
 	struct reset_gpio_priv *priv;
 
@@ -71,7 +73,7 @@ static int reset_gpio_probe(struct auxiliary_device *adev,
 	priv->rc.dev = dev;
 
 	/* Cells to match GPIO specifier, but it's not really used */
-	priv->rc.fwnode_reset_n_cells = 2;
+	priv->rc.fwnode_reset_n_cells = platdata ? platdata->nargs : 2;
 	priv->rc.fwnode_xlate = reset_gpio_fwnode_xlate;
 	priv->rc.nr_resets = 1;
 
-- 
2.56.1

