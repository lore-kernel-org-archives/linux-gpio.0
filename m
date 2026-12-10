Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912108;
	b=mrhgeFOwl17qMxnR1RFDTYLIRUxxjEXQ67gkQp1IGTG1NGsQ1pTcNiwwc7Yo/LuT//aB
	 FWO2wtkdh4DB4uhtaEZIR+Dv/RIXro/n0+uezh+AuCl2VfmkBVUW1a6cbCr4O/6N7KvFo
	 u6G1Y6sE9U+Za4545QqktOXH06OzpFPNCE+W4jx9fP+3pibQP6tBrk+bBNLwAJsWjlhHR
	 US2OoqoPiH/e4FL2EZfPlyB19YcxQRhaqoRSMocBl7yv5ImsOIf2agESngsE4FLLBnNoP
	 5scCUKrgC2enw2Em5eCb6zvRnzNZ2S3penli8T5Pmc4C/BIdIOBlAZY78PTMW/EZO5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FMtZ7nw27WuKMrIBEFUVMucLSK4wDJhSQjdM01AQQIM=;
	b=nAQAjJVNazYMwpyoV1Wvly9YYc5dOZWwQhHj0mwgAazn2QJcaFXlDeLgHgisxa8TLCBF
	 B/F/rkupfdeIQgnB7WIS1AmH0JDGLoivHOI6GtkWmPwLdObAXRB6jIT1aEPQ8Xe9GZ/h9
	 YJT6UaiydWQ2bvn5wirmbiJwsXBe+05tJHAlit3GX2Pu2nBYHswptOFgiDUC16qQmueya
	 vjfIoEc8eTEShSgfioeqMXOxFh5v2yQNdNw1LfxdidNOWPanbB8oYNqq3INbwsx3GgPSr
	 rOUnK5nezr6PsOTyQ7Dezs2PRaF3WtZWgN0KtIDQqJqTs/hXIG27fJzQSr4BRwjI+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hU/z2jmt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3FC606A330;
	Thu, 10 Dec 2026 14:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hU/z2jmt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC561F00936;
	Thu, 10 Dec 2026 14:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912108;
	bh=FMtZ7nw27WuKMrIBEFUVMucLSK4wDJhSQjdM01AQQIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hU/z2jmtrF+qCcXT4bKB7682Umoqr8c1N+IYKe609DtVbUcBB6vIG+qLye3LKjG5r
	 +lDuY6rDRze/9X1/FvO9GHSEz7L/OlG1xAxFvJVAyBSuDwn6oSoNHUKDKEtsO38knt
	 ydkJ7x4DX0EiUBOQuqUhTOqs6sGxJYXjZG8ENpLjjRskR3RsjK04Ucenu8eqt8rLFj
	 Wk/hWpCZe4yjoKrVWpgGsXpIzapXna9C4j4IVGJxzEa0s4jN+Rj5UIHgCpgu2baWiZ
	 abCF4Aht2MdbQ+/8pIlmm2orgL00KmU0ihTQn6UWuIKvKgEKctjCumT75/3/+mtNHu
	 inkeosqkeuuRg==
Message-ID: <sashiko-outbox-261252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ASoC: wm8962: implement GPIO
 .get/.direction_input callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Laurentiu Mihalcea" <laurentiumihalcea111@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261210135627.1031-2-laurentiumihalcea111@gmail.com>
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-2-laurentiumihalcea111@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:15:07 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: wm8962: wm8962_gpio_direction_out() does not clear
  GP5/GP6 DIR bit
- [Medium] ASoC: wm8962: wm8962_gpio_direction_in() leaves GP5/GP6
  debouncing enabled
- [Medium] ASoC: wm8962: missing get_direction flips output-only GPIOs
  to input
--

commit f10fea8ebc22392995bfc69c8122b20e30f6fff9
Author: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

ASoC: wm8962: implement GPIO .get/.direction_input callbacks

This commit implements the .direction_input and .get GPIO chip callbacks for
the WM8962 codec so GPIO5 and GPIO6 can be configured and read as inputs
through the GPIO API.

> diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
> index 1832685aca40d..8023ac36c83b8 100644
> --- a/sound/soc/codecs/wm8962.c
> +++ b/sound/soc/codecs/wm8962.c
> @@ -3505,12 +3505,82 @@ static int wm8962_gpio_direction_out(struct gpio_=
chip *chip,
>  	return 0;
>  }
> =20
> +static int wm8962_gpio_direction_in(struct gpio_chip *chip, unsigned int=
 offset)
> +{
[ ... ]
> +	val =3D (1 << WM8962_GP5_FN_SHIFT) | (1 << WM8962_GP5_DIR_SHIFT);
> +
> +	ret =3D snd_soc_component_update_bits(component, WM8962_GPIO_BASE + off=
set,
> +					    WM8962_GP5_FN_MASK | WM8962_GP5_DIR_MASK,
> +					    val);

[Severity: Medium]
Should wm8962_gpio_direction_out() clear WM8962_GP5_DIR_MASK for offsets 4
and 5?

wm8962_gpio_direction_in() sets GP5_DIR/GP6_DIR (bit 15), and those
registers default to 0x8100 on reset, while wm8962_gpio_direction_out()
only updates WM8962_GP2_FN_MASK | WM8962_GP2_LVL.  Switching GPIO5 or GPIO6
back to output leaves the pin configured as an input in hardware.

[ ... ]

> +static int wm8962_gpio_get(struct gpio_chip *chip, unsigned int offset)
> +{
[ ... ]
> +	ret =3D pm_runtime_resume_and_get(component->dev);
> +	if (ret < 0) {
> +		dev_err(component->dev, "Failed to resume device: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret =3D regmap_read_bypassed(component->regmap, WM8962_GPIO_BASE + offs=
et, &val);

[Severity: Medium]
Does wm8962_gpio_get() always return 0 when the codec is idle if GPIO5 or
GPIO6 was configured via wm8962_gpio_direction_in()?

The reset default for GPIO5 and GPIO6 in wm8962_reg[] is 0x8100, which has
debouncing (WM8962_GP5_DB) enabled, and wm8962_gpio_direction_in() leaves
that bit set with no .set_config callback to clear it.

When wm8962_gpio_get() resumes an idle codec, wm8962_runtime_resume()
clears WM8962_SYSCLK_ENA before syncing the regcache, so DBCLK stays off
and regmap_read_bypassed() reads 0 even when the pin is high.

Clearing WM8962_GP5_DB_MASK in wm8962_gpio_direction_in(), matching how
wm8962_i2c_probe() clears WM8962_IRQ_DEBOUNCE, would avoid depending on
SYSCLK.

[ ... ]

>  static const struct gpio_chip wm8962_template_chip =3D {
>  	.label			=3D "wm8962",
>  	.owner			=3D THIS_MODULE,
>  	.request		=3D wm8962_gpio_request,
>  	.direction_output	=3D wm8962_gpio_direction_out,
> +	.direction_input	=3D wm8962_gpio_direction_in,
>  	.set			=3D wm8962_gpio_set,
> +	.get			=3D wm8962_gpio_get,
>  	.can_sleep		=3D 1,
>  };

[Severity: Medium]
Does adding .direction_input without .get_direction break writes to
output-only GPIO2 and GPIO3?

When gc->get_direction is NULL, gpiochip_add_data_with_key() initializes
GPIOD_FLAG_IS_OUT to !gc->direction_input, flipping every line's initial
state from output to input.  Writes to lines acquired with GPIOD_ASIS then
fail with -EPERM in gpiod_set_raw_value_commit().

Calling gpiod_get_direction() (e.g. via sysfs direction_show()) also hits
WARN_ON(!gc->get_direction) in gpiochip_get_direction() and returns
-EOPNOTSUPP.  Implementing .get_direction to report output for offsets 1
and 2 and read WM8962_GP5_DIR for offsets 4 and 5 avoids this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210135627.1031=
-1-laurentiumihalcea111@gmail.com?part=3D1
