Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229405;
	b=1UGUTJ9sz0UNCVs99duL/L2dWiy2X2/7qeGsYEVbxbbSOx1dXgk70R/Npk0iqhnhmsBc
	 aoMo1ZODY5K2TuQvKahTdISXg6P7Ac1e63Psy3ZoomyR8KUCexZ+dY0ddsBLXw/v6Jhg+
	 YZFa6Kwpm0Ya5YZywy+ivGjPjiCOEmI+YiKotARYKbncDOUqC89eGuT5QM6AdIixYbMoo
	 euBcP/UjyKmYLrr3XnJSqzorfFqycZg/HyzXhlcUpgqRZ9BgRuDJ90BDm3iByy89rTSur
	 V1ipYJnVAg4lUq+A6pSGeLlkTtHG7IWORlxoLDlRnoDNK+R80Lj3kq34Hu9ckXrsRtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jdm1x22k6u8Uj/AJUHl9MQOxdD+tVoEkXtZf8q4gWSI=;
	b=griwhWlE7/1y7BjtLRL67PXJBQ9hyYfZlwfWePv1dal1JsN3gTFZGpFIX9a5LcZHwzOE
	 C0P2KNNKes/4/4jZ2KtLJ+Wp/JrUkXi5WZ95LkQZaLqb0+O2tLc/EdQouK1ii+iaAXZX9
	 l3D4LmSe83EGP2hSfmaFGCqIfMt6PK+EqFkbS49xFQ74x5evXHDoNOyzgLVOCgELK4KTl
	 sIdSsDNgFXC/SvU8NwIQhg9ZET8OrX/YtKiXTX/PyzNyTCbptaz+T10kiTETCiPsU5ATc
	 z1Jd5xBNpq+YENDuEe2K7iIxynKMaoAP1ZZWVHcs4FU+cCNPlJWD6Z2w1jDyNAQxWuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gQdi3t/7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB55606A31A;
	Fri, 25 Dec 2026 20:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQdi3t/7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 447771F000DA;
	Fri, 25 Dec 2026 20:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798229405;
	bh=Jdm1x22k6u8Uj/AJUHl9MQOxdD+tVoEkXtZf8q4gWSI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gQdi3t/74IWr1jamy5USQsi1/lrHRVStFmDpf8HMIviclqVnq3cMIvTGNPcSJb5DM
	 lcxmO6Xnab3+l9Yzub8bYiFm2pb3U26vg5wxbks6/30lVTN6otTBN3up82cHvVc0Ku
	 KxNw/+PrHIBQjAqgLp/3ae07rzv9qv/9jxy6Q4lNDbaleACg/KpqXz/O1mD4oeF+6q
	 cTJwXV0Wd6UkI9RATDCg/eb6V1ugAjvnxCdNW1Lf/cD3m2NynG+fsgaREYthweuRKL
	 tJG9juej+2rXjRK3vWIY5H6Bde81m/1Gz9HAnKH7fUFJ44aohsYJjldjEeS7ieeZAw
	 fDVrHtZeL7q5g==
Message-ID: <sashiko-outbox-288429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 09/10] ASoC: Intel: cht_rt5677: Resolve board GPIOs
 without codec reprobe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225183728.805928-10-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
 <20261225183728.805928-10-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 20:10:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: rt5677: unlocked PM flag reads in rt5677_probe() race with
  resume
--

commit d86e520b7c679aa07f88d2353d2acecf95678ab9
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe

This commit moves the Yoga Book ACPI GPIO mapping into the rt5677 codec
driver, switches the cht_rt5677 machine driver to look up the codec-owned
GPIOs via a private software node at link init, and retries a failed PM
resume on component rebind.

Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.c=
om/

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 4f94ea6ede851..17c06014b7e86 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c
[ ... ]
> @@ -5140,6 +5145,17 @@ static int rt5677_probe(struct snd_soc_component *=
component)
> =20
>  	rt5677->component =3D component;
> =20
> +#ifdef CONFIG_PM
> +	/* A failed resume must not strand GPIO consumers on the next bind. */
> +	if (rt5677->yoga_book && (rt5677->cache_restore_pending ||
> +				  rt5677->suspend_irq_disabled)) {
> +		int ret =3D rt5677_resume(component);
> +
> +		if (ret)
> +			return ret;
> +	}
> +#endif
> +
>  	if (rt5677->pdata.dmic2_clk_pin =3D=3D RT5677_DMIC_CLK2) {

[Severity: Low]
Can these unlocked reads of cache_restore_pending and suspend_irq_disabled
race with a concurrent rt5677_resume()?

snd_soc_card_resume_deferred() invokes rt5677_resume() from a workqueue
without holding client_mutex or card->mutex, and card unbind does not flush
deferred_resume_work:

kworker                         CPU1
snd_soc_card_resume_deferred()
  rt5677_resume()
    lock(&dsp_mode_lock)
                                rt5677_probe()
                                  reads cache_restore_pending =3D=3D true
                                  rt5677_resume()
                                    blocks on dsp_mode_lock
    regcache_sync()
    cache_restore_pending =3D false
    unlock(&dsp_mode_lock)
                                    acquires dsp_mode_lock
                                    !dsp_vad_en -> re-runs  <-- runs twice

Once the second rt5677_resume() acquires dsp_mode_lock, it checks
(!rt5677->dsp_vad_en || rt5677->cache_restore_pending).  Because dsp_vad_en
is false after rt5677_remove(), it redundantly resets PLL state, toggles the
power and reset GPIOs, sleeps 10 ms, and re-syncs regcache.

Separately, rt5677_suspend() reads and writes suspend_irq_disabled outside
dsp_mode_lock while rt5677_resume() updates it under dsp_mode_lock.
Checking both flags under dsp_mode_lock and only running recovery when one
is still set would avoid the data race and the duplicate resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225183728.8059=
28-1-mauriziocasciano7@gmail.com?part=3D9
