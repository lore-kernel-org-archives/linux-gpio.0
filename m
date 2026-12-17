Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524691;
	b=MMSkLQ04YyWMsXaTpOkx1jPbgRpDLIBaNkXDQEsLIRi1uKNJQwxa6UEd/XcmjLFiM+JF
	 BRrCiieOfy+NojByUAy2n7ZzRHlwG70V8Gf0Zs6qcvMZT8PaWgZFiFThbgwZ6SBgMerDg
	 S83kHrm3xnDQKnUDDHhy4GsRVmBLfqj+GB4sAzL5I/VTF2IV7dtg5kx8s7gCY9kHOVOTv
	 lNwUzTaH+SeX2pYjvzN5gvx2iCNzAw7DICKmdro3YlndCeBqrUM6mldoTeLMgkG+6LgRo
	 1905mvUCzejK/c1Ed2Z3gmPpf7cF8ss3I7AVf9IVdPiMTUZNKnKjplESmnRvsRw/wDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=isZjzNG3ll84ZNcS3INpU572NmAFwprg0mVYdVjhKmE=;
	b=hzA+wJFjf3fc/Tf1BmC0M06wdDtnxlaMUp/SxUmP/Mhdh3zkDjhsT+ZWpcE8EiyZSDx5
	 CquZHBOuADHxr7pv2WhiI2dr8ShMLwKl2x1/XWdiUZ2F2zbrzOXZJciu3MQzQNRW9Is/R
	 O51hwcV5mYzn0mXQ9JVwUey61O4h+np/3gRLEkw57p7ur7x33GHEP9abiQKcxCwfRquvl
	 m823L5Kw5wAF3tliQX01x6YItjKtpNJGiMKM2vivRvk9dBO48HXzoyeAcfB+XJag0igMr
	 7HXYW7eWf0O251t/9pku5f9rZ/czawQnD42YUGzBc5PvfPHmHQSjphYU3R2aebfhikA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSj4TqJa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.70
Received: from mail-ed2-f6.google.com (mail-ed2-f6.google.com [74.125.228.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4E3606A32D
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 16:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD4E3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSj4TqJa
Received: by mail-ed2-f6.google.com with SMTP id 4fb4d7f45d1cf-6b71d7b8fbaso330588a12.0
        for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 08:24:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524689; cv=none;
        d=google.com; s=arc-20260327;
        b=HGaZcfOqUmw1c9lvMkp148HXNlJruGofD9owKSqoNMMynWq65FfwC+ND1n/m8Vp22p
         Ad0duEYYRT5mbXsexP75ooFJVHXL900UAHxi43nWzA9MFzcFyY6Ne0AjdLACk0dcIoxY
         YAQYNMsXZDn8jOpqD9l1VhMOIFwgkyHlzvm+a20XaCrfjx5Gkle7MAGMHA+Sn9jazk1a
         9u+zdkzX4+bbXpR1S/MD4eM0MnGDy9FU83esh9g0EWiySEc8L/PpR5COk9fN2cJuaaOo
         2bwTJ2dgog7i8X/hh6sSarWZEi44+/sHgBTWn8l6+5QYeFy+134vesCoe81lcf+4mEn6
         FJDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=isZjzNG3ll84ZNcS3INpU572NmAFwprg0mVYdVjhKmE=;
        fh=6V7d4Ww8klQfqL6dvCtmb3cCli9HEjhHHQcEddmn/cY=;
        b=nH0RhmAS/oBudvGASHrekcwUpPNxiPJQ/npM2YOgNCmadYLJi9EOfg14rQvnIdMWv7
         lwno4Yc8UfA/lCNB1Y+65WLObJwp+suIxnHGffN3hKvIAXGS+mXVTVAjkZmR/WfoMoT0
         uyJYEghJWwzp7Dj4XYkpZzokXdKw4TA8fLd7BckRU/6v7UVnlYsQBiCXo25nyzbx/SaH
         vv4FPLATslJDFLA9KNFe8dV0JtBj++U4koys5xz9Ku1XxJsm+EAPts3dNNP8sPjeJjrZ
         RKl+NeGmarm7Z2rG13TsMTXyWYxsQxlo6nZMmomU72nzTFrsVtF1M51JFgS+X+P5HyI4
         z8nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524689; x=1798129489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=isZjzNG3ll84ZNcS3INpU572NmAFwprg0mVYdVjhKmE=;
        b=KSj4TqJaM2eBBviFMjLXYPgGWKlH6OeYpdyNymcCg+BEv2tjFLynjr6g0hsd66Q5jb
         HRCXXgzSnrjv+ed1sKuvMWjRdSJcTsGpoi9sMpkw4lmJ0bk4s6sLIFwyUg+aImtIIoqH
         scP7xvpqOVY6PNmDcVRz58Lb+xs9hCNxMW1f1KYgAyCUCl4a28m+jp/ROmVW2XwSuac1
         smyWbewGVVG19eY1pelpQWwIK0hu6DhEnPGSyRHelfSXIa98u73ei+VRuyyunlKcOACo
         m+uVqyVvwTmEXcDNfMgo2Qi4lOx1KQK2ifAuRrmlG7pVsgQCXOjlZQpqOLPT11OpupjW
         oY5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524689; x=1798129489;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=isZjzNG3ll84ZNcS3INpU572NmAFwprg0mVYdVjhKmE=;
        b=2nNR+kXZ7lfSdzJPO5k5t3igsU/AhyF/gDN8r6uMCHUox2Lym3KIymNNNzGQWUPtBS
         sWzAuGud4ruFKwDkA/d7N1aaofOY8IdMsIe2AEqy9HSQ08YPbNDpjxjXCWPhu78iL4cw
         D0pZXDj8dNZpWZ8PoqGSOUKLiO78d8ZzbVFgulfCgDTTjQIZprrcVblRWLhWJTl1rgSj
         YlItn9MN3pL3+sJYQBn1MEZP2IpMhy4o38Lu57txnjPntRBPfaKrFtRv5Z7+VTVKuFYz
         Q6t6wQwVs0FcECRt5j+g99z8EBzIMcPFPtuyoAauS0MKqhlvtw5UC+z0zb8J+ieNPG67
         P2MQ==
X-Forwarded-Encrypted: i=1; AL+hErHIJl3Osoyg+EjGnLxAc86dV5rNEWo2kSBu6K665afAEmucNLk/CQJAOE7m91fuADVncBPqNF9boXWm@vger.kernel.org
X-Gm-Message-State: AB4q+uEmN6VBMunkdiKS34uLIIYlDJjYgZRyxxFDM9/mhyWGUz3Ffx+J
	6h6/vo/dDe+CdIFgxsp5kw+mZLK4ir/wgKJ7pl5+6adOyVi9XX7g04njusPhZJYsjwHeieQDOGC
	vKWjrkBW0izVhncVnhZ6Gg8EVGxSeRgI=
X-Gm-Gg: AZFdTZcAObDmyHE3E6fXOvbg6Kujae/sH2i4ECDFJYlJtSJeHACG1Ft7gUzcuO7qdq6
	CfWMqzKKoclS2H0w3QXxzaW3B+A5xguyekSwNHoFfpmuh1seKJf8mS9DJlMqn/bbjKA/5/d6xbB
	roXW4vdU0J4OgD+EMLd/IP+QReCCQN0wyljMZAFPdQQoaZF4Px/AeH01Zuz6wJLgj59hj5Hntgy
	oSKD/zIdJrfnifhj9uZ2/JWK4lNtki2amD83SNQJhdh/zCmGKbNglfvQ3Kg+F7+lp5KpfbD+BoP
	0owpR19F35qZMh815v/G0drs/h89aOEyOIKI9N4fSHO8+LHAV5emL3nybrUGtG8T5HwmzBgOs/q
	u2k1Z1BZoLxuwo9CVkcqDqwuhIk1baybx2Mpxc404WpMuvAlhU31m1cTO3C12d/eZYQC/RZOF8p
	HjWGY=
X-Received: by 2002:a05:6402:4506:b0:6c3:ad9d:f3d1 with SMTP id
 4fb4d7f45d1cf-6cb34c9aa31mr1523805a12.15.1797524689152; Thu, 17 Dec 2026
 08:24:49 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 11:24:48 -0500
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Thu, 17 Dec 2026 11:24:48 -0500
X-Gm-Features: Aa3M54rvI-hInycHeA2oi9APSjad5cojwcipfGivgbV4qbfBrC0kTw6pDRWQ-NI
Message-ID: <CANiBRxddcuzwQLyD25sr_vewG1qxnENYCO3i9Emvg7NqSoe9cg@mail.gmail.com>
Subject: [PATCH] pinctrl: samsung: exynos: populate muxed EINT banks before
 registering handler
To: krzk@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	linusw@kernel.org
Cc: alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

exynos_eint_wkup_init() allocates muxed_data with devm_kzalloc(), sets
nr_banks, and calls irq_set_chained_handler_and_data() before filling the
muxed_data->banks[] array.

If a wakeup EINT is already pending when the chained GIC interrupt is
unmasked and registered, exynos_irq_demux_eint16_31() runs immediately,
sees eintd->nr_banks != 0, reads eintd->banks[0] (still NULL), and
dereferences b->drvdata->pclk in clk_enable(), causing a NULL pointer
dereference.

Populate muxed_data->banks[] and nr_banks before calling
irq_set_chained_handler_and_data().

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c
b/drivers/pinctrl/samsung/pinctrl-exynos.c
index c45da9f..a7bd47c 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -849,10 +849,6 @@ __init int exynos_eint_wkup_init(struct
samsung_pinctrl_drv_data *d)
 		+ muxed_banks*sizeof(struct samsung_pin_bank *), GFP_KERNEL);
 	if (!muxed_data)
 		return -ENOMEM;
-	muxed_data->nr_banks = muxed_banks;
-
-	irq_set_chained_handler_and_data(irq, exynos_irq_demux_eint16_31,
-					 muxed_data);

 	bank = d->pin_banks;
 	idx = 0;
@@ -862,6 +858,15 @@ __init int exynos_eint_wkup_init(struct
samsung_pinctrl_drv_data *d)

 		muxed_data->banks[idx++] = bank;
 	}
+	muxed_data->nr_banks = muxed_banks;
+
+	/*
+	 * Register the chained handler only after banks[] is populated: if a
+	 * wakeup interrupt is already pending, exynos_irq_demux_eint16_31()
+	 * runs immediately and dereferences eintd->banks[0].
+	 */
+	irq_set_chained_handler_and_data(irq, exynos_irq_demux_eint16_31,
+					 muxed_data);

 	return 0;
 }
-- 
2.56.1
