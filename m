Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281507;
	b=hpUKnNNHG/Ka336TYNquP8aGJo78DXIaG6EAJYYoN2u5umArSWN19SDyyFatEUliAxBm
	 vS0VhxP9IV7KV2IpFYuDaZZ0RkTCnvZjfJHQ87ZKdvGYXPiTtebFJqitmEgi4fmJRSyuA
	 WhDm1iZEefy1WEmOE/oKX2eR9JYxIpCEMoZJkV5tQrcLlEBNQ2J4boZsFbO9NZ+Lzk8nT
	 ahbroqclnYFaDz2J2kGMuyX9DhPvHQwlakOhBZC2TFflR3eMIppX2vm93QLuqt0dP3HhP
	 cI+t6ZNGbMB2bwIas+ZOBeRa49y+geDOZZ0aaeyigq3/kJAoicDmU0f+IrqDJdCOWFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281507;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iEtLFRple2ZPn5zVT6bvrV/WKzk3SwuqXiTf9nmJVzc=;
	b=zmWVf9Da+tbJSknvowljBh9khLjnJXVIqrK3Th7nw2+xaOg1b5h+Dqp/RqBbErvUQpvR
	 d0tcDUtGrhoWxRT90KB4Aw/mFtviszUejMFuBX+9jcDYrs7T73AMgTU3mesMQ/+Q/lx+O
	 g6fRjaPmL75Z+1Xodvej77R1CaJ4edRTbWHQf8Y4OFc7BqYjWLVxZVpI/mH5GeijWmhy4
	 mEhIDxcYAq9ZAmp8hl5gmyrpU+EycSYB1HC1rfA3QNqKKRox6XnbFsl9l2vQ4oM9i3Y5C
	 M/r+NhzzBowlwQMR/Fbd50LrRch966lM7622H+xpDeIzfusOzhQD8Xw30vahqWZBEdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUcD2mYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C409606A31F
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUcD2mYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59B061F01565
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281507;
	bh=iEtLFRple2ZPn5zVT6bvrV/WKzk3SwuqXiTf9nmJVzc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PUcD2mYgRQa60vL0m4ydksvnbyfiy0iasdkxVvWfWXVSwJMCedq8Z51n8HDddWyRT
	 wwTU/wcmXmGUO9WZBkRQEmEVyvHpjOCQySbj6UHSQIfFYkOHUlwJAH2EjAZVoxC21j
	 LnqI4F2cRB++fhg4TI7vafaxfEVca2MrOVi1sXmmxRr1eYEAEbCjw2rsNzIf0lDykU
	 M0ZIkTo33RDsqzjezsEc+XT0vKRP4PqRvQg/ZjlQszAGksVXFVEAx05srZYy4L9ugN
	 f9LWdIIUT8xfeoqjK2H1q89lPcbdIcSbwJltRa5dj7SPxq9XJuO/OakuhOEmdm/e0R
	 sCbMDFsWNV1mw==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so2869972e87.0
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 12:51:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGRoSLCBCY2EFN9jfm6esrTITkjZd8Cd2IDFI851K6WZ/Iatgapi7pGO5XhSXzLaD5mD7ulbXdD+AaU@vger.kernel.org
X-Gm-Message-State: AB4q+uEjJBFcLy6r0+Y/wsdP2+lSNaG7JvBFxLzqynBA1vS4Q1fLStkQ
	9zr8vbh+lc3pJWD6zs3midZiFWkqnvqUXF16ZsPR35kenm6y7Au9xzpxtNmQCG8AEfP6AKBtmoy
	J5scu33YaTrhFjI4ErACQAEYuyCZaDNY=
X-Received: by 2002:a05:6512:3090:b0:5be:5199:1c11 with SMTP id
 2adb3069b0e04-5c5189d8bcamr2222527e87.60.1797281506153; Mon, 14 Dec 2026
 12:51:46 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213213328.2001127-1-olek2@wp.pl> <20261213213328.2001127-2-olek2@wp.pl>
In-Reply-To: <20261213213328.2001127-2-olek2@wp.pl>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:51:33 +0100
X-Gmail-Original-Message-ID: <CAD++jL=7sbcbPyxRDRsib+B59HLn8RjB05Rc1VzM_X7MD7iVPg@mail.gmail.com>
X-Gm-Features: Aa3M54q29S0ai47c6AvhyUl8DdXw0O5XiMEdyaCSR3x_EkxLMaqG1GhnVkpYvyk
Message-ID: <CAD++jL=7sbcbPyxRDRsib+B59HLn8RjB05Rc1VzM_X7MD7iVPg@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] gpio: stp-xway: properly mask reserved gpio on
 ar10 and grx390
To: Aleksander Jan Bajkowski <olek2@wp.pl>
Cc: brgl@kernel.org, gregd72002@gmail.com, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Aleksander,

On Sun, Dec 13, 2026 at 10:34=E2=80=AFPM Aleksander Jan Bajkowski <olek2@wp=
.pl> wrote:

> diff --git a/drivers/gpio/gpio-stp-xway.c b/drivers/gpio/gpio-stp-xway.c
> index 933d0c8aaeb2..ceab2c050bb8 100644
> --- a/drivers/gpio/gpio-stp-xway.c
> +++ b/drivers/gpio/gpio-stp-xway.c
> @@ -88,7 +88,7 @@ struct xway_stp {
>         u8 phy2;        /* 3 bits can be driven by phy2 */
>         u8 phy3;        /* 3 bits can be driven by phy3 */
>         u8 phy4;        /* 3 bits can be driven by phy4 */
> -       u8 reserved;    /* mask out the hw driven bits in gpio_request */
> +       u32 reserved;   /* mask out the hw driven bits in gpio_request */

Hm!

> -       if ((gpio < 8) && (chip->reserved & BIT(gpio))) {
> +       if (chip->reserved & BIT(gpio)) {
>                 dev_err(gc->parent, "GPIO %d is driven by hardware\n", gp=
io);
>                 return -ENODEV;

This looks like a homebrew version of valid_mask.

What about masking off these using .init_valid_mask() and get rid
of this custom code by letting the gpiolib deal with disabling
these lines?

Yours,
Linus Walleij
