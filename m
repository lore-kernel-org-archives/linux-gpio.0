Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162847;
	b=44RBBVg5zvVGF1nuUdIBCDMSkUE14/YPbWP6bYenwYazcYpinA5kBqUUdWV0LBomJETl
	 GZDPs2ORoFXpGTIEEOAMaKUVeunOU006keUkgWsTvCBbI1jAlzAjDs4/ZNhMZQyD6QQdM
	 ZpmFjBCMNBczv8htVbpnOEYNZQQzPXlZEgjubycveHbaiuP7z9nlKAUsW3D9v/HMs/a3e
	 g7jmWGVJDIgHGYl37PfMsZ8EDZqJ7Mmna80uHj131LWa+ddFCMFxmpxB55oMUS4/snTxc
	 X4s1NjrKlxGD4XRGiP3eIQnCk3KPDRhMW2CVdWzJaaxQat7crpzh5wP1KrLJdPcglGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162847;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KTIO2lmYgFSv3vXv0jwk1xfv2oMjDgs5UQeO/0I9qWo=;
	b=D4v03aZNqvwgTWGoss5aOi97rUj8led7TPuzCjJ1K72JdVhkGfQa2iNwJYp3virJY5zL
	 nAOJKjYXcCbkwxRYxAkM2jKL8lLUVGszQqBFh2lxYGQEHatXnIO2F4zH5c2liZisel6UJ
	 gz9VvnSAq+NlThNVmfSFfOSW2S/K7DGIzqfVsAB8hJcpMaQZ0zMrBtCBhpglZvt4n9+LX
	 XfrQP+SdXMlphqFIBUcIJYPbEFjU3GkRTV2xXPTnpUWrk9d27gLcLEORJ7qUy8zTaJq6h
	 XxS50vXtueiuWD9B0kb8N1x5KoUzdbJ5ct/EXAk1gtmO6ICD7iF6vBX1KU434j9VtSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMkgqQvE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40620606A31A;
	Fri, 25 Dec 2026 01:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMkgqQvE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94D851F000D9;
	Fri, 25 Dec 2026 01:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798162846;
	bh=KTIO2lmYgFSv3vXv0jwk1xfv2oMjDgs5UQeO/0I9qWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UMkgqQvEEECldFSV/sy6jc9QVXX2jqu2TBJErHZgtSImMdI+29P886QWe2bOiYD9d
	 1XW+HGTirM2fVoc6ykciV/eX3QCR93N5PQmvz7siw75h3zM1eiP2k8Gwm3hjw2PcEs
	 JhxFdxplvawj5qrKA3XOU3rjBv4C4nnDfd+bRsbFZrVcw5RJEADFnPCU62SvtodQlx
	 WchLa0H+H/WOYNrSvFxHhNeAdoMHRV5dfjtVNW6Dq5GEQ5yeNzm9MTl9ZI16SElnw1
	 LXlbP1MxA+BmqkWW7s9pqKYPeor/DT+CYHDfKMzkGtxbFzZYZg0cXpSUZf8ERMA5B2
	 FV79xWkFQFsdA==
Message-ID: <sashiko-outbox-287823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/10] ASoC: Intel: cht_rt5677: Resolve board GPIOs
 without codec reprobe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225011659.702203-10-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
 <20261225011659.702203-10-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 01:40:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: Intel: cht_rt5677: swallowed -EPROBE_DEFER in
  cht_rt5677_codec_init()
--

commit 8ca526f257ea5a0059c5eb360623a4852fc98ebc
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe

This commit moves the Yoga Book speaker-enable ACPI GPIO mapping into
rt5677 and moves board GPIO acquisition in cht_rt5677 from probe() into
the codec DAI link init callback using a private software node.

Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.c=
om/

> diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards=
/cht_rt5677.c
> index 4dbde8d778b0e..e8e577c5ac5f0 100644
> --- a/sound/soc/intel/boards/cht_rt5677.c
> +++ b/sound/soc/intel/boards/cht_rt5677.c

[ ... ]

> @@ -258,6 +260,46 @@ static int cht_rt5677_aif1_hw_params(struct snd_pcm_=
substream *substream,
>  	return 0;
>  }
> =20
> +static int cht_rt5677_get_gpios(struct device *dev, struct device *codec=
_dev,
> +				struct cht_rt5677_private *ctx)
> +{

[ ... ]

> +	/* The codec installed its ACPI mappings before adding the chip. */
> +	ctx->gpio_spk_en1 =3D devm_fwnode_gpiod_get(dev, codec, "speaker-enable=
",
> +						  GPIOD_OUT_LOW, "speaker-enable");
> +	return PTR_ERR_OR_ZERO(ctx->gpio_spk_en1);
> +}
> +
>  static int cht_rt5677_codec_init(struct snd_soc_pcm_runtime *runtime)
>  {
>  	struct snd_soc_dai *codec_dai =3D snd_soc_rtd_to_codec(runtime, 0);
> @@ -299,7 +341,8 @@ static int cht_rt5677_codec_init(struct snd_soc_pcm_r=
untime *runtime)
>  		return ret;
>  	}
> =20
> -	return 0;
> +	/* The runtime and its GPIOs are recreated on every card bind. */
> +	return cht_rt5677_get_gpios(runtime->dev, component->dev, ctx);
>  }

[Severity: Medium]
Can returning -EPROBE_DEFER from cht_rt5677_get_gpios() leave the sound
card permanently unbound?

Before this patch, snd_cht_rt5677_probe() acquired the GPIOs before
registering the card, so -EPROBE_DEFER propagated to the driver core.

Now cht_rt5677_codec_init() looks up speaker-enable during
snd_soc_card_bind().  If the GPIO controller backing ACPI resource 2
probes after the ASoC components (rt5677_i2c_probe() does not request
this GPIO), devm_fwnode_gpiod_get() returns -EPROBE_DEFER.

snd_soc_card_bind() turns -EPROBE_DEFER into 0 and puts the card on
unbound_list_head:

sound/soc/soc-card.c:snd_soc_card_bind() {
    ...
	if (ret =3D=3D -EPROBE_DEFER) {
		list_add(&card->unbound_list, &unbound_list_head);
		ret =3D 0;
	}
    ...
}

Because snd_cht_rt5677_probe() then returns 0, the driver core will not
retry probe, and only snd_soc_component_register() calls
snd_soc_card_rebind().  When the GPIO controller registers later, the
card stays unbound and audio never comes up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225011659.7022=
03-1-mauriziocasciano7@gmail.com?part=3D9
