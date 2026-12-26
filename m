Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798306725;
	b=aYIJ3fNkhsuIFUDroctwDwseuK6uhakJCJIFqgzh9wq3Sa9EHT34MjrSQTo3gLqwaOlu
	 fuc+Tk5TTaXjRmIkvLte2oEcsP35q3nswA3BLX6o3XGbsOHdJhwPEEYfqUlNwRtOAUsR/
	 aPtMyk5lMqwy+kEJxxasFthmTz4EmyUmOFDm7s7+/3DS60h26nP+ykufhou5kmMpaLUXn
	 kn0QQqUAZyeV+REVnxfkwP88iRpnoS2OmCrT8KP1mxM/kezp0n3Ywkkv9nFdZXdobR+v7
	 au1xUamiZbqkp+lXe1g8rO8QEEM37PthYFq25DTarZ1Ym6yG4hffSsGHFLeacUzKuLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798306725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KGyD82b9+89BfHHJoc/esFoYfU7EwPPwM6vFBFPwRqg=;
	b=Z0IQqfvQuIg2GUszxT3yQW2vUvGYJF/pulNXajX0NMcBSgoRmeHil3O2bwq+oUb6+/8W
	 Nb76U4iqkZALRbJXybpW5RA0DkLzIsSco9PkIq79kKkEbew1UwktgWZ6Fq8bJC+71a6Ki
	 hKlEdXCOGZD1tqu7Grjt4Sxzlo3r0GWewsbgr+klk4GGt7JkuuViZRIEcUa6PQtNY+OCE
	 GsqA5NZErCgMZ/Z0r0VpyxQE460M7JQ+6AhZZJD6VhQVTza2glBDsusbiEV5M4NKwnzqZ
	 56gPEfeH1e3hPG/CH7BIx5GFyjvHQHKTuKllv4EU2BVzXO29aHL48ktMHvzEIwEH8pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNTxLroJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874C5606A31A;
	Sat, 26 Dec 2026 17:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNTxLroJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17871F000DA;
	Sat, 26 Dec 2026 17:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798306725;
	bh=KGyD82b9+89BfHHJoc/esFoYfU7EwPPwM6vFBFPwRqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lNTxLroJSe7NeTWbiy3JQZPHOirGWg71AC/4phazdGpR0xeVAR7Uq988wAzSANNeR
	 UGANyJl/GpDnomg7ZwrXS6VwiXZGpq3E0foVBJLeoCe4zsJrp7hUDoYWNqRUp4Tl+Z
	 W9SI7G3fdyK48xAMIsDEv89QmCYKM7I3dFoLn1qr1YVMI3g0VEcH6TeN50rCbh+63h
	 eVZB+aQ0N5PlSpZY83DzYDS3rq7KTXt4lPfGkxveQoGFPPU2uoNnXOEIU0O+8Qq681
	 oUX4m5isg47rlI/MSBytbA+aDaUAVpGHzHSOf0XFtiG0qxJPRkrhjmvEjeS1/lp4cD
	 R/Ai9nRRkPIyA==
Message-ID: <sashiko-outbox-289133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 07/11] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226171717.1271512-8-mauriziocasciano7@gmail.com>
References: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
 <20261226171717.1271512-8-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 17:38:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt5677: rt5677_set_dsp_vad() cancels MCLK settling
  delay
- [Medium] ASoC: rt5677: redundant enable aborts in-flight DSP firmware
  load
--

commit 22de2ee8456f9d430ef7cccf153204cf40bdd4d1
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an optional DAPM bias path and verification helpers for
headset button detection on RT5677, while reworking DSP VAD firmware
loading, locking, and bias transitions to keep hotword mode and headset
bias mutually exclusive.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 4f13f401f506e..048001c5e2ffe 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -786,27 +815,51 @@ static unsigned int rt5677_set_vad_source(struct rt=
5677_priv *rt5677)

[ ... ]

> +/* Let bias changes cancel a download between bounded SPI transfers. */
> +static int rt5677_load_segment(struct rt5677_priv *rt5677, u32 addr, con=
st u8 *data,
> +			       size_t len)
> +{
> +	while (len) {
> +		/* Allow a leading word before four 240-byte SPI bursts. */
> +		size_t count =3D min_t(size_t, len, 960 + (addr & 4));
> +		int ret;
> +
> +		guard(mutex)(&rt5677->dsp_mode_lock);
> +		if (rt5677->dsp_state !=3D RT5677_DSP_LOADING || !rt5677->is_dsp_mode =
||
> +		    !rt5677->dsp_vad_en || delayed_work_pending(&rt5677->dsp_work))
> +			return -ECANCELED;
> +
> +		ret =3D rt5677_spi_write(addr, data, count);

[Severity: Medium]
Can a redundant enable request abort an in-flight DSP firmware load here?

During normal hotword startup, userspace enables DSP VAD Switch via
rt5677_dsp_vad_put() and then prepares the SPI capture stream via
rt5677_spi_prepare().  Both call rt5677_set_dsp_vad(component, true),
which unconditionally calls mod_delayed_work() and marks dsp_work pending
while the first worker is still running:

CPU0 (kworker)                    CPU1
rt5677_dsp_work()
  rt5677_apply_dsp()
    rt5677_prepare_dsp()
    dsp_state =3D RT5677_DSP_LOADING
    rt5677_load_segment()
      (unlocks between chunks)
                                  rt5677_spi_prepare()
                                    rt5677_set_dsp_vad(..., true)
                                      mod_delayed_work(..., 0)
      delayed_work_pending()      <-- returns -ECANCELED

rt5677_apply_dsp() then exits with dsp_state still RT5677_DSP_LOADING.
The requeued worker re-requests the firmware, powers the DSP down in
rt5677_release_dsp(), and re-uploads the entire ELF binary over SPI from
scratch, roughly doubling hotword startup latency and bus traffic.

Skipping mod_delayed_work() in rt5677_set_dsp_vad() when on is already
set and a load is in progress or running would avoid this regression.

[ ... ]

> @@ -842,123 +895,251 @@ static int rt5677_parse_and_load_dsp(struct rt567=
7_priv *rt5677, const u8 *buf,

[ ... ]

> +static int rt5677_set_dsp_vad(struct snd_soc_component *component, bool =
on)

[ ... ]

> +	/* Complete outstanding DAPM changes before requesting VAD. */
> +	guard(rt5677_dapm_mutex)(dapm);
> +	if (on) {
> +		ret =3D snd_soc_dapm_sync_unlocked(dapm);
> +		if (ret < 0)
> +			return ret;
> +	}
> +	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
> +		rt5677->dsp_vad_en_request =3D on;
> +		rt5677->dsp_vad_en =3D on;
> +		mod_delayed_work(system_percpu_wq, &rt5677->dsp_work, 0);
> +	}
> +	return 0;
> +}

[Severity: Medium]
Will calling mod_delayed_work(..., 0) here cancel the 1000 ms MCLK
settling delay?

Both rt5677_set_bias_level(SND_SOC_BIAS_STANDBY) on an OFF-to-STANDBY
transition and rt5677_resume() schedule dsp_work with a 1000 ms delay so
MCLK can settle before booting the DSP.  Unlike the previous
schedule_delayed_work(..., 0), mod_delayed_work() cancels an existing
pending timer and queues the work immediately.

This happens synchronously right here when snd_soc_dapm_sync_unlocked()
transitions from OFF to STANDBY with dsp_vad_en_request already set, or
when rt5677_spi_prepare() runs within 1000 ms of resume.

Booting the DSP before MCLK settles can cause rt5677_prepare_dsp() to
time out polling RT5677_PWR_DSP_ST (-ETIMEDOUT), which invokes
rt5677_dsp_failure() to clear dsp_vad_en and dsp_vad_en_request and
disable hotword VAD.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226171717.1271=
512-1-mauriziocasciano7@gmail.com?part=3D7
