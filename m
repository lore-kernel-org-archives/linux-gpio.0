Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142528;
	b=YJ9zBZXmq8UvZK9bc2h0sGoM9f3LMvWPvxykDd9Vk+4L5u2M7oTX6Fs8/dKg+ZfUtMHU
	 PpmIGItlW1rg0W5NQwbjlAoACz9XfWyNtKy0L0z3OX46i+u7QcY9lgVKkbyW/QEXTevfP
	 6X0idtyj7wVo4cKbtSpcK0C1qD9wS6oBwNyaIElF1VhS436m10hYIWKPncdGNYd4iHuR+
	 cdnQgCaE18f4DXanHhMx0tWzJT553d3zT9SE/rD5FnKRiJPG8VqHwuGHxvaeKoXXrzyc3
	 W7ajMrQnkBghoPYoNJ/DUnCTinrTLGOaOzKjJEeuMoqdScQ5RVVOrdf26vKydigSXXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ePFLwvk7/smjtXqWmnL7Gf1teWTYixTlReuBt0tDOAE=;
	b=MfcxQaitNgNyNGYP+cbS5HESdv9nmpLU04t8hUEdD+7uuW7j69uDUhZaxNlvQ3CkPk9l
	 /Ez/d3fr1PnXMJB3A+29Lm287ij0g74c1Gc9Tlo9zXCYNMTuUsh1IPWbBEQplDfMWn3vF
	 xewMjggvFtTY9AhBW62KJXhqmXk5H2ZmoKwlZs+xqus8GOHR3ScNa8S9XRrXbnSU6mYrJ
	 IKthmW5bY5a09XREsHqaLygSYwQdgG7vsMzJVdRDCqcIdmjsJKhkK9ZWvRqFBTk1E8YAZ
	 QCOVlWAZPaiOn+lvAmIYaY+XBcp4WrVbgwDCdCYaiF7DpgIPi1oT3joE4lv6pVF/O5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y5jz/fLN";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0322E606A6BE
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0322E606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5jz/fLN
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2af4c8d00so4311221c88.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142527; x=1797747327; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ePFLwvk7/smjtXqWmnL7Gf1teWTYixTlReuBt0tDOAE=;
        b=Y5jz/fLNGqioTieSeZERmQCSECFdIQn8T3kJr4CoWb0qoWVlIfTplk7g3j7cGqZeTX
         yeWbIHFfWYEMYSnN2gTpr5yN6555FNpjhderI7xdsreLdIEi6/Vu2e3mB4KNPbBk5ro4
         OCxabsrNGPMbqfC/95abR1Yf51SV73VtcUw6CJ74xaP2YdGPuhn0KQzZubEMZsW9Y8ys
         ajtk3pJLBrEOFeIKejXM+AYHeTOnMbQXPKDsk6KmIvTPBjkgzqkxvnrWRgYA7wMouFqC
         aN0328STWUf6Jl9b9EA4T1n41jYI/HMZatXkxEu/sA82lEbPKkthTtDm/PVBvd6wzi7N
         6jaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142527; x=1797747327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePFLwvk7/smjtXqWmnL7Gf1teWTYixTlReuBt0tDOAE=;
        b=2vezQzhblbTEIForCEys8V1tAjWxhCiplQmRO8uwYxe/7fbLd7yNV/x0xB057Yo3+9
         9jO4FtWhq3nMaDtDezpO/fEdespPBvsqqoFPp0ZEAeNY6l9a9wpE7fHzZpCMbnfVtwtB
         NTtn8nkSmrvyDsfS06ihhKaJ9f3gvgQdu1MarYn7XvVWiKOUi0yVXnH/m17y7IOzBSgX
         9l56ornN4RaPN8bn4Qb19T1ww9rH0gFloqMbSbjBInRODHIMUjFTn7OUdZ1MeZLSeR/E
         JiPSFbcUIx2iUsJBielfeYOZJ2VsKFINKiFbYdcmZ6w5fBvKtZJ3YYa/QU1f1eTowD2e
         gUdw==
X-Forwarded-Encrypted: i=1; AL+hErH0VVWJYbRjftNlzGxs2eM5eJiCTFj0HyZzOiuc5RslHZIFaHbChp0yHBRJWP0Pcl8uJUCxTQG4h9Rc@vger.kernel.org
X-Gm-Message-State: AB4q+uF4E5y1M8NtUjdpQrZo6OhuQpfT6lMbZ6DV40vCDLVfcHqwsaNw
	nDQHKMA+4Ia4avJkTrIqWo/17cW+nbKFXdporXN+iTp8NmQXt070OS/P
X-Gm-Gg: AZFdTZfOYHb7A6t2TbNux2u43s6vAfC5b3/DMdc6XqaGVstB2EmeE9t2gUdW0ztf28z
	1ZIBq2D1buQQlbATC4z3fqGt3N3UJnX1BdBpUD0tzYTcih0avDJbhMmfj5QtLpG7s1pz6Vx5YlM
	ix1FRhMe6a9viK1/E2z0FyGjGtHvGe4DDKWJiIMjgPlqptyDR0g3/KdDeg5FmT1aQnu25YFYbk/
	Me0ouad6KN7omyaI7QmdaR8KDExjhsShchs5Ii5yZWDmUodsDMmKFfbVjxCY6xyFEpQMTTP1XNT
	86HtEwhV1rLXv+xDC2NrK/b2eOGDAwqnLoTwTFJDLTdEh5lrciIXUo65UggcC8FsDemUQ7diVWC
	mqjAEoyJ5as+QphHzvvwq5Q9UvepztGXoSqYeAyT43Ngj95aRkx9N8qeDrZK+mW0nS48zIVl/85
	OBgCitSan1WUmha0mQAeF3V8nI3xdIWGKP22JdNIu3x362ZbtA5NFpyFF2MXamq7fHCB/gftqhH
	TkjHj8fSjYXsInB3WAfErSnFbWnLMesLRpvrWVSM9zARERvcPGygTCX9rWiVU7LpWLIPmCTyfex
	vRy9w6nFnXfiRFj/93hH8DOpIyvgRCrxehvlO+V76XZla3Kk5Ociu5nuLHxznOfYSelGRRedOJm
	/uL3lkKwRtWy8HPxr3SE=
X-Received: by 2002:a05:7300:1349:b0:387:4cfd:2e29 with SMTP id 5a478bee46e88-389fc97db3fmr3055812eec.34.1797142527106;
        Sat, 12 Dec 2026 22:15:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:58 -0800
Subject: [PATCH v2 9/9] pinctrl: ep93xx: Pass parent fwnode via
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-9-f5c24be62f67@gmail.com>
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

ep93xx_pmx_probe() calls device_set_node() to copy the parent device's
firmware node onto the auxiliary device so
get_pinctrl_dev_from_fwnode() can match it.

Drop device_set_node() and supply the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
auxiliary device during probe.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-ep93xx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-ep93xx.c b/drivers/pinctrl/pinctrl-ep93xx.c
index abafbbb8fd6a..187c1e500b23 100644
--- a/drivers/pinctrl/pinctrl-ep93xx.c
+++ b/drivers/pinctrl/pinctrl-ep93xx.c
@@ -1401,8 +1401,8 @@ static int ep93xx_pmx_probe(struct auxiliary_device *adev,
 		return dev_err_probe(dev, -EINVAL, "unknown pin control model: %u\n", pmx->model);
 	}
 
-	/* using parent of_node to match in get_pinctrl_dev_from_of_node() */
-	device_set_node(dev, dev_fwnode(adev->dev.parent));
+	/* Use parent fwnode to match in get_pinctrl_dev_from_fwnode() */
+	ep93xx_pmx_desc.fwnode = dev_fwnode(dev->parent);
 	pmx->pctl = devm_pinctrl_register(dev, &ep93xx_pmx_desc, pmx);
 	if (IS_ERR(pmx->pctl))
 		return dev_err_probe(dev, PTR_ERR(pmx->pctl), "could not register pinmux driver\n");

-- 
2.56.1.987.g2ec0ab4260-goog

