Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941680;
	b=DsnQKZ/6CF5AxqlHFyiCKWCbK9N2DPzZd2U0VICNJa+ayzgqxZYTfuOnj9h70+O78J2L
	 XNUh8bUlFtevKnpanbjozsxZ1gUqaaizFa3/JE2j1CF4mdIdDKv/5oLeGkN0yYt4qKiDZ
	 oWi7VasChBSXy3qLKei7UNMy4LqMXqhkn3FyVx5XQ4k5O3VhLFfx0R80eBjSm+Af8IIBi
	 ZNPw8iMiXH0qx2UpPnb/oje6AUzqhutBNEBzPa1Ro7Jx9ayCoZGGMPKNWy126W89dg7Fa
	 xtjSjW4hNi+4OXRChMdX1zMKNpCYCMM7xRBPFHgcy5TYevwPlBsxUf7rmw6hAT7ohRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941680;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JZmAEneFigMmBj4tPYWxYcIz6RpUbNruR99Y7tfpKq8=;
	b=iDLAub7+ovV1TCj8XvgFHsY69ZcQ5G1i6k8ExS9K1a0bllD+4ShMjxIEOu8TVd6vw+a+
	 TyG1GZnRxGh3NZrXAi6Il0CnHatTgMhviw7ZR/gvHy4VwTmCL9vxM0PCf6UbPHf3Yhunk
	 Hts6gLKqkLNXMruHBKmxCSR6OnukWvNo3eXDQrtJFCSXlNweKLUEOTAhqH/o1UCBjxIua
	 4LOfnZApNDtCCdmtyRjIOjHDGcqPxzjty0MaUsmsN5BRN2fFXrMnA0rifUzb66JhFEisn
	 CzU1L6oATbqrJtt4V10EANAVZBXK+O9efSN9Fmtvdu5saqZ1NTHbQtoO/pExMmzcYUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwZL7X3u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB66606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwZL7X3u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20C6F1F00A10
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941680;
	bh=JZmAEneFigMmBj4tPYWxYcIz6RpUbNruR99Y7tfpKq8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LwZL7X3u2QVOo3RQkPnVhUBT9tf1OFtppJqhu1r7bSIJZeHd9NeSmDipLmuNxR96M
	 9X2cFLcTgAbCPX+8iOhc9l3eQZ/QCCDMIo7QjSdzlbyfnXqIitsrST6HQQRtPaATVJ
	 xnA56NLXm4a5i4QfHNSwCXMZ2fmH+D6RkB8Sp39C+AF08Diq0P9M4SCsZ1mqQtcGKW
	 EzDCn+lGmxOFsexLQAd6hqwaMmpD97m3oVo0l2X/9zLBy2pAyrdCJz4vDq9SdCps+y
	 woRDb7/hAsMwYL5lEi8MMhxR5uQhjXKKEHq5O6Fg4mP9hTvcLZcw4LDH5ugVMvptlF
	 ktyO53RJKfQZg==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c37939f91fso187331e87.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:28:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH5kLK+226UCds1swB4eXGaleJJBOS08LNKBWodKWLdShqTa5qQtOUOOc/Zl9IkOB+Lmrztfj3cBz1x@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ9MoEJqwrQ6/6zSgx/fxP503dsrkYIFD38cZj0c1HFeydjYaC
	mXiX0oAObhXaEoVWom7+9jFmFl78mBf1jGRYmoSSf5t0Lu3FHVtUr8Ca06H9ywZY2zsE3Jru9bD
	rRzH22LM0xM3Qlw8051th/WjLPlLUKw0=
X-Received: by 2002:a05:6512:108b:b0:5c3:9728:633e with SMTP id
 2adb3069b0e04-5c506d165a5mr23168e87.7.1796941678907; Thu, 10 Dec 2026
 14:27:58 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209155314.2686390-1-mwalle@kernel.org> <20261209155314.2686390-2-mwalle@kernel.org>
In-Reply-To: <20261209155314.2686390-2-mwalle@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:27:45 +0100
X-Gmail-Original-Message-ID: <CAD++jLmKRi4MZn6-MwNXTH1pbjc+rK55NH_n+M36y0aVKcWYrQ@mail.gmail.com>
X-Gm-Features: Aa3M54qwb0tCd1X08eshWt2EhC3pcZSAtSrzRbsgd3HI_W_mUOt0-pHH0Oi7Tb8
Message-ID: <CAD++jLmKRi4MZn6-MwNXTH1pbjc+rK55NH_n+M36y0aVKcWYrQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/14] gpio: regmap: use the correct number for .ngpio_per_reg
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Petar Stepanovic <pstepanovic@axiado.com>, SriNavmani A <srinavmani@axiado.com>, 
	Prasad Bolisetty <pbolisetty@axiado.com>, Tzu-Hao Wei <twei@axiado.com>, 
	Karthikeyan Mitran <kmitran@axiado.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Lee Jones <lee@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Long Zhao <longzhao@ambarella.com>, 
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:53=E2=80=AFPM Michael Walle <mwalle@kernel.org> wr=
ote:

> Setting .ngpio_per_reg to 0 means that gpio-regmap assumes there is only
> one register. If the number of GPIOs comes from gpiochip_get_ngpios()
> config->ngpio is still 0 and it's taking over the wrong number.
>
> Fix it by using chip->ngpio, which uses either config->ngpio or
> gpiochip_get_ngpios().
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-85577bd9-c441-47ec-b415-cd40acf50=
e01
> Fixes: db305161880a ("gpio: regmap: Allow ngpio to be read from the prope=
rty")
> Signed-off-by: Michael Walle <mwalle@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
