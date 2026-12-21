Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895067;
	b=v0+HoFh6A39ufkm/G0EyJ2Lpy3t0pjR3/cvyMPlUyRC1vXf7fuq0WTPiHOs/Unuc3+j2
	 I9Re41V9aPA9iW6PjOLZL+J5ZZ9853Dz5AF3OeITUu6DI+P+fCT+yqSCScqTzwigCe2ZK
	 rb928DC/FrFIqEzDT/78rFzKq3cT0Ptzf0uUzaD6TI9HyU/LAEznAXWLQD/J8iY8+MguB
	 RgvdcwMl73F5Diq4f0Sy02dSr9xBX0zUn5pL4QXIJfLKwXjoJ+gw3ktzIdEVTW3Mo1aNA
	 gDk25IT0jf0F4ALnoW25bm3xymPSaHEU6OpyqKvfP9H4mF3Pm2J7loDWc3dEBgULixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RR+75INKd4dnVXFyXAivWOuEbaZzBSt1M22tWngm/vo=;
	b=iBZYMejw7Wt35H5/TQU+Z8HHS0x96K8ePZnpK/C9gDe97vQMi9VgM47b8p7d0wTszpx+
	 H7m0xCpO8jDCUdO+QFXS7MeJzPgim+SAwOdJOaKFrUG/4qodKcC0GJHbi/EEGvL3tUeT2
	 PefldnRsnLjRj5pZkKMkUmW1lKVCdEbiKa/HQIZsgukIC7W4UXDK7OzMee5d8wzA3yaL6
	 3LwuooH6zcZqnDohak/WsXStPwgX99cRiIdDXq8WPquIu/9voC7PkFctGxKV2pr7G8pZC
	 yB2ha1RnIYoEmvD8h99ICz5mtd75+bVP14BPlgLs9oE92bSw3zSB/h1VBtzH9uxz1Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uiwmdZYU;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 693A1606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 23:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uiwmdZYU
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so68994a91.1
        for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 15:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895067; x=1798499867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RR+75INKd4dnVXFyXAivWOuEbaZzBSt1M22tWngm/vo=;
        b=uiwmdZYU+o2AsA0D2qBNQ3lKI+niF21EU62k4jAAqe+AvkV94c/O4zBy8TM/W1r4HP
         b3Ke4uVDDfCYFu5T1AmWlYz042Rfq0A/uDYJBgx9yOxH9bU1P80FEoxR+4Nl83P5fu5L
         pVsrFBnLb8zTn7ofgQQ4BMKAHI/SeQ65sLt+PEoymaM+KAyFybgQlXzqTUEct4ZxTK4n
         p5g29VB/2UOT9xTyxO+fx0zrO0vMH/vj/GcWpQEl4eoBpERN/hrOjS+DekxCox+ZpC5O
         Y77Ry/9L0tGUHqHdlZkw5p0jWM8VcBKIsYWFwoX5xOH7g1Bq0cuf81toUQ1Vbu5DSUgv
         rbSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895067; x=1798499867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RR+75INKd4dnVXFyXAivWOuEbaZzBSt1M22tWngm/vo=;
        b=zysLfJK2G1XT9x3rwOxjToMm8OrKe2qC2sfAs3uOZCrqAHzspwNNlnLLFmSPXqcZO1
         o2uihAfDet88R6Jqfz3WGaOSFbo/SDgv6PUs7g5mTlvYmOTPc3QAL98GLrcOoUrh3vfi
         PTT/5NOy99koLShfZarH3miBIZ7Je9X1+uUoZey4YLmuKZHSrOWIjs0s3BEGuB1UJykG
         bCW0IfE5gqasetTOdfbcbReNwm8TdRrrc+MzDeIqKQcF2WlJcCvtKmtQgaDNPXFbjGnY
         CXCeX4TQmDwrJr03/BZUkGGm/2q8JrMrCKvIWgO6qY00JOtLIms9Nznrr2D3m2xQ/sUn
         jsCw==
X-Gm-Message-State: AB4q+uEOKLAF4LGSrwpkC11BEQBDCB17uwadvJRXHJZDVD1TCMjnFQvk
	oP6I4xgvs3lrCLqe4a/4qP7frSqqicHTGZWarRO2wSiz5RqZMDjoD0zu
X-Gm-Gg: AZFdTZfoGjPRvQR37H/gxwkSAoWhA7sH77XdIIfJUGbCbi5inTViGqEWOc4T9felnC8
	SohaFKkgFlCcpM7DIlbvNtXrfj/772Jav+EtMOmrXmtEZ/B1iKWfdSXN3fZca0Joz6kd7QD4LIU
	H2RC01XtjnovNcyLls93xHceYNiBuofOJF/INjJr8lQm3RowuPhbaEXNcPjFRjHtPoIEzteRv1/
	iv/nesPoXKcBBQMTUvFirlEFJdkTTB7TOe44ZR9yh7LR24pgAoF3pb/Xy4Xi5o2mzgqNDIcxohg
	nmgbggceXMXXXlf/dSMcHBi2455lNkYr6ZSg3IYvz9S99OWNTznttdrAhtiUJYowdlyEdWDgt5n
	gGqsw06Yw3r2fRxtlCOytdfR+hVuyOyFK/5gZVG+pUqfxGMDOcFsY5Rm4qAOdxhsXkac3RygXmH
	HWnKORkfoxgABOQdPren+WiU2rUH1QrnOIzQ4FeM/upbPaIxkdDFbUcqKaxRI40XbgEOTd983Ku
	DK7ybADP+blnzDrQyZOlaDiN+kHhQsPALw43HWV9o1JhPZILm19R2m2J703vi1nLQJrWFJTWvHr
	I8x2fQ2lkfTB/+YyT+7AnBaff8IYX2Xnq39AjZ0tyH4aKzrbd5pmLBpAGdnijwrKn+ILFfcZHLM
	G714Rn04zgMlr6/KN1Ex94+yTHUQ9tNqzDYCfHYoxNB4KVthEDYpUD4T0viu+BRsszJ6SA1smtL
	gNfyefe47BYKpxsGCmiD04KKsn/6ntyhazt9AqfZxXPdG5+QDhuAr13Zu2n1s=
X-Received: by 2002:a17:90b:1c08:b0:3b9:70bb:e858 with SMTP id 98e67ed59e1d1-3bbbb7bdd27mr232932a91.33.1797895066793;
        Mon, 21 Dec 2026 15:17:46 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm14406997a91.16.2026.12.21.15.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:17:46 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v2 3/3] gpio: mvebu: dispose of the IRQ mappings before removing the domain
Date: Mon, 21 Dec 2026 15:17:34 -0800
Message-ID: <20261221231734.26516-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221231734.26516-1-rosenp@gmail.com>
References: <20261221231734.26516-1-rosenp@gmail.com>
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

The devm action added by commit 644ee70267a9 ("gpio: mvebu: fix irq
domain leak") removes the generic chips and the IRQ domain on unbind,
but leaves every interrupt mapped through mvebu_gpio_to_irq() or a DT
consumer in place. irq_remove_generic_chip() only resets their chip and
handler, so the descriptors leak and their irq_data still points to the
freed domain.

Dispose of the mappings before the generic chips and the domain are
removed, as gpiolib does for its own irqchips. The gpiochip is removed
before this action runs, so the interrupts its line consumers
requested through ->to_irq() have already been freed by then.

Fixes: 644ee70267a9 ("gpio: mvebu: fix irq domain leak")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 7333247e1d1c..a1522114c02f 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1304,6 +1304,9 @@ static void mvebu_gpio_remove_irq_domain(void *data)
 			irq_set_handler_data(mvchip->bank_irq[i], NULL);
 	}
 
+	for (i = 0; i < mvchip->chip.ngpio; i++)
+		irq_dispose_mapping(irq_find_mapping(domain, i));
+
 	irq_domain_remove_generic_chips(domain);
 	irq_domain_remove(domain);
 }
-- 
2.56.1

