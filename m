Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508517;
	b=37YxF/Rh8KWGy59HaAeo5/9P6gXxnStxT96vywUCGobi4C5xuYGrzIhxj8EgAodmxHjs
	 BD9VazT5U2DWrdxBfKlCWAwL6tVmd4+dphqZiMfIUlrUb6q4OPTBpW7VtApqmCRiC8Nwf
	 V4MiK+uyf/lc1eJEjzA+zS5QpRmCwxoy1IdhJ24DEH+zPUh3GaZYYm/mLx1xzyCe+LE/l
	 tw+k9Zx69zNysNAGm3DlhCaDG1RahYE/NptEU94frRoGINbRKIXd0kSuc8tT4FfGIJN0E
	 CUfHbkI1LRoIWjBe70yAazkMjQP5GG0lFzFrXx3OM4Mj8N6imXaDDh4meR5rz3vN3yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508517;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+zFYt6hHq3vhi5cr8Q2AZ5jTepdC3+T4gJl0p2aGm84=;
	b=TKCqen1sv5JJp9CtuU7JlIRBxShg+IVtG7B2/K9ua95S9zAz8I+2TtMZTgxGCD3EbEe+
	 /yY6J9pEfhUI8zLqZkA1ZV+WGHdVCBkM7PDmv8gv1WWgatWtg2ACTdg52iXHPJuKq2Gpp
	 RqrM/aNw6Lr+C6GO3LT+A7hWGuoC4lxicl65oEraXyp8fTr2/5TogfSdzl7MvC2qXHKSQ
	 A89uSLcsOTFQ3rzTg0yffQ6jMIgKFRYfuct5hTS+bobxsszTEMnBiBYuEfxUMh0jiytAR
	 QGHODrl9GlU8zkpV+wMeotoWrNKoMxM/4dIP96Zqv5ETsr1h5qNKzDipmgZ0+CoXsXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IR+Lfo29;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8818606A32F
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IR+Lfo29
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559E41F00A15
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508517;
	bh=+zFYt6hHq3vhi5cr8Q2AZ5jTepdC3+T4gJl0p2aGm84=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IR+Lfo29+Ef7GDCKdhXW0pGJANCpWFwg1d5L6bjTJpraUrcn6i9xW5328U9XpnWCS
	 zvmLTeWQJ39p9ZnNsC53b0xPkXNx8etkoVnT3AVn8iC+cZFxHBZ988PNqtmTyrqlkO
	 ic6Upo4/6S+3B1ODj6mw5Q1RDQqK0UNgtAVU2P5zTJnrBEOORcM7iHhKUVam3DodKn
	 2Cy+QwNbme/TSfxNmhuNl9oSAFCMjy84iXx7ZYhmsmXbdhRhIC2hr+aBemZVH/07uP
	 iFOTei12SKm6ERg1s8odZZZcWd8KKK4i4j2Ec7Meti7uUArRrdVdkl8PU3H2EG3hda
	 Q4SIXNbzU8hdQ==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso2193801e87.1
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 14:08:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFou6KLT29ZY4c4XXu4sELmkKsYQDFWaGrGEat4t0IZwSiMTuygivmW0nArCjxkLkLDBpTcAiKWkgn2@vger.kernel.org
X-Gm-Message-State: AB4q+uE1xxHE4YrRc4WZQfFh9C9fAs9revNKC3QlcbseU6Hy4nQbLPVG
	/IznMgBICFk31HE44FfwFmEYAqX9I744jeInkreLbXpWpx0u+YYvLM3KBZ+8+MSvu+bS0X7rbHY
	rWKtRVcFffh9Ja3Ozy0lpkNZVO3wj2ts=
X-Received: by 2002:a05:6512:2309:b0:5c1:c234:4eba with SMTP id
 2adb3069b0e04-5c38616be96mr1223494e87.4.1796508516130; Sat, 05 Dec 2026
 14:08:36 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-a733-pinctrl-v4@gmail.com>
In-Reply-To: <20261125-a733-pinctrl-v4@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:08:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLmETcjqf7aofYUdvhGFaYQenQp-q5Nev5OawCYL2fjGLQ@mail.gmail.com>
X-Gm-Features: Aa3M54r24WGJM7lE4IXAx0xjTW1yNhz-XBRQOnyraMUtCpoKpVxfThae-LKBuDA
Message-ID: <CAD++jLmETcjqf7aofYUdvhGFaYQenQp-q5Nev5OawCYL2fjGLQ@mail.gmail.com>
Subject: Re: [PATCH v4] pinctrl: sunxi: use automatic voltage detection on A733
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	Andre Przywara <andre.przywara@arm.com>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 9:33=E2=80=AFPM Enzo Adriano
<enzo.adriano.code@gmail.com> wrote:

> A733 uses two-bit voltage-mode fields, but the handlers selected when
> v7.4-rc1 added A733 support program them as one-bit fields. The R-PIO
> handler also writes an A523 control register absent on A733.
>
> Add BIAS_VOLTAGE_PIO_POW_AUTO to select auto (01) in every field of
> POW_MOD_SEL at controller init and skip per-pin voltage setup. Use it
> for both A733 controllers: the A733 User Manual v1.00 documents 01 as
> auto in sections 18.14.6.1 and 18.14.7.20. Give A733-R a separate
> descriptor so A523-R keeps its existing voltage handling.
>
> On Orange Pi 4 Pro, the one-bit handler leaves bank H in 1.8 V mode
> while supplied at 3.3 V, breaking RGMII Gigabit TX. Alastair D'Silva
> reported that selecting auto mode restores TX.
>
> Fixes: 0535bfbfa97b ("pinctrl: sunxi: add support for the Allwinner A733"=
)
> Fixes: 31d68e10381c ("pinctrl: sunxi: a523-r: add a733-r compatible strin=
g")
> Link: https://lore.kernel.org/r/20261107000135.6b684277@ryzen.lan
> Reported-by: Alastair D'Silva <alastair@d-silva.org>
> Closes: https://lore.kernel.org/r/20261125115703.3724690-1-alastair@d-sil=
va.org
> Suggested-by: Andre Przywara <andre.przywara@arm.com>
> Suggested-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Tested-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com> # Radxa =
Cubie A7Z
> Tested-by: Norman Herms <dockseed@proton.me> # Radxa Cubie A7S (A733)
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>

Patch applied for fixes!

Yours,
Linus Walleij
