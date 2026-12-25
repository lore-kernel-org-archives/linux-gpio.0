Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157456;
	b=oUykLDITo6Fs8pvsA/RDkS7I6gEZ9ez9zvqT+ylGCpLzooswvBicIIIOXMsCPqUz3fW5
	 QOp0EWkGuSit5GciXU7ky+sEq6C0CAuOllAdpHHWAJwCKNt0R2QwvWF9HomkMZAYg2XgW
	 l5q4dLAHsJcpzAcOyw7rdCD+TnQu3Cbrcv4IteqMMUZ5bxU+I+d/jR/b77gmCXwynW5z1
	 n4oP96Bh3uADa+V/pDHs9ahKrC5wW55JpPNaDViWlMi4E9kDF6zL1KT8msUlAwOk0Mdc6
	 5tUUwJ5ZBn3TiTeJlONYP3IsIiOUpGCp2IfAf5FylQYTQvm25N4YTHCoI87zzFikFRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QkS11F55mklgGafl5dhh/z/ktfWx9ot1+VhdMmX/htQ=;
	b=xcBeECpAzXke8IVbii4bcR/c3/z0SfrWH++jJV49RxZ20zXF5ewFDY10oOvK2dvViDi8
	 +FXyl/yIjJ4FV9QfUENhWIQNHEOEFqlChzQbW42L5RZzq+Y44Kya54uUFXmJbn6Y0UMdS
	 6HCvIxPGeEzx6BasfDPcMyDtMGGvd24oLhoBQN5qcO+8lohRsQW/JTU2pwmBmHgYgUp8P
	 uzL96uKC719z/8fdfpY0tj7ReUsa9vbKnAlitlDAhnRAgky3t+SuKD5b00WdpMDq6olTa
	 cWPpc5fpIQV0LtbDu61lxgGCDu51clEkuMVG4dI/vImF+d7najh+YAJUZGpCe4fcZ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrOrgGNT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533C0606A31A;
	Fri, 25 Dec 2026 00:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrOrgGNT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCC771F000D9;
	Fri, 25 Dec 2026 00:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157455;
	bh=QkS11F55mklgGafl5dhh/z/ktfWx9ot1+VhdMmX/htQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RrOrgGNTtVRznaTvOCYxgLoSP2rGMzoi+fspRsRfBW+Ms9c3WeckEpFoP0LnswT9b
	 MKT3bh5OeLA244Wgq1+Ec3Tk0yc8tzhX02AdHrqkdTJDsWZ7HaqGdpBLiI86bBvOAc
	 Ufz9vX90wlXUODlyI6ApLq3n2LJUvkME9cYwlswA8HxesYqbT84wfcM6e2A5xyf+5I
	 1/B6+iw8IQ4+CLD/MkGUfQS+TAe8qKy82wUc/MdzwRPxYlazv8tBWGGBSTYjqPjGe4
	 /MaXv7CJoe/zmE2VBE3ut2kzfiJmomjG6rvvmZ5MlEZzArWqpXjVUONrTOhn/7lpEw
	 EA5Mi7PumWvbQ==
Message-ID: <sashiko-outbox-287766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 02/10] ASoC: jack: Allow button release without
 changing power routes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224235131.607267-3-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
 <20261224235131.607267-3-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 00:10:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: jack: Missing locking docs on
  snd_soc_jack_release_buttons()
- [Low] ASoC: jack: Missing tracepoint in snd_soc_jack_release_buttons()
--

commit 528dfe537220e8828afd87b82c5e1a4090f3e7dc
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: jack: Allow button release without changing power routes

This commit adds snd_soc_jack_release_buttons() so drivers can clear held
button bits under jack->mutex and report the updated state to ALSA without
running machine notifiers or DAPM updates during suspend.

> diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
> index 05985ccec571a..ba3596af9d500 100644
> --- a/sound/soc/soc-jack.c
> +++ b/sound/soc/soc-jack.c
> @@ -76,6 +76,30 @@ void snd_soc_jack_report(struct snd_soc_jack *jack, in=
t status, int mask)
>  }
>  EXPORT_SYMBOL_GPL(snd_soc_jack_report);
> =20
> +/**
> + * snd_soc_jack_release_buttons - Release held buttons during suspend
> + * @jack: Jack whose button detection is stopping
> + * @mask: Button bits owned by the caller
> + *
> + * The card may already be suspended. Keep the jack and input state in
> + * sync without running machine notifiers or powering DAPM widgets.
> + */
> +void snd_soc_jack_release_buttons(struct snd_soc_jack *jack, int mask)
> +{
> +	if (!jack || !jack->jack)
> +		return;
> +
> +	mask &=3D SND_JACK_BTN_0 | SND_JACK_BTN_1 | SND_JACK_BTN_2 |
> +		SND_JACK_BTN_3 | SND_JACK_BTN_4 | SND_JACK_BTN_5;
> +
> +	guard(mutex)(&jack->mutex);

[Severity: Low]
Should the kernel-doc comment document that snd_soc_jack_release_buttons()
acquires jack->mutex and must be called from a sleepable context?

Like snd_soc_jack_report() right above it, this newly exported helper
cannot be called from atomic context or from a jack notifier callback
where jack->mutex is already held.

> +	if (jack->status & mask) {
> +		jack->status &=3D ~mask;
> +		snd_jack_report(jack->jack, jack->status);
> +	}

[Severity: Low]
Does this also need a trace_snd_soc_jack_report() call when releasing
buttons?

snd_soc_jack_report() records jack status updates with that tracepoint, so
skipping it here leaves asoc:snd_soc_jack_report traces showing a held
button press with no matching release across suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224235131.6072=
67-1-mauriziocasciano7@gmail.com?part=3D2
