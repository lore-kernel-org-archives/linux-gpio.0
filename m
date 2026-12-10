Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941762;
	b=mTRc9/SIcjHrV/fSNSEJj1/UvIwd5IszAnX8YEeHQe3UrJ38T2YV2vh1nyuMonudOsJW
	 /ahj04pjysj0aqmc/jPWywy7vX3i4ivcigRZwOVbNWfxA1qIZJpFKOv92ifL5PKG+0UBK
	 O5l1kCs3yzgGIF4IsBjS2TCrGibafJUkIoZjp0m2y19JvKnsdfRsiYGzQxOMjQPTEczHv
	 8QYC/4oZKeeKLf1MjIsumI1Ldc/wtgxzJSYuy4o6GzfDhbInWwhn3krG7j91PkGn/Aj3X
	 rfRx1UuiYwJrwSHH//3LFhcR88tGPYYYWo8LTYcdgQgry4iA8gl2eCorXw9F14BJ1Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941762;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DPu5dZoT+n6bXnWJZkJ0VhBns9n0cOi7hUPhlA5ZT8Y=;
	b=oCJb2Qx3UefhJTBD0yxdJ/lqo6DdtGVAZ+ZogOX0EsQZnQPONc14pJLBspifiU6OSm0q
	 DkeAhphDFbyQBCTEV3GoceumNcJidvvSvROoAYgX6KKZW8t933/th5OS1q/5Iw+J8Td3P
	 Rn7lPUNJ/+0ZYadOTEI/4NugARJN0IVw5o6IsRzgw++zex4CS2M92Lin4QPWDDDB/oE/m
	 9USZ7suwcEYm4IcCTl1fclYX+XE/HlQ2I0xL92X+PUBsnDhjMXfXLXod43yK0PC+87sKh
	 8IwFq71nGwcUhe79oXjT8+FrQv4HM6sco2VsU5du4caZaiCxP+vPcbOEkLWqepPle/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DL2SVyTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D620606A325
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DL2SVyTf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 645F71F00A14
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941762;
	bh=DPu5dZoT+n6bXnWJZkJ0VhBns9n0cOi7hUPhlA5ZT8Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DL2SVyTf6cKjUU+yMn6Ddu3lrD6o78G+6Vgb2TCl2xL+mJtfoIIP94ucWNU5yhenZ
	 AUikV8ygVBZwkwLD6k1I7fS5wSdYkdK4I7uZ6I8QbZptKXtEAMZ3ey+QwijTMKNOtf
	 XeamKUmg6F1Gk2DmCeaVzEbn11CM1SgmGk+zGst9qIX5GT/5aB8ITHcebk74uIUCRm
	 /i3qgTNw2tUm1Pmaiw2kMMS8iiNrojfnMZi+9SyiIaAd3WU1wkqER0lWjbqb3zYqNh
	 kpFUC0ZapZyD4SAjWB/ZfmY958Zw3HCCKpG0P1xXeIW4L8jKSaosXkpYARPr2/VwjH
	 zhX5qGN/4BBfg==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso3466781fa.3
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:29:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGWaUZBQ+UbIJPDmtPgUirs7JPKrZPAwQt7lawP3+vlex8bAxsddGVbjTlw/e9LoIDLlyQyEKlaMWXx@vger.kernel.org
X-Gm-Message-State: AB4q+uEfG1/pB2+wmWZpXekbE8qNrYyOvDDFNx51UIxCvMRD6WIYpb9d
	88BG0kULzSj9wlDI9CIxROJEJOgZ26HYyq0s+QRV6hpg0Ijn2WYufpbcJ+I5C9yhDCd12H3LcJd
	3vunvniw2RxV8+rEOyXIMyTSiUoQ6Dwg=
X-Received: by 2002:ac2:4f03:0:b0:5c3:9848:26b0 with SMTP id
 2adb3069b0e04-5c50552450dmr151990e87.34.1796941761191; Thu, 10 Dec 2026
 14:29:21 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209155314.2686390-1-mwalle@kernel.org> <20261209155314.2686390-3-mwalle@kernel.org>
In-Reply-To: <20261209155314.2686390-3-mwalle@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:29:09 +0100
X-Gmail-Original-Message-ID: <CAD++jLnR-yw2tE5k7-vt=nVdcGEu0LOg1V77PVWZF5V8mEMECA@mail.gmail.com>
X-Gm-Features: Aa3M54rsOKdHaEm3E6Lcw-C6DTh6VpKMsy2VxPNKMvcjGcajxJS9kTH5wHSx96k
Message-ID: <CAD++jLnR-yw2tE5k7-vt=nVdcGEu0LOg1V77PVWZF5V8mEMECA@mail.gmail.com>
Subject: Re: [PATCH v3 02/14] gpio: regmap: remove gpiochip before tearing
 down irqchip
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Petar Stepanovic <pstepanovic@axiado.com>, SriNavmani A <srinavmani@axiado.com>, 
	Prasad Bolisetty <pbolisetty@axiado.com>, Tzu-Hao Wei <twei@axiado.com>, 
	Karthikeyan Mitran <kmitran@axiado.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Lee Jones <lee@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Long Zhao <longzhao@ambarella.com>, 
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:53=E2=80=AFPM Michael Walle <mwalle@kernel.org> wr=
ote:

> From: Long Zhao <longzhao@ambarella.com>
>
> gpiochip_remove() calls acpi_gpiochip_free_interrupts() and
> gpiod_free_irqs(). Both still need the irq domain.
> regmap_del_irq_chip() removes that domain, so remove the
> gpiochip first.
>
> Fixes: 553b75d4bfe9 ("gpio: regmap: Allow to allocate regmap-irq device")
> Signed-off-by: Long Zhao <longzhao@ambarella.com>
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

There might be something to Sashiko's comment but I believe
you can judge that yourself, from my PoV it looks good.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
