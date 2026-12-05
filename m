Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508728;
	b=BRHohXY/LN5M/gA1HWstJDTqeoHRJifSgTHZxboE8eO8hYZMBGFQ/zxUT6kvVNxE4v3G
	 Gw4jl1EqyatrWlJFIdgwXw1kwPfu+9rNSJvZAkokVhiTKRetfGN0C6g8Btxq9VZy3AC6p
	 7csnd5mcaUbJcnP7ifccsJo0pql6+ajLE7nXIKqSXfrpnRxT2jLjB7hkqwPySr8lxB6JC
	 Q4usg/C6Jo+rvqSMl28+L+2dcAvM7BYPa9HNphQ87EerXuxR7tt9iU5nvkNSCp7trHKLV
	 8xlkDF0wE7JbMGNh/wYUPf4o7XBi/XLoC+kOnQbIF3ADKWvdz9PngiOJ4yp0Xzt3vOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508728;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IstnoRHserOWcVsZnb68+U+r4TdEOxFiW9H1rXeVYqs=;
	b=MepvgCXBM2b+vM75HKnDhi+1WHLbWjTEtHPIjw7utYe1V8wf8r6lQsxL/twTnf23zPEa
	 wht4tsQ/gcCeQJq04iLrELS0ueAy6SxPsdH7JBw0MsegMlwGfu3C5PvBhQLvZCupcQ9wK
	 +pZDJwCapRNCPHZOvFVsccE0rsx8AbMMnCB9YMC8jCBAQBwJ4KaK+8Zn7JrPrqjvlWvYU
	 LNNlQeGoFaU267UKc6bwE9lkGWl6HcVpdIkWj3mA8062k0vEWb4jC40HTLHgKhNdN2yTG
	 IbDtc6JZuNbky2eaNmjy2MCBw06OcNipaJFYXSomo7r7ddkiOUjKVVGXC/aHpYMpyNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Od3s36bm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E741606A31F
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Od3s36bm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BA341F00A07
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508728;
	bh=IstnoRHserOWcVsZnb68+U+r4TdEOxFiW9H1rXeVYqs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Od3s36bmdAOeC/t8CslfsUu4WiVNoAXEQGXA25rg6GFROpfhdWI/aCLdAXJG8BOj2
	 2akhcOUhxaOY9/WqITYNjcpQMh510o/2sdFW7hugZCS/lY0/6DWFt5jwlgZ3qKqIb8
	 YmM96q6A74a6FHyvxU6GiyMGpEx4b1kul0HiW/60a4mdrzT/LYhzqNT4Wv4cBMwyH+
	 ZSmCIYYnzSXUwLCU4mOoy+qO+KvXGV6B9plQ7exep1Iyj8CVCs2XAemO7xgZJ0p3DP
	 WwWnS6mdc6vm06z2xMPfBbV6PqkXtGwyWL6xWfZ9IVlRSSRibCr1r718Q9r18zpATs
	 pmHSmd+WW3Kcg==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c365b3a5f2so1308224e87.0
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 14:12:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERdyWhzWw/IUn+4lB90dIB2QQtZOb37UdtomxcMl7GkXzTdkyAlJgGqWlFAKrz52xUp1BB91R7nIcW@vger.kernel.org
X-Gm-Message-State: AB4q+uGjKmzU5x6Bt0+BoP+ZyPPc8ijp0x1zsba1UrPQxUWKeoqq4zGx
	mTl5sFD/sBXlyM3tVPcuAifjwx3VqKHUdmGFxlFrDHuaC5HmeQPTeHR7Xt5YG6z1hoXbs8bYe6y
	0uZiNpchms4ZWU84cN84FDSiaUraLzec=
X-Received: by 2002:a05:6512:3994:b0:5c1:ac34:5c26 with SMTP id
 2adb3069b0e04-5c3861ca3b8mr1298096e87.59.1796508726921; Sat, 05 Dec 2026
 14:12:06 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-0-81d35c9ba246@gmail.com>
 <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-5-81d35c9ba246@gmail.com>
In-Reply-To: <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-5-81d35c9ba246@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:11:52 +0100
X-Gmail-Original-Message-ID: <CAD++jL=C7qZhWJRsdDiPWGKJms=x4jr-D2P4boNUdyuu75J7Ng@mail.gmail.com>
X-Gm-Features: Aa3M54pLOnj0vIRwxdkYnsuI-VZFCs5I-sWsRb2jFXif8WXzE4v-8VIerKKryiM
Message-ID: <CAD++jL=C7qZhWJRsdDiPWGKJms=x4jr-D2P4boNUdyuu75J7Ng@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] pinctrl: upboard: add device id INTC1055 &
 INTC1057 & INTC105E based UP boards support
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 4:10=E2=80=AFPM Gary Wang <is0124@gmail.com> wrote:

> Add support "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> "UP Squared i12","UP 7000" and I2C/PWM/UART/SPI pins mapping data.
>
> Signed-off-by: Gary Wang <is0124@gmail.com>

This is in series with Intel patches so I hope Andy can pick this one
too.

Yours,
Linus Walleij
