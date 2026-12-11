Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999480;
	b=eQGgx7GXcsotLwo3IiiYD/QHqMitrzqdzzsgmFeQfJR/onEWE15crC7hBFk9ofeIn77V
	 edaE8eS4za9wcvSIyZb070XpHbIBiZRzUoy/EmnusQIDoBmpZxNfW0viCU7QJ3o8mjviY
	 zqeHMIsYw1xYMfCyEMq8/X+ucx45iNVApfsE5oYjpW4zPes/XjGCDow3eJzJepSzA1FAT
	 sZru0QJwbZk3VzvupiMGrZosy+UcEHefJNZIxt9fCDT3LU9Ws3vkvuWh5wm4m+VA/hu/I
	 uE194xHpHqJapEFVzKLi9y6uWvmcE7WRdUBs4E62N9o4iDPLB3nfDtKu/UE0Vrh1DEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XcvB2jeUAFJBh4klKnqYLO46AwpIV4lDJCtAwkY6eRo=;
	b=df5e80vU4kB/DXUertiDweDzyfNTKr5LLhuQBp2aoNCUzSVDdxBFH8bKRgBAjHRE4JXf
	 s1V6vBW8kdWSXgbdDUGI6NIktCu92c8LOSKR/8FM8r+nFrRNOate1OqoAnPy98X82V3XB
	 yDfds7cNfVREQ/SwUXOd/h7AUduP50z6mGsM5+x9OWRS0pB3WtZfvT3SAtn+YgrZt/GlJ
	 blar1hnc7Fs/28I1kQLcfH1rV+QaEIqQbyz4XvXODADnYyWb064ziaAcqrsPh7j3JK3ze
	 /6IlNt5zdmxO8jJts1MfcDKN7m2KJf9KESX9nzNKKB80gyourmnAd/QKzuZ0D06BITA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsvUyqW9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D291606A325
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D291606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsvUyqW9
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4e04eda5aso4864507b3.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:31:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999478; cv=none;
        d=google.com; s=arc-20260327;
        b=iey5oLR4A0xIywvmgATJqoFHZ8b4aZxtoEKqycllMMIEun1xmiobyn9NSqkFfr7IDi
         BM72EGBEDI1A7lFAk9d7/7e0SAayKigMjkJ0a2YCuvZYQE58qL5FK6KKcRDxjxQOA6yg
         JSpSvy6VBZlQUQevBwNlMc8JUQovueb2cXdk5UjMCppxWoEWhi93hTbQUf7jv2v8YGDW
         A5pxjCdOUUD710cSI7efZXLYKirWcxyErBGVohJ3QTn3toLrDGSi/jDxAdaRGTiWkba8
         HQK/QlTmCLJ6lG7CYu4c2r6cNnf7KOzen+poxx0RADdY6uATD7ak15MNQnFmOkkK3tTE
         t5Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XcvB2jeUAFJBh4klKnqYLO46AwpIV4lDJCtAwkY6eRo=;
        fh=sjGe7zee0/DjS6BpR4DysV7sF8+cqGFRQCwcabA3lxM=;
        b=Gceh4V2SqHzs5kBH0xi5aV07pyj5+Emgr6/QorYG2nHUDLUCxJyPnHxGg9xgBFHPcM
         mNlqZPIZQPb4wjX+9X/f08NpukVtLT56sCtYdbIAgSFJGD+JF6SrW1NTzHFeEQWxdxEO
         b8P3nT9kFhbd0IpBTaEJYmL97TugWwlPuRx9MjyGiQLeyYCl8HsrkxzdIcUUI1DOWl+J
         ZHZqLM0aEOIdBAGfAPBy51qyiQtEby4IoPMGBe9tTwEJp+CXwdHMwApqL+7XIYplObMm
         p6b9R8P4KDeBQsm2a14/6Bmd76vlZIbh8YBgNYKVtECEVdSX9UhBHZFr89Dbho51egEJ
         ESNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999478; x=1797604278; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XcvB2jeUAFJBh4klKnqYLO46AwpIV4lDJCtAwkY6eRo=;
        b=DsvUyqW9g+aygIYDzE/DIArcWYXnkm9wBW9oAm/XvWOQ+6gRUNvYTIm4ieAv2WJdt3
         KgLGQp/Tep0EGc9t0VVXaf61neBuC2FAxfDP52+MKQNfrfgEWElqazwRlYwhvP6Cx1Tg
         dQsoeusjr9OBS7OIENSIzy+AMUOkQYr2HD9N+QNvgateMebgsyiNFvdL9GlEw0ym9Dnb
         va4re+cPmDhk30bg/MfpoSvjpQ2MmCfNABadpY4FsvwmOtq4EcKLvZlWIzYNXUgT6B4X
         oyJ8J3hK8hUNlR5cKxWAy6qiQiZ2NYz2enWZh1MbLnXRFodc3nhry8NxhDfdTutgfXLM
         GhqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999478; x=1797604278;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XcvB2jeUAFJBh4klKnqYLO46AwpIV4lDJCtAwkY6eRo=;
        b=pa6/QFJ+RTpKaSUzvBDHlFE69sOgLmtgxhjyadjO5rLiQsTGd6EMP7HLJmE5tsCZIV
         N2d7cb8RgJ8kbXoLxkFkj6bvwQUOj9Zj5b6fgXr20Pn1fyg2dXAO/zN0XaXghaKdDbLQ
         KXSzHEjUa/LOMrqdT5gjv7lW8jle7Ee1v3oUP1k7RaE/7KhPvWzQR1T0bMkLXwYnnjwe
         e86kS/h1e93BSeYJAdW7pMg1QL9AATMeGiY4mD4AWly8f3PYQaRP2oD2zaNT2kgD95/N
         TCYVkiKRpfCbGlId9GM4MGCHNBKPlCIPdebOChrctYn/TDZxgsN3Xt2/Ad8xWnPfALBv
         XXaw==
X-Forwarded-Encrypted: i=1; AL+hErEheLkKoG3tIJ/h6KDzeWiH/M6Kz816tb48uU4qpFLuZHi5yYNOBKoxJLB4ich8OAzLo9RkyjROsdIo@vger.kernel.org
X-Gm-Message-State: AB4q+uEUtFVPAKaA8vbY70KGNHlCU7hkheC7mKqHLtxlRaMk+bQJaP9N
	k+DFySs/IoOfmvYguPZcXgYG9eTolwry3Tk830xKGf95HqrYbw4mcb9yBNOD3pxu7kgJOwAYR5L
	wRaiWIvdtrxmJ+po9FSf1fF/YD/0fRYycN053i44=
X-Gm-Gg: AZFdTZfia2Bgndq/7mgeaDdcpoMbqeEeD/s7LWMizs0JuRtO5jdeXnAvR+yptfTtBnj
	tJo5n6vm12ywgl8OPVAu9Rvo4hY+hLwQ/imx2dUqscTNI3MwaWxrpes1o1IUPVzTYKzrBVQYlB6
	WgARwZmlOMjN8xWgbXNz2DJiDAk58S6M01Y1iRJAZaIVp/INcNMQCJ/a6hObv0J1RQJuli4lNmt
	HXO1ja/xb3pHjZWe5ilERUtR/V8M5bPFUTW/nf7sm8o7GwbclkT1pk7Vs+J87GSvRu6+It1BAbE
	oTqhMDjp1UK0CpnZiNCgqHUAfBrprjOlg0wOZNhbWd5l2eA/BEWDzrZPmKPsezrPi93rNn0cqLA
	jLNw/+x/heTSEJ2LjBQ+CMEYE/5Z5XY/1Vm85tQ==
X-Received: by 2002:a05:690c:39b:b0:8b4:b5e4:e7a4 with SMTP id
 00721157ae682-8b75ea927d8mr18818567b3.21.1796999478487; Fri, 11 Dec 2026
 06:31:18 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com>
 <axvppZgAWk_MKeil@ashevche-desk.local>
In-Reply-To: <axvppZgAWk_MKeil@ashevche-desk.local>
From: Timur Mirzoev <timurholcim@gmail.com>
Date: Fri, 11 Dec 2026 18:31:07 +0400
X-Gm-Features: Aa3M54pv1A0yF81xoZixnmWdaUoxDzPv5WlRr-micR2Y3WiGE6XI9zHM-PqA-tc
Message-ID: <CANRTNrM2gzqBQnA4wA8Cmm-X9v+zfGyMJVtSWs4A_DonLUQCkg@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: intel: Mask and clear interrupts before
 requesting the IRQ
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 02:16:37 PM +0200, Andy Shevchenko wrote:
> Can't we simply register an interrupt after the GPIO controller registration?

Yes, that works and it is simpler. Once devm_gpiochip_add_data() returns,
the IRQ domain exists and ->init_hw() has already masked and cleared
all pads, so the stale interrupt from firmware is gone before the
handler can run. I tested it on this machine (warm reboots with and
without prior dGPU load, plus s2idle suspend/resume): no NULL-domain
dispatches and no hangs.

One difference I see: pad interrupts enabled during the registration
itself are enabled before our handler is installed. When the driver is
a module, gpiochip_add_data() requests the ACPI _AEI events right away
(they are only deferred before late_initcall). If the parent line is
not shared, that is harmless, it stays masked until we request it. If
it is shared with another controller that is already up, an asserted
level-triggered pad would be unhandled until we request ours. The
window is short, so I don't think it matters in practice, but please
tell me if you see it differently.

v2 follows.

Thanks,
Timur
