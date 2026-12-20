Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806512;
	b=ka1SEkDs+phEKWwWe6HtFu2bbcOFg8R+89lgCyaaT0RjdK8fb7trlTlfniLU5YfYneiZ
	 eZI3hvNkG9o/ygv0IKJs9aR3NRKKDWf8MOpd6/LgDaWxg9hvBKFXM20eEkqqpxS62GQTB
	 gGT1sEv+VBlkulyStrs+S9ZYthyazL+VEk3LgcPWo0tYuBei4U1I67d8GWpzSqGxm3F/1
	 yV3ZBtE+8ps3S8QaSVnsBrv2fc3fyJNRZb6JqZce5gdQtDWtbkiC/SqwSkqHf6PWyEuUP
	 91pWAcIEgOxve6SO4JYCNpSdaRsyS7+eKNDq1liXTOGYgd7c5hNuFjAaKZ9dummuCJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CB3lq63gjF4hyPn+z3nrwNo0PKSJpA/pMBcLjBlAbA4=;
	b=RW2ujYM2zU5sYNtYrznbjhFlJrxophzqDFNYrc6k+Zdi43eZK0vP2clFoKvf8dIOhJhw
	 32T4nTXiwGyLXvP6tSiu6CglVYZPynrHPWyeyVcgNX3dBnbDmpMQzU+s0sEsC6AIB/iQo
	 JaC2RbaCNo6hRYSaFa7MgunFXoB/+0tE+6s+5PEmrwpFXkn93xVZWX21xGt9migkLxn+Y
	 6oynYUJe9NpEXUvg2QZRSusBfeGuwJez+gqanxj3PG16PoyDAX5d4dvTP8JC32hJyvBTf
	 SlGKDZBm7u4ri0oLO3YOkdY/RScY3ufYg1Hwfs5ljTgrnE8FTDEsiDlHFRRWiJBcJsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQ1Ybp+q;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E1EC5606A6A2
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1EC5606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQ1Ybp+q
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce41378f809so1619296a12.1
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 14:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797806507; x=1798411307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CB3lq63gjF4hyPn+z3nrwNo0PKSJpA/pMBcLjBlAbA4=;
        b=PQ1Ybp+qnTM7QXGzYTz0g4y6cwrfIRqEsRn+FkPU73tunAhAxNEBe6kkZOPDV8WMyK
         pBWZSf6fvemEr/Xz6Slqqzff3Rk+sDfWNB4xPoEtf2rGNmaMp+YvOn5nG+q9oHOVwF3I
         YzU61hue1IQ6Qt5GXdmMWkomL1jCdAixFCtA1lorlvlj4BeKa1kk4gxO6WKUeZqpWJj1
         m+FfbB4nfRe1363Szoerony2oaTWrTIiqTAesm/i2D8rloyAm5ASVSaY6b9jIUFO9+m1
         zMvGadbXniaA6gj5fTu6M7XyVTgkmL86g0DBS1KCmlBNe6u+aLK3HflLhyVpSYXldWpS
         0G1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797806507; x=1798411307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CB3lq63gjF4hyPn+z3nrwNo0PKSJpA/pMBcLjBlAbA4=;
        b=qsViK5aInYbL09L9EjbjBVc0HcJ7pn6rUrlPKaq35HXVc80g4Csu9p2iyKj1VIId5b
         fMDj2hNANfiSad4ANRE2JwbziEHvvVwr/i4mSFtbQVhECcGvzwR6QrM7rrHNr/+Oz0Br
         XLZQg6jJUwseBbR5cO6BMUc33mlb4cBTZ3McCo2TN17XVl4eAbsQbljjBbk+Cy7j2mYF
         3Azu92OFCkOB2Mgf1ORQqdzZuadV0FyxrUnqtT1P3vN8NKrNYAUoUkwRbzYJF4hsJmHI
         ZgB4X9ncriosVKUJCuoEa9Tu3fTpSP6HHJt+GNaOfq4kUvwNLrXQBcab/W41T0BzZYK7
         f7sg==
X-Gm-Message-State: AB4q+uHrSlixoaq48fMOzlKcP/3fupeoH7T0xY2s+aBv9ca7VoveOh/z
	L6kRQ0ikjzrDy9jx471mPMF6BQVVj9K4wdQdR1mD802QWT2u8P0bMAFvqWs7gw==
X-Gm-Gg: AZFdTZdlwPY4B4fVFowYAiYysU3S5A13fS2eRf3oGVc44T11akXjHfbgG4kD1Mp/1fE
	m/0gHMMQ7u31AfKaKrsxhvZ94PstyR3cTfA0I0Zno5U66eYfnF1El17lJWfWJoeb58bhdKxUTTT
	fVaRe1QtHRSk0ziFMeDR3UblQfROY2ltvK9yPpMUsj/Ue7tQBVGYq38+87twBVdu34b+t2F1urW
	ad5XpaVYB7fggD7qZ6sD7JTU388/mHPIoXPafF5uRZAnguH879+TUjTfOjda8q2UEheJzrMwY5c
	sot39znLQUTq0WTaikKQe9iH5mdx1CtFuI6foKujrdmJfsaTCXSxw3AGGbTzTLSshtOwxtZ3C3c
	RRsxS1WNxPPMY7LQKWCpzwUIX7C/JSudom77DNew3GpG/9m/ImPiMvmpAKCI0Ca5rxStpMS0kQr
	kReipy20YfKu2l6veMbmqbYL7wLH9fQ5KGi4MkXm19bc3bb6pXsLw5zETg9gl/gXO3GS1BSYvHx
	PbdRa4dNyRBkwg1tHHQmjiI6jB4+V0nJsK/8PiqIrWaqCBPB9tuyFuWALZQ0aPErDoc+OmE+qJz
	ynG6QkAakcu0DWKxQ7uv859H8nUAI00SHbjQMg4AVNpwwZN1shCgq/oL6S7CNamF3oP7G0iV7QT
	/YW1AVq3Bbp/UHA0jcGJDhDnccm0xioClY8EBbfBbYvf2UO35yAmtYySGUZpXZr6q1Ik6GoSqTU
	WWo8owyvXzaXJjen7eXp8/6z9v1iFVF/VJK+aGAFPHHp0A5B1GMta2yspPeLw=
X-Received: by 2002:a05:6300:218d:b0:424:ae80:f3a7 with SMTP id adf61e73a8af0-42cb7293d0fmr5031153637.60.1797806507198;
        Sun, 20 Dec 2026 14:41:47 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm4050134a12.11.2026.12.20.14.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:41:46 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH 1/3] gpio: mvebu: remove the chained bank handlers on unbind
Date: Sun, 20 Dec 2026 14:39:19 -0800
Message-ID: <20261220223921.262587-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220223921.262587-1-rosenp@gmail.com>
References: <20261220223921.262587-1-rosenp@gmail.com>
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

Probe installs mvebu_gpio_irq_handler() as the chained handler of each
bank interrupt, with the devm-allocated mvebu_gpio_chip as its data,
but nothing removes it again. The driver can be unbound through sysfs,
after which a bank interrupt still runs the handler on the freed
mvebu_gpio_chip and irq domain.

Remove the chained handlers in the devm action that already removes
the irq domain, before the domain goes away. The action now takes the
mvebu_gpio_chip so it can reach the bank interrupts; an unused entry
in bank_irq[] is zero and is skipped.

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index cda84338e1ee..297f8d79a4f3 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1237,10 +1237,17 @@ static int mvebu_gpio_probe_syscon(struct platform_device *pdev,
 
 static void mvebu_gpio_remove_irq_domain(void *data)
 {
-	struct irq_domain *domain = data;
+	struct mvebu_gpio_chip *mvchip = data;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
+		if (mvchip->bank_irq[i])
+			irq_set_chained_handler_and_data(mvchip->bank_irq[i],
+							 NULL, NULL);
+	}
 
-	irq_domain_remove_generic_chips(domain);
-	irq_domain_remove(domain);
+	irq_domain_remove_generic_chips(mvchip->domain);
+	irq_domain_remove(mvchip->domain);
 }
 
 static int mvebu_gpio_probe(struct platform_device *pdev)
@@ -1378,7 +1385,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	}
 
 	err = devm_add_action_or_reset(&pdev->dev, mvebu_gpio_remove_irq_domain,
-				       mvchip->domain);
+				       mvchip);
 	if (err)
 		return err;
 
-- 
2.56.1

