Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411468;
	b=VBfmWQ2m72moDBU4Kd1slwsVYFg8gGfTmWzXX9Mh5NhNyW7M8aN07nkW/QRUwvhHt+Id
	 HHSw4nVsgH9TRIzBIt0nma6AVg4v8lvGrJhDjUiGrfe1n6wNPPQXrCzDEK1QXRX4MlP80
	 cNxmMzPClcwukIlT697r3kah18NtC5JdBQiBJu2b3ejpiuVz/3uK5r35F5oG6cUQrXC+x
	 ygUZ5zBFikI3IFSHfpOSBu3THzsDbeizpJJak5TaDXoQsGeym4/rNziN/PRtrkYcdBjED
	 xumJyguKdfVtgHZR/XD2IAUtzCvvWsD84toUcfEITBepth+eg+KcOmjRqJdKtxDeYSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411468;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xgM3+MxZIvV9K/v9PmhGZyQkSjEFT/E7l0G+zZHPd/s=;
	b=mMUcpLLicCUGIoumKPyt9a0xo2sBokrr+Cu0zN1OqRz5A6Xplkuo+meFRuhnJSHNx9ot
	 oL3vsfnRbHL+SwzUvyRAAInidld5FTg9QZMz5H8hjdxCVurXY2AJnYXxQe86fgvhcFD04
	 uYAzOWn9mLwRR6Y+RmF3E4hOOUTS9V2qFwDmPnpR92x2CRiV9o6NlAMaKeRovpTwWdGZL
	 Ectzg3OxclI/z+FXrGFZjrMqaTkzpqnAYczBLE4VW57dGsj7mHFnxzeQGnG1uzpBPdMvX
	 nd57W1i/HMdORLqhL2/d9M5N4RIOZ13Nw8H6F8ypiHRbMi7OkvA4rQm0rsv6Vd18n0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LF/nIIZ1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C59E606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LF/nIIZ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E681F01565
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411468;
	bh=xgM3+MxZIvV9K/v9PmhGZyQkSjEFT/E7l0G+zZHPd/s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LF/nIIZ1++5b6zL4bsJyhycpUTNb4g2lmkmbH6svpagEVLkthwdO/3A8Bi0hN0WUr
	 Zphy+l21FAu9gv1qqnu5oznJzKS43gH+VROj7CZoMhcJBifHwva8ENeAq+gQzXq586
	 Xmg0sq33qFOKV3jZ217IG4E5GAOgKgOMLGfAu1vESIw2I7IMqIBlNfz9OjIwyfil95
	 9nI5EENylbWLKAEO+SHjxEauDHmuPNJlw8ObdXc7oaOyGpALPFf91BXsO/eUHBTq6y
	 jYSKjk5mfJT3V/iVa5NgXVn9LCME0ogUmjJ2J9P/Ml9UohegHfrGVRvOhW2wVxb3u4
	 mw9meXyJWCoYQ==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c51c54a17eso1641925e87.2
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 00:57:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHAtbOK++JzMN1PzpPOEeOq/ZDKjEf9rJuJCJIpFIk5tUSLXqkFJnmZVFSwiQFmlOKAPJJrYDOlLYBP@vger.kernel.org
X-Gm-Message-State: AB4q+uGOx334Pfm/Ucgfq4zLbbm1DU+AxV8yiUIClgc0vQkUXlkcPrGa
	P7U9SLjNZFxUYG2JQaIEE3zneouT/+OACvTM3xu6A4RpPSfzOY9kUH2uxQOc2R2Vs7ixdOjxgts
	K+ZiRNFN9//4jyIJ85pRO1J3Dy/4Au9w=
X-Received: by 2002:a05:6512:3b1e:b0:5bf:e540:85e6 with SMTP id
 2adb3069b0e04-5c54bfd9e76mr627525e87.24.1797411467223; Wed, 16 Dec 2026
 00:57:47 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:57:33 +0100
X-Gmail-Original-Message-ID: <CAD++jLkugvNnPN-8QRN5h6nTSrKJjKruXeTG54kafLAVYaGERA@mail.gmail.com>
X-Gm-Features: Aa3M54rtI4XZSXFhZmycQuFRFuVFXbeoidX0-s0Mh27_5ytvrYb9ac0Cv9sL8Bw
Message-ID: <CAD++jLkugvNnPN-8QRN5h6nTSrKJjKruXeTG54kafLAVYaGERA@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Gianfranco,

thanks for your patch!

On Mon, Dec 14, 2026 at 6:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:

> The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmable
> pull-up / pull-down resistor selection (register 0x0d) and enable
> control (register 0x0b).
>
> Expose both registers in the regmap access tables and wire up the
> gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.
>
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
(...)

> @@ -51,6 +59,8 @@ static const struct regmap_range rd_range[] =3D {
>         { FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
>         { FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
>         { FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
> +       { FXL6408_REG_PULL_ENABLE, FXL6408_REG_PULL_ENABLE },
> +       { FXL6408_REG_PULL_UP, FXL6408_REG_PULL_UP },
>         { FXL6408_REG_INPUT_STATUS, FXL6408_REG_INPUT_STATUS },
>  };
>
> @@ -59,6 +69,8 @@ static const struct regmap_range wr_range[] =3D {
>         { FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
>         { FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
>         { FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
> +       { FXL6408_REG_PULL_ENABLE, FXL6408_REG_PULL_ENABLE },
> +       { FXL6408_REG_PULL_UP, FXL6408_REG_PULL_UP },
>  };

But you clearly also have HIGH_Z also known as
PIN_CONFIG_BIAS_HIGH_IMPEDANCE.

> +static int fxl6408_gpio_set_config(struct gpio_regmap *gpio,
> +                                  struct gpio_chip *chip,
> +                                  unsigned int offset, unsigned long con=
fig)
> +{
> +       struct regmap *regmap =3D gpio_regmap_get_drvdata(gpio);
> +       unsigned int mask =3D BIT(offset);
> +       unsigned int enable =3D 0, pullup =3D 0;
> +       int ret;
> +
> +       switch (pinconf_to_config_param(config)) {
> +       case PIN_CONFIG_BIAS_DISABLE:
> +               break;
> +       case PIN_CONFIG_BIAS_PULL_UP:
> +               enable =3D mask;
> +               pullup =3D mask;
> +               break;
> +       case PIN_CONFIG_BIAS_PULL_DOWN:
> +               enable =3D mask;
> +               break;

So what about
case PIN_CONFIG_BIAS_HIGH_IMPEDANCE:

and
case PIN_CONFIG_BIAS_DISABLE:
for disabling the same.

while you're at it?

Rename the patch subject to something about implementing
line config.

Yours,
Linus Walleij
