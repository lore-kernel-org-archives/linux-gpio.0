Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422091;
	b=Y/i1Rz7mG73pJySo2cqb4DzDRS31eDxCbOZ0Ecrepjsp7c86Tps/3eJrHFYGcWHhpc7m
	 F4YCeKcHFkT9axu43BdXCpn7VR0l3bXJo6mMylQlxzKfnsB2+pWQj6EDVH9cujVwM/Kby
	 3lc58u3NG/qEHZ6TS/0lsY50yl67NGd0jUj5vYt331pgr+9Xkjp12iy7AzsDdilBYDYvZ
	 37T2bLJ9BKbWFrQlGfxq4t3UgR+HnHRTwOgC+d+Pa7nmstYWVY7+a2EOTIPA4432e8l+p
	 PEOWJ2iu4O0cBhzlgQKL6PSQNxgYf26O0PesENql2y0/gINfKhaIsRZIU89Jy+edUoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422091;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NfHUkI6adGMUVQh3AF6W+Q1xrz8DuUdGLFN0k+ntM3g=;
	b=O/nP0NCFpZlbo8Sg5vUYZJjbuJTbuWviylvvh24mZxK5MXwcaPDTrFHykTMsTbokzxm7
	 A6OxB1sRL1q0dQ4kE1lmOE68CbjNyo33o/QOVxOw2qkpFx8O1yVI5THi1PvPOdToK7XON
	 bTPe+COms4L5kAhjdBISw/ghBcwwLnerjTv/XUhFXW7zvr6Rlbg/PeZNfHU5KszT4RwHw
	 rAH+OV7vIGDPbSTV6grqbu5BR/EGbzP8kTINgPVWT2XLQFZpAZLGJz5w5FSu91haUA8zO
	 qXmLavAS0fS8sy0kMgjhi0KdRwvKVZ6TBxBNl7BRl778w0Piy+U4QG9StuJd4wLyaow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh+UlgVm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457DA606A32C
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 22:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh+UlgVm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222F31F00A13
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 22:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422091;
	bh=NfHUkI6adGMUVQh3AF6W+Q1xrz8DuUdGLFN0k+ntM3g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Yh+UlgVmc+0nobZJPLTpqJ1cuN5TBhbU12Cyrt2oExDg68ZjCzGei7wAJ5f3eVylU
	 /IgTrmx70EA2e1njK7MY8oTPlXBRH0T8o2mXjWU8YuQlpIyJ1aaMsgrplDMaZ/jKta
	 gUznm0XIQpMAeL3dYL/AKLgKU06Y/8TEvBgIjNVB3aoOYhAt2BZXjmo7dEGS0UXn4j
	 VF05GMjRMo3/gVQgoyBsFPtRu+bj9AkDkXh4uQbCk8FWFMGFtFoEHcBb2o7QpcQtCo
	 Ybx2VgjD+YgIBKBJSArOybR0YiQPDKACyFPBYCZRpTamnRb82G4txx/JM/lFEmEJgw
	 hdTMhAKkMZI5Q==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso13146531fa.3
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 14:08:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGCkwIMCs/ZS2nJNsjvxX7RkS7mu1xvMqPL0VwPIyKDMhsuzWB3JOpcQaSartnUFN9jL4mfcU9oqnA0@vger.kernel.org
X-Gm-Message-State: APuU4Z9X7T6VtmguBt6hPWYbUP5BiI/c7gAlgnobUWJiAoMezDUOTWpn
	tHryjPIJhAVIc0D6+YnK3dqf/ZyKAVd2yLBPUSC4DeKUTAxiqqAGYKCvhkJ2IaqQmT0tRvXS9cF
	rdYjMUiWWKZMOa9DJIFQSVRRP0pbVzTw=
X-Received: by 2002:a05:6512:1292:b0:5be:5199:1c11 with SMTP id
 2adb3069b0e04-5c3861a2623mr896956e87.60.1796422089884; Fri, 04 Dec 2026
 14:08:09 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202004636.1969718-1-cl634@andestech.com> <20261202004636.1969718-3-cl634@andestech.com>
In-Reply-To: <20261202004636.1969718-3-cl634@andestech.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 23:07:51 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Q9PyGsyHJ+dWghBgEFaqjVWon-+h6j1MiqwNhUJHXKQ@mail.gmail.com>
X-Gm-Features: Aa3M54r_IRKkFg9y-xXuiGnFhRQ_9kstPRqMC6VPsmoKioHV69qzpGOxI6AUY5U
Message-ID: <CAD++jL=Q9PyGsyHJ+dWghBgEFaqjVWon-+h6j1MiqwNhUJHXKQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] gpio: atcgpio100: Add ATCGPIO100 GPIO driver
To: CL Wang <cl634@andestech.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, tim609@andestech.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi CL,

thanks for your patch!

On Wed, Dec 2, 2026 at 1:47=E2=80=AFAM CL Wang <cl634@andestech.com> wrote:


> Add driver for the Andes ATCGPIO100 GPIO controller.
>
> This controller supports:
>  - Up to 32 GPIOs
>  - Input/Output modes
>  - Debounce configuration
>  - Interrupt generation
>  - System suspend and resume
>
> Signed-off-by: CL Wang <cl634@andestech.com>

OK terse but to the point.

> +static u32 atcgpio_read(struct atcgpio_priv *priv, unsigned int reg)
> +{
> +       return readl(priv->base + reg);
> +}
> +
> +static void atcgpio_write(struct atcgpio_priv *priv, unsigned int reg, u=
32 val)
> +{
> +       writel(val, priv->base + reg);
> +}

Why this indirection?

Just inline readl() writel() everywhere, this indirection has no purpose.

> +static void atcgpio_update_bits(struct atcgpio_priv *priv, unsigned int =
reg,
> +                               u32 mask, u32 val)
> +{
> +       u32 tmp;
> +
> +       tmp =3D atcgpio_read(priv, reg);
> +       tmp =3D (tmp & ~mask) | (val & mask);
> +       atcgpio_write(priv, reg, tmp);
> +}

If you want this kind of helper use regmap-mmio and use
the standard helper regmap_update_bits(). Otherwise I'd just
inline this kind of stuff.

> +static u64 atcgpio_calc_cycles(u32 clk_rate, u32 debounce_us)
> +{
> +       if (!clk_rate)
> +               return 0;

Isn't this an error?

> +       return DIV_ROUND_UP_ULL((u64)debounce_us * clk_rate, 1000000);

In that case just inline this into set_debounce() after a bailout
for !clk_rate.

> +static int atcgpio_set_debounce(struct atcgpio_priv *priv,
> +                               unsigned int gpio,
> +                               unsigned int debounce_us)
> +{
> +       unsigned long flags;
> +       u64 ext_cycles, pclk_cycles, cycles;
> +       u32 ctrl_val;
> +       u32 active_users, current_ctrl;
> +
> +       if (!debounce_us) {
> +               gpio_generic_chip_lock_irqsave(&priv->chip, flags);
> +               atcgpio_update_bits(priv, REG_DEBOUNCE_EN, BIT(gpio), 0);
> +               gpio_generic_chip_unlock_irqrestore(&priv->chip, flags);
> +               return 0;

If you instead use regmap_update_bits() I think regmap can manage the
locking as well with its own lock or a custom lock or callback, look into i=
t.

Otherwise nice that you implemented .set_config()!

I don't know how well regmap-mmio will blend with GPIO_GENERIC
but I'd say give it a try. There is also GPIO_REGMAP for regmap-oriented
GPIO drivers, but these typically have one register p=C3=A5 GPIO line
though it can deal with individual bits as well.

Yours,
Linus Walleij
