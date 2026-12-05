Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440286;
	b=k6rJ0rJ/FfZTsOhaTCihM9wSbpu8QKIs39WHz2h4UM4tM5XD+NaAuncH21aJZ568KqiE
	 cHokRA+brtZQfqu48L4hzXOign/NPrFbUU9AuegS8XlGFjtqKuTDeGLo/pv+HpxLgq/fc
	 lVUO3OK+XLxXmM0nvT7ekPMelh2yRJoeUBQgvyIXZdBezeZuVIEJztNxnYFrqFQyI+8Ie
	 Y2okyAgZScbqTBZL42OH3Tz0ElatvfbVVJ2XzXCR05N7TB5ugqgkqYXk7+nGp+Tqecqy4
	 uvVKntdeIF/WL7Cy8fpXrHrLB2r2bSPfOXm/JLsRn7tp7nOl5QwpQkmLX3P70KqINQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qcGDK9S8F8zwPEVuLze+P3MlrhL6N/rOCMcgC+UNLtI=;
	b=HR4zm7plvC1DVr9c14UCHSNl5YiduC+T9OBDCVK4Yv/WdZh7eLcD2+qF441ioGPIk6y7
	 9zB6HEa6by+yAZVCUxas14fdBEZi0jEktmXHyE1/2mMSwn7LAqFHPX4rSPJ01+1E7PCDH
	 x11BX1OQyIX4z45okVq335px4LpCgIQRZ4G0Xzr6RjbGfLmNNkWLbeA8DfhxOuXZE5Egz
	 DrymJV5dNsTauTDkh684m9HMle/EJKQoZ4aqFUmVDGfrDiuUt7GkqM+4gNIfE1cCz8jmg
	 6hnwWmo0sbhgMkfS3a4IjP3v2gHrjlExhvOlImpgcA3/OkCy9HdXyyFSjdngI2uUHIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wD18Voge;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA2C606A330
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 03:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA2C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wD18Voge
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1121589a91.1
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 19:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440285; x=1797045085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcGDK9S8F8zwPEVuLze+P3MlrhL6N/rOCMcgC+UNLtI=;
        b=wD18VogeEiMUaY6gEMRzQvubXwHK720ZIiSUnQwABBSXNLT82DMYdpblu7A6PWX0ZO
         xfi+XazcJEmG09EGi5gwhkeHabYYwoiyY5ghp+pxijCmXzTYUL5O5UEWULbR94x3xEYA
         MT6vIHr8fWa1VxX8gMXZNMJ8H8FcnGtpdP9Ocrc0pnFYxDpukZxbqdCVlZFkm4mcbQyl
         6ep7sN9FEvr3dbbaZcxO7xpIdBFX5+3qos8iZfmcOpYiM9YH8BVotlvEs5UIFjTvHcfD
         vTT3nyAU/+fMlcLsHc7rwuK6VwYDifZ4Gh3KBjTeOw7weNXLSEvgRWR1aJi5Wpk4N+ND
         1s9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440285; x=1797045085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qcGDK9S8F8zwPEVuLze+P3MlrhL6N/rOCMcgC+UNLtI=;
        b=kkPntIFX+UZ/fwhmiysA/gLftRXsC7G5keWtboTBz1c1rxeLOovMxrRM5+40oOTMrb
         0OAdPrQyaTBOR9LaXK/FouWRx3jleXaJ0KYLHXONEdIhNt68Ce91ocy4JX8tVUWO7wf7
         yxwy0tt/Yv+9U9+JhXeNZA/JLiJTjlPiOX1FAaoWTIS3Hnb+zkeozm80eKYNesHhbvdh
         fj+zPXftD5ngJRuKk+d28LEt+4Dt23hTR+RMGSmFO80tl7fvJEvCIw3kACU1f48g2Akg
         Ec/UeGHlSbB9O8lkWkiMZIad39KzrbntXCPkRIVUK78lme6AI88Tzr7fYsTFh6AP/ZzL
         zc6Q==
X-Forwarded-Encrypted: i=1; AL+hErGMiae3K8lP3uCyKMUb5eKMFe7P13uU7388KOFxn6VXZODGmElKl3wANjjO7iaSzMk+uC6uKC2eYpaY@vger.kernel.org
X-Gm-Message-State: AB4q+uGOTARDSyyDipoe3rLzMq4TgFdC+MHjhCfiC9F931jWPeo1PIJs
	iMlv6vyY9yraLP5h0G2n4VK+soUecrUeCG99pOD4Ag+E76fzivX2OfeB
X-Gm-Gg: AZFdTZcaZ6y83N+TOi4knE60UX0G2ePfKWBoqycpjoIeC6UT05iGpuN7JJX3XW7yQyQ
	bbasWSOwCTEXgJS88Iue8akoD11RlxWvD3DQGeDzJ3zJkxzCBgdXN3+4R9nUbGWgd89dBIqkBu9
	g0+pWs/PqywOMRTPDXnN1AMvWlcWRz6zJOoMMJG+8LVCUBAnXeK0YJzBeLhFvW41XOumT8ilgke
	rPB8CTny8cUk4Zm8RmpwbYqknf6wgeyrtP1N0Kn2FkM9UvDq/PAv3+VjDZGifrfUjruLyj7T1ud
	tvMfPpWw1yxa45eFJCuCM8wXTZqv1SjNAlSbYouWFxn0KSlRH2A8/j40586+1hYMGm/YBZVNmVu
	Rf6aZEMFkVOEK5g4tD3KfWkH45P9AD+3RXoY4ZF3XftqTNx6TpY5sTVl+mFw8lrf/z8UJBD/owM
	xF5BEWM7rdM65JzZX8p/gbQ9Qlo0i4bvzmFidjDAJRUyUFbDjn7amrYUu8h3VaYq5+QaKZFgorU
	DfxWB4nipHlRWTP38HDiZ5YJ+7vJwJ8PZxTU5Nfm1UhgEQ630YoQt4g4jVXOr44WJ9CoWhv5zRg
	7xNpwIk42dLDZ/jSmJhIskNZpoORry37EM8X28FEB8KBwCJc80x/aXhz6s8o3+TeOu6HDv42GgK
	O8LXpJ2EZFso7QvoRqUZwALAjdQFhaJ8NIVT5xmJpHXJ4MZ9fMdF6bsZxcPJLXEYpwc+mCOW7gP
	IaWQ==
X-Received: by 2002:a17:90b:5306:b0:3a4:7195:ecba with SMTP id 98e67ed59e1d1-3b5e063169cmr2164214a91.20.1796440285407;
        Fri, 04 Dec 2026 19:11:25 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm12273663a91.6.2026.12.04.19.11.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:11:24 -0800 (PST)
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
Subject: [PATCH v2 5/5] gpio: mvebu: report the PWM line's own enable bit
Date: Fri,  4 Dec 2026 19:11:11 -0800
Message-ID: <20261205031111.12306-6-rosenp@gmail.com>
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

mvebu_pwm_get_state() reads GPIO_BLINK_EN and reports the PWM as
enabled if any bit in it is set.  The register has one bit per line,
so any blink bit on another line of the bank, for example one left set
by the boot loader, makes a disabled PWM read back as enabled.  The PWM
core uses get_state() to read the initial state of the PWM, so a
consumer then starts from the wrong state.

Check only the bit for this PWM's line.

Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 0672528e97dc..bfe4721eaa9a 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -720,10 +720,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 	state->period = DIV_ROUND_UP_ULL(val * NSEC_PER_SEC, mvpwm->clk_rate);
 
 	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset, &u);
-	if (u)
-		state->enabled = true;
-	else
-		state->enabled = false;
+	state->enabled = !!(u & BIT(pwm->hwpwm));
 
 	spin_unlock_irqrestore(&mvpwm->lock, flags);
 
-- 
2.56.1

