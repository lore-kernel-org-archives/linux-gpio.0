Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798171561;
	b=rnK5ZrIRdhQBxkpzdBbL3VD+hCUiikxPg55yLG8XRA/J2jkbxc2VVc18bC3tCUdm5P41
	 2n6+3tfOTF2JlsU5LEHWfqGlAtoOilunI7zfvBVCowBEFZeZi7d9UQ6K8/AJ+S6t2ZMjt
	 9TrQP2FjKLIhVGQhzEvLAgmjA4ntGolWUAHdce0IX/QS4kUl/rDulxs3G/yA/gBJVz97/
	 4klca8ORbktRM+CV+cQsN76MTG5aWOoEhxFre7uhL5QIxQ6ubEgR5p1DivSUD4Daw3L5v
	 Fe3fJ1KTrPUyb8GPb/GEd0W02Iu7US8aaHBn1akuiermMw4e15S16Cj35TcS0ueFcAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fDcsEgOsQmVVY8sb7KM7FZLE0Bca6ZcyUUtuB9LucM8=;
	b=qbv+MkmOWUoBPcYtUkT1+TI1q76OP6NNPXS2difq0W3hR+04Tiz2Th2RTsj8bUDAhp/u
	 sUWkOP3/Bk7NUNNrdJTl19pvwkK9iBddg3od3dAofuRyWisAzCHItOJngkElqs3NdmTwA
	 XeSx7YeouqFpvf2EvicnvQOXBL1775EsP2OLFsXcGVY80YDfvEtF+t9raxFr6blCSu0L8
	 NScy+TL2mqXTky5SLy75Sxy9WLq1k0vMQbJlfTz/2+njKN8lkMbO+YPnS7f1ArqxJ00JN
	 Kr/sxoGaYOtUDseJ8bnkSvwcq7XG9AMGneTW+GurgbT1nIDZ5KZah7/WPkcETaaci8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXxIAofl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E13606A31A;
	Fri, 25 Dec 2026 04:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXxIAofl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D991F000D9;
	Fri, 25 Dec 2026 04:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798171560;
	bh=fDcsEgOsQmVVY8sb7KM7FZLE0Bca6ZcyUUtuB9LucM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MXxIAoflZVlc6vj7dYtKALjK6Y3MSFsV/cx5a5Q1v4eoeA75gUWhx1FewBrISArUs
	 WKm0jU1OFssWqU9s6dgd7wKCgF7Stz1dNCAQPwWlGlU7QLtsYp4yH23sghT+V6wAoC
	 V3/snJjGJXL/KWiX8UUeRGFJlh7UFfGFZxRmhC69y0Ey1AdHw+BFy+7oz83gM8yReX
	 /9DXDoI41FnCcwFpPIJbtf1SbFll4NYlaIchp8R+0hWr3obiOwSD1BoO/2p4oPAO7I
	 rJyOCTRB+cVCcdhBx78Fakl0AZAB0rC1mk6XQknm24IRvFXzZrzdSoEVy6IB8o7uwH
	 Jd1YkJ4BILIyw==
Message-ID: <sashiko-outbox-287877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 01/10] ASoC: core: Allow workers to check for
 completed card bind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225024641.786815-2-mauriziocasciano7@gmail.com>
References: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
 <20261225024641.786815-2-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 04:06:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: snd_soc_card_is_bound() duplicates
  snd_soc_card_is_instantiated()
--

commit 20763af1b95b4e32ee2b1ac33bf079a3d901efaf
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: core: Allow workers to check for completed card bind

This commit adds a bind_complete flag to struct snd_soc_card and exports
snd_soc_card_is_bound() so asynchronous workers can observe when
snd_soc_card_bind() has finished its final DAPM sync.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 5cb6d11ce60ca..ec79e51b6641d 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c

[ ... ]

> @@ -1225,6 +1229,25 @@ int snd_soc_card_is_instantiated(struct snd_soc_ca=
rd *card)
>  }
>  EXPORT_SYMBOL_GPL(snd_soc_card_is_instantiated);
>
> +/**
> + * snd_soc_card_is_bound - Try to observe a completed card bind
> + * @card: Card whose registration triggered asynchronous work
> + *
> + * Registration callbacks run before the final DAPM sync. Workers
> + * scheduled there cannot wait for the registration lock if disconnect
> + * needs a lock held by the worker. The caller must protect the card
> + * lifetime and serialize with disconnect independently.
> + *
> + * Return: true once bind has completed, false otherwise. This does
> + * not pin the registration.
> + */
> +bool snd_soc_card_is_bound(struct snd_soc_card *card)
> +{
> +	/* Pair with the release after the final DAPM sync in snd_soc_card_bind=
(). */
> +	return smp_load_acquire(&card->bind_complete);
> +}
> +EXPORT_SYMBOL_GPL(snd_soc_card_is_bound);

[Severity: Low]
Can snd_soc_card_is_instantiated() be reused here instead of adding a second
card-readiness flag and exported helper?

card->bind_complete only differs from card->instantiated across the bind-ti=
me
DAPM sync and pinctrl loop in snd_soc_card_bind().  card->instantiated is s=
et
before snd_soc_dapm_sync() only for snd_soc_dapm_sync_unlocked(), while
dapm_power_widgets() already runs earlier in snd_soc_dapm_new_widgets().

Making card->instantiated a standalone bool published with release/acquire
semantics after an internal bind-time DAPM sync would avoid duplicating the
state and API, and would also cover the existing codec jack drivers that
already check snd_soc_card_is_instantiated().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225024641.7868=
15-1-mauriziocasciano7@gmail.com?part=3D1
