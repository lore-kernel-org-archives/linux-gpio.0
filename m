Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151561;
	b=P/BDVVrhlP4llyrXX7uEWbpYfNK15Zws47xThyzaJcm1mIi6wiga4+hiiQtNxonpHhZ7
	 6vnkjWk2Nfzr86cRU2axponIyiMVbHASCOdlcDtb3GtXQINhWI1MWXIwmkflhMCSehoGS
	 zrhF90fRRKwCgmpeEHr+DJ0zfun0NNvRvaqflCRdlRXlkzs5ASiE7df3H0sRK2VwCtzAa
	 DeTc8b6jkcufXsqf+2P9UEqQAVcisGq94kGWVCk17zXMNfv7vinQ3Mlkl9bb8j6uPO+rJ
	 td9nRLft5pyw20d0B3mEDQyoLGPYYdjK1OjZwsXLiA1d590l3Y5FUk2KhtrqJnbxviA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N+1DhlA69U4XEmoy1e7/XZMIm6Ywp0pnLDE+qXUJFVc=;
	b=cjitqxbhz8NHD6PyLHbqBbIEvQcmds9/jZ1RaQR3TLsD1F0PGihc0QgxirtfydRsHMcN
	 +UwZxpJbnZ9HIFrmOaTIHOM+I9bqx5QWONxPQc+d0ddcCJMYKI3Vd0f/TlepklXdBoNMi
	 7shldaxpSq5Kv5Jfog3iT4Oe1mPn9aFcFkqTJWZZXKbViQhbtWDq4fYQwNqvIC62DdOGb
	 OEN5dYaxmHaLkWyg6mKrujcnoHLOpOo1RPshxPrHmUTDnglrEyFtRQL+JA5xt/Q86+PY9
	 /Bldc8hGAb/+ss9p5gimraoNkSYkBMZnv38iKa5fD5Es7Mf1x4LBHExmkGgvFgpKqqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7CpfpxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7854F606A31D;
	Sun, 13 Dec 2026 08:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7CpfpxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2E61F00936;
	Sun, 13 Dec 2026 08:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151561;
	bh=N+1DhlA69U4XEmoy1e7/XZMIm6Ywp0pnLDE+qXUJFVc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P7CpfpxWJXos1y8RdjP0EvUP/Nl1t7okn8gpp1If6WkvgXqrJshT0n5Lsv+dzc9W7
	 3hLgyshdrQa+lzBblNXm1oFUthCewW0csVB6En9qWzZSKfUIFNICTs7euxDY3zYMcb
	 g6I7dDP24bjHZDafweq8gsUBT4FEbcm3MmEvpFos0vZCGTi0hsdtTXggP/6U+RJ/Uq
	 FFuur7ZovfTK8ltZGuSGYeLsKTpIdNlQheh+JnO6CYbY6mQNoY4Xn49ZS4FqjkjfEU
	 SzvVQ0j3U+KfinaRUneslpBktI230WNPKUhKhixkK3HhP85sovKj5B/VBnwFqAn44o
	 FJp3OpPkBtUSg==
Message-ID: <sashiko-outbox-266463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] pinctrl: mediatek: eint: Size the instance tables
 by the highest index
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-pinctrl-v1-2-1fa6a7131699@yahoo.com>
References: <20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com>
 <20261213-aries-pinctrl-v1-2-1fa6a7131699@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:46:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: mediatek: sparse pin_list holes alias EINT 0 in
  mtk_eint_do_init()
--

commit efc8f1d80ec7035c44f5d25653bda9b825f0e653
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

pinctrl: mediatek: eint: Size the instance tables by the highest index

This commit changes mtk_eint_do_init() to size each per-instance EINT
table using the highest pin index plus one instead of counting the pins in
the instance, so that non-contiguous per-instance indices do not write
past the end of pin_list.

> diff --git a/drivers/pinctrl/mediatek/mtk-eint.c b/drivers/pinctrl/mediat=
ek/mtk-eint.c
> index 1ee1ec309f38f..18a9f3796ae93 100644
> --- a/drivers/pinctrl/mediatek/mtk-eint.c
> +++ b/drivers/pinctrl/mediatek/mtk-eint.c
> @@ -557,7 +557,13 @@ int mtk_eint_do_init(struct mtk_eint *eint, struct m=
tk_eint_pin *eint_pin)
>  			inst =3D eint->pins[i].instance;
>  			if (inst >=3D eint->nbase)
>  				continue;
> -			eint->base_pin_num[inst]++;
> +			/*
> +			 * The indices within an instance are not necessarily
> +			 * contiguous, size the per-instance tables by the
> +			 * highest one.
> +			 */
> +			eint->base_pin_num[inst] =3D max_t(u16, eint->base_pin_num[inst],
> +							 eint->pins[i].index + 1);
>  		}
>  	} else {
>  		size =3D eint->hw->ap_num * sizeof(struct mtk_eint_pin);

[Severity: Medium]
Can unpopulated holes in eint->pin_list[] alias EINT 0 when an instance
has non-contiguous indices?

mtk_eint_do_init() allocates eint->pin_list[i] with devm_kzalloc() and
only fills present indices, leaving gaps at 0.  mtk_eint_hw_init() enables
all 32 bits in dom_en without clearing pending status, and
mtk_eint_irq_handler() reads eint->pin_list[i][shift + j] unconditionally.

If a status bit is set at a hole index, mtk_eint_irq_handler() routes the
interrupt and ack to EINT 0 while leaving the triggering bit
unacknowledged, causing spurious EINT 0 interrupts or an IRQ storm.

Initializing eint->pin_list[i] to a sentinel such as U16_MAX and skipping
(while acking) those entries in mtk_eint_irq_handler() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-pinc=
trl-v1-0-1fa6a7131699@yahoo.com?part=3D2
