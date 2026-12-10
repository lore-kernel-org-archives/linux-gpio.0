Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910231;
	b=o4fX50t5LA8XEz6djYtzvrAbBuVTOvAbrlR3rccOWqPDLQP/Uvv4oy/K4wrHMRTiXZ23
	 SEXYK14ZBlL2AFH5C534ewlU0JUVO6jZQV0cV3JxFBppMEn43lKE7pNG2gW4Us3Is1DWF
	 U40lzAY7K5WtpKBzDNyXIg+GaLL4ekm5IT+s0b3eSBRLxKsaE79jOfgqEj2mhooWJf+lc
	 +HrcFwiFziuQkNV0RsbEU+4Bx1IFQ0i/xwRc7n7FwGz8q9peYS5DKKXtVedEvBDXImqlZ
	 USY10LwsFZxhMVaIKdf4otLZ2/N/0vwiOyWTpZUsxAadELx5C58m216FOIHL5E+538Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910231;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wZvpj7E7Xrp1elINjY4aa3+1NdUg8/UaccqVxBC6e78=;
	b=3lK8Hsv253TDSNZtX/TV3baEb6lzRGjy0elXtakLOhfnF29mE/LP+OhoVaEZlsZTGRzI
	 efptpU4dNif4ZY51cXmCq+GUv5raYh2q16NV5vxzhDK+lJqXFY865KxK15MMjFZS7xdzY
	 5dWPzruRI7eieEwdLY1JHKp/ECSxR4wKoF1w0alb3ADVl09k8m37BKK4egJZMcHqKhhgM
	 GzCay/3kJeH2bbeqf8dvK/gX/K6g8qeyUfdE1W0wLiuIgf2AMEn/1qlGOaJQY6KhFa4Ex
	 U/a6aRQLoMW2ekeZao0E4fNHsDji9ePa2x+Q9WHD8BGB8FdyzoXxxKw62L7aI9MeEDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMOYccq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA74E606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMOYccq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56FD1F0092B
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910230;
	bh=wZvpj7E7Xrp1elINjY4aa3+1NdUg8/UaccqVxBC6e78=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RMOYccq5Rrx6tkbr9/5XALeJWkM5xH/zF/XXyfWi0ZNtBwMFYdM9sS8CirkO2SwLW
	 RL+gy5D5vZBjtuuzDNJGDEei0T2Ga/guovSmjZNw6kbMPlLK85da4RNCTs1Xuk6j5L
	 BRf2FqDzS/2YfErw9qE7KI+FgROPhcODfva1JLQtjINxp8aWn17Q2V4Pxzj6ouyFGV
	 0qoFZnfY6W1YAry+IC+On4IqAGOZR4vkyX92UytlqMy8vojc4NHsq2kWH4LSgKI4zf
	 QAnzYJWvVLEpS20VVA0P/CSMv2h/N3FI+LE6vAt7rh5ZmICtkhOxutroJ6vvj0g4Hs
	 3r3TmzMdIOsCQ==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so1718729e87.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:43:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGY5NwR98sdKqYRRcgithgeTQFuXzWp3u8PZUo2d49ECtOh8bCcDsETdSwAJDUuNYROSq7jwQ08MaVh@vger.kernel.org
X-Gm-Message-State: AB4q+uEeoNom95RCtqIG4bJBS46LkpzsZeFvjSuA0JF2635A4jBkzyxL
	WMliXPJg99FdATGPuJBXs3rxqzfnHnpn9ibE4Scdld8QnxDODH12s+JoGJuCeYltS21nQzKlIQM
	2uoDA/bOQoXxIPKBwauCKNHndak7l4gQ=
X-Received: by 2002:a05:6512:3502:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c3b4b2c956mr1429767e87.11.1796910229537; Thu, 10 Dec 2026
 05:43:49 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202125248.183009-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261202125248.183009-1-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:43:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLkA--MpevVHd_Va6DDDVukEWABawMDKs0rdterd47dHAQ@mail.gmail.com>
X-Gm-Features: Aa3M54o1lPmJcp1czGKDfntWAyyU8uD74a-qZnEwou-RyGWuv8kqIgMgjexvDvA
Message-ID: <CAD++jLkA--MpevVHd_Va6DDDVukEWABawMDKs0rdterd47dHAQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: at91-pio4: Fix potential stale IRQ data on probe failure
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: ludovic.desroches@microchip.com, nicolas.ferre@microchip.com, 
	alexandre.belloni@bootlin.com, claudiu.beznea@tuxon.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:52=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> Probe installs chained handlers and IRQ mappings before GPIO and pinctrl
> registration can fail. Error cleanup releases the controller while
> leaving those handlers and per-IRQ chip data referencing it.
>
> Install the handlers only after successful initialization, and dispose
> of created mappings before removing the domain on failure.
>
> Fixes: 776180848b57 ("pinctrl: introduce driver for Atmel PIO4 controller=
")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Looks all right so patch applied!

Yours,
Linus Walleij
