Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309837;
	b=qXu2TIZ5O6gpOFjSJOfvvBO6CwEzAnw2rpdwUWfLsns3lGfRtkmxwr/mtK91FQS9T1ca
	 24wRDOZM93lrCDqk6O1kyo0MijpMy6qPPA7S79C7gKElXcdAMjGPOxqK8ArUR2tOFSTlD
	 o5dnNx5QVR0fly43KW3UYu2Nzu2a+uX6NXeZULyiKp2ddfHtcHxZ+6lgIDmftvcDnEEni
	 JWj0AL4xSD7RD51qQV9vVJngot1tmQhn+ntK0Fl9uaCwPaHOtnIEeKuzcG33qEV3w5UB9
	 CHKuOt74q8mFNH4XeVbWkN7KCw3YDWaKR/elkyiUDxYMNOs+3/dnuXiVxeUmxwWmOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BEBuAPbXxTBy40Zr3qVl7wajK1QVnk+Yj/VUCWebQuU=;
	b=zLafY3QtDb3eKOq4hIDg+CQXKmo5HC2gvpydtgIyGZ9tHc/wKnrGUGL3kfb1EoYmAgV9
	 +YYkGf+P37A/1DSZWK5SwWF4gwIFNoV00v/6a7mZk0qiX+hWAjOgZMwUpD3RgEi9zTxUh
	 XRIM1UNVCJRkttTPvBYTtXRld4gpnHjUb7NZbo92soZ7lVqe2jJK1vCK9hFhQjCU7R6fI
	 7jPcIrkOUtx4hZZLH35ckpYO0Wfm2l3iTSa+udZKmG9Ep7Vlpqfkj36NHLsQReLR+n9cw
	 uF58YXwya4PxRh/sYtjG6TRo4wB62W7F4e3YS8YuKiqHALKBeN3CGM2YlqoUSt/eSfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fLvk/GJA";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09526606A32D
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 14:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09526606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLvk/GJA
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso12665710f8f.0
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 06:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309835; x=1796914635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BEBuAPbXxTBy40Zr3qVl7wajK1QVnk+Yj/VUCWebQuU=;
        b=fLvk/GJAxNlgaMyiqINqgJVahm1ScAyv38g9VBcDTopnmS2UtUVQiC+hPUDFaGj1It
         IDVkoTIaxVjw2uJweBpdhlIWF9Y6l5wH2gs9BqhYECVeB2lEkLc9nuOzVZhJPwr2qwEX
         az/Zk0Wm9PtwQP8vBLh3f0CGHXZyy3ZfLn20Ux0Z+UYwXieYbUeiyi6khn63JOeOrAad
         rlhRajeq0CszUaAIkC29i5uCZg7Cr0+PeM6P+5BuWEpxBYy1ok/hLCzd2IT3n0BCn5rw
         uVrqZYs0K1chUeMG5tzaJTaNgdNRi4LtQrm3bEfPCM7HmsYltHW6AXyCbZxwIGLxmR9Z
         sznA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309835; x=1796914635;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEBuAPbXxTBy40Zr3qVl7wajK1QVnk+Yj/VUCWebQuU=;
        b=Op40TdCW9lUadImX/08UNdf2vd4gnGR/FbFV9t77SrUORzUw1MDY9ooiS/QuMIy+/b
         jFl5fYF/mJ47I3gefa2UZ2dX8oY+OCWA2ZhKgF4bV2NWflmXDzm3cFZB6/XRloDgfOXt
         R0o8qwS6bj91HN1Z0wtby5UiKv0KlwT+JnIFjl49Ju3B+7Fg3O0kKxgnH6394bgM82AH
         ClDGvU4X1grQADfApAEekKWUMJDjlqir+mWUgN5mKEX4Mr6e+e0be7fadAfv6t5CNF8E
         WNpNPFD8D1t1juNPuKv4cVDqsetliwhHRSVb74+BBZEGUILlBnDJfHz/CL10NbywKCIh
         AWAA==
X-Forwarded-Encrypted: i=1; AL+hErEOiwdJCBsHZxwOFEO2tKrrCoZUmyqxciNOEFYBi0icsypfl5xkGnQnSzo/EJfhrbzCBvIPGow9NK4q@vger.kernel.org
X-Gm-Message-State: APuU4Z+TIfPcIjjf/xXLjhjdbg5ft1UehfMLxfseEs6thd3/TO+jYYYx
	4nYQ4Pl3xaYEZN22zrKcRg+SflngRgs5uTigEZXhvinjc1NcoCIcktU=
X-Gm-Gg: AZFdTZddyKtt2dLhWjqMDBwUdn+vHoKNqwjFLK2gZMw4Q6alRshIEzqPhpiq1Cpf3/O
	kPoOiA94yJuQTvGhnPMK+oHPSpky2VSg1UflmbgcqyA8Onh69m6ArlzhqbrHnpqs77P4P8yj0Bz
	KqD2mg5wIF4AKePIO5shvoNbthAWimSCqIFZqtmy/MDc1HNmGB7GvJDtZjGSJXuZl1EapQ0G8kL
	EADR65cNtHVq0XJ+FNHb28k366dFrtNzzWUtXG3xh17neBnDGA4CQUba6dEDNTxYPixnYUXkCQ9
	0W/2aKuFSWsA775U4+puZJCLQAUak7z4K/FCuFzNo9mmj3SsnO4qv0uXIAvPKGUIuDjYqQp3HhD
	bJ3EVqf1/xyREnFgxi1grQIEq86Dtt8CuVImME8C54rev299qWDt60OHS3Upsv0+G+yh7Yr3oRY
	mNScUXx1QEMTw7snLVmC+cV7hmkXR16DCZKlHBF3E1fw+2gKVEvN1p8C0hcuHhFnIoCqyGmRdcl
	Qyd7NI8Z6flUtpKha00QZQF1kiIBFXW4wvL5zW3Ynk6roUlIicOWE7zzGbjBvy+ZKbq6k0UgD83
	9vfejtmVIdrj3uw4guACgYhrXmmie73Lyiy0SkuJV8m18DZdOLSzP0ikhOGmn5Id35tH+hC0rJv
	aJZAv
X-Received: by 2002:a5d:65c8:0:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4abb2ecfbabmr67801061f8f.27.1796309835222;
        Thu, 03 Dec 2026 06:57:15 -0800 (PST)
Received: from gm-5411.seco.it ([94.32.53.128])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm86982649f8f.8.2026.12.03.06.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:57:14 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: francesco@dolcini.it
Cc: andy.shevchenko@gmail.com,
	brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org
Subject: Re: [PATCH 5/5] gpio: fxl6408: Add interrupt controller support
Date: Thu,  3 Dec 2026 15:57:09 +0100
Message-Id: <20261203145709.23443-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203130516.GA189372@francesco-nb>
References: <20261126180315.98034-1-gianfranco.mariotti94@gmail.com> <20261126180315.98034-6-gianfranco.mariotti94@gmail.com> <20261203130516.GA189372@francesco-nb>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Francesco,

Thanks for taking a look.

On Thu, Dec 03, 2026 at 02:05:16PM +0100, Francesco Dolcini wrote:
> I would suggest to look at the sashiko findings.

Yes, I went through all the sashiko findings on both patch 1/5 and
patch 5/5 and addressed them for v2 (dropping num_reg_defaults_raw so
regcache_hw_init() does not read reserved or clear-on-read registers,
and reworking the IRQ and suspend/resume handling as noted below).

> Anyway, I had a quick look.
[...]
> > +		irq_chip = devm_kzalloc_obj(dev, *irq_chip);
>
> this needs #include <linux/device/devres.h>, not slab

Good catch, I will replace <linux/slab.h> with <linux/device/devres.h>
in v2.

> > +		irq_chip->init_ack_masked = true;
> > +		irq_chip->clear_on_unmask = true;
>
> Race condition if we unmask an interrupt with one already active? The
> register clears on read.

Indeed, with regmap-irq, clear_on_unmask discards the value read from
INT_STS, which would drop a pending interrupt on another already
unmasked line (and regmap-irq also updates INPUT_DEFAULT_STATE before
masking when reconfiguring trigger polarity, as sashiko pointed out).

For v2 I have replaced regmap-irq with a custom immutable irq_chip and
irq_domain that updates INPUT_DEFAULT_STATE while masked, saves any
status bits latched on other active lines when clearing INT_STS before
unmasking (waking the IRQ thread via irq_wake_thread()), and handles
RST_INT and wakeup lines across suspend and resume.

Best regards,
Gianfranco
