Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190163;
	b=4Te8PsBnJiBWRBcMl1YTA8kQKjr4XkeUINuYV/1uKUeba8CeUh4sX/iGNCKUmRzFayW3
	 cQaYzfe8QKHGxhzKY9wf+RWTx9PuPVDdamoGg1s76zVcl+5vKMJwwRIaOM9/cyWzi0XRe
	 BypCSDrYPOclKcSiujBP62NdgNVPIZHP6h/6DsmGQMKV71QkUDJtzDqDsuGZJH5a9T3Gu
	 7Zd71C7WMSOo2ChqrKGTNJom8MVuFQfq/rLgp39UGQQcOFxn3LAx8VlsBFe5mX9r8TDfX
	 ojlC/uZRsr5QoXsAzOvPUUX+5wuRLOspgEZH1sNhkGzk0q25XpoTgZAhypLbih4eubw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lbVASZAWACG7tc58QBWWr9X0hOFP3SRMiKvz5q6PuBg=;
	b=cfhi9neYxKQfKIfwV0I4m/GY4vMqMRXtCTokOqfTQHbR+rtYl5zWebOgDfui149/O/TA
	 tcStuKrGglrpg2O9Z6resZbl4qDId38HxnbqPvTbDWEVRN1j3FkhTXv2Dfp17AOWK5CpZ
	 LIeYsud4E7ADZo1gnxULJcz6t3PsAujAi52vpsuS2qO71SUNnBX1RQRJQ3m0P0ciiIoVr
	 zDWaUYfcsAgfcZky3vrmI/rX/KbcSkoYsYRtQ/YISTonCeb8CXiGUx5hrFKN7hQ2f8URZ
	 Ifpd2Kx9DRfGr/3V9wx4S6lusqr36GXo9sfGeiFFdQtPZvSG7aInlCsbKg1nXv0WsqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTy0SrbP;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE80606A32C
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FE80606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTy0SrbP
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so8793065e9.0
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 11:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190162; x=1797794962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lbVASZAWACG7tc58QBWWr9X0hOFP3SRMiKvz5q6PuBg=;
        b=oTy0SrbPuYEXbsW6BzKiHxEmn36jmC4HliWyPKQ4cp88sKjF8PAwi/51rLov6y4uWP
         LlD5nWAQ/8xM7tM7lZyrN4kIT3jCE5VKXOtI7blaVQSCAobC+f6DqlI3EhK/Q7ogvd9C
         nYG3NXe3c963+R3p770x56hfqv2SDe/21XIBMDe1eW2N3qswjHS2DOB9VRFDjX2oBmHL
         LdFdmWwxIOk+HHy3ja3tMSY0bVWE9vmI6sGL6YdZBXCIpg/fZ/Z19sycTs5MVvfIc9VQ
         uSlHUQzeiLUNR3WWO0yntbFLvxvS95SNeC+g3ID/I8u7SLxtH78B5UKoDzZzcd05RSCA
         RgZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190162; x=1797794962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbVASZAWACG7tc58QBWWr9X0hOFP3SRMiKvz5q6PuBg=;
        b=nroEXJL0guhhXHUL3M9nec+QtHGxi75rmmBDAE5MJPLcB59p+rIMAq+hDfAMNI53lH
         aGNA5zFuvJP1FJzJM1w+NCq3gAbULI0bShVZSZnthieX9Vs6zRN6jV6cvaHUewvnGPGb
         XcfBuoCA1/MjILN3IvdS3Vl839gsREXSmWcNtG50J+i7999izcma+kgV/NS7auU7bBkh
         enMKUftwZCiO3EHLjJz+S1MJO6hC7uG2GTvol8kLfDey9uyNWoJ2L1ERz1Pvt7a3DFGx
         9/IUslqYdHxDxckXgyPPFCQ5WFaNgepv7TZZWr8AHQp2IAPCMZuAPVsnNVB80rikYs99
         f8wA==
X-Forwarded-Encrypted: i=1; AL+hErEX12ehpVzX7OGMaQby1QFl/pcPvsOP1Brp09YtREAcH3oylzV3xBz/MdAHHFyElixUWBJmOS/T0ekw@vger.kernel.org
X-Gm-Message-State: APuU4Z/BL9+fgHRSHWatIXpQzK4lfV7xZZnOJ4Ql+q9FHcygq27x4m6U
	fAIXfYvGzAm92e+5AuNwqCScgzSkrE0AUAU0ZVE55CGRt/nRVTjyeJ8A
X-Gm-Gg: AZFdTZckgc2kjUdBdygHgzhYyn9S9qANkoUZ1eXbMdxX0Pn4tcSR4zEhILpsS+knvhx
	m/Oibm26ikX75KXHVCSZD/j/i4X2Exk2dkHZiE0vkpGKTB7ZjsdWplnMbc6SpwIgKxNNLvRgiow
	MrEZOkkwdr5TYG1MJ/xw3LTyrPtgfCZE2N9DcH0v7zIixOjvOYTBsYwtfBZd0+2Tr1txWT7kBFq
	EV1+e6pTrQ7+5yRZlHRe48nyzD68yCtkVaoB+Zyd9SYLSzBXgEW9QhFmJ2RWiG9JPIgbgxBxRkx
	ajdA4DWF36O93sbh75tn3WBLudazN1K9R9+4gn8DTOpHQoiSU8boRjKx+LvFc/K1Yo2odfzNDTG
	xCXsMiO2w8OTJhRPHKBPpd2l6nCfeB58xxgy6iCmfZ0UKe7kZFWuMz0bNvG+t4VaHXZUz6LDQPi
	/daozLHRpjTgfvyvDxMTyvtJ9cHBV8S2RYkClB7uhdvt5ED+d4BLfovyaC1F1Qvm6Rroui+Ho95
	oWkvvshAt7Ijnz941EjC5w4QCuqCtaQ2tJEM5CR0YnQfvuJfBjZGqQoyWfQEVFnvloSprs2u1St
	tIgTybp7/lowIH6WJDTiqH3y78VI5PdfEVkl+rrmXmb8zFKhH5c72EcxJFiHeZF7qRSselR62Kt
	SVqwU
X-Received: by 2002:a05:600c:4f16:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bc35079073mr93440225e9.31.1797190161982;
        Sun, 13 Dec 2026 11:29:21 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:21 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kent Gibson <warthog618@gmail.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Josh Lafleur <josh.lafleur@outlook.com>,
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH 5/6] gpio: tegra186: clear the trigger bits before enabling timestamping
Date: Sun, 13 Dec 2026 21:29:09 +0200
Message-ID: <20261213192910.2934104-6-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213192910.2934104-1-eli.gavril@gmail.com>
References: <20261213192910.2934104-1-eli.gavril@gmail.com>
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

tegra186_gpio_en_hw_ts() adds its trigger type and level bits to the
line's configuration without clearing the ones already there. Freeing
an interrupt masks it but leaves its trigger bits in place. If the line
earlier had an interrupt on both edges, for example, later requests for
rising-edge timestamps also get falling edges.

Clear them first, as tegra186_irq_set_type() does. A request that
selects neither edge leaves the trigger bits untouched, since they
may belong to an interrupt on the line.

Fixes: 10e4afd6cc4b ("gpio: tegra186: Add HTE support")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/gpio/gpio-tegra186.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpio/gpio-tegra186.c b/drivers/gpio/gpio-tegra186.c
index 6ee18b150b5c..1c005bd738ac 100644
--- a/drivers/gpio/gpio-tegra186.c
+++ b/drivers/gpio/gpio-tegra186.c
@@ -345,6 +345,11 @@ static int tegra186_gpio_en_hw_ts(struct gpio_chip *gc, u32 offset,
 		return -EINVAL;
 
 	value = readl(base + TEGRA186_GPIO_ENABLE_CONFIG);
+	/* neither edge: the trigger bits may belong to an IRQ on the line */
+	if (flags & (HTE_RISING_EDGE_TS | HTE_FALLING_EDGE_TS)) {
+		value &= ~TEGRA186_GPIO_ENABLE_CONFIG_TRIGGER_TYPE_MASK;
+		value &= ~TEGRA186_GPIO_ENABLE_CONFIG_TRIGGER_LEVEL;
+	}
 	value |= TEGRA186_GPIO_ENABLE_CONFIG_TIMESTAMP_FUNC;
 
 	if (flags == HTE_BOTH_EDGES) {
-- 
2.43.0

