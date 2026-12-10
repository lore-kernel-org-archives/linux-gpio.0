Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928110;
	b=YsLWeDvoxpLorf+RQ5qsjEvEiiEK68Kf76i1E/NE8v8u23qdllkfp/Tb3juJa9syMPw4
	 ae5H3w0jNdL+EXI1+S0Pkb62tWcAKW2+whoZdkMo1BprGQP74Y25CsM3GIvQfCLVHdVNK
	 92qrM0ueznxQvJytYkuWHX7gn1P5Nqqsg0k6CqaLey/crXesVyfPzTVVo0kV1wzuJy6Cx
	 Bb4K71rv5W/0vw5U6x1/kvZi2VPslD71gc6bpr3KEWAQDyqk1cDYb7ui5HUHXa57yFsC9
	 lizQj0Ai9xdUGVlXXo4SojBPnUx7U4RNdNejvjMheFC3xVzV8PbiKgwrCy7zELXlLyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fxD1QIJ18FqoU0MN5uFySo8CFhwso/RMPF0139yLirg=;
	b=NfK/8nHdss4T/8fqV+d2PMhp0V9f/OhdkbMz//2KWbevvnMrijS1SZGBL+zD55XyHwUE
	 lQmwOkYz7CcLRIUek7OUyelXLx2CELzeBPSamUNhKxwsc6fY/X/M8tviSzuxBm2h/8pZo
	 x/D3zqXXYS7CbKd4j9YVCtYIdW1B3ZuD7B7KfvQOeUh9Iyqa8lmJGSEmCTHisRk+AYuzQ
	 +AI7h+/5ot9GiARb04Nup/BT5ojzl68B9Lth78BnYO7lk5dkpWfMesZU7l6TwGI+ToE0d
	 QIzufGXWaj3EXGvsBBe/H8LzgssbnqwJVx5YFRHczlcbNhQg3njG4eFGUpvILWES1KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ij6nUbbW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E264F606A31D;
	Thu, 10 Dec 2026 18:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ij6nUbbW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623A21F00A10;
	Thu, 10 Dec 2026 18:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928109;
	bh=fxD1QIJ18FqoU0MN5uFySo8CFhwso/RMPF0139yLirg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ij6nUbbW5+TYoJFTgwI38iu1H/CIjbYgHVqza3bLp2LRbxkjJ7A4es0iIpU+CAZZw
	 wxRnr5rb6NUKgKMq5jeVnYSjZSBsGU/UCrN2WrXCRf75AwdqggXjNi/Uhrukynjyqq
	 i8kohJv4OdtXv5Z6unh5cadv0xqd1qPbZlfk7eEyYzIA4El03oT+2prKJWUV5QQEsV
	 DeTw/Oh68p2XPJls45woQSAz32CwvaLEKzlu0ik54BIFyi6W88vAZ4doOwUE7H/TK9
	 Udh6u15DFNkUPZRvgjXocvQOZprRP252E9VgHmeSBxmHAY22D/g8HmlMMGuePdO5/S
	 KY3KZQRJsFXNA==
Message-ID: <sashiko-outbox-261869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v5 1/3] pinctrl: sunxi: dt: number the IRQ banks
 from the first one that has IRQs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pablo Mazzini" <pmazzini@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261210182619.377618-2-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
 <20261210182619.377618-2-pmazzini@gmail.com>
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
Date: Thu, 10 Dec 2026 18:41:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] pinctrl: sunxi: sunxi_pinctrl_init_with_flags() breaks 11-IRQ
  A523 DTB ABI
--

commit d0a4be81716dd73eac74db560880dc038c78fa9d
Author: Pablo Mazzini <pmazzini@gmail.com>

pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs

This commit changes prepare_function_table() to start counting IRQ banks
from the first bank that supports interrupts, updates the A523 and A733
IRQ bank maps accordingly, and applies irq_bank_map in
sunxi_irq_base_reg() for the NCAT3 layout.

> diff --git a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c b/drivers/pinctr=
l/sunxi/pinctrl-sun55i-a523.c
> index 001bd42afa3ef..9ebe0136d736e 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
> @@ -17,7 +17,11 @@ static const u8 a523_nr_bank_pins[SUNXI_PINCTRL_MAX_BA=
NKS] =3D
>  /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
>  	{  0, 15, 17, 24, 16,  7, 15, 20, 17, 28, 24 };
> =20
> -static const unsigned int a523_irq_bank_map[] =3D { 0, 1, 2, 3, 4, 5, 6,=
 7, 8, 9 };
> +/*
> + * The A523 does not implement PortA, but has IRQ registers for it, so
> + * the map has to skip them.
> + */
> +static const unsigned int a523_irq_bank_map[] =3D { 1, 2, 3, 4, 5, 6, 7,=
 8, 9, 10 };
> =20
>  static const u8 a523_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =3D
>  /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */

[Severity: High]
Does shifting a523_irq_bank_map[] to { 1..10 } break compatibility with
existing 11-interrupt A523 DTBs?

Commit 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO
interrupt") put Port A at index 0 of pio's interrupts property, with
PB..PJ at 1..9 and PK at 10.  Because sunxi_pinctrl_init_with_flags()
still fetches indices 0..9, pctl->irq[0..9] binds PA..PJ and skips PK.

When a PB..PJ interrupt fires (such as PF6 card detect),
sunxi_pinctrl_irq_handler() matches it at bank =3D hw_bank and reads
a523_irq_bank_map[bank] (the next port's status register), leaving the
level-triggered GIC SPI unacknowledged and causing an interrupt storm.

Commit "arm64: dts: allwinner: a523: drop the PA GPIO interrupt" later
reverts sun55i-a523.dtsi to 10 interrupts, but shipped 7.2 and 7.3 DTBs
stay broken, and in-tree boards regress across git bisect or if this
driver fix is merged or backported without the DTS patch.

Detecting 11 DT interrupts on A523 and offsetting the DT interrupt (and
input-debounce) index by 1 would keep both 10-interrupt and 11-interrupt
DTBs working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210182619.3776=
18-1-pmazzini@gmail.com?part=3D1
