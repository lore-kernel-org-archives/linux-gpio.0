Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153493;
	b=SiN5THJNSNp2rzs7r/wcZzBjhOvWrghlEmlr+3P4xMh0SKXa72Vui5nfE0vFn9SrJkcH
	 dHqOUYV0gQIPxqWwNGHfR/XLdRPLH8HMvBxIXgLXboQdHekUS2VOcM1bZNJpSgoedGZLN
	 h5KXle8WGAC25OGdgNBFhvdWiUAMQ0snMsU3t4wcYbBFL+9QlbjXzfYNUYHuDRPUXxoBo
	 1GWXBSAApi8XgUClV2wO8uRgRPOVfXOuWI9f413mviDFfQCExikrT9jPmuSgqMJKLUiq8
	 M7oY1OMz1vVvM6k2Z9dfWV0edd1rQvMrJoRRMRYH6Lzdq+7HzM5+PK6xvIAq0uXiBiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mGc5+jCCUOD4eW3Man/Ca+EVXCrhXI61AFwlZ56Jq0M=;
	b=Lfo0hEYRWwllSfV4dc/Lg9ve46bKCyeoqALgDP5t2hIxvaIclN3FyYpjYy4Rv5ayfw6V
	 PYLNcyU0JyxnafZbgVaQTPRldiqmDBP1e7jJRkTMWQgpK7OgN5m4kSF0VytsXWubw3KUU
	 juy7C54TURWoRY+3gekEg8mL8yV/uKWjagsJntq54t4B7BxGlej31Swf5hdFc71St+S6m
	 l3Y3saf+5zLzu2hJ3WYWm+TsXpf4FMvR6AMcdDbrE3C4UkFR0q2gjdDQ/GsTD/lLRqXzq
	 elMveIqIjPe5tgRTe1yXy6q0NaWrytWq0f3RWr0Szqbh3F0GBys+p0YGHEFgnivhyoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8K9McRn;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0722606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 19:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0722606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8K9McRn
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb61185057so77234835e9.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 11:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796153491; x=1796758291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mGc5+jCCUOD4eW3Man/Ca+EVXCrhXI61AFwlZ56Jq0M=;
        b=l8K9McRnOf+JaRyPuD8lRFoIXK60Ym/jv9sDxOhUKmKCzwzQCs7iSwRstrXdyYoXM1
         yokyNOvCB+2RMaE4IDsEOrPm0GrXouHB74lk9s0ixB9SChxrvpnt7VcHdr1bECx3t+jQ
         qIA/13Sb7wCOOYJ8TCAd0ONJpnkSV6XmJKGp+MlaGIJNQ9OPppVSiOXiW8orqcfO2x8w
         RBEBfsOY6tYT21wmQBv9XLAT/lCd/KsqlhXziHa+/dvuUxxhPsMIz3RAOGJKegx8JIcJ
         cpcpDRSS+N5sKte4Npiuthm+f2DevZ25IrwAaQDwJ3ymRL5LwGzHblzc1nzvNvpjSuWJ
         aTFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153491; x=1796758291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mGc5+jCCUOD4eW3Man/Ca+EVXCrhXI61AFwlZ56Jq0M=;
        b=IV/zfx4KVBUkjy4xsO7s9tBCpSbGvU+G0YKHQVcXW9bB/8/sW7ElT+iFMCZuft8wX0
         G1Z6Ms2o9ok8WZMRlexin1SwLhnd+ZPK7envJBA9Kc3ftiVbdj/juak79KA2un8X5l5B
         xe92qt63rKsaQtNuOp9hM824KBMxec2qaMqjdhTgut2MbUHqUj2ARI9HXghvttECUVtr
         ewc2eWS5MuWarqaZcPB0DTZj1A3Evg8ZmIqEmcpNhR2KTfpgFLa2CUlB3D2qtRujU5Nl
         rQIz1iqrubd/dAie4+Kr/NZCJyiWiPRndrDxblQFG0K4h2truwjUrDbzarn22piDcsnH
         J+8Q==
X-Forwarded-Encrypted: i=1; AL+hErEndvNnI26UAfqCiZOd48SSfhZ6qty1Tc2S5E/bZYGPtLxneFXs08lLzpSyvOlApXT0Jqvzi4NvdqRf@vger.kernel.org
X-Gm-Message-State: APuU4Z89y4dzNbMQH9S8GWEAUOH5+mgNOyro2kEZ6u4qjr2Ja76jZW1g
	oN9c3jQHbosD7Iwi7eOvFQ424hDnUFk48rm/x8Rsj8BBha78VAttW8Uu
X-Gm-Gg: AZFdTZfUisj4j1mm89F537iOmvm/8WtV9rKQKBUf4TAqB6O6YJmfd1DAXe09sEDzuER
	CxYvMfJx8R/QL6dAH/1e7T9MRp084cx6/b26FpQy7M4lU60LLY6LI93Y9yikEvXsljnDziVbNBt
	C3W5g2/I47RTLSeghLCwmspwlaKDgAkvZNLm91El0w1co2sjS8sFwxXBFUuo//CQ6TfOgwuczhT
	iJaxr2inpGsJLsnOr6aYNwsi4s72tGoiBTxbddVcrPaRAga7YiXThoScEYYKLo+Cy5giEqFUHt2
	eMOIemuGyGpEtLD3junjohsgOYG8vXFg7gBsAFKqti/e3Jj2lzqN//ejcmbItf67ESWfBP4PT/A
	x2oBtDKQL12VXWKceNgxfhDtMokfPslszIhzXtexZLZr+Z+irA15Nqkkq3EYJI1vQKzAJlSVJTv
	XuXXAwBCDxLY0WKtdCfAPML9kdLSAhCpjIy0vF8et/TfrPuVFPOazRXJimAkMyZiuqGG0KDDGpb
	7rKCrPPdL8NKpicqtjw69pd3T9gS4zt4US5APi5bFsRoFfnpZJe2KQyzh1hdenp5Rf4oJfPJ0O+
	cxvmaicDlF5kzSk4mZvbUxNonjxqGsNMcJWf9z6wlrW1ZkoeIXLhIg==
X-Received: by 2002:a05:600c:8884:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bbc9f80be9mr97778705e9.1.1796153490993;
        Tue, 01 Dec 2026 11:31:30 -0800 (PST)
Received: from localhost.localdomain ([2a02:1210:8642:2b00:82ee:73ff:feb8:99e3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm610709745e9.7.2026.12.01.11.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:31:30 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Mohamed Ayman <mohamedaymanworkspace@gmail.com>,
	linux-gpio@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Nikita Shubin <nikita.shubin@maquefel.me>
Subject: [PATCH] gpio: ep93xx: skip IRQ state update before resource request
Date: Tue,  1 Dec 2026 20:31:04 +0100
Message-ID: <20261201193107.1001032-1-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.0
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

The GPIO sysfs export path calls gpiod_to_irq() from gpio_is_visible()
while creating the exported line's sysfs attributes. Installing
handle_bad_irq for the mapping makes the IRQ core mask and acknowledge it
before IRQ resources have been requested. The ep93xx mask_ack callback
then calls gpiochip_disable_irq() on a descriptor not yet marked as used
as an IRQ, triggering a warning.

Keep masking and acknowledging the hardware, but only update gpiolib's
IRQ state when the line has been reserved as an IRQ.

The warning is triggered by sysfs export:

WARNING: drivers/gpio/gpiolib.c:4350 at gpiochip_disable_irq
gpiochip_disable_irq
ep93xx_gpio_irq_mask_ack
mask_ack_irq
__irq_do_set_handler
__irq_set_handler
gpiochip_irq_map
...
gpiod_to_irq
gpio_is_visible
...
export_store

Fixes: 42509588db15 ("gpio: ep93xx: use handle_bad_irq() as default IRQ handler")
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 drivers/gpio/gpio-ep93xx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-ep93xx.c b/drivers/gpio/gpio-ep93xx.c
index 78fc1e65c9c6..bc3e8c723c58 100644
--- a/drivers/gpio/gpio-ep93xx.c
+++ b/drivers/gpio/gpio-ep93xx.c
@@ -152,7 +152,8 @@ static void ep93xx_gpio_irq_mask_ack(struct irq_data *d)
 	ep93xx_gpio_update_int_params(eic);
 
 	writeb(port_mask, eic->base + EP93XX_INT_EOI_OFFSET);
-	gpiochip_disable_irq(gc, hwirq);
+	if (gpiochip_line_is_irq(gc, hwirq))
+		gpiochip_disable_irq(gc, hwirq);
 }
 
 static void ep93xx_gpio_irq_mask(struct irq_data *d)
-- 
2.56.0

