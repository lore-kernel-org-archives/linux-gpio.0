Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323464;
	b=A5TJaFHCp8/ELJjEt0S4R4n014OKtOXSJczC04ne7X61AOHwceirm0BtCNn8sdOEPuET
	 jXfmI8iUVTEQRnuLm2vqXaZtCdq3l56wYV3IhqO9xkA3xTRm9R63ipafMMdMsU776VUTB
	 qQs0MZFiaQ8spQslX3HRdCMixIu80Y13v0CN3ti63+3/X2hiRsf0Eh+7SEXLbDhJMX3g5
	 oJZlE9K+Yvl+SMPYdyXuEUYxOMG3cbHUxA3wpg2Z/Vvi8F7m2T89CJg3clX0dKbqWEn5E
	 47fHx2CKLFSfHKTKXdVCZo8NPdt2I7nGnAE2NvX1M2zXypYd7TNrY0Xsnl0PIj6zuMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323464;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mgtbR4PU+llLncp3/ZMxMdCs/rZWJT/JMlY12VaI9ss=;
	b=vAE+HScKpp20/mAUHRumbV3Ch5v/S/ERMtkihyEN9joHgpLzfKnDIpP6igrTDeRVEZwL
	 9pGE92sZhrKHSgYm4Nu1puX/pkEGZJUH1rtU69r4MA/QgwMqWu8yxU6o5x/j1mmTrIWYZ
	 hhLs4nRVvUqcqzRU4niwlULzixWR86+RFKTtpYE5XMgzbGiVWP6Muerqe8oW8emoSVA6u
	 +su3yUYPEsSc/bFHRmkkClZid1p1KO+Ow7Z5riphlOx8NayVfqyJQ3KnF7Pa/pEyv4knh
	 lCb5Y/VfnWi1C6sYu78SoWLEeLmpKvI5lmSgrlwbYsA18C5lvVO8xOLzPzYvVjCildQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZ1W0zks;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4073606A31A;
	Sat, 26 Dec 2026 22:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZ1W0zks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8571F000D9;
	Sat, 26 Dec 2026 22:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798323464;
	bh=mgtbR4PU+llLncp3/ZMxMdCs/rZWJT/JMlY12VaI9ss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cZ1W0zksTQ3bJ9nP+TtWEE06c3vmJfvZy523LhmYAumoOHlw2sZniDrjVR6g1hHZt
	 v6lyFcUxK97vFtmy9GN2dXew7I8577wNiy4s/a12dKBT5fhGyY8eI4c8zjHaiSfzqs
	 0gqK08tJ0Qlo8tOjoWrOEYzUhZIGngqC7DUgX1RVjfi+qfMYRLDsloDu1H4DO/mINK
	 8ZzLY6j3K5TYP6FoAkEbqngh2ewWbtBiHs9PlzjxPIuDp+MuY72q/ltMfvID7D84CD
	 YSJ5BopX/t5A9Q7Vy1ON3P8JSwesT219rVec+/O1LIRFdyRLdbIzLI6XDnQLgUmsZH
	 isUYYJoJPHchA==
Message-ID: <sashiko-outbox-289277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 11/12] ASoC: rt5677: Restore GPIO outputs on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226215405.1641970-12-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
 <20261226215405.1641970-12-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 22:17:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rt5677: rt5677_gpio_request() skips restore block for
  RT5677_GPIO6
--

commit 2f2ea8a02398575c1a8fcb792218d81eb8ed44cf
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Restore GPIO outputs on resume

This commit tracks gpiolib-configured outputs in the volatile GPIO_CTRL2
register under a mutex and restores them on resume after regcache sync.
It also blocks GPIO requests, reads, and writes while cache restoration
is pending.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 10f21003f6201..7afec2b9f43fa 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c
> @@ -5114,6 +5114,95 @@ static int rt5677_update_gpio_bits(struct rt5677_p=
riv *rt5677, unsigned offset,
>  }
> =20
>  #ifdef CONFIG_GPIOLIB

[ ... ]

> +static int rt5677_gpio_request(struct gpio_chip *chip, unsigned int offs=
et)
> +{
> +	struct rt5677_priv *rt5677 =3D gpiochip_get_data(chip);
> +	unsigned int mask, val;
> +	int ret;
> +
> +	if (offset >=3D RT5677_GPIO6)
> +		return 0;
> +
> +	guard(mutex)(&rt5677->gpio_lock);
> +	if (READ_ONCE(rt5677->cache_restore_pending))
> +		return -EAGAIN;

[Severity: Medium]
Should rt5677_gpio_request() also block RT5677_GPIO6 while
cache_restore_pending is set?

Right now it returns 0 before acquiring rt5677->gpio_lock or checking
cache_restore_pending, unlike rt5677_gpio_update(), rt5677_gpio_get(),
and rt5677_gpio_get_direction().

If a consumer requests RT5677_GPIO6 with GPIOD_ASIS during suspend or
resume recovery, gpiod_request_commit() calls gpiod_get_direction(),
ignores the -EIO from rt5677_gpio_get_direction(), and succeeds with an
unrefreshed GPIOD_FLAG_IS_OUT flag.

Moving guard(mutex)(&rt5677->gpio_lock) and the cache_restore_pending
check above the offset >=3D RT5677_GPIO6 return would align GPIO6 with the
other lines.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226215405.1641=
970-1-mauriziocasciano7@gmail.com?part=3D11
