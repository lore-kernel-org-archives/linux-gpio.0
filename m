Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208525;
	b=QPOfIPHUCOLMghdlzgHx6/gszq57lV5MBLXgZhTUvPSjWjDzFQYer6FySMla17SmK3Kr
	 wBMT9P6vdBWRStpIBt11slDZTvfZnjLRczZmbhxZbGFcV2piqirnkZ8O1HTGkXqxGGLIB
	 lKZeit2u5PQsnjuIH3K78CbyM7DivJfzmU48vYG/5Ose3/BhthME3nWAIFpb6vaJ51Yqd
	 +jGSTb9w4rgbqCi5Zn9C7ARVqzJf+3OI5q4GihvdixgEAhVYdUKqVguJncNy16z/RR3Pz
	 yo08DNFWZELAgvyIRr4jQiEx9ZObG02+Rqlm58T1r2uc/Gc68c0/jApyfjZfEhU+c2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HLJ3WrgD5r2/P0tKede1ybT2gU8dkXg7bp7PEZJoMI0=;
	b=BhByi3m+B6SqaXHRGiy48Y+66zxFz9Zfio0W9xiUVszyr7g8gJV9r87+MXmgu6Iq4/r9
	 v51Tav0R9ijjUEqBj7ERb5BQOzOApYTzEO+VkF5pO/oPy2NutftYYnp4LjQIqZ/XFAbBr
	 knlkX8We6MDRr9TRKr/LvS/K8w/0TjQNKA+bdGtB7fbuPaAH4/Qp3ZpiFn4LriCvLbbbJ
	 Ydk9BNIAMeJY6JHbCbg1ZsVw2jRjZ6E5b5gtUyeYfxYS/iFEqVXFS/GPgTbBDtjKC/y79
	 BGU8wFAj+uB2R8TIkDeZCmPMJoEtfNy4D7gFneZxZQVZ8QREj9CjhyTLr8ZvssVlbaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oo2o4igt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A970606A31A;
	Fri, 25 Dec 2026 14:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oo2o4igt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB6AD1F000D9;
	Fri, 25 Dec 2026 14:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798208524;
	bh=HLJ3WrgD5r2/P0tKede1ybT2gU8dkXg7bp7PEZJoMI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oo2o4igt+GazejchwT4jj+6Pt6KQCH1s7CH5kuq72d44F3L8bVy301QRBaUeEEL5S
	 K8BdPJgIksV/76r6ufwfDKkinYVXIyrGBpsZEIrMWxP/qgTGMl17mpqiNp5uxvz4ys
	 zNzxEh+3tGv4AtTf9eFsIShF9GlBXqiz3vkjgfT5WJ4DFpKQKm4z1Px+pUt2RJnqAu
	 gE52w5d91uCqxu04tDA9J7pQfJ8ZjxR1nrWX009wKQMz/J0OYt4+B8hd1TKf1pvW6b
	 HIk9PgQQXBi98yaeHscM9SK9uzcPjR4ZD8Qne/FwiemcQymFeXGTAUiSp04lXByuQU
	 s6D4cCZgpPVVQ==
Message-ID: <sashiko-outbox-288307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 01/10] ASoC: core: Allow workers to check for
 completed card bind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225140546.445667-2-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
 <20261225140546.445667-2-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 14:22:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] ASoC: snd_soc_card_bind_ready() overloads runtime card->mutex
  via trylock
- [Low] ASoC: inline snd_soc_card_bind_ready() breaks snd_soc_card
  encapsulation
- [Low] ASoC: snd_soc_card_bind_ready() omits task-context requirement
  in kernel-doc
--

commit 89f383e2a71b6b60ff8232208756ff5e1da7e72c
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: core: Allow workers to check for completed card bind

This commit converts struct snd_soc_card.instantiated to a standalone bool
accessed with READ_ONCE()/WRITE_ONCE() and adds snd_soc_card_bind_ready()
so asynchronous workers can check whether card binding has completed.

> diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
> index c8d0cacbee731..8c6b0eee01414 100644
> --- a/include/sound/soc-card.h
> +++ b/include/sound/soc-card.h
> @@ -91,6 +91,32 @@ void snd_soc_card_dapm_mutex_unlock(struct snd_soc_car=
d *card);
>  void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
> =20
>  int snd_soc_card_is_instantiated(struct snd_soc_card *card);
> +
> +/**
> + * snd_soc_card_bind_ready - check whether a card has finished binding
> + * @card: card whose registration started asynchronous work
> + *
> + * The card is instantiated before the final DAPM sync. Bind holds the
> + * card mutex through that sync and the subsequent pinctrl setup. Never
> + * wait for it here, as disconnect may need a lock held by the caller.
> + *
> + * The caller must protect the card lifetime and serialize with disconne=
ct.
> + * Cache success only for the current registration.
> + *
> + * Return: false if the card is not instantiated or its mutex is busy.
> + */

[Severity: Low]
Should the kernel-doc state that snd_soc_card_bind_ready() must only be
called from task context?  Because it uses mutex_trylock() and
mutex_unlock(), calling it from interrupt context violates mutex rules and
triggers WARN_ON_ONCE(!in_task()) in rt_mutex_trylock() on PREEMPT_RT,
unlike the lockless snd_soc_card_is_instantiated() right above it.

> +static inline bool snd_soc_card_bind_ready(struct snd_soc_card *card)
> +{
> +	if (!snd_soc_card_is_instantiated(card))
> +		return false;
> +
> +	if (!mutex_trylock(&card->mutex))
> +		return false;
> +	mutex_unlock(&card->mutex);
> +
> +	return true;
> +}

[Severity: Low]
Could snd_soc_card_bind_ready() use a dedicated bind-complete flag instead
of probing card->mutex with mutex_trylock()?

card->mutex is also held during runtime paths such as
soc_pcm_shared_bclk_rule_rate() and soc_compr_open_fe(), so a fully bound
card returns false under runtime contention and forces callers to cache
readiness and retry.

Probing card->mutex directly also bypasses the SND_SOC_CARD_CLASS_ROOT and
SND_SOC_CARD_CLASS_RUNTIME lockdep subclasses and restricts callers to task
context.

A separate bool in struct snd_soc_card fits in the padding after
instantiated before the bitfield, and publishing it with
smp_store_release() after the pinctrl loop in snd_soc_card_bind() (and
reading it with smp_load_acquire()) would avoid these issues.

[Severity: Low]
Should snd_soc_card_bind_ready() be moved out-of-line into
sound/soc/soc-card.c with EXPORT_SYMBOL_GPL()?

Defining it inline in include/sound/soc-card.h exposes card->mutex in a
public header, reversing the struct snd_soc_card encapsulation work in
commit 6b1e02c12ab8 ("ASoC: soc-card: move snd_soc_card_is_instantiated()
to soc-card.c").  All other card->mutex accesses and neighboring helpers in
soc-card.h live in sound/soc/soc-card.c.

It also makes include/sound/soc-card.h, which has no #include directives,
implicitly depend on linux/mutex.h and the full struct snd_soc_card
definition while still making up to three external function calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225140546.4456=
67-1-mauriziocasciano7@gmail.com?part=3D1
