Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806513;
	b=piyzgf0CByoE21UvHv+SFEellKukBN5HAGxTQfQ9WxlVWZMYZB/gzPTij5SKsq+1VRMS
	 kzv7uui4NW6WH9RBOv7db5CNW4YqtELJn6NQwFAIUc3LBlZlipbO7WfrN5cEWR4aihWlb
	 3JD3DAw/lVqLJRLTEdUEsyy4/dUeteG8Al68eLAfQfbcGvLiHdSAPumEguCTvPYhosqi0
	 QRBLENOQDmy2v9fO1yw5re2Wuf2DWygKbv+ElOqXslQuoeI8jZhvHDKNM5eYO+VPwE2pD
	 7SmZGZ7gVc+rH8KvMGES1WrKfIEp30qXZi1iJygYlWPdGIrE4wUWNGtVuMho9pK/4Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A91mzXxsEOa/wZENHpTUcS+DJZ7Zm/0C8atszRVL6WE=;
	b=UltXlZZc8OL3ICW91ceXpojBfEGWXH2PIsywuU09PyylTwVN0snqLDXZo3oRAQAjd94E
	 YV9rhQhBNbnIhABr6GVh2o0dgXqSFe6CkhxOe17BQSz87HBJC0LqpJIaJRiNHogh9UKAp
	 N560MCIf8QDEFCSQa2uuptSJF+iPmPWpfTdh+rKl0vn4RoVf9wWoim8w9WqD9q8qhRJ9h
	 sJor7uVqEP3YzeG90I0PzayYYx8RdJ37r/dsveD/o6bBaxAkxjjbz0DR+Sm/DM+Lve4jY
	 FX7oOXRKwd/Azcm+QYQeKSyl+ueZp+eg/qHaq0pcxrNRHjAHn4AokOFk0pZc33YY5vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFZzcDs9;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 24D9F606A33C
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D9F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFZzcDs9
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1136769a91.1
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 14:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797806508; x=1798411308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A91mzXxsEOa/wZENHpTUcS+DJZ7Zm/0C8atszRVL6WE=;
        b=YFZzcDs9I0Ihxt4PoJY1fLNE1qgpeq9VeS/tP3hKqGdONCPPpeqJVOIK5KbDXxq8u2
         mG5bcvnmQd36CmAu9Eqo7J1jI+naEX+HQCQpc/6VzcmToG+mx6U9tC19uGplBKmsIH77
         VDI8WOUoRXT4ibmYXubD05Yu6H9NYI5Ecv0D4+LyHy+jc3HusEWCh9K54aDB55ovw4TT
         7bxgL/O92KW1jt1LW1x0WS5L9iDaKMYlTWlXJAy8JBaO8UGsFkR7ia0QpQ69nVEFFGsW
         Dhh5E9HtPwByw8Kdy1NP9S/V8RUEoGZB1WFqVHYOgXmJXGVaF1UnseY+mvxvV2AQQM2t
         uC7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797806508; x=1798411308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A91mzXxsEOa/wZENHpTUcS+DJZ7Zm/0C8atszRVL6WE=;
        b=uUXzJ7boFM90VLVjuDni6dGiEdD3ImXNoheAriipO5ypih1QRwzyeu/NY1MG7m2CRW
         S0CAygZgNfq+1qFRt8GSX5bdOtIBOAwNbnEhztSqkk1Ug93K9NvxhuYllh+OEEGrOedV
         9NjMtJX1cv9/kCZZGCIVR+tH72yWd6BIuKq/h3CYVHJLm4jDtTT2Vq5pQuKGX5O6kifb
         NNrkVgeRQkLaW6AxLaYn+UyK7uuBLLyRyeKzu6mEv1mFFhgGPXkC7wkJdN9X8HCYd/BU
         wdvmnpJkN9n9n3J2DycjqmbHuPpLhSD3z55LfjILmwxtK52i36E3LhUPPBQG3+1s3Kw1
         rH7g==
X-Gm-Message-State: AB4q+uH0uVJZVSz4WKeVg1reo5InxbPD10iDOgMms63PqsjSDwhAua5y
	YAvtXk21LYDmkIJqFDF3HwqeunVxpuoaB3Nw1OjTFSaMjZLclbfoC2mo
X-Gm-Gg: AZFdTZfgTILTWh1f/EWNdUzT6Lg9QNxBDEWKoW6szsetX6ifihewD4is38zWEf4bfVM
	CXC51ORoCX/lCjFFggAVgK/6tgABQToNPxmvBov9z96ugy1Ckwq0HOHem4RQsagDmvR3zJVeyHC
	H3RmNDYRJsWdVHxNZCDP80X8Va/vpnPTaBMAZwhcJgmOjCC6W0q5EbLJhRX+y/exX9n63W3PoI2
	vsUqxC5ufRKottF7K9W2hgHOTDAbkq0flzazk9Set/CaKlC4l6y8UU6eezeIurJMtyErREqFl2O
	Y30RAzJprjI3i/At+pAIVjcZVTrzWALxlBhld/RIvIWL0jqxKXu/6g+VVFnZzBWY0j0cj+UQCk8
	F0DpUjRtQvK2dFSFwn/ikEJQNuTnnolLCJ4GotHoZGfcH9y3Z9SnIP2XtlzrfuwwbcewHqFhmj9
	CWoEdnJYObqTAyF2bav+aF5nhy6EEV9wIwaC+aQfjCHx/C2vmUKbDxUxDZYjaAQXgpNZyqYJQ4l
	p/EH+ZggCzVa4Ww6W6I3DcvwSnJk6svP0m3+gkrOHNMzp+4nWZlSuc/ZpVRYC3eGJGwlMYoX8i9
	Fz8zyfrAj6sxwFblriwwyPo3hqRHdMgXCKXme7VDPP5TRmpHUPrQZLt4sw/7DaV/jvhJvXQ0xZ3
	5jbt8fzMoAyQfI1k4Wk0CersxGDnC3y1SnKOtq6bSub9UY3WvQlWu0I//G6rNHjmpE+lwuo026j
	fGhvG4uyJ4HCHfo3jmUTg8VT41rC9IEaZ9McX8NADFMf0KG/aIxJYiyRibzGQ=
X-Received: by 2002:a17:90b:4a0c:b0:3bb:9468:7330 with SMTP id 98e67ed59e1d1-3bb9468945dmr85492a91.12.1797806508379;
        Sun, 20 Dec 2026 14:41:48 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm4050134a12.11.2026.12.20.14.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:41:47 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH 2/3] gpio: mvebu: dispose of the irq mappings before removing the domain
Date: Sun, 20 Dec 2026 14:39:20 -0800
Message-ID: <20261220223921.262587-3-rosenp@gmail.com>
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

The devm action added by commit 644ee70267a9 ("gpio: mvebu: fix irq
domain leak") removes the generic chips and the irq domain on unbind,
but leaves every interrupt mapped through mvebu_gpio_to_irq() or a DT
consumer in place. irq_remove_generic_chip() only resets their chip and
handler, so the descriptors leak and their irq_data still points to the
freed domain.

Dispose of the mappings before the generic chips and the domain are
removed, as gpiolib does for its own irqchips.

Fixes: 644ee70267a9 ("gpio: mvebu: fix irq domain leak")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 297f8d79a4f3..ded428d46a5e 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1246,6 +1246,9 @@ static void mvebu_gpio_remove_irq_domain(void *data)
 							 NULL, NULL);
 	}
 
+	for (i = 0; i < mvchip->chip.ngpio; i++)
+		irq_dispose_mapping(irq_find_mapping(mvchip->domain, i));
+
 	irq_domain_remove_generic_chips(mvchip->domain);
 	irq_domain_remove(mvchip->domain);
 }
-- 
2.56.1

