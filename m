Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896582;
	b=INb+Oh1HqBii+fFF/DPZamrmgRp4F7QuGTildyY9v91z0mliX2T0OgLH/WDLACoKwOVf
	 VZUvp5s8G55U//FRX3et+Zw7izZzRwG/550rUzj7gdia66tHCBcWqV805xrX1HMDO3oyC
	 EV/qI7x//RUuP6drUtnuOiLK3whzcfQ/SkkQskLiPiF+2KTPJTWGI/M3Is+6Yq9aglAI3
	 LfU++Iy5ActmBlDUFebrpis+oAUUZN6h/VdhWgBJLUBLaWbU5tc3qd1EyWkhHM84G6GtM
	 8XDVUOg38wJAJvtT3F9uQIiJbc4AlRKg+3p/G8IQauItmBNVHo2wjPnx8LZ0Ec24+YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896582;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RZ79WINIorqDtbjmnXrcUVi1kyZ7daxN2G8EQn9N5cY=;
	b=Ojob6cMOfwJxvNyvG1ck6LWMb3loHNbEfDPFFSZhOYCptjDHWsUBLlpCBTrFEkjbs9wh
	 bvPkaLeFwAEPLDqEFom5eJuG1q/WA19Wu8y/yLGfrUcVgIciDxnc5j/GDHQ9YNexVQFLl
	 N+BYlEOoKAPvRBG4SFcOzr2rg9LBm7Hn3j1aPZHiCUkRid1Im44e5bpA/a2vVVMbEuXy8
	 YZ4glgUbWQb1cIpqzpk7aVEB9+cEu5blt8JYG1wVWxpB9zDUmaPp2RP7h9Lucjy1YW8+0
	 6x3A8ZC+zoOhzmiutN1cvYn8OiNMUjcgPmxGhGgRouY900jwGi8xQo/BHxVUs6KsuLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSIa3dbo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B5DBD606A31A;
	Thu, 10 Dec 2026 09:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSIa3dbo
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AFCD11F0092B;
	Thu, 10 Dec 2026 09:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896582;
	bh=RZ79WINIorqDtbjmnXrcUVi1kyZ7daxN2G8EQn9N5cY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GSIa3dboEEpbNJGe7neqiLDKwr1zvTkWN8iEB/UAUMcsL3PCpHWcC1IrUpaCgLBXE
	 mbyLXR476LqSqR4dQ04/pQRXTdwsR6iAISgXUUCcWlaxhla8/Y03HCIQfRbMeNW7BG
	 bw75azBnWNgfYOvMxV5pEYZElXpHvh9al1e6KPI13CamtzfrMzdVNbzx8YCQl4bRsd
	 YQ/TR/0FvzZerHu+2hf93MozceZOg553aULzY6gvjlxQzC2xocKvAQbz3cjyHyDGs3
	 S28SkWqdnASL4GVKFoWKmpaS+hrZiqCLxkQIPyAYg7KXVR44rV3pWCdNqBRxp5lW9T
	 2yReL36HVodFg==
Date: Thu, 10 Dec 2026 10:56:19 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH] Revert "gpiolib: remove redundant callback check"
Message-ID: <zhedc3zs4nbfy4xkq63y7idgwmdunfuiqj276ww2tp37a33oli@5iueyn5qolxl>
References: <20261210-gpio-get-dir-no-warn-v1-1-82d74988ee1f@oss.qualcomm.com>
 <sashiko-outbox-260719@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-260719@kernel.org>

On Thu, Dec 10, 2026 at 09:47:04AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] gpiolib: gpiod_get_direction() leaks non-UAPI -ENOTSUPP to
>   userspace
> --
> 
> commit 904ddf7b157effe42815a9c7c7005ac8a8af0024
> Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> 
> Revert "gpiolib: remove redundant callback check"
> 
> This commit restores the early check for a missing get_direction()
> callback in gpiod_get_direction(), returning -ENOTSUPP instead of
> hitting the WARN_ON() in gpiochip_get_direction().
> 
> > diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
> > index fe2d67c5f8a47..844b598c4dfdc 100644
> > --- a/drivers/gpio/gpiolib.c
> > +++ b/drivers/gpio/gpiolib.c
> > @@ -478,6 +478,9 @@ int gpiod_get_direction(struct gpio_desc *desc)
> >  	    test_bit(GPIOD_FLAG_IS_OUT, &flags))
> >  		return 0;
> >  
> > +	if (!guard.gc->get_direction)
> > +		return -ENOTSUPP;
> > +
> >  	ret = gpiochip_get_direction(guard.gc, offset);
> >  	if (ret < 0)
> >  		return ret;
> 
> [Severity: Medium]
> Does returning -ENOTSUPP here leak a kernel-internal error code to
> userspace?
> 
> ENOTSUPP is an internal errno that should not reach user programs, as
> commit 471e998c0e31 ("gpiolib: remove redundant callback check") noted.
> When a shared-proxy GPIO lacks get_direction(), callers like
> gpio_shared_proxy_direction_input() return it directly to userspace.
> 
> Dropping WARN_ON() from gpiochip_get_direction() so it quietly returns
> -EOPNOTSUPP would avoid both the kernel splat and the -ENOTSUPP leak
> without duplicating the callback check.
>

No, we still want to keep the WARN_ON() if we end up reaching
gpiochip_get_direction() internally.

But we indeed seem to return -ENOTSUPP to user-space in some cases
elsewhere as well. I'll need to look at it.

Bart
