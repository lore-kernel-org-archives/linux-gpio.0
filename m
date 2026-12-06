Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549038;
	b=4QC5Nx0NpWRAlV6JXr494VGQvDkV60EC0QcNgEZ/myP78gAaIE59G21BZWc98wrXiRe5
	 R8k1HpiwhBdGtbF09i4CBBFjoJlCMWKvkDqsdO1srYl+6Ge3JqgWHifwI8c/Hi8Xa/qPC
	 pi37NU06KOHeWv8BjQqv1Vx/zW/H0YCC8JiSukizvdel98nXRhlwiy6BUYDnEq7i0pse4
	 risuxBafLVpUdSZETqlaZMQiQul1e7AgLi9pKXvYQHqLPW5Why5SRs3TPizlLd+8q+Qox
	 pKlG9hSL1k5clF4eKyPkp/tUHwqRRcMD6IHHgbhC3ZEoSSp16CAO/9dnaQ7lMMVe7IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OH8H8ldvfQ1otgIRk3X8zOh4NraoZm4FP/ti4Y30NJc=;
	b=fZDpeDe5QyNi4WrCts168bKLShWCx1jIQFXpD4tKSyJkFefdlkxhd6/CjETx6Ej/3fGM
	 qWDKNH8FcTfmMVKuBsVois3VHdEBiu0KUvU8Q0AiJYVZBX0dH1mWIW80Avd5Xp8wZHies
	 8Iy7obh4h5HxZWK9nH5zikhkIk94z2c6DXwrHZP/TdlpyMtNBHBUb/lGl0LEEQx8G+2q5
	 pKp660Zm+LV4NBrCP084T0xdJUh9l1wopJsLbKBciDi3QYWyYusOxYYj9+rLLSnggdDgt
	 yJrz9ethjN/wALG1gLU1KUb9LouGKq8WFR5tBsx6hOdiC46tbtzhXzNWK/r82X6chrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0c5H2Hq3;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD677606A336
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 09:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD677606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0c5H2Hq3
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04ad2c46dso12360715ad.2
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 01:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549037; x=1797153837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OH8H8ldvfQ1otgIRk3X8zOh4NraoZm4FP/ti4Y30NJc=;
        b=0c5H2Hq3TdrCxsFoUBignSyaa2by/v4KaBOmfxD4BYnMmFNls8EYiW15fL5LYPRjBz
         vDT1pQrjMNN5Liy9ja06rxepAkPYKgEDJraqhNiPeWlAvYwbQyhp9vs6XkzlHT1RI6ui
         aAn+aquZfGTE1aV8Zz4CP4ymADWdDYIVF950HDL+0ODilnM/XK6tp639pmE6g9yo2cYK
         CRJwmkjVcHBFoEaznErcWt0+tRLCHYK81Ki25NLZoIbeCCV1bi99vNZ55ctGFlIe5QSa
         +8+9s/i33fLoq/4+LnlY8E+tL9VxI/RUpSdcG3+bfsByFhQY3w1TRzEiWnPCi24bC/ZE
         CPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549037; x=1797153837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OH8H8ldvfQ1otgIRk3X8zOh4NraoZm4FP/ti4Y30NJc=;
        b=CHSPJMXxqM9OFQqPBwGLxHrE8o721wJ+/6/me/qJpKoli4M33LMtEqX5nJh3Foe+So
         uAMVm7b43ePSFHcn2/6zy9x6fx9FKjVaWN7HjUyzzTIRnV1UOUkng0Qn0UOeo9ellOed
         UWrdkOad6knGSY1tR/bLcqI6u0gtc6f6XMkeibQGNoj8HK/7R8ZtieqN2sSIA1Nz9muk
         IPWqf4n8S4J4qND1F5nczix1hu+/x5kiL6AgkisxiN3fpdEirTk5i4KIgR581mvPS7aB
         xC7wjuXeH7ipj6s4oe8cDxUQx1d+l1w9jHfrpAJgIlBz3E7CmI/MiESXv0J1943GJVzF
         0d5Q==
X-Forwarded-Encrypted: i=1; AL+hErHmNaYOP9a7aPOy/4x8wrXIaa0LKAQFrfYwW++HtqfZByXrT0zAmnGv4/d6XpAA+EZ3Fw274HwJ3Clm@vger.kernel.org
X-Gm-Message-State: AB4q+uH3gQGEwZsaq0TCavarTvRQ0gRO4s7mpDh33sbiPV0lN1Ic76tE
	hiTyvMsbEHHg+4icf0oQegDk8kbk5PxSTAt03YNQpGVtQryHL7mPsYNj
X-Gm-Gg: AZFdTZfnSSn77XwmWE7h6YlRUQU4xwFLKV12Ii4nJy6k4BxLMfaa2t1QljEIjMJAqF7
	cM3H3I12t06E8DRFHGRTk78LVNDpAtkNXO0sXA3FhLC4I0kBhCDZtK8RWBj/wlc5ujHRTR+CdVt
	hQJ9vn3VicvNZ8e+nD+UeNg5MStV/X9JdDZ4pkr0c9wCQ8pYvin+8QU9Vu0ao3NC1BrZEQC57kj
	rPPQnwtDNH8mKveGgKA6pFLxFKCdnkV7rsYDwhO8lc/FGDv45Sx2YFCTfzhwrVb86UfWlU8Nnit
	E0Awf/+Kl26H+KgSmBu33yK4jRtxublHNPmXM711WGqj2MMlYzcvTfy2438WWNTXu/cROALY5+Z
	oJlirzUZUYe7SYxEBF6xbgvWO+bPjAYNZ4ZAtJMXzMWWohrx2za1fPwxbDlpnXQmRVQ3nqnS0AR
	6yl+wMMqrk0u3rlZRH8m8zAA9W5JmGsd5QvzkYNNh4/fieyCJGtTsiy7D4VOBkTvHnP0U/sEgCr
	TOooG12+t08c7KxaQqdho+ynk+A5mjkv6HeYdTGWfEwhowN1MmjObKvjd3pexGMIjPRjM9L4nuE
	9I1juUJ0n7oP602s+QmiUPxaRlcGiSv2aofCho7vRVry0nJsGbo6mrV6gPMYcIE6F/z4jQ47Sw/
	CJ6Ao1BbsPYsq4W4QNmQpwtnJ9v1pmdOoOy7krGL3ZE3KqbzDVLrnJA97pbZZ0GYZ/TUbh0ILtz
	JGvQ==
X-Received: by 2002:a17:90b:3c86:b0:3b3:fc1f:a5c4 with SMTP id 98e67ed59e1d1-3b5e06924d6mr6265030a91.20.1796549037288;
        Sun, 06 Dec 2026 01:23:57 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm4475512a91.3.2026.12.06.01.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:56 -0800 (PST)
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
Subject: [PATCH v3 5/5] gpio: mvebu: report the PWM line's own enable bit
Date: Sun,  6 Dec 2026 01:23:41 -0800
Message-ID: <20261206092341.951083-6-rosenp@gmail.com>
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

mvebu_pwm_get_state() reads GPIO_BLINK_EN and reports the PWM as
enabled if any bit in it is set.  The register has one bit per line,
so any blink bit on another line of the bank, for example one left set
by the boot loader, makes a disabled PWM read back as enabled.  The PWM
core uses get_state() to read the initial state of the PWM, so a
consumer then starts from the wrong state.

Check only the bit for this PWM's line.

Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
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

