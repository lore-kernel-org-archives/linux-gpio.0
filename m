Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162249;
	b=vQ4hWPql8rU1WRQ9N3kbaf/84KnqIiqe785+doRD9fpR3FfaWLNkpnUOfvtnhk0BCGmm
	 RmMUhEopkdRcKU5/HVAbcM9F5kAyg2cfhJFRShka2GuAk8Dv1Vg5K1F/+gXUmKguQGRsG
	 rr2s9gsLC1tiYH9N9KL1epFgkNsbUqgn96myyBlDtY1W/6g+pebc/PkEMD2jFPLMZBU6X
	 jNRzUfTgtGyDe7Ti6vNZd/g4BE3OfRkDZRKMOclfUBR7KhuJMgYhTD/VCRKl2x1N6isUh
	 hkgy0J0oEjlgPrHGggsXjrN5CbTRfsA6gzBMcASo55grIiBSEOFvoLz1bKB8SycfeDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tu2L8dXtoCemMrV6Ast9czxQTBaCoCj/NC/YU97ukos=;
	b=Z6wO1Df2F5MWTlJly6YQbs6Zm/iqvkuMfT72LFlRUiGFATt9aQSjJ3+7T4eJ0nhTI+39
	 eZ0eSxV7TMHu5xJwCvvMgU7tUrANc66ifAjcFRBow0YSX2gkiU66RqiCGYECQX5qr3jdX
	 RutgkUqeK4Cqww3+uFE0J/roOw4KrlAJX7CE4u9bbvq8y5EloeMSoITsHxS4Xb26pJr+e
	 S9NIfMEDeSZpXjF4+dhSdk/MjNIcEN0uNm5XzMliAm2hhXND8deyjK9+riwj7w+LW8AMA
	 ujTldnOM6dtO5X0l7Za9bSgzNr+YoIAglA/9Xoqii5ivlG6W5Kv4shBNMEnDpdwGoqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqpLSU+G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A282E606A31A;
	Fri, 25 Dec 2026 01:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqpLSU+G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AE071F000D9;
	Fri, 25 Dec 2026 01:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798162249;
	bh=Tu2L8dXtoCemMrV6Ast9czxQTBaCoCj/NC/YU97ukos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZqpLSU+G9VgxqUYUeh2BYG1R+Sn/p2hnfR38bTnqGpuOAtyY/bnjvnObh2tLDIoz3
	 Kb48Kl4vE8cKtLTmWkZkU9BAHw5+n9E52+3LLGmGkfhFj9UR77yZvAjguN55rat7wZ
	 v0Or0zuoSL9b4OADQjaPFUE7JMrqPyae1XWf0CRw1cbGBF3d6DEPvsdy88se6/V5P+
	 ZXToXwRhZxHOSFrM9snO/pUo7cX9qsSe0lPHLxkCHnvop7e7qrLTqddYrotw+tL5aJ
	 4LGXeywSvsjzzbW9ZkAUJngliNvuwb9vwxMN6rb3LJwIaVhiez2FnRKMqSZBajrZEt
	 fIjC71DaN6e0Q==
Message-ID: <sashiko-outbox-287810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 02/10] ASoC: jack: Serialize active jack reports with
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225011659.702203-3-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
 <20261225011659.702203-3-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 01:30:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: snd_soc_poweroff() omits jack_pm_mutex and D0 exit on
  poweroff
--

commit ed7efa270c36e73662849a1663095c9b098061ef
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: jack: Serialize active jack reports with suspend

This commit adds card->jack_pm_mutex and snd_soc_jack_report_if_active() to
serialize opt-in jack reports with D0 transitions in snd_soc_suspend() and
snd_soc_card_resume_deferred(), and adds snd_soc_jack_release_buttons() to
clear held button bits during suspend without running notifiers or DAPM.

> diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
> index 3f1330e9749ac..a7df004511869 100644
> --- a/sound/soc/soc-core.c
> +++ b/sound/soc/soc-core.c
> @@ -462,7 +462,8 @@ int snd_soc_suspend(struct device *dev)
>  	snd_power_wait(card->snd_card);
> =20
>  	/* we're going to block userspace touching us until resume completes */
> -	snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D3hot);
> +	scoped_guard(mutex, &card->jack_pm_mutex)
> +		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D3hot);
> =20
>  	/* mute any active DACs */
>  	snd_soc_playback_digital_mute(card, 1);

[Severity: Medium]
Does snd_soc_poweroff() also need to leave SNDRV_CTL_POWER_D0 under
card->jack_pm_mutex?

In snd_soc_pm_ops, .thaw calls snd_soc_resume(), whose deferred_resume_work
restores power_state to SNDRV_CTL_POWER_D0, and .poweroff then calls
snd_soc_poweroff() directly rather than snd_soc_suspend().

Because card->dev is a device-link consumer of its components,
snd_soc_poweroff() runs before supplier codec .poweroff callbacks, while
jack IRQ threads can still run:

CPU0 (hibernation .poweroff)      CPU1 (codec IRQ thread)
snd_soc_poweroff()
  snd_soc_dapm_shutdown(card)
                                  snd_soc_jack_report_if_active()
                                    lock(&card->jack_pm_mutex)
                                    power_state =3D=3D SNDRV_CTL_POWER_D0
                                    snd_soc_jack_report()
                                      notifiers / snd_soc_dapm_sync()
                                        <-- races with DAPM shutdown
  pinctrl_pm_select_sleep_state()

This lets a concurrent jack report re-power DAPM widgets or micbias and
write codec registers concurrently with or after snd_soc_dapm_shutdown()
and pinctrl_pm_select_sleep_state().

Without snd_power_wait(), snd_soc_poweroff() can also race with an
unfinished deferred_resume_work from .thaw.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225011659.7022=
03-1-mauriziocasciano7@gmail.com?part=3D2
