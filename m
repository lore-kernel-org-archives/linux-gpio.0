Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136992;
	b=zOPaC70G/viU6FV5oPKZfJbGlivrFO+aXwl30Y5pGF3DNCP2h3I0nvsSYVqWcJaj3mGa
	 tNTuvwTBq3JUxPuTYry0xpvTpLrcP+M0utBvBK8y/ZXvrOpbMOccrHrh988Lpp7x/HTau
	 Ginl89wUfRYkkCt3bFjM4LvRQn2plFR49LhdiTMqf820WOGoQSGUgvws9babIdm3X7b1v
	 faObNGrLDRbm/nCvxALDNyksFOElMuG1UNQNYnpJzFe9R6bl+Ph6KrDIkBby3HLHluDrD
	 Xwm+I+9RO6ONyEQZNJs4DHtaBnoWy+VlxvD6IDUlSymR/y+BCaDPtEg10gaTcwhK5ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=snZaFHFLR8vMphm6XP+rdNcjSqHjJdSz6C18KLhm50U=;
	b=g7V9E4hRefsg7fK088EkpqD1RmN3WR63MycWstg4b3M1unuuMuU/k2UDrKdV1gd3QcMv
	 IGWvVygDnkoG5iBXHnseeO3AukPZbNmCg3A8h0pmGap9neQsvsu2Nn5njuAjWwOMuTY5M
	 Q44QfjIdIQ2enQhVQQIZFzxyy3PKkD9+9EVIGeEpjLLiHPQFI6zHwx5pG35UZUgDyWI8U
	 755mZ+ZfFxsP9jzRK+uL9SPVeMf5S6n+S446guqK/TfYaAnjYtTxBp9oHUB4KVlHz+qIy
	 YXmYQo/I9q+AwbkCN8kbSfyp1w7S11/IbOK+076fHd7xCXXmmip7vKyRMublRjA2EyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3xE1cfr;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B53606A320
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 14:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B53606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3xE1cfr
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f02ee04378so92245775ad.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 06:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796136991; x=1796741791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=snZaFHFLR8vMphm6XP+rdNcjSqHjJdSz6C18KLhm50U=;
        b=z3xE1cfrgdxuI++vNbzBFtsPC8xQYoTXv+7u8APAamlYht8fKGqoj0lV7193EagxsR
         kf5m7Aw4876xiSq+NrQo/fK9/bAvg49Hs7kdHowPL4we+N9aI9w0lgcEYJrAcF1HW23J
         iRtAHi4R+MlVGz3oqO7xzR0coNmacitnaX1YSl0GMavvmORf7H6zEXB0n2Psh2wzRKBy
         36eU8cNLAOK5Y0jK9ChcgEwmKEwUg0R/q0I6KBBJS+d90o+EVqVi+gEHKnutEVcg96gT
         jffPeQ3tjFKqdqvxEcXx4Wlm8LLp+jNk2uWsyI0tS1uj8ipOGO94AXmLVtU1ulWHfCi0
         UUqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136991; x=1796741791;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=snZaFHFLR8vMphm6XP+rdNcjSqHjJdSz6C18KLhm50U=;
        b=aCdWIx2ATzeYVzkCG7st5+mwX71eSAXnN9IzD+YE8Av9Q+uF85yFWvacM5wtDv2Az3
         OATU/pk3ddEX6ftY4Ih0wKbhyTPu7vHVDhxT/SsuhdB56dOwXHCk1eFDQBIBgUmJYK1t
         k8x3I6YoHgvftI1bgZnpj40W5mcU3Wq3PgfCdymMUfhBv7WYIGnMoKcIH+DaQY87nqHg
         ebvRSqnbxXoKhBZIZGVsGfg6jPFVJs9+Gf+UKXHcieCczhshnTMiyN7EInnswcmdZAsF
         EE6k5cWYlk939KyAyzTD9pO8lJj3UuLLRkSoVpVNvqK5BBOBB1fosXdiJcNPrS7zmbvA
         HrlA==
X-Forwarded-Encrypted: i=1; AL+hErEa3qxw+kk+N6UJzrlDE0AwTdpdQ6uRgEjFu1//NIv95EDw9RjnbHTBOolqhMgRaDK8kdBcOoygArD9@vger.kernel.org
X-Gm-Message-State: APuU4Z/V2aIaT2SI9VslFnpiIEtjoPZEavSp00KHF5c50gY3JXWzMrQk
	wlx/tfkOve97tSDbk8jGQNfTDaZuiiNu97Jh7euF1EtsAnmsfnta793Z
X-Gm-Gg: AZFdTZddTIaTekKqzvD+/BHyLQqk4lOSvfB3r5CEp8gAcrDRzA/rYErnCe8WcbJATBW
	llHJ0vDa6LkO+q07PNaIdyVrSGtpRJyLWzrdtrWGUwo+jircx0unZRhJ7ztSgWr9ZhxcvLfYagn
	cn5BGX7szClNSX3kIfOdyzG6cGk5oo+cFYi0JW/m+WIVSXFCH5AvQN+aTl255nF39n93Ue9dIN0
	HwFOmgD2A7w4/0FPZ9oUOz9KGeFl2z5Z8FuUob+48BTENK9k5cEE/IecvbLKo1Puzh1SIhQ0WJl
	UwuMEVva9qTpN+E+gR63uW5Otpe5nOrY2BZ8MUJEl38wbN9TgGvE1CaWkvt17+v3PwZFOF3WM2w
	xe5zYSXA8GpVZQnbMv1EJyEWY0SSKkB9Du+1+9tq5U8MXErnC9oOzmHxBYn2/TrVwlMK/QfIyM3
	AYzn3yFjeaXlixMyxKQmKxca3Oqx5dNgyJjQaxt7TtQg0WwBuz3lH8DOE1W7v3E40Xe+Ak+CkNA
	mLbJtZ7kbkcGzzaXCt+htEmtsoWTRFEbXVrdKTi6bgh/2xi8ZkwwfzOKDeKI+4f8E62IGxD+vga
	YAFdF8QbKgNJLAWzVZ6iQnd4LulJdP9aK7d3TAajX2tXNViR31V8SZsz0EtxVVsD2pm+xVBV1w=
	=
X-Received: by 2002:a17:903:2a86:b0:2f0:4168:fb28 with SMTP id d9443c01a7336-2f04168fde0mr497994165ad.27.1796136991362;
        Tue, 01 Dec 2026 06:56:31 -0800 (PST)
Received: from localhost.localdomain ([103.214.60.171])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm128737935ad.49.2026.12.01.06.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:56:30 -0800 (PST)
From: Vikrant Yadav <vikrantyadav4802@gmail.com>
To: lorenzo@kernel.org,
	linusw@kernel.org
Cc: angelogioacchino.delregno@collabora.com,
	benjamin.larsson@genexis.eu,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	Vikrant Yadav <vikrantyadav4802@gmail.com>
Subject: [PATCH] pinctrl: airoha: fix parent IRQ vs gpiochip registration order
Date: Tue,  1 Dec 2026 20:26:24 +0530
Message-Id: <20261201145624.30092-1-vikrantyadav4802@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The parent IRQ was requested before devm_gpiochip_add_data(). devm
releases resources in reverse order, so on unbind gpiochip_remove()
tore down the IRQ domain while the (shared) parent IRQ handler was
still registered. A late interrupt could then call
generic_handle_domain_irq() with a NULL domain.

Register the gpiochip first and request the parent IRQ afterwards, so
the IRQ is freed before the domain is removed.

Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>
---
 drivers/pinctrl/airoha/pinctrl-airoha.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/airoha/pinctrl-airoha.c b/drivers/pinctrl/airoha/pinctrl-airoha.c
index 32d4af044ae1..4a0d31a6e08c 100644
--- a/drivers/pinctrl/airoha/pinctrl-airoha.c
+++ b/drivers/pinctrl/airoha/pinctrl-airoha.c
@@ -390,12 +390,17 @@ static int airoha_pinctrl_add_gpiochip(struct airoha_pinctrl *pinctrl,
 	if (irq < 0)
 		return irq;
 
-	err = devm_request_irq(dev, irq, airoha_irq_handler, IRQF_SHARED,
-				dev_name(dev), pinctrl);
+	/*
+	 * Register the gpiochip (and thus the IRQ domain) before requesting
+	 * the parent IRQ. devm unwinds in reverse order, so free_irq() runs
+	 * before gpiochip_remove() and the handler never sees a missing domain.
+	 */
+	err = devm_gpiochip_add_data(dev, gc, pinctrl);
 	if (err)
 		return err;
 
-	return devm_gpiochip_add_data(dev, gc, pinctrl);
+	return devm_request_irq(dev, irq, airoha_irq_handler, IRQF_SHARED,
+				dev_name(dev), pinctrl);
 }
 
 /* pinmux callbacks */
-- 
2.34.1

