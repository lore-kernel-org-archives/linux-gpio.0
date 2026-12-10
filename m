Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867107;
	b=eykA0T4UeUqXJwcNwblDp0LJEurOVHa3Za4PdMLYsSoVh5FvaBfR9ljl6tJReHzvKSAy
	 GyT+EFEyXcGQ4Zi7WHRlaG43k37We6pGmWO2VflMuR3tM8l5TDTPUI/Jk3xLpnvC52j4z
	 QnFZKhvwcO91COFVwbwFVUrH3p+BxVClZztc/h0lnqSLHNkLca2Y8zE95aWlxBqeSSA92
	 5oSi5x5QgBWJrovY2W8Qj+LDPoFrd+5OD8PZ59ThbssEauu9J/sL5Df2w6yQ2/7u0jm+z
	 rHEfyyVWZ6hxku1W1R+Znw/ei6bXsmyHBsMmeQWU4Tl6YIKK2a9+0NwigktsQbIJclA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mmVdB3LSvDE9Khdxt+ZS3saqyMxy9P0w6iG5ox15+Ao=;
	b=WcweW2bDoKzma30SPIe+e2XoLyrcBRC4IYOhRr9Hk/YjnVcpewZ5MLPIzC9VwBATBGem
	 LVdNQ+uuHoQBtloIyQUEZhJuHnMJdC6ym78xtwxq1Li0Ga+9LA97KCVRyz80AqED9SnPR
	 k47DK5FcozGwSQd6M7b4camD7VTgWxZ1uWugQCy76kS1JURAeKdwvAIF8BIro0ixhsTPS
	 pCgvKhg+ULuq5cYinSem8QIvWyhKRd4NI4ufKllDI0Tw7lBptysGlq4EYMqnhfgBYjx+K
	 gnpDnwWKqhwPREvb0BiRj4Pt9sgSD1cJYf2qkOd7R0NjZc2/aS9TM0B8Vpkjq4GupGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8yPwPze;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C31606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 01:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8yPwPze
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so990466a12.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 17:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796867106; x=1797471906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmVdB3LSvDE9Khdxt+ZS3saqyMxy9P0w6iG5ox15+Ao=;
        b=u8yPwPzeXU/WFN32w1rfEm0I+A9ervwnCqqyFzBh20ZcyPZvRqKpJBWImMSFR74FRQ
         68i14XFzWgSeiBMuOaBpWcg7h5vOvFffHj58TrAbNFLHTqbRRu+LfuODrvcSS5Zypm/+
         Fsodz2kfL2pdyMOSVu3sv4QpG/8JwDN9jHv15wykKC3zFr1P6RqDjsCvWhLmk+j83714
         tEJ/RYdzKTgqiRo1wzRjmOnfVxQCReuH2P9SofbJN/Xy14He2DyAQ1bEs0QaPNDC0mMR
         gykMY8iMChftRho/yLHEeY8E5PoKU9mHpb5iZosKxmN3oT+nd8h8MfzSK6aZ4soL6Z/Z
         4KOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867106; x=1797471906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mmVdB3LSvDE9Khdxt+ZS3saqyMxy9P0w6iG5ox15+Ao=;
        b=SgCABgOZPn0FhRknKIZvUz28ywD3/ru7mPl15VnJURCZc6ABHEtO06MaIpA+capwTT
         Ju0i+f5RugHQr0os2o/525eUjXlLLwsu/HmgzaZ3M3vBcMepeeBeTW+c+yHBva/YzL54
         YZOaN5Bl+W7NQP1Zf+UKBYiw0hpqWNM8e3rM//5BGpkiTWPiYfMSP4st9h2C2Dq7LKV2
         qL3Z2EWZI1VcJqYTvzgxMno20LK209px1YNVAP1EpAHXY6eBSiKNHTYAaCzb9czorpme
         lH8DjrNLB1qzv5QvWcj1NwWsPPZdJqQNPG1HhIu1T3mMgnZBXn1DXaCGnS2RJK7iN+hc
         0ixw==
X-Forwarded-Encrypted: i=1; AL+hErEnxxJsVM5gt1re7O6byFdBuXAeKUNkOEfihsaVM/J6kKN9a00DWDOhTB0Ym5Rntwnz+vWICswfwLO9@vger.kernel.org
X-Gm-Message-State: AB4q+uE7QSiGFeSqPGHR4470uJxnBzzzQmeEURdO7bC4J32QCNndJR0U
	NoC4Wyz8EmQjFgA3CCRAhEigfYtKMvdCCgDMCWSrKavJaY2rM1zw8vEQ
X-Gm-Gg: AZFdTZfyPDSqmG24nr3+puWDy7loEm8hzwj6x2H/AUcUE5qFagSyP6gTTok82a9Z8rW
	p5doweEACkA4eKAVTcb+EVfndqxPrB3eUEisVIuquaWdCHc0FSKHrgdxUSjKvomnvsZBzYxLJdE
	JI0LcRnvNXYU/CDfZUqhsXcj+3syWjbmgsntV6G3+OdiQDLIWVPaVMpYHYTMQl0Mqd1fkkFV6YO
	fndj9WIk9hbwlgDNeCy8CDEkuU/poXzBqCsZHYjJ8AQ/Qy+fH8Y75CAtGHv9RQoDuHRdQcRdvZQ
	j/k48XrT3/kdCiBldqWnQyUIkAtMjkYxmAlUD+GcPYZH6a7PXmJiC0MUMX+aEZSytszCo/eUu0O
	8hfNkBZH5+zI0tfjxJ/kFCk6JKpGQRzjz7DAS44ydQ4G1xO5nMR5hJ8z6ZkPipgrEwL5znHVbH0
	S7nLk8AmUoRrF0gPhoO4/Y+qSCnWc04U4auH0atBPkEYl5HkY00q3yDipL5xPZhrtmHUqQWAjqT
	Q0vq6qbOhiZHpKw/fb5HPRaUbtcS4fQFh49FHtpiqlPKwtEEEKGt8Q2mM+RSC6rwPpybWjDk/f5
	w7WX4VAkdVLJSAc2u6HletWSBT/f016vU5A37G5cdkAa5JGRc7IbRe7daDhbVra+Avn/MJ9qHna
	WfNbb+VDjNCn3o8DZmubaQnwM8+jkjWoW1YmpDRagjjPfcmMEwDB1cxWFfUOhdgeV4BI5l9FYg7
	RRfh2A9WTM9QnalwFsNgbFLVI=
X-Received: by 2002:a17:90b:6cf:b0:3ab:be66:ddbe with SMTP id 98e67ed59e1d1-3b86f5050d7mr4676647a91.28.1796867106530;
        Wed, 09 Dec 2026 17:45:06 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm1475462a91.13.2026.12.09.17.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:45:06 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org
Subject: [PATCH 1/2] gpio: mvebu: report the PWM polarity in .get_state()
Date: Wed,  9 Dec 2026 17:45:00 -0800
Message-ID: <20261210014501.22418-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210014501.22418-1-rosenp@gmail.com>
References: <20261210014501.22418-1-rosenp@gmail.com>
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

mvebu_pwm_get_state() fills in the period, duty cycle and enable state
but never sets state->polarity, so callers that do not clear the state
first read whatever their stack held. The "actual configuration" line
in /sys/kernel/debug/pwm is one of them and shows the PWMs with inverse
polarity, while the hardware only generates normal polarity output and
mvebu_pwm_apply() rejects anything else.

Report PWM_POLARITY_NORMAL.

Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index bfe4721eaa9a..0757a784b3a5 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -721,6 +721,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 
 	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset, &u);
 	state->enabled = !!(u & BIT(pwm->hwpwm));
+	state->polarity = PWM_POLARITY_NORMAL;
 
 	spin_unlock_irqrestore(&mvpwm->lock, flags);
 
-- 
2.56.1

