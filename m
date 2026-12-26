Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319261;
	b=yXTnu0/cau/kz2Hc1DjKBrDFWFSPesPWfHRC1z+vpjuIpwvlG/JixdrFLkR42NMzvlqA
	 wGrL6VPO0YvI3NUodj33DapR2XoWL5EzA/jZEoSPUZ1WrTjmtY0YR4Lg04WEF/gWq4XU9
	 WGM+DhZyVHc3OHnWt1y4k1jZBqi1PPr2WUr6c38Q118jSGlNIDtQrUfQNdkPk5dIUXPo5
	 thBcLZBYeO5I+P5xoTqFIp46T+0zVBf+qH05UwZs//JlYRrBR1+sBNBqDjPXDTf/9x2Ny
	 kmWGA8Bh/UWfnPZGT9rVNPob/+hsulrtTlTl8xf9AQUc+mXPt0p3HLf+oZGtnxo3wCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EqL3HzF4ih7LkhPKx/ufIdI9nziBSGtjgAmcOcpxjPY=;
	b=l2CHTedU16fkbrHTQqaogZiMcCGcAYXjR6qRhlVM8dEt8+OuKw9N1EJ7pFwNV99GX8PI
	 ITCugKp4AtTamo5CbjOg2J5RLaKGJ4Im5by93oxEEQK81u0fhcGMvgSX4mBACx5c3F0se
	 u/YeVzL30zu08F7lnAbSDN4VqbITHwdj7W+TKc3WSSP3+4ndIUSYlqWTCWH1vdGIkzAAQ
	 s/3nuxKkXyiCKUIvf9MpcgCqb/FjrBaAXlVbycKE3xBgzFxfmoe5KLjIhntFx0CcCRptL
	 XFSK5OXXR+atbDRhgfk2g2bp4YobSzxlfskCBZ0nO1W3abu9zSYm8yBgXV7m4YNhtSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxRIKD49;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3810D606A31A;
	Sat, 26 Dec 2026 21:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxRIKD49
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB43D1F000D9;
	Sat, 26 Dec 2026 21:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798319260;
	bh=EqL3HzF4ih7LkhPKx/ufIdI9nziBSGtjgAmcOcpxjPY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HxRIKD49kXw9k9aG1Bdo5mVIAr6dAqfS7wOWKSjPpE4401Zszy9h0toY9IsrAKDQI
	 r+EF5l5GOLrGdgohsW4/MAtQWeu5mcnVfFqj7BGGgzL0Emss72ZU9ZFSJA5dwhk08r
	 5q8gOq+d1YD8F+yduTy1U5EqzTBYUNaulUQFHnROriOPjwdaQ21PNScZqGVR0EsVVv
	 3HL95w69f5sEprzpW5YllWeta+yyXMQmktcIcMKolmLcqhY7nC/1Hx7j9Nll71nYGc
	 0Mk9+ayuolC33NgfAP4ulaC3lR0FPj/6VgiG5K5agvfQUR+lNqTJ2Yjj2OsXkj+7ag
	 zbMTLhoBdpRmQ==
Message-ID: <sashiko-outbox-289250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 04/12] ASoC: ts3a227e: Recover jack state after
 failed register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226204914.1546866-5-mauriziocasciano7@gmail.com>
References: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
 <20261226204914.1546866-5-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 21:07:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: ts3a227e: over-complex multi-flag recovery state machine
--

commit e5eea145bbe95fd05856e9935251eb7715bcabb8
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit adds bounded retry recovery, jack detector lifecycle callbacks,
and mutex serialization to the TS3A227E headset switch driver so jack and
key state are reconciled after failed I2C reads or suspend/resume.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..31608d3bad46e 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -24,6 +28,22 @@ struct ts3a227e {
>  	struct snd_soc_jack *jack;
>  	bool plugged;
>  	bool mic_present;
> +	struct mutex lock; /* Serializes IRQ, work, PM and jack registration. */
> +	enum {
> +		TS3A227E_IDLE,
> +		TS3A227E_WAIT_CARD,
> +		TS3A227E_ARMED,
> +		TS3A227E_RETRY,
> +	} phase;
> +	unsigned int retries;
> +	bool suspended;
> +	struct snd_soc_jack_detector detector;
> +	bool retry_queued;
> +	bool pending_report;
> +	bool resampled;
> +	int reported;
> +	bool online;
> +	struct delayed_work key_work;
>  	unsigned int buttons_held;
>  	int irq;
>  };

[Severity: Low]
Can this recovery state machine be simplified?

For a small 16-register I2C switch, struct ts3a227e adds a 4-phase enum
and 9 mutable fields that must stay consistent across IRQ, worker, bind,
and PM paths.  By commit "ASoC: ts3a227e: Check microphone bias before
arming headset keys", this grows to 6 phases and 4 more state fields.

Several of these fields are tightly coupled in non-obvious ways:

- ts3a227e_reopen_retry() decrements ts->retries backwards from 3 to 2
  using ts->resampled and an irq flag, and ts3a227e_recover() relies on
  that exact value to decide whether to flush ts->pending_report.
- ts3a227e_update_state() updates plugged and mic_present ahead of
  reported when ts3a227e_disable_keys() fails, then tracks that split
  with ts->pending_report across the driver.
- ts->retry_queued duplicates state already encoded by phase =3D=3D
  TS3A227E_RETRY and delayed_work_pending(&ts->key_work).
- On a final-retry latch error, ts3a227e_process_events() jumps into
  ts3a227e_need_update(), which mixes state comparison, a fallback
  TS3A227E_REG_SETTING_2 read, and retry counter mutation.

Using a named retry budget without backwards counter mutation, dropping
redundant flags like retry_queued, and keeping plugged/mic_present in
sync with reported would make the state transitions much easier to follow
and maintain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226204914.1546=
866-1-mauriziocasciano7@gmail.com?part=3D4
