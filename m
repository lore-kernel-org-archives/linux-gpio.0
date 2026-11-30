Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997852;
	b=f3A5nhedDM73OmP0ttL3R8vD4URYegQjT0TCTlJKnEj1AdKluRj2Be4m/Fe4lW+tdrAt
	 otGuq42QEWJ65Bs/CRBlRbKJokFoYyixsMeTN1Ec+qNihByX+ymwdEa9RJ2laYv/G2UFV
	 iFpXlqsC40VeG13uRcbwucQBWoiwqioMtVRiBhw4wwafcN6su6NMfUMIUrJXGd7sdjcWg
	 gP7JUpcr4bIahOcaijYsh31MYZGfabxqacYTTHRtFfOd60OK2GkGadIzbYXwgRjwpLS+p
	 H3Jm+oeW3nvQc9KbjRuApl6d3KnOzV7bVYDEg0oy1DYLkDReHVmKQkZoMwYtur4r9iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997852;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xqIQ7Zb7NYsjENRGhbQiRmDHA7kwAtX89JEz37v3wns=;
	b=J6Sg4TAO3f+Hc1sTEBtQZl+VC76WGsKHJFg4o8PyTTqdMJK2TwGGthBmzQVpdVg0Bzdp
	 eOy8eFYAjJSq0t9lI/VFJ0VLt0tP9IX7U1PPnlZfg6Vzqe71nK0Yf6orU1q6FKbV8hjEt
	 LQWctuirS0Ckca8KAPkK5Nhu2lP4PiShMmIwb/WKMv9vQuwJugUpq23Gdn+mT+6cLkqFX
	 UFNw0VAmegacFyxnKVOVsy62yCAfZIs9scyZ8ZR6b5Ogbo7+2lf7QhXAxWAtoElIJb0oa
	 l3nSBfG+YSKjHUh2Awoe+bk5FdPrFhC6BjMG6u+sOqPsmV8qpOlypkmk3nGvfVloo6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl8tbzdF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B36606A32C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 00:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl8tbzdF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856721F0089A
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 00:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997851;
	bh=xqIQ7Zb7NYsjENRGhbQiRmDHA7kwAtX89JEz37v3wns=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Jl8tbzdFyyjoqVHxWbXP6hGlaJkBip61xSjvGVZnQNrugk/B3heVYVKHxo/sxom2K
	 cmwKIqSQDBi8MNKw1izlpYBrKBZOZGWqxhRP/0I74k1uIj3mUQiRUcyVIJrv3KCo8m
	 qPmtp6UJw/UnE/htJiqDNeReakKXTqogpunad9xU2fhRzvSC6h+0SgtfaTroFzrfZe
	 wUANfUX+pUuRt/dCKv8cr5Vh96j6AXCM5QIc9GDd6yIVdRR9utlGXmu+ldOfSQ0RL2
	 +knzKxACxcgDR5qrlssb+77Dz+/nTKCYqlBe4wPTMfd15xv/h+YTfaYkhXAGD+FZgW
	 aprTFrD8aIn9A==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae81ae52ffso75221121fa.2
        for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 16:17:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH1h2dtt89IGvXV2OLXS44WfHoZrcLZGAQZl+KAkSdejdPDU0AVUCXZRJvCiof/UAj495gXCBbxWVr5@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ucotza9R2pYTlUQm6Gn7nN2HBdLSMOdQgI8aYt0St4v593cX+
	g/rlr33tKMxJyzQYPqhqW0hcqkWKsEVwEbniGn+vRunSuFDEPC/6eGXnM95MqmgAfGKrNs5mh5m
	ajx0+5fFvpCAxFZiAYAEpguYeuuXC2WM=
X-Received: by 2002:a05:6512:3c9d:b0:5c3:4a64:9864 with SMTP id
 2adb3069b0e04-5c34a649b6cmr1221479e87.8.1795997850293; Sun, 29 Nov 2026
 16:17:30 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117091944.12082-1-hsyysy@163.com> <20261117231807.264348-1-hsyysy@163.com>
In-Reply-To: <20261117231807.264348-1-hsyysy@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:17:17 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
X-Gm-Features: Aa3M54qxcFNXIu09vtW8laKry6A9sxWDBvEBneedTVYeC43PWCD0afhUSELBQqw
Message-ID: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
Subject: Re: [PATCH v4] pinctrl: sunxi: request the per-bank supply optionally
To: Yang Siyuan <hsyysy@163.com>, Mark Brown <broonie@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yang,

thanks for your patch!

On Wed, Nov 18, 2026 at 12:18=E2=80=AFAM Yang Siyuan <hsyysy@163.com> wrote=
:

> +       if (!np)
> +               return 0;

This is good.

>         snprintf(supply, sizeof(supply), "vcc-p%c", 'a' + bank);
> -       reg =3D regulator_get(pctl->dev, supply);
> -       if (IS_ERR(reg))
> +       /*
> +        * Use the OF-only lookup: regulator_get_optional() also falls ba=
ck to
> +        * a global regulator-name lookup and could bind a same-named
> +        * regulator that is not the supply of this bank.
> +        */

Is that a real problem or a theoretical one?

> +       reg =3D of_regulator_get_optional(pctl->dev, np, supply);
> +       if (IS_ERR(reg)) {
> +               if (PTR_ERR(reg) =3D=3D -ENODEV)
> +                       return 0;
> +
>                 return dev_err_probe(pctl->dev, PTR_ERR(reg),
>                                      "Couldn't get bank P%c regulator\n",
>                                      'A' + bank);
> +       }

I think Mark Brown want to look at this.

Yours,
Linus Walleij
