Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577659;
	b=hponwFtvETjQxSc7hmfGiW2eV3y6Y5ZMgiId/zoY/Yi7pgtnbqiKh9EhHHlXQCdEe0Ue
	 1M4G0Pf3cUOhKKaHNo8sWeJGF3k335+DNZPqw3+j11xhoXXuVh/5AFzLz5LZmQdftaxON
	 fQ4ZUPd+H1bWy29iEAjet0wUlxmnlhIlEZDn3bP4dhIbJhRKeBASbylIlJoN/b4H0Vazx
	 NYxF2H+xmgEp9S2Fp916awK1c/8dXGfX0DHYt6qcYtRxZuU7L/IcSG37KMe4jdz0s0X+J
	 Qa5s/Shk685eQM/j99dY3mkWD0BpZyM64wkzdqd9HawakTNSDqeOIcJFQmu2WcuggQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QDbJnPdDVAfXL6yXGoeJhdnPTFsNMDbg6XymwZs7vMI=;
	b=lBPypO0lKJukqLtOgA/tFeelDv9HflhflF533Uey3/GOWx7O15rIaex11A35mUVCxWxU
	 9VltleZPPHIgnAvsRUZ5erz0ySvqnMHwYob/ki/IwzNvPM8h418askZTaN62oP1OzZHZe
	 gwGZvnK6QK1fX3QCnHM+Plvo0ptjv1Kq9lGjMFtGEsIVTo7EzcvDR7Sbyc0pLW5ef9mDh
	 5VR9K+FoduzNLaaK5gL0Cw3X77WHj0qiVFvL9RIera5ZmOeiR7w++XnUPZsJuscfZUBEa
	 woU4nTw+4bAEeMlz0685yXB4h69EBFDNGlwRvNBI0BMxKSKtbFHH17DbiZZTKNh8T2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U4t9w83X;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B01606A33B
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 17:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18B01606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U4t9w83X
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-387504b29bfso8013545eec.1
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 09:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577658; x=1797182458; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QDbJnPdDVAfXL6yXGoeJhdnPTFsNMDbg6XymwZs7vMI=;
        b=U4t9w83XovgJsJKKTZwvLk5MvMGbj45CjJ96Y6XAN9KfoIP1SzRGUDh2x2/dSDEX3s
         r5ADcDMc8ihymbHAUPh2Jkra3s2d4oKMZbpv9TxxXZvR/2LSQ4vO5mzq9zsptrofw8Hu
         2c4pYr2iAyPGM2Mme8Cr21xCmM7Nsr9kKMCCiYYMVckODD3FAXD12WSznFswg3u1yxMy
         oBzgjfVBheEppfHbRZZnqcz+XGVc9yVaNUT/uiynkJ6mTaE/jqcY0/RcfUw4lU6yo5B9
         DvHKcYqW0HW55/IAeThKjXB8Vck8X7yUgU3+xY86a7kMZ3uswwVmDa6txreDmMEzoCUm
         ZDiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577658; x=1797182458;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QDbJnPdDVAfXL6yXGoeJhdnPTFsNMDbg6XymwZs7vMI=;
        b=wi+oGnojTRo3Gmj9FGtmewIoU9oLrdOdctUzrp6WdbtHEhtq929fXmRRBHTR9GX9K3
         9lPDtZzKKYeoq3+z+H3pM9VdhVDhtguGpjMKxYUfBY4RcWSujhUw7e0eBNBno+y2Gfo9
         16/WalASeLtaIm10MfMaLX0E2dMKZPCKNgdUnTI+hAwB7wTRXp+B9xBJHyL0Ks46To+G
         6ho0Txtv0vmNFlJyZxjOqhRbOjSCidk6XNMq5D8hqyCueCFGR5801hHiZBrexHaz5JsY
         AN01PC75JBNc8CAxAjrryyyLcbTMVS+x2LchO8n4pjt8Ee0d/Q8CwbhBVVma3ZzhRupN
         yPDg==
X-Forwarded-Encrypted: i=1; AL+hErEF7Tr7jmAIs/6F7I1fE9WuXpLc0mDj2yMY2G3GsgoZ8eAuvrT7lzQpcr88f7Kkr1wce6omKWlixlsz@vger.kernel.org
X-Gm-Message-State: AB4q+uF1/mH03OpTHkFFyS4xKvFLZn3m7euYqPJJM9s2UgwylZR04R/t
	tqXju55rQY+1clgI033fRlgUk277U9DAgnpN6r3zfSYXa/eA6FRRE2lwG80GTzVq9aXKSlIxeMc
	WYo+AbpyNNA==
X-Received: from dybfc6.prod.google.com ([2002:a05:7300:3e86:b0:387:4aa3:f8f4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:8311:b0:36a:1709:458
 with SMTP id 5a478bee46e88-387521653b8mr7971337eec.27.1796577657829; Sun, 06
 Dec 2026 09:20:57 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:50 -0800
In-Reply-To: <20261206172052.3906812-1-irogers@google.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172052.3906812-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172052.3906812-2-irogers@google.com>
Subject: [PATCH 1/3] pinctrl: apple: Set pinctrl_desc.owner = THIS_MODULE
From: Ian Rogers <irogers@google.com>
To: "=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?=" <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Sven Peter <sven@kernel.org>, 
	Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
pin controller module pinned while consumers hold pinmux reservations.

Because apple_gpio_pinctrl_probe() omits initializing
pctl->pinctrl_desc.owner, pctldev->owner remains NULL and
try_module_get(NULL) silently succeeds without taking a module
reference. When built as a module (CONFIG_PINCTRL_APPLE_GPIO=m), the
driver can be unloaded while consumers are actively using its pins.

Set pctl->pinctrl_desc.owner = THIS_MODULE.

Fixes: a0f160ffcb83 ("pinctrl: add pinctrl/GPIO driver for Apple SoCs")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing struct
  pinctrl_desc::owner initializers across the tree in preparation for
  follow-up __must_init annotations after v7.5-rc1 lands.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/pinctrl/pinctrl-apple-gpio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-apple-gpio.c b/drivers/pinctrl/pinctrl-apple-gpio.c
index f903d29e8344..a2663d8b05bd 100644
--- a/drivers/pinctrl/pinctrl-apple-gpio.c
+++ b/drivers/pinctrl/pinctrl-apple-gpio.c
@@ -496,6 +496,7 @@ static int apple_gpio_pinctrl_probe(struct platform_device *pdev)
 	}
 
 	pctl->pinctrl_desc.name = dev_name(pctl->dev);
+	pctl->pinctrl_desc.owner = THIS_MODULE;
 	pctl->pinctrl_desc.pins = pins;
 	pctl->pinctrl_desc.npins = npins;
 	pctl->pinctrl_desc.pctlops = &apple_gpio_pinctrl_ops;
-- 
2.56.1.915.g69d5ec7298-goog

