Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531900;
	b=AuvYDhsRbEVUf2jK8jXXwCgRM3GixF0ssI5100YBSQuPLLdF9dHqByZCpFCkYLeb7Fdt
	 F/InJBx2M40wzEwq4yVmFeIQBESt62MXOkxEFSmXPDd5kJFXgTaijDO6JTi9cJSOCsNFD
	 EDJY2x2JqT9CqDbeVh+vdKbQO0m08Weovhzk9J3ADQjIx7mHIc1fd8Qmd9OdvpIelyG2w
	 QGQMysJ8zcXo0sj3tQgGzjghv3qufyMA26giKPssaD4on1ZzbzLyG64PUu3dytVN9joXl
	 CP2pHL+063niLKgtsEAXQdC+3w5aL5lYYMD1V0527d0zrtqBU6ScDVFgQUD/6tiGG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6SOffsoB73ENAsHpsJUWC+ZTaBqBa/CH8FZYod62uKY=;
	b=v/09aaH8WTjZAakNSE0oCIVM4Bsdt1LwQO4M/4dF8n2UvJuD1gm9BkpQRFXO6LNFmz4X
	 Hezdc1fNTPTr53vdoNolFqoO36QelehFVfMZQHNkZPqXu1SnwkanCOKG0PDeokSM+kK/8
	 +ZZJQDECnCnnFkhcyWVG1eZ7IeBVeN+xJ5zDZdvNmqZuie6L2QC03w1/PPHMpdfvlztCS
	 J/GgBf2qW25lEojB8xgmfu/V0XB/Lauaw67bfh1eou+7PGAhD/6unIYpWbw/FSP9t8YDR
	 EmbkgmOXL0PlWRGZs2a3kul5oOzDzWOV+r+j4mnV6PnekOsEa8HKWaadGXpcy7fXBow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASTBRE9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48011606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 18:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASTBRE9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3E21F000D9;
	Thu, 17 Dec 2026 18:24:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531899;
	bh=6SOffsoB73ENAsHpsJUWC+ZTaBqBa/CH8FZYod62uKY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ASTBRE9YfyKus2BTsCQGNiyQBayEv6Y5adE+7kQn25eakC8mWklEf15BAIztqdb7t
	 5SWkBZcoax7swj5Fv1g0lNDzSAKcYHA2Ovimkn/fGuAcP/8naRYrwBtKNd8fJY8Xz/
	 S73yee0Zlb0V59LOMDWF/GYfQCnW9bXbcuqP7TdBnVzmjJguZnNMWB1oJ0bj6hTZ+D
	 TMqZaOLMpjdB2RxvKLPpr/6DO3CvC2Xj2rhMSVcV/czWEG/LcGy5Y9jUwLobi3Bd6c
	 F7rRvDO6MUcn+0NXoOdRj/Js1k11tEdoaNd48cLPlI/cHM/Dyl7+UDg2wqY18yqbMg
	 KQ1ol7XCVEJtg==
Message-ID: <sashiko-outbox-275902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pinctrl: mediatek: mt7623: Sort the PUPD, R0 and R1
 tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minase Ray" <nemu1.2500.o.o@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261218-mt7623-sort-pull-tables-v1-1-972332186dcd@gmail.com>
References: <20261218-mt7623-sort-pull-tables-v1-1-972332186dcd@gmail.com>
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
Date: Thu, 17 Dec 2026 18:24:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: mediatek: mt7623 pin 110 PUPD/R1/R0 use 0xc60
  instead of 0xd60
--

commit 543e89bcd8bb4f1fcae8057d07c59a86f082812e
Author: Minase Ray <nemu1.2500.o.o@gmail.com>

pinctrl: mediatek: mt7623: Sort the PUPD, R0 and R1 tables

This commit sorts the MT7623 PUPD, R1, and R0 pin field tables by pin
number so binary search in mtk_hw_pin_field_lookup() finds the MSDC1 and
MSDC0 entries, and fixes a comment for MSDC2 in the PUPD table.

> diff --git a/drivers/pinctrl/mediatek/pinctrl-mt7623.c b/drivers/pinctrl/=
mediatek/pinctrl-mt7623.c
> index 26fa489db13c0..c2f89729add5c 100644
> --- a/drivers/pinctrl/mediatek/pinctrl-mt7623.c
> +++ b/drivers/pinctrl/mediatek/pinctrl-mt7623.c
> @@ -272,6 +272,20 @@ static const struct mtk_pin_field_calc mt7623_pin_td=
sel_range[] =3D {
>  };
> =20
>  static const struct mtk_pin_field_calc mt7623_pin_pupd_range[] =3D {
> +	/* MSDC2 */
> +	PIN_FIELD16(85, 85, 0xda0, 0x10, 8, 1),
> +	PIN_FIELD16(86, 86, 0xd90, 0x10, 8, 1),
> +	PIN_FIELD16(87, 87, 0xdc0, 0x10, 0, 1),
> +	PIN_FIELD16(88, 88, 0xdc0, 0x10, 10, 1),
> +	PIN_FIELD16(89, 89, 0xdc0, 0x10, 4, 1),
> +	PIN_FIELD16(90, 90, 0xdc0, 0x10, 12, 1),
> +	/* MSDC1 */
> +	PIN_FIELD16(105, 105, 0xd40, 0x10, 8, 1),
> +	PIN_FIELD16(106, 106, 0xd30, 0x10, 8, 1),
> +	PIN_FIELD16(107, 107, 0xd60, 0x10, 0, 1),
> +	PIN_FIELD16(108, 108, 0xd60, 0x10, 10, 1),
> +	PIN_FIELD16(109, 109, 0xd60, 0x10, 4, 1),
> +	PIN_FIELD16(110, 110, 0xc60, 0x10, 12, 1),

[Severity: Medium]
Should pin 110 use register offset 0xd60 rather than 0xc60 here, and in
mt7623_pin_r1_range[] and mt7623_pin_r0_range[] as well?

Pins 107..109 use bits 0..11 of 0xd60, and mt7623_pin_smt_range[] puts
pin 110's SMT bit at 0xd60 bit 15, leaving bits 12..14 of 0xd60 unused.
0xc60 is not referenced anywhere else in pinctrl-mt7623.c (it appears to
have been copied from a typo in mt2701_spec_pupd in pinctrl-mt2701.c).

Sorting the tables makes mtk_hw_pin_field_lookup() succeed for pin 110
again, so mtk_pinconf_adv_pull_set() will now write bits 12..14 at 0xc60
instead of 0xd60, failing to configure MSDC1 DAT3 pull resistance and
potentially corrupting whatever register sits at 0xc60.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-mt7623-sor=
t-pull-tables-v1-1-972332186dcd@gmail.com?part=3D1
