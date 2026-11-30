Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076404;
	b=Os210ojZABQrfk1NvCTMvNG1pxmRt6MXbBoDYHAFwvkDbjq+fuW5MvYuicZukPyhCY2J
	 1ApJKT4FgDr+eW/QnphG/c0jGEwtHVti7JEZlmdjqbDjrUg0pkKLKkk2NB2CNmhACGUIh
	 ZOXdYlz+BEIk9gvYJNtCPHtpjNHEYftByjcM/RVqaPodfO58tk+IVRW8D9zEzbWidfaDW
	 4oILHV8DTO+jpRHJMGga2hfbrF06B4BhRMUmpQ1uRZJt+kLsFK1CssobVa09y9v5PaUqH
	 ZgM0mVULDrvToPtDu+lSA9tT0GJGNNTuJyhGGbUBUdO4fopko6CzveGJhc1oDadY/wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076404;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQD9619JFqCRp+OjjrNABLUrMH3Xcr1uU0Nk1BerClg=;
	b=PE05dm3aWLsvUmpo2Us2j9ll3vEJtLFnFUPOoR0xwE7lp6bhGxizvxH9bRtC56dT/EDE
	 OQCvqttqsu5cvSKa7L0FLoILQPsOawCtjnW0K1hT4f8P7u5a/RuOHn5bZ6s5xaCljdC7+
	 DDi2xiEtZ5mQKuHI4XF4wvRTg3BmkbYoxLAEmeMAuwMSEJXaTXzV+e3sVZlj8sVWAKnuv
	 DPLqEHnDZnk0HzQR9+pWAkTd+vtMiKbRzabZEIze9Cutsq3Y9zPjOKFQl1V7TEmknds1P
	 Jlm5Y/Id4CpWYTf/62gfJMSAPffxiUGLJW8qOzVOoFflsK+s8gTmabHXNwGtii/D1Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZA2MjYyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72C0606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 22:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZA2MjYyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949891F0089A
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 22:06:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076404;
	bh=cQD9619JFqCRp+OjjrNABLUrMH3Xcr1uU0Nk1BerClg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZA2MjYyEXQY9qNKKESqgfNWu9uZjQLo5JvcHR/09s2wH1YktQmIZ/eP/5JhFeZsth
	 alZ/2BO9p+NnPyP39vkH3e5JbDCZLDkTvjGEddVVebpxkas+9XMZ8mm+Ho4ELQj1ah
	 /4715YO2w0kY3PZ6tVl+tQ/xBluD5kZfy7+0URv7LImLdMEM70/WA71QrIBV0nN2Z/
	 DTa0zLexGWzWjIdko1eNSIzLdlNBsThwMDv+PDFkyrsgSqYkv0ytWG3amKkRo6+TH/
	 Vhsa9qwdyiuCotl+LdWuKNMmvHnujpreGubyFSD22KZMqg4/suNOy4EnS10SDyGxzJ
	 iAISJqGN9msQg==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso103651451fa.2
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:06:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGNVz6NHJvLRWEjXvqyb+6wNw//SVUI93MGUlwWk7zN3RRKpeR0c6t66ZN43Z+OLixCWMlSe3btt4AK@vger.kernel.org
X-Gm-Message-State: APuU4Z+I2QAEr0t01u8B1h5efX1pReIKu6hnpLgdh8AVLOgX8QcB+8KR
	dgK31ob7FDsyJY5a7yxGoBJhsHM5UhbigEAHX1oLw98Lmbdonb3GOxRXEaMxMpauvFfrJKBruVx
	Y92W9lWLPz7iCx+S6+F/N4LLYRAUIIBY=
X-Received: by 2002:a05:6512:132a:b0:5c1:6060:c0f8 with SMTP id
 2adb3069b0e04-5c1bc812dcfmr9989461e87.48.1796076403374; Mon, 30 Nov 2026
 14:06:43 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <sashiko-outbox-228534@kernel.org> <20261123040142.48880-1-joseph@telaak.dev>
 <CAD++jLn0uqJvQPb0ZTZsuaVANe8GqO+jADj0fSFK2g=jf8cG8Q@mail.gmail.com> <CAPY4CJ7ycP8GzvC9CWtnCkro_6eHavk3fUsEmMy5qE9nrkyNjg@mail.gmail.com>
In-Reply-To: <CAPY4CJ7ycP8GzvC9CWtnCkro_6eHavk3fUsEmMy5qE9nrkyNjg@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 23:06:31 +0100
X-Gmail-Original-Message-ID: <CAD++jLmENgYFzO2Ci_3TrxV+9n_16qA=f=xOzjekjk6oM=q7VA@mail.gmail.com>
X-Gm-Features: Aa3M54qHkkiMb3w1TrA8F1e5293NS0zZlxm5-tmLLUo87SeOSm4IEQ2lTYOoLwg
Message-ID: <CAD++jLmENgYFzO2Ci_3TrxV+9n_16qA=f=xOzjekjk6oM=q7VA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] gpio: Add Siflower GPIO controller driver
To: Joseph Telaak <joseph@telaak.dev>, Bartosz Golaszewski <brgl@kernel.org>
Cc: sashiko-bot@kernel.org, Michael Walle <mwalle@kernel.org>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:03=E2=80=AFPM Joseph Telaak <joseph@telaak.dev> =
wrote:
> On Mon, Nov 30, 2026 at 10:49 PM Linus Walleij <linusw@kernel.org> wrote:
> > Does this ever happen i practice or is this Sashiko complaining
> > about hardware glitches?
>
> Not in practice and it's not a hardware glitch. It's a probe-order
> window between the IRQ domain's creation and gpio_regmap_register()
> returning, which a consumer would have to hit by requesting one of
> these IRQs in that window.
>
> > If you really want to fix it I would say approach (2) persued in
> > a separate patch.
>
> Michael's IRQ domain cleanups series adds that as create_irq_domain()
> [1], so v4 will create the domain from that callback and depend on
> the series.
>
> [1] https://lore.kernel.org/all/20261126153600.299724-3-mwalle@kernel.org=
/

Allright! Bartosz better apply that on an immutable branch then
so I can pull it in as prerequisite for the series.

Unless it is already applied?

Yours.
Linus Walleij
