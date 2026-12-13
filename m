Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190160;
	b=GmLcjnKcCQPUOqs+xuymLUmUs/oV5plzSaQ0dyTQqFlZplPYTH41DyfYDSQvJObJBdw4
	 mSjLfsHCIGdJuVVxZj9gMbMNMCDucdZk4y2UNS9fsQCf4rEBUmUJc/rkEHyKcLTaFmLFb
	 1dJRcoPoPB8fc9BqebzAfY7OMvN0tW29ZTp02e23e4qQ1ls2/7qIxE8X+ggDFRP9sJ8Nu
	 j7jpQ6eTZ09U8EwW7Tp9hOP4rlfmZKeuEjiov5zLMp1XfcgMiAoRIyWlrLapYeRD8YXlW
	 zbJ5nT2melzYwn0RHgmXsLIwa6mBD5gHLBlUXl6DFp76pdydsOOvht1Q/cxlREGrCkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YyWLdIcm6k+KSxcUcKdIerq5UxCWjgyB4ywjwOHlQ/I=;
	b=1VmgUGg3iZMbFqmTi3kP57TmDCNOLUI5nO4RuKlFLs7UexitVfrpmhRCijgrUJ0WGAfX
	 wkA7LA+H+9LgBNhluEaHYZeMLgnBmhrSYFzkbUehtJS3i33iEjSqKMi+XFw5Nyv2+mJJn
	 lWcLNQWIRq2nj4Ge/gPgIDyyDS/6wu5qO6DDeRr8G+CYwec2h0olyLUZRo4NarzXF/mpK
	 r14hzpHLBQvHt2i3Z0Sra9k0QNccnk0/4PlpLOmNrkcZnvP/KASmZUfgvZbOOJzlFHhZG
	 jiB4WgDGkOII4cbnIkK7tvUHp02h1/23Is1TI2WUuUJaKex9ChiwQVeSgZz/Manbw5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyEWqWbS;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A31606A32C
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A31606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyEWqWbS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so26116915e9.3
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 11:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190159; x=1797794959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyWLdIcm6k+KSxcUcKdIerq5UxCWjgyB4ywjwOHlQ/I=;
        b=OyEWqWbSFKRwaKQxJd5fdqVPCbzvOKmJ4+1fmwtBQ9mZwv/XfVbl3g3llJlsqpMZqQ
         3Y1LtrjS1dQyp96IgJClFAWJ4qjsxu6j7ek2A8/5P5dwziSx3edKpTOEOYPX9kooloyK
         FTKHEw/Tu0FcU9/43mRDMnB1SLhxG9LgVbIPTl9LhsRVAECiE43rfENUnlkAg+/jQ1xD
         NqFvRETmGrZpnAaAnvZrALKsfUyZFNFX+jq6MKeiYSm+VT2XcY+nvPXMs5kWcHaP3s75
         NIxuOTXjUTnHOUEpeDWHjBbmKSXa2nrDkxYGINS9VPjHIeXNX+SGZX/fKSheqgkcXT4e
         uFCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190159; x=1797794959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YyWLdIcm6k+KSxcUcKdIerq5UxCWjgyB4ywjwOHlQ/I=;
        b=URl54qHrd7DUkA5hUKbGlBgdqYPSrJZXvNTL/ikBUa2//NFsS/obcQNNQuzWHo5Lc8
         j32u1yfr8IKZnZvBcp+7Kgw83rMZOT8TwmXucR1BXBaMdggEn8pS2mNf2h/y4MY6nN0r
         l0KZg+mH9z7BA35d3e/xTdEwgaBkblPLud4UElH985Xi2sUytZiBMC7/8KehB0aSKl8J
         zcHwx1vqYNpY9hrfF4tSMVFbGTu1/bIas+b3vPkz9ano7UGQPG6jktvBIbQ1Kifogesy
         DvyfqHgfdak2AqRuGbXZSk56FSEwTMJOXXbtz2gZWJUSWPyzzKsnkEZNmlsGmnTTBxZF
         8swQ==
X-Forwarded-Encrypted: i=1; AL+hErFdtwsh9h/utMm56b9lR9PHa9vG++ppHztLGJ5gqCi/o6s2QtY6hI5mZZP7BrF2yWMhsjYGt+MeJBab@vger.kernel.org
X-Gm-Message-State: APuU4Z+SYdIAPXsd5PVcXPepVI6b+VfLczPnYRisCRL6XsTteLlDMPJn
	kUZwHsuToRvSoSUYoZvTzcJZTPCi0Lr2r4/ctMPJu4XUVuy9RdRXWG5N
X-Gm-Gg: AZFdTZeLc1FZ2f8UVJ6l0FeThVMg1a7oU8Gwu9YUr0LTbQmfPJ4ctE0MwFUP1FiZeBa
	vlQ2smxIoDwDgf3UCD0fK9a0Ge27C9r7QsvG6/v2uaeM+UFsXiGdVv135YRm0l/4Z6WMtL4aDYM
	5NJlWWMb1hnYlykPR6K6KCeT2AIbYTII0py076PTKgUNjTmKIlwpcJdpR2hr81pBb9TLFP0He05
	4geeXHxb8t33qV5bH+3gMqstDW+whGrADNNxKLcmsdlZ3FxMp507wOAT+0OB6N4EW2Muby7PfgS
	9E8JnzsiQ6ouaGKIPv+E8pcWkfWHkXvK8vB2e02osEAkeUMt7xUUQwDcmwxZU1qkcerWMzdrBXL
	zlIYXsKISmYPg1kwAIRG/M0GxaNIw911BFg8DFN5ZX3zVUBnGW7MWtyMw4gsq+lN8GXQft8kk3k
	ThtFuwqBZvC3nslpUGzMAMm2NgZXZG2ZlgsvpgsAhIaI6eXo1aPRbu7L7781dpuBZ09CeXv0TIe
	s2UUuY/Ik/JeDttSaF2XwfkiVWKmYTFdASHFrOohxR3zlKJXg2OfLoGVs5FDPuakhu8YxiE9I/l
	eIZld2RgLpI04JAHhSrNQaP4JwC3CbpN8c9ERbCUGOBXqjlOPFTBrq5UA5NGo2HrURsyNECVZYU
	7XOOP
X-Received: by 2002:a05:600c:4e86:b0:4bd:8168:eda2 with SMTP id 5b1f17b1804b1-4bd8168ef91mr23557955e9.12.1797190158686;
        Sun, 13 Dec 2026 11:29:18 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:18 -0800 (PST)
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
Subject: [PATCH 3/6] hte: tegra194: drop timestamps captured before a GPIO line is enabled
Date: Sun, 13 Dec 2026 21:29:07 +0200
Message-ID: <20261213192910.2934104-4-eli.gavril@gmail.com>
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

Enabling or disabling timestamping of a GPIO line can make the GTE
capture a timestamp although the line did not change. The consumer
can see it as an edge, possibly after the line has been requested again.

Drop these timestamps. From the start of a disable until the line is
enabled again, drop all of its timestamps; after an enable, drop those
captured until just after it has taken effect. When a line is released,
also wait for any running GTE interrupt handler to finish, so that it
cannot deliver a timestamp it accepted before the disable.

Fixes: 09574cca6ad6 ("hte: Add Tegra194 HTE kernel provider")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index dea5f9e79005..d77588851cba 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -17,6 +17,7 @@
 #include <linux/uaccess.h>
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
+#include <clocksource/arm_arch_timer.h>
 
 #define HTE_SUSPEND	0
 
@@ -114,6 +115,7 @@ struct tegra_hte_line_mapped {
 struct tegra_hte_line_data {
 	unsigned long flags;
 	void *data;
+	u64 en_tsc;
 };
 
 struct tegra_hte_data {
@@ -609,7 +611,23 @@ static int tegra_hte_en_dis_common(struct hte_chip *chip, u32 line_id, bool en)
 		val = val | (1 << line_bit);
 	else
 		val = val & (~(1 << line_bit));
+	/*
+	 * Writing to the enable register can make the GTE capture a timestamp
+	 * for the line. tegra_hte_read_fifo() drops timestamps <= en_tsc, so
+	 * U64_MAX drops all of them until an enable sets the cutoff below.
+	 */
+	if (gs->line_data)
+		WRITE_ONCE(gs->line_data[line_id].en_tsc, U64_MAX);
 	tegra_hte_writel(gs, reg, val);
+	if (en && gs->line_data) {
+		/*
+		 * Flush the write to the GTE, then take the cutoff from the
+		 * system counter, which the GTE timestamps with.
+		 */
+		tegra_hte_readl(gs, reg);
+		WRITE_ONCE(gs->line_data[line_id].en_tsc,
+			   arch_timer_read_counter());
+	}
 
 	spin_unlock(&gs->sl[slice].s_lock);
 
@@ -687,7 +705,12 @@ static int tegra_hte_release(struct hte_chip *chip, struct hte_ts_desc *desc,
 		gs->line_data[line_id].flags = 0;
 	}
 
-	return tegra_hte_en_dis_common(chip, line_id, false);
+	ret = tegra_hte_en_dis_common(chip, line_id, false);
+	/* wait for a handler that accepted a timestamp before the disable */
+	if (!ret)
+		synchronize_irq(gs->hte_irq);
+
+	return ret;
 }
 
 static int tegra_hte_clk_src_info(struct hte_chip *chip,
@@ -742,10 +765,13 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 		while (acv) {
 			bit_index = __builtin_ctz(acv);
 			line_id = bit_index + (slice << 5);
+			acv &= ~BIT(bit_index);
+			if (gs->line_data &&
+			    tsc <= READ_ONCE(gs->line_data[line_id].en_tsc))
+				continue;
 			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
 			hte_push_ts_ns(gs->chip, line_id, &el);
-			acv &= ~BIT(bit_index);
 		}
 		tegra_hte_writel(gs, HTE_TECMD, HTE_TECMD_CMD_POP);
 	}
-- 
2.43.0

