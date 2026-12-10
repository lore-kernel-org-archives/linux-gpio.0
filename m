Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895012;
	b=RUV8b5CVGI0OQxHYsOygehfZfXkTNqYyB3SS+YfpNNg3JfcD/hsbBadvP2HG1D6HLddm
	 h6rHmY0ddacucl4oZBcQiGRu3BSyYKbNWWxB4VN1uFdoYRrmAbnhahToi0EuVGoePvSnl
	 ni1o1TZSnIM9PMVscpzqsx8lnI8Au2ErvNGPElfFBejXhmEuOcjnYp95SxAGu8dQisgf3
	 UeHxHC5+htoNZqyOWviNU6DbwVeBrkKQmVzaBxE4USl9r2OQ5/9raCxsMKiksSfgdFXaU
	 xTC69RD5l3HkCkoSxusVkLpPwiLkFgNLscBljWESiWhMhFA25IVx5Hfz52tIZEdb2yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895012;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=d6Z10OB69a0jJEesD74od+5XPkoco9a8hfw7JvZxGxg=;
	b=bZTXUfDEml2KCpPwd+YyQ/wxokm4EmygFN9apMQO8r8EsevHzRhgwUO108ie6DOZOEfY
	 XKhxIWmQ88VA0QWswtAFoMqZvW6kTDUGx34zJCxADjWC9l79Jj6QJvq9TFaCuE5SO5ffF
	 VdKRPNzpYo/9wIzONXl/pV3XbJGGp8CoroOO5egmSazwZMJl42BR4z92IjgN6+qfnsBtb
	 oshLEk0IrqMpqtzemIOdeJ/3p3yImmitF435j54rmZhjG6JULQYur5qHsobq6p1A2yqLG
	 Dv1jirNNaEB4yWgkYpiyaKY4LX3EclTabvzd3/rZQjGxeDlCi4VkS5Gbh48gNTgTgZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJyJUsKX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DF06E606A31A;
	Thu, 10 Dec 2026 09:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJyJUsKX
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9244F1F00A06;
	Thu, 10 Dec 2026 09:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895012;
	bh=d6Z10OB69a0jJEesD74od+5XPkoco9a8hfw7JvZxGxg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eJyJUsKXhp0l/g0C3qxGDnaTYqd9RKPyJCB0SHkGts9QYGl7nWBGYybJHEbTI0U6X
	 ojVZSDfYfuxMy/FMyKS3qyco+JkBqQR43Xwll/14l+x+sP0GH8skLc+kpU8rV9vhHV
	 mVVkfrXnnIBoKeYyCVnGkfggpGH5DUipjOP6QL4Hd58gNINNTAvcQ+rJ7jvQsjSzKO
	 Mlj++c54iUHL/Lc+RQSaofiKlDPRGUgSvpvLwEFYrb/pRjMEc80my9WAIb2vnhAPDe
	 HfKDfgou2Il3BYCofkQc4Sxiu7CNpMIadfOHLEDhg/ZH/vnY0QpZ6alsVmuVxX8ghN
	 fgKteK2sch8tw==
Date: Thu, 10 Dec 2026 10:30:08 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: YuanZhe Liu <25031212351@stu.xidian.edu.cn>, 
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH] gpio: viperboard: implement .get_direction()
Message-ID: <irx4ye4pabhmrqzmmaxoxugndrhpwnasc3zzjh2kvq567h5evb@ikhp25gr6vow>
References: <20261205165253.4264-1-25031212351@stu.xidian.edu.cn>
 <sashiko-outbox-251752@kernel.org>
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
In-Reply-To: <sashiko-outbox-251752@kernel.org>

On Sat, Dec 05, 2026 at 05:03:49PM +0000, sashiko-bot@kernel.org wrote:
> 
> [Severity: Medium]
> Should the WARN_ON(!gc->get_direction) regression be fixed in gpiolib
> instead of working around it in gpio-viperboard alone?
> 
> Commit 471e998c0e31 ("gpiolib: remove redundant callback check") removed
> the !guard.gc->get_direction check in gpiod_get_direction() before calling
> gpiochip_get_direction(), exposing its WARN_ON(!gc->get_direction) to
> normal callers such as sysfs direction_show().
> 
> Because get_direction is optional, every other GPIO driver without it (for
> example gpio-da9052 and gpio-vx855) still hits the warning.  Returning
> -EOPNOTSUPP without WARN_ON in gpiochip_get_direction() fixes the core bug,
> leaving this patch standalone without the Fixes: or Cc: stable trailers.
>

Sigh... Maybe it's time to accept the idea of reverting 471e998c0e31
after all as it seems it's not possible to reliably provide
.get_direction() for everyone. :(

Bart
