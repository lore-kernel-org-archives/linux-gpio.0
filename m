Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229093;
	b=15UCFniBhTFAXYdztW3z2oC4cdbMiiXujTF/yAiPhuu18Qmis/Zk9KowD+p/XWcQ0scq
	 9zjTaK/x1x/PjveK8oTE889erffVd2zWIj1mbSBa34lhJQBmuKJqFriArL2IfQvYP5lVB
	 q4LY9P5kTWqG1NOD3JIH1ojmXA0gvuW8dTqOb2jNmQKeNTLXGhScTdI9IrRes0Y4V0YOB
	 gr6NH5Xp6dpxLyJ3buEAbgGGWIARAAWVf988yrAGsiF/DPJDkvgujxRbebnE20L2C5KMv
	 sAh4a9DiWo+5Q/w+JfsPTbHs5gqg8oYTxq5vlLNISGBHP2GHDTBwOiogQu0vF9S7Spw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229093;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cUkYasq3lfYzdeFGUFGac/5CMAMywgfppqzkypPwZGs=;
	b=oKvmy3qn2QyezkpeJBxmWQTAlkxuSgHjp/FFpV8q39P6K2af3boU3t6csmtAw93SXxF8
	 rXVUZYJLa9jDB69Jl0wub41TgBDvu+BxpVGowzxNyEfaZfLLpI7EPT/u0D517zNyK+ru7
	 +pAMVfkhXeZwnf0oc28bbvHUChXCJZ6XQBH8r951omJSWFqtoVdGr7HfIjvT2Ti6Bc2im
	 dWM7+9J7OuDgR//vJzIVn1b8UlF5mPbld8jIHQ9/FJDdou+24sowdvb7NQTko1nXws+59
	 Dlmm9/P8Xe+98O0BAH60uCKN68GBfSyWVnzxYq2YfZXQ5J3g2mzJBPuJl8ZA6RO+nWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WowDyYvV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC95606A31A;
	Fri, 25 Dec 2026 20:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WowDyYvV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3110F1F000D9;
	Fri, 25 Dec 2026 20:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798229093;
	bh=cUkYasq3lfYzdeFGUFGac/5CMAMywgfppqzkypPwZGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WowDyYvVYNAkoFG0Bmyg9CCe6I1lpRT8mNhilCUqTmUHHqgpcN/cTiyXrj+1K2Elp
	 gkBXU4+El9UhAeczjhPFGlyfjL69UZa5npWxbviFWbVkHVfxihVLNwXOzpiPURXhj4
	 k1rB0kz4G5F7MLR9Inl1crdOlCmLI526xIv1qYTESuJqSqrV97qvRRM36hud8DM/rG
	 hRikorb04JNISXvv20YPZ8Q/2NG6AHTBRKGuwVQoxqXWYo+eZb2zbobWIkjoHQnH4f
	 HxlfZIoAQ2oDlFYl4/HIwEYsz4zN+7me26rkO8MAMjgah5u0lDsNR0fQ6Xv7sjYy6z
	 f4Q+rd6fzbvhg==
Message-ID: <sashiko-outbox-288423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 08/10] ASoC: Intel: cht_rt5677: Sequence headset
 keys with codec bias
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225183728.805928-9-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
 <20261225183728.805928-9-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 20:04:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: cht_rt5677: cht_rt5677_resume_post() unpauses TS3A227E
  on SST thaw
- [Medium] ASoC: cht_rt5677: cht_rt5677_sst_pm() races with deferred
  resume on SST
- [Medium] ASoC: cht_rt5677: cht_rt5677_sst_pm() races with
  cht_rt5677_connect_jack()
--

commit b6c2581f314b232cd809583ff89f543eac4f450b
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias

This commit sequences TS3A227E headset button detection with RT5677
microphone bias and adds PM quiesce handling for both SOF and legacy SST
paths.

> diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards=
/cht_rt5677.c
> index 48b5630468968..309784937ca05 100644
> --- a/sound/soc/intel/boards/cht_rt5677.c
> +++ b/sound/soc/intel/boards/cht_rt5677.c

[ ... ]

> @@ -359,7 +393,65 @@ static int cht_rt5677_headset_init(struct snd_soc_co=
mponent *component)

[ ... ]

> +static int cht_rt5677_pause_jack(struct snd_soc_card *card, bool pause)
> +{
> +	struct cht_rt5677_private *ctx =3D snd_soc_card_get_drvdata(card);
> +
> +	/* Link exit can run concurrently with deferred resume. */
> +	guard(mutex)(&ctx->jack_lock);
> +	if (ctx->jack_active)
> +		return ts3a227e_pause_jack(ctx->headset, pause);
> +
> +	return 0;
> +}
> +
> +static int cht_rt5677_suspend_pre(struct snd_soc_card *card)
> +{
> +	return cht_rt5677_pause_jack(card, true);
> +}
> +
> +static int cht_rt5677_resume_post(struct snd_soc_card *card)
> +{
> +	return cht_rt5677_pause_jack(card, false);
> +}

[Severity: Medium]
Can cht_rt5677_resume_post() unpause the TS3A227E mid-hibernation on
legacy SST?

cht_rt5677_sst_pm() pauses the switch once at PM_HIBERNATION_PREPARE.
After the snapshot, hibernation_snapshot() runs dpm_complete(PMSG_THAW)
-> sst_soc_complete() -> snd_soc_resume(), scheduling
deferred_resume_work.

Because resume_post is also installed for SST, cht_rt5677_resume_post()
restarts the switch before power_down().  No second
PM_HIBERNATION_PREPARE is sent, so sst_soc_prepare() relies on
snd_soc_suspend() -> cht_rt5677_suspend_pre(), whose errors are ignored.

An I2C quiesce failure there cannot abort sleep before RT5677 drops
MICBIAS1.  Gating suspend_pre/resume_post to SOF or tracking the SST PM
pause state under ctx->jack_lock avoids unpausing before
PM_POST_HIBERNATION.

[ ... ]

> @@ -517,6 +613,43 @@ static int cht_rt5677_clone_dai_links(struct device =
*dev, struct snd_soc_card *c
>  	return 0;
>  }
> =20
> +/*
> + * SST starts card suspend from another device's prepare callback, before
> + * the machine suspend callback can propagate errors. Quiesce before
> + * device preparation and undo it even if another notifier aborts sleep.
> + */
> +static int cht_rt5677_sst_pm(struct notifier_block *nb, unsigned long ev=
ent, void *data)
> +{
> +	struct cht_rt5677_private *ctx =3D container_of(nb, struct cht_rt5677_p=
rivate, pm_nb);
> +	bool pause;
> +
> +	switch (event) {
> +	case PM_SUSPEND_PREPARE:
> +	case PM_HIBERNATION_PREPARE:
> +	case PM_RESTORE_PREPARE:
> +		pause =3D true;
> +		break;
> +	case PM_POST_SUSPEND:
> +	case PM_POST_HIBERNATION:
> +	case PM_POST_RESTORE:
> +		pause =3D false;
> +		break;
> +	default:
> +		return NOTIFY_DONE;
> +	}
> +
> +	guard(mutex)(&ctx->jack_lock);
> +	if (!ctx->jack_active)
> +		return NOTIFY_DONE;
> +
> +	return notifier_from_errno(ts3a227e_pause_jack(ctx->headset, pause));
> +}

[Severity: Medium]
Does cht_rt5677_sst_pm() race with card->deferred_resume_work on
back-to-back legacy SST sleeps?

CPU0 (sleep)                      kworker
sst_soc_complete()
  snd_soc_resume()
    schedule_work(deferred_resume)
PM_POST_SUSPEND
...next sleep starts...
PM_SUSPEND_PREPARE
  cht_rt5677_sst_pm()
    ts3a227e_pause_jack(..., true)
sst_soc_prepare()
  snd_soc_suspend()
    snd_power_wait()              snd_soc_card_resume_deferred()
                                    cht_rt5677_resume_post()
                                      ts3a227e_pause_jack(..., false)
                                      <-- unpauses switch
    snd_soc_card_suspend_pre()    (errors discarded)

Unlike SOF's cht_rt5677_quiesce(), cht_rt5677_sst_pm() does not wait for
deferred_resume_work or record an active PM pause state.  When
snd_soc_suspend() waits on snd_power_wait(), the in-flight deferred
resume runs cht_rt5677_resume_post() and restarts TS3A227E.

snd_soc_suspend() then calls cht_rt5677_suspend_pre() and discards any
I2C error, defeating the PM notifier's ability to abort sleep before
RT5677 powers down MICBIAS1.

[ ... ]

> @@ -626,6 +760,13 @@ static int snd_cht_rt5677_probe(struct platform_devi=
ce *pdev)
>  	} else {
>  		card->name =3D CARD_NAME;
>  		card->driver_name =3D DRIVER_NAME;
> +		ctx->pm_nb.notifier_call =3D cht_rt5677_sst_pm;
> +		ret =3D register_pm_notifier(&ctx->pm_nb);
> +		if (ret)
> +			return ret;
> +		ret =3D devm_add_action_or_reset(dev, cht_rt5677_unregister_pm, &ctx->=
pm_nb);
> +		if (ret)
> +			return ret;
>  	}
> =20
>  	ret =3D devm_snd_soc_register_card(dev, card);

[Severity: Medium]
What happens if PM_SUSPEND_PREPARE runs between register_pm_notifier()
and cht_rt5677_connect_jack() on legacy SST?

CPU0 (probe / rebind)             CPU1 (sleep)
register_pm_notifier(&ctx->pm_nb)
                                  PM_SUSPEND_PREPARE
                                    cht_rt5677_sst_pm()
                                      !ctx->jack_active -> NOTIFY_DONE
devm_snd_soc_register_card()
  cht_rt5677_connect_jack()
    ts3a227e_set_bias_jack()      <-- binds with ts->paused =3D false
    ctx->jack_active =3D true
                                  dpm_prepare() -> sst_soc_prepare()
                                    snd_soc_suspend()

Because PM_*_PREPARE runs before freeze_processes() and
lock_device_hotplug(), card probe or component rebind can complete after
cht_rt5677_sst_pm() returns NOTIFY_DONE.  cht_rt5677_connect_jack() then
starts TS3A227E unpaused.

sst_soc_prepare() therefore enters snd_soc_suspend() with the switch
active, where any I2C pause failure in suspend_pre() is ignored.
Tracking the PM pause state under ctx->jack_lock and pausing newly
connected jacks in cht_rt5677_connect_jack() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225183728.8059=
28-1-mauriziocasciano7@gmail.com?part=3D8
