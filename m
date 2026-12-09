Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816901;
	b=fMc9Sughm/eMVg6x5WgpXJQ2tFpzrZVlx16sZbwF0X46f3YmdTzGb80gGC2TMz7AjkpM
	 1mugOBYK8T90pQvSaao98NMSt7a5e9xJ209Zggeqk/jdQKOx03bwFoHFVMUpPha9MOwSW
	 al71lagvlWQNBr+L1nznrySaclt40ThYeOkiwIBYl1WC1nM58pKvKxCNJGkz/ipUUimn9
	 tbF5W1rB6aCClKgbCXgPlD5nvodd8mteMmSzcDOYSz0+6+qhcw23ZES2uN+16jaFea2/A
	 79LoICtpR0H/AARH3Xf8nd9H/e1OWEHHHamlQLPCW3ji1Vkv5sX0c0gWPY4Z4ZVM/nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816901;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PPe4LZcR3TMKZpYn6BcrZaECoiTwjbXgSFJ/gHXkgaE=;
	b=uLjn0TvGNt9Uoda31WxI3tLdLCGrE3uTInrL7mThOYBxM9EByHoRcEkBIIYs/Evrb3oo
	 l6/h/efF/AmZFcrIqXn5hVrCTHgO12ZAELb74PQRVNHnb789+ROFk9+gKuq7WrpeH319q
	 1f6219/otFjf+NO5Vo2GX6FQLTxkDOXTGNpIgBTx/F6tnD03QBRCRonF1+5XhVJw9E7q3
	 k1AuPkNqYQX5A36aa+/oHC4pP32yZocSnqQ2p2ltjVL3wvMMylCaGlvfLL1h0V961ryRx
	 FN4hNJpbIaeT1liZwhlzeQa0XaZ6xsBIA4UiVWfgCzYwpstSl3059LpdIHfgq4NOrDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDGVkGvm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90013606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 11:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDGVkGvm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233FB1F00A10;
	Wed,  9 Dec 2026 11:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816901;
	bh=PPe4LZcR3TMKZpYn6BcrZaECoiTwjbXgSFJ/gHXkgaE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QDGVkGvmG/h4d7Sx3XKW1qGsjE2DW2goLZzfm8+nDQYYJuQqX8BbXFfW6o5GBRp7L
	 zcEKnkbmDA9+/UC/xflCx3MChmZfi93U223WGWpYTDhzmes9aUlclyXPOpD6qskrPr
	 Y4tIw/0rhrXgiXD2NjsXrQjbIeKpHZYrEm/xUR89STSHB35UVOIAzxxQcfzrtNLVE8
	 vBm2VrlHMIbxi5HpL18I3MrrKlgSgKYToHKU5/cgnWMUI37K1MdINBDax7E4qdZP7I
	 Kr3xbhQNaDmCEv7xrkOPk16cKEM5RVgR6UJpNsKlHrEcQjz1HwNaS5u/si+gZWznp4
	 92hf+KTVf4MtA==
Message-ID: <sashiko-outbox-258628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] gpio: pca953x: Don't wait for the IRQ thread
 under i2c_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209-pca953x-level-reenable-v2-1-cc0431b9484c@flipper.net>
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
 <20261209-pca953x-level-reenable-v2-1-cc0431b9484c@flipper.net>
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
Date: Wed, 09 Dec 2026 11:48:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: pca953x: premature enable_irq() leaves cache-only IRQ
  storm window
--

commit 12ec6eb34d299444dba730663e3cc808df29fc44
Author: Alexey Charkov <alchark@flipper.net>

gpio: pca953x: Don't wait for the IRQ thread under i2c_lock

This commit moves disable_irq() outside chip->i2c_lock in
pca953x_save_context() and on the error path of pca953x_restore_context()
to avoid deadlocking with the threaded IRQ handler.

> diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> index 270cea8b4b492..4b75de9843529 100644
> --- a/drivers/gpio/gpio-pca953x.c
> +++ b/drivers/gpio/gpio-pca953x.c
> @@ -1386,37 +1386,33 @@ static int pca953x_restore_context(struct pca953x=
_chip *chip)
>  {
>  	int ret;
> =20
> -	guard(mutex)(&chip->i2c_lock);
> -
> -	if (chip->client->irq > 0)
> -		enable_irq(chip->client->irq);
> -	regcache_cache_only(chip->regmap, false);
> -	regcache_mark_dirty(chip->regmap);
> -	ret =3D pca953x_regcache_sync(chip);
> -	if (ret)
> -		goto err;
> -
> -	ret =3D regcache_sync(chip->regmap);
> -	if (ret)
> -		goto err;
> -
> -	return 0;
> +	scoped_guard(mutex, &chip->i2c_lock) {
> +		if (chip->client->irq > 0)
> +			enable_irq(chip->client->irq);
> +		regcache_cache_only(chip->regmap, false);
> +		regcache_mark_dirty(chip->regmap);
> +		ret =3D pca953x_regcache_sync(chip);
> +		if (!ret)
> +			ret =3D regcache_sync(chip->regmap);
> +		if (ret)
> +			regcache_cache_only(chip->regmap, true);
> +	}
> =20
> -err:
> -	if (chip->client->irq > 0)
> +	/* disable_irq() waits for the IRQ thread, which takes i2c_lock */
> +	if (ret && chip->client->irq > 0)
>  		disable_irq(chip->client->irq);
> -	regcache_cache_only(chip->regmap, true);
> =20
>  	return ret;
>  }

[Severity: Medium]
Can releasing chip->i2c_lock before disable_irq() trigger a SCHED_FIFO
IRQ storm when register sync fails with an asserted level-triggered
interrupt?

resume (SCHED_OTHER)                irq thread (SCHED_FIFO)
pca953x_restore_context()
  lock(&chip->i2c_lock)
  enable_irq(client->irq)
                                    pca953x_irq_handler()
                                      lock(&chip->i2c_lock)  [blocks]
  pca953x_regcache_sync() -> err
  regcache_cache_only(..., true)
  unlock(&chip->i2c_lock)
  [preempted before disable_irq()]
                                      pca953x_irq_pending()
                                        regmap_bulk_read() -> -EBUSY
                                        dev_err(...)
                                      unlock(&chip->i2c_lock)
                                      return IRQ_NONE
                                    irq_finalize_oneshot()
                                      unmask_threaded_irq()  <-- re-triggers

Because pca953x_irq_handler() runs as an IRQF_ONESHOT SCHED_FIFO thread,
unlocking chip->i2c_lock can preempt the resume task before disable_irq().
With cache_only set, reading the volatile input register returns -EBUSY
immediately in-memory without clearing the hardware interrupt.

pca953x_read_regs() then logs an unratelimited dev_err() and
irq_finalize_oneshot() unmasks the still-asserted line because
client->irq is not yet disabled, spinning the RT thread in a tight loop
that can starve the resume task from reaching disable_irq().

Even on a normal wakeup resume, enabling client->irq before the sync
wakes the IRQ thread early only to block on chip->i2c_lock.  Moving
enable_irq(chip->client->irq) after scoped_guard() and gating it on !ret
avoids both issues and removes the error-path disable_irq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-pca953x-le=
vel-reenable-v2-0-cc0431b9484c@flipper.net?part=3D1
