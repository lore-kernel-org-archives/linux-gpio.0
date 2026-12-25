Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158038;
	b=CmNdZOMqJH5R1LqcZNIN/AHHeGMY2bk+GmeNT2lsGhcnYOInCiXIjTFfIVfXjbjvwqKv
	 14dB/Q70NT4z2qh8Z7IroMy/aQxTlmLxt+5i8usoQS0L6jEz+jKkGThLk99p3+PSIHw8i
	 C8cbgpRxi4U+lmZeCp/GPfYyOBjIAdYFxv1MpA8EJNRm+3tTAx3yIBFA4HOHMo5JATs3F
	 Y22zp/i0qYRZO7JoB4qZsjtMiLYjA4WYqmFy+9tYAksUlT8i0BLD0yaOi6FtAJerb8Eoz
	 m2jA6aldZHJKwJN0CcLWzFNjCnl1l8llF5npqABj/B+zijMvx66fSv8XsV7TrwPQbmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AE7jl+32NvKNEwGJDG+uaFb1aOdG5AwJsBGeCuUlIDs=;
	b=dcCdCsjBTZJctJVC5iceQ66jJLoL1U3NqTJdTYoZ4RRAvkTpWT2spo7ukAjPNDQGRLyy
	 jhawgj19+3hkkhNQlCl0RlM3u9C0k/n9iLs953t1IYG2aLcCIQVrbUhovFsPxBpzJGXQf
	 fBaXaChNBGyG1nUL3syV39q36M1rmjFRGW9e/jkbiXCY8KKt90PHFxn649r4vW32sukAt
	 soEXt6gGcAAfosqHLC9NbKBur6kd3IzMrmH/ARK8jPJBcRJdu8dJ1ZXp6gjMemSsypTuQ
	 /dhLuTWhk1NV541YrUH4R6Xr1L1pj8N7ek5H+Iw9FavIRlQVO+MYy2Ema/duCmC/Y5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcgTMF13;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7953606A31F;
	Fri, 25 Dec 2026 00:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcgTMF13
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643E01F000DB;
	Fri, 25 Dec 2026 00:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158037;
	bh=AE7jl+32NvKNEwGJDG+uaFb1aOdG5AwJsBGeCuUlIDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lcgTMF13H4V26kUZRYTGBcL0Osq0uCK26+5pL2EdCC931t06U/Kd0uokOGtCA/zJ4
	 kA0DraYx63xEXEwwOqzwV3XgP4aZh6x4Dczzb43nwhZj3yO1pA5np4PJkNmYX/2Kz0
	 /N7uLHZYZeLxo+rXWhxOpbxZfSLtMGXR/eC0h4xNIJLdPSV0qIpDZF1i33cav3llmM
	 1KNTunCJicAUhyHb32l2u/CyY04BsUpruz65PytA0FUgM4Q9NQ2nfjd6h2pPIhsX/R
	 T6PZMYiitsOGkLU7mjB4wjSDxu0MEQ2G+791N4BvZdK1/aNHWZkcBsXHmePsNUIc5d
	 YQII93qq62Tdg==
Message-ID: <sashiko-outbox-287780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 09/10] ASoC: Intel: cht_rt5677: Resolve board GPIOs
 without codec reprobe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224235131.607267-10-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
 <20261224235131.607267-10-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 00:20:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: Intel: cht_rt5677: codec GPIOs outlive rt5677 unbind
  and fail on rebind
--

commit 713edd53155d24fa5726e6f72f3558e0d052ce24
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe

This commit moves the Yoga Book external speaker GPIO mapping into the
rt5677 codec driver and resolves the remaining two RT5677 board GPIOs in
cht_rt5677 via a temporary private software node during probe.

Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.c=
om/

> diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards=
/cht_rt5677.c
> index 4dbde8d778b0e..7bd015d916e83 100644
> --- a/sound/soc/intel/boards/cht_rt5677.c
> +++ b/sound/soc/intel/boards/cht_rt5677.c

[ ... ]

> +static int cht_rt5677_get_gpios(struct device *dev, struct device *codec=
_dev,
> +				struct cht_rt5677_private *ctx)

[ ... ]

> +	ctx->gpio_spk_en2 =3D devm_fwnode_gpiod_get(dev, node, "speaker-enable2=
",
> +						  GPIOD_OUT_LOW, "speaker-enable2");
> +	if (!IS_ERR(ctx->gpio_spk_en2))
> +		ctx->gpio_hp_en =3D devm_fwnode_gpiod_get(dev, node, "headphone-enable=
",
> +							GPIOD_OUT_LOW, "headphone-enable");

[ ... ]

> @@ -671,39 +678,16 @@ static int snd_cht_rt5677_probe(struct platform_dev=
ice *pdev)

[ ... ]

> +	/* Keep the codec's ACPI mappings installed throughout lookup. */
> +	scoped_guard(device, codec_dev) {
> +		if (!device_is_bound(codec_dev))
> +			ret =3D -EPROBE_DEFER;
> +		else
> +			ret =3D cht_rt5677_get_gpios(dev, codec_dev, ctx);
>  	}

[ ... ]

>  	put_device(codec_dev);

[Severity: Medium]
Can ctx->gpio_spk_en2 and ctx->gpio_hp_en outlive an rt5677 unbind and
fail permanently after rebind?

cht_rt5677_get_gpios() binds cleanup of these RT5677-provided descriptors
to the cht-rt5677 platform device dev, and snd_cht_rt5677_probe() drops
codec_dev without a managed device link.  ASoC only adds a
DL_FLAG_STATELESS link, so unbinding rt5677 does not release dev's devres.

When rt5677 unbinds, gpiochip_remove() numbs the old gpio_device while
cht-rt5677 still holds both descriptors, pinning snd-soc-rt5677's module
refcount.  When rt5677 rebinds, snd_soc_card_rebind() re-instantiates the
card without re-running snd_cht_rt5677_probe().

The stale descriptors then point at the dead gpio_device, so
cht_rt5677_spk_event() and cht_rt5677_hp_event() fail with -ENODEV until
cht-rt5677 is manually rebound.

Acquiring and releasing these descriptors in cht_rt5677_codec_init() and
cht_rt5677_codec_exit(), or adding a DL_FLAG_AUTOREMOVE_CONSUMER device
link to codec_dev, would keep their lifetimes aligned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224235131.6072=
67-1-mauriziocasciano7@gmail.com?part=3D9
