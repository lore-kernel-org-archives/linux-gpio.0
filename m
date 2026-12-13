Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190165;
	b=prLgGdXwOf8CAU1ZDKEamp4vTZZ+CQmDV31JcBJvgQ5w/LtpSkiO8qq5mRP55gkZimlN
	 /IiqJSfSkn6I8ITqSa66FTeeHHZcLYYN9SzYes6jQx6feOvu9LsrBEFWiK57dFoYuxR/n
	 b60Hzkh8ebDM+spjYSpF1yGGaPfKQlcqE072uhQzUnb4M65txtmXBgrA+oa6guy8qQXIo
	 ZA7USShxRcedy+fkmFbaoe2Cj4372zP2i7e+9IB/I55E124pjhRAVDK12SLs/jh4bRuUH
	 69fNi7J3tU5gwWDGrfooFJqdwja5Gh2bgnc86W5BdVvVSumiZF7QaJVFcVHbfGJhsEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9gWJkEvrKop9zgEA4lqOAoLfE/tpK50w/9ANgi4n0jE=;
	b=FKFAC64Dfzto8CL5wNH4vnPtIJ/XKWy5t6GI4+46XUbWk8qmzpMkzi9EAyBiZA8rgSD5
	 HVMioRnrpBN5bsrKvBfziLCN60hufQhOslqdK6765njHHqt1e6XqlGjj+zxErzF9hBfFP
	 XY1EiKp1CI+Q07o5Fa8J8LeRUJsRW617QJqRGDww3Oob6QzuXJTZ6s5VFqu8iuReAJgZD
	 TITF+uD1OEHW/wieZu58ob1iz3w4egH5uo8Hwoaf/sfqRoz7FgVUyEbsOrK3yFkHM8SkJ
	 3t+z4lauw9fNvLGNZ5OqLjDnk7xNoTTRNX9pCW8+iJERlstIop6QqfHm1aF5BDlE3GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQQx24rV;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD89606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQQx24rV
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so31202645e9.1
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 11:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190164; x=1797794964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gWJkEvrKop9zgEA4lqOAoLfE/tpK50w/9ANgi4n0jE=;
        b=GQQx24rVBjU5PaEKnDAD0v8mzeWEx+PeRHkWdGvbOVquLxNaxYuuyk20e2X3tWuYZC
         3d7OCEc1V5pwSr++BMfixGahbWvRcqS60s7tXUEUw1f3O/sUmFfBUZ+qKWF7bZTzUDEw
         iJUk/jKZp83NwDfNi8PJ+lX6UG/FlSllh0GBfbePly4+guajUuoWXB033wQIpOyjoQqd
         wCAM7EWdGkAaDThlRDnJck+0VVdcTLx2dOW7Zau1k59HhEWk0lg1ZJCgF1bLtXVyhEC1
         QwmsoPfJ4GKR5N6ezE7kf0+73IehpIZC/U+c7o3rbPF1tnVgLhqT8isWG7/CclbGMr08
         mxeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190164; x=1797794964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9gWJkEvrKop9zgEA4lqOAoLfE/tpK50w/9ANgi4n0jE=;
        b=OwI9Kv/y7HO9EGxgmogySioKmbXS3Eu31adCsLF+Rd4MbeP4b8V2Dc5Jo5kO3IZ7iJ
         or/E0CeefQVTveZPT0DUfWurxxHW65vtA5wYcTNh5CYK712R8Yz57IcUqOLiYiCF4joT
         QPmWrvV9Fdli6JxQIzX/MvRU62tlGCRdl5H9YIFWMkI9YXYufIpCX/Z3V0jVYZ+94tbF
         duWVkPGdn34g9nbXCWhnsQuiPRHj/u5CIUOkJZoR6lEgAljGQ1aTWEO9WY7mJQj7iD1l
         5i5CG/A7Nho39yCAZKcFzPRWEiAZlAtdWWRujjb54hh+CFSR4srgPVMO1U5eDtMz6we1
         I8bA==
X-Forwarded-Encrypted: i=1; AL+hErHurvKXf/OAM+Rka3moLoU6STl2ofbEoAkoIEl0/SokCtWrQE9o8tpse6XpCHkVPN+2TfmvVq+iC2Jp@vger.kernel.org
X-Gm-Message-State: APuU4Z9yaoTEOFE9VudY48I4PbY/e3iPzOMM4R7FP4QC3wV6OSd5kGIK
	R38wAMXUpj8JsUUxvp0HJY/NKrDQDt8MyRNBcg/4qQ2oK0mov9iKKGozjY3+j5L8PFM=
X-Gm-Gg: AZFdTZcC56n01JFw7SmXiTz0KIAVfjcSSvCPOQkDo9lR2wCxqnZkh32cvfyrnxqFl+7
	65N2xDvTxRNjkO1051nibincTaHxGCg0JJX7Y6LhZSRJ+trTsNO7NXEO9Kzb9oS57/eJsRA563G
	lJSa/rFHYegvd8X73s+pkhGwBpgwdl4SWBrjVSFz4hs6O+wDqW75sBoN1ylNUmUa1sp0/R2x/AV
	Fh3fhB7hmwP93ax4ZbesSrsEJ5GlhwJCZRSTXvyCNw/eDh2PGHCX61nSVMKSH4Ek5ISzt0Lnt49
	Xn8bSQ3z0GcoYh8NucFGGUufLmzigEo7kfA8KBHj/Xv3xheBFMQw8Ep4Q0FrWQD1M0xmJcsLofX
	4u4tGxSqAIcXZMWpLT39thZUcqGgCUxUTVOaDLdO2Pllkwaaj5bpDgSHh6fAa/1KcPthOIIRBsd
	Vwcxgr0LGxzPTQCWIvdDRu2KiPhOvB5J8X3XeqaIJe5JdtSaONnP2ke4K7o9PbpZEPzOXE2oiWI
	2eK14sr6YTrruFnvCWvoACtPI4hOm1vlTnozXMy8Db5RnaCByvmPRH0Zmp7im5Y/CB1uoRh2n/D
	es+BEAsjhYVRnjrNfWxa1BhwcYodm/L+7V+mnPdaiKjn9yVEgT2UYSHSp45F1h3GEZdcp7GJz9A
	6MS+5
X-Received: by 2002:a05:600c:8283:b0:4bc:8888:bef2 with SMTP id 5b1f17b1804b1-4bc88d50b0dmr44512575e9.30.1797190163670;
        Sun, 13 Dec 2026 11:29:23 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:23 -0800 (PST)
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
Subject: [PATCH 6/6] hte: tegra194: stop GTE capture before disabling GPIO timestamping
Date: Sun, 13 Dec 2026 21:29:10 +0200
Message-ID: <20261213192910.2934104-7-eli.gavril@gmail.com>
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

tegra_hte_release() disables the GPIO's timestamping first and returns
early if that fails, as it does once the GPIO controller has been
unbound. The line then stays enabled in the GTE, which keeps
interrupting for its edges.

Stop the capture in the GTE first, then disable the GPIO's
timestamping. Forget the line and return 0 even if the GPIO step fails:
the GTE no longer captures it, and hte_ts_put() treats an error as the
line still being held, so it could never be requested again.

Fixes: 09574cca6ad6 ("hte: Add Tegra194 HTE kernel provider")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index d77588851cba..8d5a803075f9 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -695,22 +695,22 @@ static int tegra_hte_release(struct hte_chip *chip, struct hte_ts_desc *desc,
 	gs = chip->data;
 	attr = &desc->attr;
 
-	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
-		ret = gpiod_disable_hw_timestamp_ns(attr->line_data,
-						    gs->line_data[line_id].flags);
-		if (ret)
-			return ret;
+	ret = tegra_hte_en_dis_common(chip, line_id, false);
+	if (ret)
+		return ret;
 
+	/* wait for a handler that accepted a timestamp before the disable */
+	synchronize_irq(gs->hte_irq);
+
+	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
+		/* capture has stopped: forget the line even if this fails */
+		gpiod_disable_hw_timestamp_ns(attr->line_data,
+					      gs->line_data[line_id].flags);
 		gs->line_data[line_id].data = NULL;
 		gs->line_data[line_id].flags = 0;
 	}
 
-	ret = tegra_hte_en_dis_common(chip, line_id, false);
-	/* wait for a handler that accepted a timestamp before the disable */
-	if (!ret)
-		synchronize_irq(gs->hte_irq);
-
-	return ret;
+	return 0;
 }
 
 static int tegra_hte_clk_src_info(struct hte_chip *chip,
-- 
2.43.0

