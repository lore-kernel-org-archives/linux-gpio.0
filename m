Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944626;
	b=zYaR+GQmwUALXgH36CwIMDjrKulBsjSCxxmXINkkOofJIxfzvEy3u4LMgOez7s3bSu8r
	 XdIz7er4bJYbHgqpe1tx8Ui4Q8BYpJu9KI5tbLWCVdWFoUBlowSGqVVkWo8F/5WzxaPVQ
	 mW/pCOxl4O/kTzOY1ENS+/P7Y3WP6+bCd9r/K2kDwKVE3Nb1155Re+p5YzwbAaPiHTb56
	 nqmIW2YQnyCcGdRbviMDbDtaf+xhgxMJQ6p3pAQbbY/shWiOkc5Qm5cx6Q75Drs0igdtV
	 X9OInj1x3HfHbuA5MxUktL1BgENIHgCi8RhWrj6t0Ksvy7y/THpWPkpUJOBmwH3LT7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FIjNwE0W7SET4d9cfQ3dukiqgLhr9YKm7ghVnyWGd1Q=;
	b=H5GMpsHKTHEhCBzZ/61fh745kJ7FNwnkGG9TDkBSZChE91u/56qlcJQa2LE2nFAcYu31
	 CppwBxNVy3iD3EUJs1iBEht7VdpWsVjCDR6VKxSqS1TnNNLr+MhmvN0GwmTGNpZ1n2ghF
	 FDu8Pj9iwmL/mIufz/hZ/KjcMPyetvkDwCHXeyu2mEdSKx3YAlrparBP6K6R0FUK5Khsw
	 dLFCGdp/UBpa2M7HufSf/NRroVp7OX0KrO/Y8zh/t1jhyFOndfLINBZtyP0lI0dnjldn3
	 szY8hJ8ZKsOSKo7g8HUPSRemaklp3jRSTxwZorWscCPGHYI8+jsWHRxOK9AaQfWzoog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlil8c1N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DC3606A31A
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 13:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlil8c1N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 023CD1F000D9;
	Tue, 22 Dec 2026 13:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944626;
	bh=FIjNwE0W7SET4d9cfQ3dukiqgLhr9YKm7ghVnyWGd1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nlil8c1NWu7CQ+HeyAs1u8pMgvIh68SvYF/TCjE7ITikQlqoyyb1ijgWKQGpOtbCn
	 eZvfY+RExasCC6SP6/Y/uq0FvLSeYI5KqG+efBtKSZxjmCyDFiHesmK+YS8m/TASjV
	 +/Xoy2fDsrDN+a5jbiUfZa//h/yB6yk6iqqqmzVg2+cbmTeWE982824oDhrHc5TQN9
	 iDLPs50tcD8O4PNpUQ4CnX8WUrbkaY5Ao6A9v7k9cXcHD+MG01cfw04HBHGZ7ASqN7
	 N/LYereisQRz3af4zDAGpg7+JQlHEaZrylWDCWLraJECHdi/3OwFW0+4WppQDh8ikS
	 qufZgD48SnSqQ==
Message-ID: <sashiko-outbox-284343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] gpio: aggregator: serialize configfs dependency
 locking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261222124303.496-4-luob87709@gmail.com>
References: <20261222124303.496-1-luob87709@gmail.com>
 <20261222124303.496-4-luob87709@gmail.com>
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
Date: Tue, 22 Dec 2026 13:03:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpio: mixing goto and scoped_guard() in
  gpio_aggregator_device_live_store()
--

commit 4b6d485bb808620dd71809832b9c4c246c99e5c1
Author: Bin Luo <luob87709@gmail.com>

gpio: aggregator: serialize configfs dependency locking

This commit serializes configfs dependency locking under subsys->su_mutex
and aggr->lock in gpio_aggregator_device_live_store(), checks errors from
configfs_depend_item_unlocked(), and tracks depended lines so partial
lockup or activation failures roll back cleanly.

> diff --git a/drivers/gpio/gpio-aggregator.c b/drivers/gpio/gpio-aggregato=
r.c
> index b0b65416d74dc..54b4e0cbc4d74 100644
> --- a/drivers/gpio/gpio-aggregator.c
> +++ b/drivers/gpio/gpio-aggregator.c

[ ... ]

> @@ -1196,26 +1229,41 @@ gpio_aggregator_device_live_store(struct config_i=
tem *item, const char *page,
>  	if (!try_module_get(THIS_MODULE))
>  		return -ENOENT;
> =20
> -	if (live && !aggr->init_via_sysfs)
> -		gpio_aggregator_lockup_configfs(aggr, true);
> -
> -	scoped_guard(mutex, &aggr->lock) {
> +	if (live && !aggr->init_via_sysfs) {
> +		mutex_lock(&subsys->su_mutex);
> +		mutex_lock(&aggr->lock);
>  		if (gpio_aggregator_is_activating(aggr) ||
> -		    (live =3D=3D gpio_aggregator_is_active(aggr)))
> +		    gpio_aggregator_is_active(aggr)) {
>  			ret =3D -EPERM;
> -		else if (live)
> +			mutex_unlock(&aggr->lock);
> +			mutex_unlock(&subsys->su_mutex);
> +			goto out_put;
> +		}
> +
> +		ret =3D gpio_aggregator_lock_configfs(aggr);
> +		mutex_unlock(&subsys->su_mutex);
> +		if (!ret) {
>  			ret =3D gpio_aggregator_activate(aggr);
> -		else
> -			gpio_aggregator_deactivate(aggr);
> +			if (ret)
> +				gpio_aggregator_unlock_configfs(aggr);
> +		}
> +		mutex_unlock(&aggr->lock);
> +	} else {
> +		scoped_guard(mutex, &aggr->lock) {
> +			if (gpio_aggregator_is_activating(aggr) ||
> +			    live =3D=3D gpio_aggregator_is_active(aggr)) {
> +				ret =3D -EPERM;
> +			} else if (live) {
> +				ret =3D gpio_aggregator_activate(aggr);
> +			} else {
> +				gpio_aggregator_deactivate(aggr);
> +				if (!aggr->init_via_sysfs)
> +					gpio_aggregator_unlock_configfs(aggr);
> +			}
> +		}
>  	}
> =20
> -	/*
> -	 * Undepend is required only if device disablement (live =3D=3D 0)
> -	 * succeeds or if device enablement (live =3D=3D 1) fails.
> -	 */
> -	if (live =3D=3D !!ret && !aggr->init_via_sysfs)
> -		gpio_aggregator_lockup_configfs(aggr, false);
> -
> +out_put:
>  	module_put(THIS_MODULE);

[Severity: Low]
This isn't a bug, but gpio_aggregator_device_live_store() now mixes goto
out_put with scoped_guard(mutex, &aggr->lock), which drivers/gpio/ avoids in
the same function.  Putting the gpio_aggregator_lock_configfs() and
gpio_aggregator_activate() calls in an else branch avoids the goto and lets
control fall through to module_put(THIS_MODULE).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222124303.496-=
1-luob87709@gmail.com?part=3D3
