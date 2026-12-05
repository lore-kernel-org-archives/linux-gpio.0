Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440285;
	b=P0TXCbLQtpw31JFS2lxy6gkHoJwyPZ2eMk8o6OnWJEM/QIwdFqLbgCXbzojYSf37Js4j
	 UNK5xJqv82G5J8OhcFV3DPH9+Dsnf9lahFD+gSmeHzU/0J7R9RMIDC63TUfcz3DJAVCg7
	 0rr/ENasXQ77LbrkU0bcDzkM/svY85Kk33iashGXfjD8FJDuao7DpQhquj44f+x0R45ln
	 XxnqNdI5I9yZKDlA1kVDm/bEk70wFbMngw05atL6dcqneLI0D664cWn5E8vr++c9CAzvE
	 B4XD7hTLmnUFudt27TyZ2ZUVZqZHe3Tik2VH3uO1fvOWpz7xHA+pVOpN7yxtDfFFSiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tRy09ixxaioFM9G4SHn+SkiGGMYn6mzEGlvpBFvTM8k=;
	b=yAfXB7xofS14j2NWMc9OU+/LMQTWd6Sc29qmcYi3QzO41pDRpmpXN3oNuIFCQTeizy68
	 28y7Nl2aNS8cOF2hCY9Axdh4wMTHLH4c/rsBw58hBJEvymxMLMFNSgmxLU/fOdepu/Aq/
	 RUcCc6h3U3fsgC6pSWe8whn+6SmSfdHQlaCA52UJmfF07jf/bR76FgLbj4SUOU4EX7vjY
	 Ocp0p2jbcfYAsNhb7tkTrMMrg0M4muqR8O6LaF+LzFdNhuBuiA9SHY7kFf2CPpgg3qfIy
	 b3cJmu/7A33oQNMEOrBs58wpHWy/awK+KW/YWRDQg0XeFRCF6JfKCN4DijuQiKJnuNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aNs8rUk;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78C5606A332
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 03:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C78C5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aNs8rUk
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso1591825b3a.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 19:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440284; x=1797045084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tRy09ixxaioFM9G4SHn+SkiGGMYn6mzEGlvpBFvTM8k=;
        b=0aNs8rUkLDpU088Nc9dJJdOVkQGYtFugQXcDwD8sKm7OAx+3CxdQqz5TvosYquoAcl
         ip8fzJOoqj2JykUMc61JeJdq7lt979naM+1KEdBWKH61ny0IHwN5CA+KZQF/ugd0Qy0P
         ayq0EhF2BQWYGypOByVsLdusY52a1M+FFXXSR7RaLMFlV+fdw5+pUNJdMJQE034T43XQ
         VnFjfgmBQhM9+Ge/8yJsx2Hu0+cQ6IL1bgjl3NqXCQrHf+MqjlLEUQ9QZW5Wzbq9ktY5
         ZlkSNG7HazWbp+hMrwfAQOKv+AxfXxEY+ZninPwN9gPdjgKS/AZ758CdLroA4qqFCjsH
         +8NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440284; x=1797045084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tRy09ixxaioFM9G4SHn+SkiGGMYn6mzEGlvpBFvTM8k=;
        b=DuhN7Z5dl4J2I1fUpH0dSVAWZ/dEGqdNpHBMSRtZc6wZO4yCh3mDlVgzl3vVWDOSmg
         iZ7gd6Tp8drL2ZJ92TGiMykXUNkf1NtMP09cvruiY5SiA6PzPJN+2RENwAYBtPXjrKuw
         ZldH4Sq1JvTXwhiueel/2jZSA9V3MJ63GzH/Ga5uarg3N2FnJKC1utkcKoIkNMQc/Mfv
         TGPsJlfqsYj9oLP4XWIoMC/tZh05W79k36mZjF+ddSDIEduEKhUO5FJeFOPb6PSnjzIr
         k33fdjfUk3HbdGf4W2Qipiu9zU6hBTqtT9H6Q4HWiZfnA8AoaX1sxvcFx55TGaUGWGCi
         ZzSw==
X-Forwarded-Encrypted: i=1; AL+hErFyjtwg+jqzFfYa0V59pQjxX57XSjtgXxECOB6s5raZXazcjvIpsUwmxgxdiVpcZRbqPv29x8DJXpM4@vger.kernel.org
X-Gm-Message-State: AB4q+uH4QuEyIot2DMpoxr4wjhmaF2XyR7IuKLgrDmtc5+/ZM5HlrXFG
	FMpPnIJRt8HODUVrwfnZRPy0SKEl8OmY3dKaXKfYjjdJDPYf4oyiQDbO
X-Gm-Gg: AZFdTZefNuNOOrshYy9dKpYidCTAtfi9ODPm5zC3wR1Pr62anlmfY/cyMWKcaot1wQ/
	yDrMQyJbEUzAnPU3ErZz7Y5fg15h3DBTW32u5B2K5/hS/m2f8alC5vMO1Z07L0LNAqiqe+4JfC6
	vDg09TidkjnDwJ79Uo6yUtNfkL4ntQJqet6bjp4DX8ViZ4W07rWbpQ7wR7gCy2WO279RKY4X3Gq
	h3+HYk0W3u7ce67/VhP5a61QzWn8Njj5zlKzIj6aMo+7wPSZDQWg8lJVw+eT/SoR66ioP+800hG
	QKPap8Ao053f47Kulfvh/a/MFunZueijsWg040uaKG1n5uK2MFW2ZB9qdALhodm2JoXtWd/Qa9I
	JoVJjkIXMTUUU25Vht7+fNxhXpN2HJDUhDYA8ddDgjOJUb8UobFGV0Uv1FGtUvDct4BR/E8GP75
	A+FDdTjl7V1ygpVoSfjod00PWilVzu36YhfCkjz94c+iAAx2IXP4v/sFWGckAFxvvXKIjgw/qKb
	wgqr0PLhSJrhGP2fCd6fmeU2jgJq/0mq/ug8F2vPjCrNTsVW/D464IG30OM9vlR5AWcUy5Wkuty
	PUW90IYvohPzQFkFBXrKc1UBe/nEqw169Cac/UQh2USKM0EhTKc78/yo9nfM1K2qpXvDXOZppNK
	+rFFjGohQcwIytUXX5hIAkHmI3WRrscQthi42DCUNFqUwtBk0wFPPQe3QnFu73ZPr+rDbRKO6BR
	a1tA==
X-Received: by 2002:a17:90b:534b:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b5e066acf3mr2334072a91.32.1796440284024;
        Fri, 04 Dec 2026 19:11:24 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm12273663a91.6.2026.12.04.19.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:11:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v2 4/5] gpio: mvebu: don't request the PWM GPIO under a spinlock
Date: Fri,  4 Dec 2026 19:11:10 -0800
Message-ID: <20261205031111.12306-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205031111.12306-1-rosenp@gmail.com>
References: <20261205031111.12306-1-rosenp@gmail.com>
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

