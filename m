Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896025;
	b=kyVcna1srxcDIIIKtOg0K0glB39K9tQK7yQXAXDvGfmG0RHjf92s/ypEUmPcCmlJhrWi
	 yC377v7WBK1N6eZQAr1R0OmqFx/Rg6Wx9kvFZ3oe8OtpsIQHVPFs+JDJz+D4O1skbKIEM
	 WFB3mG1eSZPz+wlbm+yUE60/nqnrd5ezlIGUSU+ejKqfp06YVQgK6bDRN5qN/i8qu8i+v
	 OYWsKTDyT1duDUon556KRUEhu8g3o67g9gEhImuTvx2bwe5AuJuKuOKXLisOndmlU4Vx2
	 kg1n/+ahjKE+IGYdVTjOF63xXSsF1uYzUv9J25HyplEtvqFdUQXU75ZdUmnfUWGiRrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2cHvB0olucmxzqe1F9832ThpkR6v4GgK4yfRYMgmhjI=;
	b=igxI7LEmAJVN8hw2lc5cqsJL+iqMDLjyAxVk78YZkw9iE1it33NB+cHRUOsjTI5En5XG
	 ENJAND9YLz85GiR0lUvpswUoMXd2juIApxAKox7XrI+WHdCroF2xE1aJNWxkunTRazvsO
	 Peomjg+6/jK8xlLzc+r27uzHs97RNXUS5QiIy9gjouOJR6SkrT7uPECHEFnwAQR1HQ0/5
	 A7kmKStzaM8GQghZE8VTS9dhdUMWWlvIcrella5Yi53CPbAHBeFpU9Eir0EhmHGZq+mMh
	 7Ae+Fdt9OvLLRhvHcT3VZsn1tH/ia6KJ4Y7L2mFSHAZ++9yEVeU8/O8RllGL3N7zAQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKGHXJ1j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFEF606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKGHXJ1j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07E121F0092B;
	Thu, 10 Dec 2026 09:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896025;
	bh=2cHvB0olucmxzqe1F9832ThpkR6v4GgK4yfRYMgmhjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mKGHXJ1jAjehTcJWxj8qONzxoSQAGK4bs0oI5CtJ6+0KY7k3qcw0EQ8FG/m1mBwgJ
	 afSh9d1GMIkMCKYAsdEMv60v8HbwNeZaQBZzLJUVL3S9wfL7upep0K5Aayqyja6G2r
	 4wRxx2I+vbQDW8/WxMCj5+gs74tV6qBvIrLYkZAf3UB8m3vlAJ50z54EmjrRi3V5yY
	 Y16KitkmOR7p8nf7YM+AHAQMg7gMox3OyI83gmmIgqr8lTFTYzpkYppLK/6yLSycLx
	 eusGAHpzgHO65/tt8cOsJAr5WURrCP2bdeXSXmci+KHoyeiLd6eVG5MsB6Q5M9clDS
	 kE3hQ28UcquVQ==
Message-ID: <sashiko-outbox-260719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Revert "gpiolib: remove redundant callback check"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261210-gpio-get-dir-no-warn-v1-1-82d74988ee1f@oss.qualcomm.com>
References: <20261210-gpio-get-dir-no-warn-v1-1-82d74988ee1f@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 09:47:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpiolib: gpiod_get_direction() leaks non-UAPI -ENOTSUPP to
  userspace
--

commit 904ddf7b157effe42815a9c7c7005ac8a8af0024
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Revert "gpiolib: remove redundant callback check"

This commit restores the early check for a missing get_direction()
callback in gpiod_get_direction(), returning -ENOTSUPP instead of
hitting the WARN_ON() in gpiochip_get_direction().

> diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
> index fe2d67c5f8a47..844b598c4dfdc 100644
> --- a/drivers/gpio/gpiolib.c
> +++ b/drivers/gpio/gpiolib.c
> @@ -478,6 +478,9 @@ int gpiod_get_direction(struct gpio_desc *desc)
>  	    test_bit(GPIOD_FLAG_IS_OUT, &flags))
>  		return 0;
> =20
> +	if (!guard.gc->get_direction)
> +		return -ENOTSUPP;
> +
>  	ret =3D gpiochip_get_direction(guard.gc, offset);
>  	if (ret < 0)
>  		return ret;

[Severity: Medium]
Does returning -ENOTSUPP here leak a kernel-internal error code to
userspace?

ENOTSUPP is an internal errno that should not reach user programs, as
commit 471e998c0e31 ("gpiolib: remove redundant callback check") noted.
When a shared-proxy GPIO lacks get_direction(), callers like
gpio_shared_proxy_direction_input() return it directly to userspace.

Dropping WARN_ON() from gpiochip_get_direction() so it quietly returns
-EOPNOTSUPP would avoid both the kernel splat and the -ENOTSUPP leak
without duplicating the callback check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-gpio-get-d=
ir-no-warn-v1-1-82d74988ee1f@oss.qualcomm.com?part=3D1
