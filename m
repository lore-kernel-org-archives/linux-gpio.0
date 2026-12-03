Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284461;
	b=RtWpO0p28iWdKo/4NWi6w+mx1U3Typ6MWsXkOwVrUiJd4NCRFNcZF56Ab13ghSI9Hu63
	 IIXyyk4cO31NdJevXrRCmDmPlqBgwB3w1B8k8Dn+zdIa3i6cp+MdWm7i3et7UGLF1AasM
	 1JdI2QMX4zTWHOZLWOmU4b7D6h+ygsn2rpY+VKwoZ+FXLnFWWIGKxAGz4DwJ7oaKOgJ4N
	 Hd4CUAI8TFRmLii8AeQC62L1sx8h15Y0kuUzB4EskaBE3poEvyKLoud2cu2POlffppf1v
	 fNE1Ox+qA0HrttKqDYDOkAe0Egi8x9CIosQYkJAxMPh+LnKOK9lDXyQPSlbjjz+H81w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284461;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vwgX/90pP4p1TuP2IOdPupO8Rtzp2BYVyfX4iAmMHgc=;
	b=vMmMOww9/YvzdlNBucskF1D3HYzFxrxNKKmt6FTypFznp1sAaAJwpIBlT5w+ugBtOtHp
	 czqREXYAGx8bXmh450zdt8tgOYfBY/bY3cJ323mGY2gSUxXFqIlAyKVj87JoFhbA4hZ+q
	 jyJkvNNApmz6Urqi1EmDWUGZTVoustMdoTOTmID+n4uMQp3ZvtS1gIvnzifok0ajf9/Gn
	 mwGbtY9qWWU1Yg2MAXu7RCcofziHUCt5c57KJfcW/4DYjwsOHHUyLBWo/f5noV0A6eHa4
	 aLyUT3UZqUojJCpgcTZfck6RAa4t0CzBdOKuFKSmOumEmvACdwgNnwY8A9TrOojP4xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRI1fhfL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5640606A32D
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 07:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRI1fhfL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C2671F00898
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 07:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796284461;
	bh=vwgX/90pP4p1TuP2IOdPupO8Rtzp2BYVyfX4iAmMHgc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YRI1fhfL+1wKS7vQc/PiwdQtBHvtxjm7dIjj8xHqUQCljWnWUoFlAPLGzWMUbW75R
	 Sg8gFUP/aBmRf/2zJC32Dnvo/HSBRcHg9D8v39c+RHLJ2lMB036xfwkDsB8Qc3vkkC
	 WEyT1OteaNyIXV4pooI9dnxwJ6f3A2Hdyli6uGU/xMK4NVXEtLa02Vwz5aDAdQiXfY
	 fDq7UXzAADzCfKsJJ6L+5hc3Wu+cV0iZ0eFlms5UAghyHaLIoOgoRRZeS+sMAPwqiY
	 gc1YzfolSp49il5TxQ7zJX+9wl6DFMgz8lqbZtjt/x+8GkKt5AjLZSx2otbqv7nZDy
	 UTGUZBmrUoXcw==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so110344151fa.3
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 23:54:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH36wwMue5B29H6zWOkeJ2j7ikIv6nupQ9Szu/LKtB4J+m5SpgSV6a/8ZAgw2UaKQnQrlQ3kpEwWkm0@vger.kernel.org
X-Gm-Message-State: APuU4Z+XVA1WkVzIZqi4pVEAhzRyjAmYX2STYhlfp0Fc6DLb0okbkhrK
	1mQa0qhWu+/qJUPDG+q2Pa7TqUx0/TF+0CnIssbOSUzp7K4WUOg/HGqKdncFFDI9k7sBkXuMBh3
	tCWdsKxOuyLqIZZ9M0GhAGOLetP3KH1E=
X-Received: by 2002:a05:6512:3d0b:b0:5c1:5bc8:ddb9 with SMTP id
 2adb3069b0e04-5c1bc8215b4mr11914199e87.33.1796284460137; Wed, 02 Dec 2026
 23:54:20 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-sf19a2890-pinctrl-v2-0-a10af32bc844@telaak.dev>
In-Reply-To: <20261123-sf19a2890-pinctrl-v2-0-a10af32bc844@telaak.dev>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 08:54:07 +0100
X-Gmail-Original-Message-ID: <CAD++jLkRXJT9-mvk=h=LS3asQ5sjWLvLfqOjVqkWOLkkmT+7Gg@mail.gmail.com>
X-Gm-Features: Aa3M54pxiC1rXPG_PYkiSHn1aVSAl1e3iGkU83mAE-IpSD1VEopjRSMgCElCUx0
Message-ID: <CAD++jLkRXJT9-mvk=h=LS3asQ5sjWLvLfqOjVqkWOLkkmT+7Gg@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pinctrl: Add the Siflower SF19A2890 pin controller
To: joseph@telaak.dev
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Chuanhong Guo <gch981213@gmail.com>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	linux-mips@vger.kernel.org, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 5:42=E2=80=AFAM Joseph Telaak via B4 Relay
<devnull+joseph.telaak.dev@kernel.org> wrote:

> This series adds a binding and a driver for the pin controller of the
> Siflower SF19A2890, a MIPS SoC for home routers. Each of its 49 pins has
> a register pair of its own: one for bias, input enable, Schmitt trigger
> and drive strength, one for the mux.
>
> The driver is based on Chuanhong Guo's OpenWrt driver, which exposed the
> four mux modes as functions "func0" to "func3". Here the functions are
> named after the peripheral they connect, and each lists the pins it can
> use with the mode that selects it there. The tables cover the functions
> that the vendor firmware and the OpenWrt port use; the other modes are
> not documented.
>
> checkpatch warns about -ENOTSUPP twice. That is what pinconf expects
> from pin_config_get() and pin_config_set() for a parameter the hardware
> lacks.
>
> The SoC support itself (MACH_SIFLOWER_MIPS) goes through the MIPS tree;
> until then the driver builds with COMPILE_TEST.
>
> Tested on a GL.iNet GL-SFT1200: pinmux-pins gives every pin its owner:
> SPI, UART0, I2C0, RGMII and MDIO, and the GPIOs for the switch reset, the
> mode switch, the SPI chip select and the reset button. The console, the
> SPI NAND, the ET6326 on I2C and Ethernet work with the mux this driver
> sets. For all 49 pins, the bias, input enable, Schmitt trigger and drive
> strength in debugfs pinconf-pins match the pin configuration registers
> read with devmem; this board uses 6 and 27 mA, the two ends of the drive
> strength field.

The driver looks good and compact, the bindings are standard compliant,
Sashiko is just saying nonsense I don't care about.

Patch applied so it gets some rotation in linux-next, if there is some prob=
lem
with it we can always pull it out.

Yours,
Linus Walleij
