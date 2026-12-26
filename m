Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299317;
	b=Vq6z4638FMveszMMm1YjcNB2dAYYbe97fOq7eAmeYrEkNrCEc4suYyx8LRoHVFc9bmPz
	 RkiIl1/VbY7Y895a2Xp9RnthpeKjE97vUwn/S7T1V1eKyjkwatGnMA/8xwlkK/1eVSNgy
	 seljjrXH9wmTkZ26/3/aZrdIR0dkzP1mFsgaYPWg7wDssEpGLZHS5vOnWNuWjZmEEJDCt
	 lCtkRZIHZ7+BvKD5fgTXmq8ytksryT+OirEMzEdkoQm38W5o+sE0Hbsfl+MzMMaLMKGtZ
	 Lzan2jTj8q9xxR9BcWpIH+QYVb81Niq8rLvyyAXSj6+oIrU88J39lOBlbobd3VUrGpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ph5bLqJbkSVA/nP5XiNrduua7H6xTEdU3AKaoMxWldc=;
	b=tazJkokTNR2YDWAVg2KqVt+GCOlU/yY2oCt45qB3JGdOSrb83ajtEkhWGn+Rll453Cgp
	 a87LHIgMe7AaU22X5dMIYDUMLRBRSEYacUMrF4fhA8kVxLDRC03wdevtTAzOPVXTBvIGM
	 z4j1d6IB7qnjC38qMYyBnhpkFJ9XVprWsn41F/wCBib2ChccPU6vvkMk/TooPg+gHHIng
	 +4ENquHK2nBQ8suJql0+DQGVvC7hMzDXooUjDcwiu8OaC0Zxl7tnFwqSTFdBQwvdkv/sp
	 sE/BV19knpoNjEggDUEET4d+Bs+XnWONeUewQN8F7EqgsWxTUGr0WkPoRW8fNUD80NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0pFlEBu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425EE606A31A;
	Sat, 26 Dec 2026 15:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0pFlEBu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB6D11F000DA;
	Sat, 26 Dec 2026 15:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798299316;
	bh=Ph5bLqJbkSVA/nP5XiNrduua7H6xTEdU3AKaoMxWldc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a0pFlEBuuOx/96/VOlYoDCTF42UCG2EjnOIgEV6079TcAVaf1zqqLV2Srw5WVS7bZ
	 7RCU6i22WcA4vSe/bqhFRZrLxK9T8UBA5hOqdvIlEbTUMUefjDD8yJHQ5PA2fEuQIQ
	 9HRVCZJDltPGtbOlfdnWm/+JFj37Squls99bFVuD0ha5WRC7PLc19743F+4SmwbazO
	 sr3wKPyNcJU3Sa9JjXRdXAqffdh2nAc9dHlL+BX/5qvajUpGvwXylwfwEhQluazq14
	 KX+7ZFZVmC9QGXxvrfJzf2NHxb/83WVgirKT3JyVQyaIxKLqUwJH5XVn1alKAbx90D
	 LyKatVyQQs9jA==
Message-ID: <sashiko-outbox-289069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 02/11] ASoC: jack: Serialize active jack reports
 with suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226152027.1039334-3-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
 <20261226152027.1039334-3-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 15:35:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: unlocked D2 transition in
  snd_soc_card_resume_deferred()
--

commit c61a9f99f93ba0cbe59b113f3cf68775575b77cf
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: jack: Serialize active jack reports with suspend

This commit adds a per-card jack_pm_mutex to serialize opt-in jack
reports via snd_soc_jack_report_if_active() with card D0 power-state
transitions, and adds snd_soc_jack_release_buttons() to clear held
button state during suspend without running notifiers or DAPM.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index ec79e51b6641d..4fb7f264ae68d 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -122,7 +122,8 @@ static void snd_soc_card_resume_deferred(struct work_=
struct *work)
>  	snd_soc_dapm_sync(snd_soc_card_to_dapm(card));
> =20
>  	/* userspace can access us now we are back as we were before */
> -	snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
> +	scoped_guard(mutex, &card->jack_pm_mutex)
> +		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
>  }

[Severity: Medium]
Should the earlier SNDRV_CTL_POWER_D2 transition in
snd_soc_card_resume_deferred() also take card->jack_pm_mutex?

This patch guards the transitions in snd_soc_suspend(), snd_soc_poweroff(),
and the final SNDRV_CTL_POWER_D0 transition here, but leaves the D2
transition at the start of snd_soc_card_resume_deferred() unlocked.

A card can enter snd_soc_resume() directly from SNDRV_CTL_POWER_D0.  For
instance, mt8192_mt6359_pm_ops sets .restore =3D snd_soc_resume with
.freeze =3D NULL, so hibernation restore enters deferred resume while the
card is still in D0:

CPU0 (kworker)                    CPU1 (IRQ thread)
                                  snd_soc_jack_report_if_active()
                                    lock(&card->jack_pm_mutex)
                                    state =3D=3D SNDRV_CTL_POWER_D0
snd_soc_card_resume_deferred()
  snd_power_change_state(..., D2) <-- leaves D0 without jack_pm_mutex
  snd_soc_card_resume_pre()         snd_soc_jack_report()
  snd_soc_component_resume()          blocking_notifier_call_chain()
  snd_soc_dapm_suspend_resume()       snd_soc_dapm_sync()
                                    unlock(&card->jack_pm_mutex)

Because the D2 transition does not wait for jack_pm_mutex, an in-flight
snd_soc_jack_report_if_active() can overlap with card and component resume
callbacks and snd_soc_dapm_suspend_resume(), breaking the D0-boundary
serialization and misordering jack and mic-bias state relative to resume.

Wrapping the SNDRV_CTL_POWER_D2 transition with
scoped_guard(mutex, &card->jack_pm_mutex) would close this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226152027.1039=
334-1-mauriziocasciano7@gmail.com?part=3D2
