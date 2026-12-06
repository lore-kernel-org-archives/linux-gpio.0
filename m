Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549038;
	b=jo+Wz0XRO2Wq9PE7Bwilo7xvV4CPn8IXLX/XkPSeutwTK5W8XoMWGYBVObsi5jsbPQlT
	 NHbdJ0jK9DglMvdZBd6AI5+Pw20f29kEPwkpo6fdbuFgYBP0wbex22CU9O8a238vr2s20
	 ys1XX45ZzmY83VWUgVEJicUyQwU2zPHqJFfgyBUAiRcHowH2iIaTSIT74dUNvey5xSEFC
	 djQ9Z0dDJDu6esccmBrUemsvJ4Wshv6VuyiFNliD4LgE375Jp4ehz0PXhHw+xm6Uxrwxv
	 SNeakbQxKnRzUS4jp4iaLDLAQHXBpxbbmohHO9lnFWlz9p1bjHmc6sZIy+UZI/jonMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j7G6e8xkTtqfjAiKk4grv4oz2IhtoDu9JMRIe5kg5bs=;
	b=Io+vqQ118+by1Cp+1EoTZDPVG/jVz5UkXEPiyWxH0YR5bQnlU7k4abl4TRTDzV5IoZU8
	 /yk2EA3iu/a5gXphIDLwXNItI9qFf3fQ4XakMck+a20It/dGIyEVUDpDwoYsDWwoPBPqF
	 5kjyrhc9dfqXDTh5gqbBjE5PoThYSUvyXqhC4hqLxMLMrseN+2IIqTNNUTp2WtW4SNYDg
	 5NqzH2+TG71RZit11s+ecvECj88pi+qDfwYlaG21qacj5YwiuKZ+ZW/FjS23oqkMaHEat
	 iDbPpeR3+ZNNYOyhefhMyKxLLevQf+9F+nj1G/NX19WslGcSKOHnmZv3QRdMaVt0qYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPt8aqHx;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9BD606A680
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 09:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9BD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPt8aqHx
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dfe501002eso560266b3a.0
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 01:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549036; x=1797153836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7G6e8xkTtqfjAiKk4grv4oz2IhtoDu9JMRIe5kg5bs=;
        b=UPt8aqHx8jdmmnpstWK7Eb5zxjLqwwMagVukXy0jxfbvsKBUnCSce3a/bwYKooj7Jj
         /09V+fEj9nlq+hyOYRhNHksVNK5we+inTNYBIm0HNiKvCLpYakkipCtOEu5PuD4/uKwn
         MbJic2SbGJqZycN3ABMwVo99RcBE6l6vaTjo7x5eaCNzDFx/BqCbfe6r20SGreNO7dK0
         EbZCEXJHTOwq9eQojetHM4gtemyWw4xN138r9KWdkhsA8Wx32DDeFAVD24xSLHCjznm4
         555e9Mq7/r0uxdM46H3yJcHjoMROulDzWTYwDbvdKQbwnVj6h/gojFfoCXE5seTYHyZ3
         mtbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549036; x=1797153836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7G6e8xkTtqfjAiKk4grv4oz2IhtoDu9JMRIe5kg5bs=;
        b=cuLfUj+DPN0Fx0BKegywBSBagrjth2hOUyZ2QqZFh++h4ANDoj45xA9gO/+O/Z/mNE
         4lrGFa3JJBQufbQ//2RrHz7gUep6dST/JDqPnEcM+V6524stRoF9I0Aci+sRnBUAHmO1
         XVL6UA69tF/vANxJkZyusufgagf3SjsyDMy01GayB85HZOjc4IWKXYsS8m8tllsFRl9X
         U1yfWteCzV0S3+Af6LygKbpeLjHaW96N8h28/B4W0076C0DeLmoF7Ho0gDo0E5xKeG+G
         AHB6viwu7yp+mlEtyKqfsJy45LNJ3xSHjZe7NyRf8lsMQd6yAhR/zpMP1GEapdeinAdz
         EhJw==
X-Forwarded-Encrypted: i=1; AL+hErHuU4VI1A6U0IgwaMS/qSS1pc4RhwhpgGfhn16CtQJtp5kwPgpOZenjAO+YmcuBcsvSGBCVfn8Px2NL@vger.kernel.org
X-Gm-Message-State: AB4q+uFHgYdHz+Bz+uctrY7areSVbL+qrgQGW5DS0XmJYSsD5HkgabST
	os/9yCjF35eVtQ28gODdDd+G4CMPHrqyF5/eROQm7q8y3MwLPjrEs+Q2
X-Gm-Gg: AZFdTZdfDItmJ6Wws3VjWMY2F3Zqlsg8W7JDe4an9IDCjX0bO//FPgQPncoNItIt7SI
	vk4LK1FRrSfb7+t/9BDE6xfFHoNyJJEI/P9JbUJmKKr7vgdnfKKIoFSgOC90zYhNsAn3w9qgavS
	0wzR/c1TuFlVQr/gcDvOTxktCkSYNsxNFwWj5a3gLJxaJZiKytrWgZxIUtzKbdK54jv0kl42Qg7
	LE9LMznZPkWwcfZOEiHo5yEJMXtqFCyHt/eCrYG0mkKuIsM5/Gq8+FXSOtDyfbPmVPmQW4O3hUZ
	pVIqbyjfHnj1os9m2Ljc6mmQU2bA2UKM6Q77IPxF5hTuV/mzEa/rs82C+nVZJgoribyTqWcyHE3
	sdp1VDLxcKEhcZa1cS6aPFtFOfGF24NNfG1DZvJBQkzdSXmhLmm+HKzjKRE8oVg5OFqOIDFosF4
	3Nck+Kgs0RiyR6gPvGhBXVkGCTEUmk04Xcc5YFfEDEqeUqkeW5wviO/KhUep8vQf40FV/kmIprC
	kVX1tJWo50BBKXPw8ULfKMTiFMuM0ssNJugfkspi+CQeHH7DXto7SybszJINH7/zY36WVOEt5Tb
	cu0RkSDz8EDPmCj4KoEAL98ZlByKSTN0IPblIhrRrRYEjumNKj8sluCg67sBKKCEaMl6OivFYNM
	RiXcZPSczSBPKhoGVbLGYKC2F9u4/lh4thEQMalDAWhld/WXiWS8qJat0CvYCgQ8zGLevJFZBEu
	GmTQ==
X-Received: by 2002:a17:90a:e7ca:b0:3b5:c67f:1ab3 with SMTP id 98e67ed59e1d1-3b5e0648c9cmr6356227a91.12.1796549035818;
        Sun, 06 Dec 2026 01:23:55 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm4475512a91.3.2026.12.06.01.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:54 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 4/5] gpio: mvebu: don't request the PWM GPIO under a spinlock
Date: Sun,  6 Dec 2026 01:23:40 -0800
Message-ID: <20261206092341.951083-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206092341.951083-1-rosenp@gmail.com>
References: <20261206092341.951083-1-rosenp@gmail.com>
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

mvebu_pwm_request() calls gpiochip_request_own_desc() with mvpwm->lock
held and interrupts disabled, and mvebu_pwm_free() does the same with
gpiochip_free_own_desc().  Both can sleep: requesting the line goes
through gpiochip_generic_request() and sets the direction through
pinctrl, which takes the pinctrl mutex.

The PWM core already calls .request and .free with pwm_lock held, so
the spinlock adds nothing there.  Drop it from both callbacks.

Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 36 ++++++++++++++----------------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index eda52cfaa145..0672528e97dc 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -662,39 +662,31 @@ static int mvebu_pwm_request(struct pwm_chip *chip, struct pwm_device *pwm)
 	struct mvebu_pwm *mvpwm = to_mvebu_pwm(chip);
 	struct mvebu_gpio_chip *mvchip = mvpwm->mvchip;
 	struct gpio_desc *desc;
-	unsigned long flags;
-	int ret = 0;
 
-	spin_lock_irqsave(&mvpwm->lock, flags);
+	/*
+	 * The PWM core calls .request and .free with pwm_lock held, which
+	 * serialises them; gpiochip_request_own_desc() may sleep, so it must
+	 * not run under mvpwm->lock.
+	 */
+	if (mvpwm->gpiod)
+		return -EBUSY;
 
-	if (mvpwm->gpiod) {
-		ret = -EBUSY;
-	} else {
-		desc = gpiochip_request_own_desc(&mvchip->chip,
-						 pwm->hwpwm, "mvebu-pwm",
-						 GPIO_ACTIVE_HIGH,
-						 GPIOD_OUT_LOW);
-		if (IS_ERR(desc)) {
-			ret = PTR_ERR(desc);
-			goto out;
-		}
+	desc = gpiochip_request_own_desc(&mvchip->chip, pwm->hwpwm, "mvebu-pwm",
+					 GPIO_ACTIVE_HIGH, GPIOD_OUT_LOW);
+	if (IS_ERR(desc))
+		return PTR_ERR(desc);
 
-		mvpwm->gpiod = desc;
-	}
-out:
-	spin_unlock_irqrestore(&mvpwm->lock, flags);
-	return ret;
+	mvpwm->gpiod = desc;
+
+	return 0;
 }
 
 static void mvebu_pwm_free(struct pwm_chip *chip, struct pwm_device *pwm)
 {
 	struct mvebu_pwm *mvpwm = to_mvebu_pwm(chip);
-	unsigned long flags;
 
-	spin_lock_irqsave(&mvpwm->lock, flags);
 	gpiochip_free_own_desc(mvpwm->gpiod);
 	mvpwm->gpiod = NULL;
-	spin_unlock_irqrestore(&mvpwm->lock, flags);
 }
 
 static int mvebu_pwm_get_state(struct pwm_chip *chip,
-- 
2.56.1

