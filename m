Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911359;
	b=L+90LLgKxQeRvXV7cdOvPzGHp/dSk+Pu4Wd8aJG9QfHeQiXGZZ54GgNnGLgTDKQc4B1X
	 6Qz6jr4blgdKDdDRSoDA8Q3QgBYdkYQHeBZlNKJX5oq/eL7ve4tS35iOqwj+Z3NIMF127
	 YHcdm6ZlRhvyzwsMW8qcB3IuTu8XaDnEC6maqHaAy0gIh0eXlyrRzEjpjZF7w9lG0xpJD
	 RCukxwmZU1OID/Y/1dgdTkHGoNEtH5tlgsIee2kyz2K9lprMrDCmF9NuBL0cIx/Rs2BtC
	 2IKCYbsJrSrf/92MxqsZVmqz7NylDaRrdI1ZjUwuv77sE2/YDbl6D1zwHJ6NezS0raQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911359;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cn2AKSHNIb2VECaTDnxfWp+KVoM4XmokVvQ56GeIbj8=;
	b=U8LGruv1ETiRtvAKQlOeeUsFcZ9McFFvZB+NgLbheGQeWMfGq6QIi4H4V21FYTejReDQ
	 h4JGGtjCtISGqeIuNwtwCylQf8wUcHxS5UhgZrkt1zp7MG4WUgpGAPEtX8wnvwzXtMRwd
	 DKM88a2fqPo1pKjltXL4eRDSI5OFBImeLuTiMXpbP615BVOtNQd8cxoEmJIZpCduLv+MZ
	 xtFdHuIVTrx+z4eMjMvVDSXnCALS81pRTdE7y3uRPFAWHEwpf6ANGKD+hTlqS42yhUiyp
	 DzLwW/55b0rumFa8NiMEJlxbJ64QPHlAYq9/n9MmH1+RCC+U7Zc/YgpfUvrUXLPMSyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CStF3OYD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2169C606A327
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CStF3OYD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6D31F00A17
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911358;
	bh=cn2AKSHNIb2VECaTDnxfWp+KVoM4XmokVvQ56GeIbj8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CStF3OYDAitKqoE9TsspWLsFkFCNcGnXWyZyRgCgPB5Mblo3+lc8E9bdF21XST2Xo
	 +HCzDJuL+fuWGlbm1XXCoCiAUpgrkSu5g6BA4a8ojd/YzjK6vfSLrc2BydWM8a6UD9
	 D4nCWFV9SUTD/xG/6P2p8zFcJTcDTH8Uf16Ca+4gt9BaZ2N0RRCcKn1tGbEYw5uEQG
	 ouMA83seG8FbvyNWMaGgyjg1vgyA2xzWzibvIgh++1J8g6zYEKdSdZbBrWIltiGgtc
	 MDLFfOYdRM02B0bHzMlWoHZCeytWXk6J7Y7HOKDc5VOTdSnytVOwKDwn8LnVFGQx/k
	 EcAUZDmg6tmrA==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3aff917a861so19564211fa.2
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 06:02:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4oI900Od+Dw10Ds4BcCV1tNrx2Kq6nz5WIve/M5t8KsFp1EZZpfQR0g9cmpHrwSpvFEvn3G9SCWNG@vger.kernel.org
X-Gm-Message-State: AB4q+uEPTyi4EhYad18ebe8m73rfMV3vmmSmaMmUKfUgDiuEKui85sZq
	g+0lwHTpq1TGRzjxjuhE/y7MWHx8WBWjZ26iQKWnfObmNXeZALuUEOnHDSHn2FB2YIoZeIqa6a6
	QSwaQ3ginGisV/low64Nz2DzDHLph9rg=
X-Received: by 2002:a05:6512:3a8b:b0:5c3:a2dc:172f with SMTP id
 2adb3069b0e04-5c3b4b2c94bmr1521458e87.14.1796911357681; Thu, 10 Dec 2026
 06:02:37 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com> <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
In-Reply-To: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:02:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLkKUitToh5x2aiWL=JHZVfdHDJ10XzDDw0bVKd=acER+w@mail.gmail.com>
X-Gm-Features: Aa3M54rd61j3slgSDC6dTSS9j9rlG3x1ZREnrrt0YlR02dYGz9Az0XaepC6fni0
Message-ID: <CAD++jLkKUitToh5x2aiWL=JHZVfdHDJ10XzDDw0bVKd=acER+w@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 12:36=E2=80=AFPM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:

> The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
> pin controller provides a register to select between these two options.
> On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
> the Renesas RZ/G2L pin controller driver to allow selecting the I3C
> power source on RZ/G3L SoC.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

I suppose Geert will merge this?

Or does it need to absolutely go in with the rest of the series?

Yours,
Linus Walleij
