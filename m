Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190794;
	b=NDKilxLrlo7AasWBfHC4fhpA3KjcNGtXBmF8mzzHEEfRn4SDmt1cPSyZ9CCoQ0z3pl3U
	 lJ+yd4rYbJEHSsfqvKFuuKxQOvuChVScqbnMDkyXmqApl33c69CWf+AcdufCtN4tk2bFz
	 OgvcSEZoQF+9bGPitH95Z64WtA9VVYl/zqZd4E025kW5SUDpyPr+x9JzT/+t44CyqEsiZ
	 BCdCwK0v1hgykWWhN7esltzU8B2T5hnGciIaacuyWx/qm7b2wGsGKU0ZOMrfLUnhZwyvG
	 OMqy8hs7kxhfrBYInPA3fz1Jb8t3HZMPBjH86mKUMoMrrATi1gif6tKeldBGZ9YqN3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3h/27zwR415qVlplIYU6z0QPf+ZhFsQme9jvkWRF79Q=;
	b=qnagA1YoDpmFN7W7hxvCIcPm0a3FTZMxboiV82onFB3E9MjhztlnMSNZHBitES6lml3R
	 a3b6ta+5//Y9dLpSS5LiYb26FnzMBJRUapnTc8H6HaoR0oz/jW/2hS+dIUgxjui4pCIBQ
	 r9LtrQYqNacOfibAFDc7uYdlY8RdHCKYz5zHL7A/4RsRvJQeL/130hBwTXYtv9xg+ryf+
	 vrpt6j4TuNTQ04FT1xzCQxiFKhyO6MsUNXMiVQr2v0lGOOw0rn05sswpX/5ik7V/8F1ye
	 IaFm32S+GSAY9u2B645QfimUgRrHm1h9Ll9n7izue85+ChslcA3vMjWe8NEVd8EaYmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SX/bdbAL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2679F606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SX/bdbAL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEB1E1F01562;
	Sun, 13 Dec 2026 19:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797190794;
	bh=3h/27zwR415qVlplIYU6z0QPf+ZhFsQme9jvkWRF79Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SX/bdbALIJkt6Cv42LmPq9zA7QZWLiYWwWIVQiTPdC7tyUI1fY7y3qmTCeMNgtTRJ
	 1TZHr8hJEifsx6XoL3ZjrLHzsyAX5oQfnNbQrBA6CZL+uf/BGlL9G6+qpsWr24GyPP
	 Jgy06W6YMTTyHEb5his9HYnFB0ZY2WUQKdVeMxMILM4mgoiMfw+ynoinOt/VWXpPWg
	 dHjpdxVxfG8o3dKRpzDcZOa61Ml70I44LPpoMDJq75jfJfJXBP2hkyBt8USmzdDzHu
	 SxJT2A3llob1bLA2ZjBled9lXJvHR78NI5RGH4RTONrK9Db+W7TlPl/j94FT5Hu9BG
	 TjvYSmRd7rhKQ==
Message-ID: <sashiko-outbox-267198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] hte: stop delivering timestamps before releasing a
 line
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eli Gavril" <eli.gavril@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261213192910.2934104-3-eli.gavril@gmail.com>
References: <20261213192910.2934104-1-eli.gavril@gmail.com>
 <20261213192910.2934104-3-eli.gavril@gmail.com>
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
Date: Sun, 13 Dec 2026 19:39:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hte: hte_ts_put() corrupts state and leaks resources on
  release failure
- [Low] hte: dead HTE_TS_QUEUE_WK flag and spinlock left in
  hte_do_cb_work()
--

commit 7834d132bb751cf2f75ae63e1c4c3bfe4702d962
Author: Eli Gavril <eli.gavril@gmail.com>

hte: stop delivering timestamps before releasing a line

This commit updates hte_ts_put() to clear HTE_TS_REGISTERED and
unconditionally flush ei->cb_work before calling gdev->chip->ops->release().

> diff --git a/drivers/hte/hte.c b/drivers/hte/hte.c
> index a423503482132..91ad2492d8c85 100644
> --- a/drivers/hte/hte.c
> +++ b/drivers/hte/hte.c
> @@ -190,6 +190,18 @@ int hte_ts_put(struct hte_ts_desc *desc)
>  		goto mod_put;
>  	}
> =20
> +	/*
> +	 * The release itself can produce a timestamp. The consumer can free
> +	 * its data when this returns, even if the release fails. So stop
> +	 * deliveries and wait for the callback work first.
> +	 */
> +	spin_lock_irqsave(&ei->slock, flag);
> +	clear_bit(HTE_TS_REGISTERED, &ei->flags);
> +	spin_unlock_irqrestore(&ei->slock, flag);
> +
> +	if (ei->tcb)
> +		flush_work(&ei->cb_work);
> +
>  	ret =3D gdev->chip->ops->release(gdev->chip, desc, ei->xlated_id);
>  	if (ret) {
>  		dev_err(gdev->sdev, "id: %d free failed\n",

[Severity: Medium]
Does clearing HTE_TS_REGISTERED before ops->release() corrupt the line state
when ops->release() fails?

If ops->release() returns an error (such as -EBUSY from
tegra_hte_en_dis_common() while HTE_SUSPEND is set), the early goto unlock
leaves HTE_TS_REQ set and HTE_TS_REGISTERED clear, aliasing a descriptor
that was only obtained with hte_ts_get().

A retry of hte_ts_put() then takes the unregistered shortcut and returns 0
without retrying ops->release(), leaving the hardware line enabled while
leaking ei->line_name, ei->ts_dbg_root, and gdev->ts_req.

This state also bypasses the duplicate-request guard in __hte_req_ts(),
allowing a second ops->request() on the unreleased line.  For callers that
ignore the error (such as edge_detector_stop()), the early goto unlock
leaks those resources and the gdev->owner reference with HTE_TS_REQ wedged.

> @@ -205,12 +217,6 @@ int hte_ts_put(struct hte_ts_desc *desc)
> =20
>  	spin_lock_irqsave(&ei->slock, flag);
> =20
> -	if (test_bit(HTE_TS_QUEUE_WK, &ei->flags)) {
> -		spin_unlock_irqrestore(&ei->slock, flag);
> -		flush_work(&ei->cb_work);
> -		spin_lock_irqsave(&ei->slock, flag);
> -	}

[Severity: Low]
Can HTE_TS_QUEUE_WK and its remaining users be removed now that this check
is gone?

This was the only reader of HTE_TS_QUEUE_WK.  hte_push_ts_ns() still sets
it on every secondary callback, and hte_do_cb_work() still acquires
ei->slock with IRQs disabled solely to clear it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213192910.2934=
104-1-eli.gavril@gmail.com?part=3D2
