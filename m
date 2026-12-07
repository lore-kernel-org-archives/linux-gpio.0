Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616010;
	b=1rH0f5HSuFnB4I2W7jKNzo6eu7Wv64N9oWCqhMBtxIZIVL8io8M4vZWFB72Am3eVONmh
	 s6DLw7HMNcpqIPQYLTt6RNnPKuQKwR8QiVwasHxJvaEuoYffdHQnySuBw2bTZOEUUjZ24
	 NGoDEZ79Dr/ILm/UPd8WIwN5M7QdDHE1/+IPjJoJEAdz4xWqmJtk62x1j02J2RLoEeMne
	 V8jMUi6Uwesp3wNA+KkNnjUJIq7O8wXNifChmvho0nj0Q67xxk354br1RcebKGOTqBuvu
	 454EP0OT+dL9bKNP5Qnhc0xvF5jLF/Ef1Kf7Y/5NtSmawp8CzPVhPQGhY5YYg6TDW9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5vSQWoAiMjXxKx1a+wrN7Anqt8wImAoafaijmWddeh8=;
	b=LEeRZogrVGtss4yBfpL9dFBBQIDy+qFwQtAXAB7+rhaZWc+YEe7FjacL27PUgVt1poC6
	 wQYVRJIW9oA1rENjAOKoUlHsR0Ji7Gvb0VZ4l0ukRBROhPovzbMS3vUxg/B0OCWnUEP07
	 dk2a+b11R+bGl7VneI6+vuuWiSFJEXI8WDcWRzlZdUU3cU9bF+CCG0rXwUYiRMWqkAt0J
	 s2AZwoQA1Z8mRlSzZ1fNUwxF5GpzPt2/o2YWC+0xvxY5US+8PTbXnyPUM9B2M9rb15BMQ
	 eXd5oMO/Rp+11N8x6C+25onZE4JRj8XjKiCi8HxmxaAnlBCkSVzoL3wBeT7Z33tmg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkOL3zAA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F77606A330
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 04:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkOL3zAA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B47A91F0093B;
	Mon,  7 Dec 2026 04:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796616009;
	bh=5vSQWoAiMjXxKx1a+wrN7Anqt8wImAoafaijmWddeh8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TkOL3zAAAnv9PYOUyO2UEMCl5101ak0G4T0Suaoy0Tu3Hqc3lFhILNMUbrfVw82HQ
	 kWhO2DujCnlK/SYTuENtj+WNMalgA/5xsfQBIccWYDE5a3iS7wPZPTmAb1gmo8xiCQ
	 aeLUYfQ1VCVRvFhomOEI6y2QN4D+uzLJuvB3Vw5jcJQANnShEgUwnjAur9YlCOxQow
	 RvaH2UTfVMNktz/1BhXx3URxarOBLBotTL3qqhb1+d4yTpQ1FXiwQg3Gg2lxISzb9R
	 io+c72//F7CWHbjs5DibK7CFWb3/ZDiY0iInstsgH6RjAPCJRY8duZRNQ4ymWh02uv
	 7PVFEnAWJRxKg==
Message-ID: <sashiko-outbox-253253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: pg.radadia@gmail.com
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261207035220.15620-1-pg.radadia@gmail.com>
References: <20261207035220.15620-1-pg.radadia@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:00:09 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: commit subject and upstream tag mismatch 1-line 6.6.y
  include fix
--

commit 64ebb57bfb6d38f2a58aceca70ac4ff270d71546
Author: Bartosz Golaszewski <brgl@kernel.org>

> pinctrl: provide new GPIO-to-pinctrl glue helpers
>
> commit ec963d04ca8651cc3738bc8e013b3ab7fdb95e3d ("pinctrl: provide new GP=
IO-to-pinctrl glue helpers") upstream.
>
> The 6.6.y backport of commit 45d2055b0067 ("pinctrl: remove
> pinctrl_gpio_direction_output()") changed pinctrl_gpio_direction_input()
> and pinctrl_gpio_direction_output() to take a struct gpio_chip and
> access gc->base.  Unlike mainline, it did not include
> <linux/gpio/driver.h>, which is where struct gpio_chip is defined.
>
> drivers/pinctrl/core.c only includes ../gpio/gpiolib.h when
> CONFIG_GPIOLIB is enabled.  With CONFIG_PINCTRL=3Dy and CONFIG_GPIOLIB=3Dn
> the build fails:
>
>   drivers/pinctrl/core.c: In function 'pinctrl_gpio_direction_input':
>   drivers/pinctrl/core.c:886:41: error: invalid use of undefined type 'st=
ruct gpio_chip'
>     886 |         return pinctrl_gpio_direction(gc->base + offset, true);
>         |                                         ^~
>   drivers/pinctrl/core.c: In function 'pinctrl_gpio_direction_output':
>   drivers/pinctrl/core.c:901:41: error: invalid use of undefined type 'st=
ruct gpio_chip'
>     901 |         return pinctrl_gpio_direction(gc->base + offset, false);
>         |                                         ^~
>
> Mainline commit ec963d04ca86 ("pinctrl: provide new GPIO-to-pinctrl
> glue helpers") added this include as part of a larger rework.  6.6.y
> only needs this hunk to fix the build.
>
> Fixes: f53dd26462b8 ("pinctrl: remove pinctrl_gpio_direction_output()")
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D222122
> Cc: stable@vger.kernel.org
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
> Acked-by: Linus Walleij <linus.walleij@linaro.org>
> [pragnesh: pick only the missing include hunk]
> Signed-off-by: pragnesh <pg.radadia@gmail.com>

[Severity: Low]
Should this be submitted as a standalone 6.6.y fix instead of an upstream
backport of ec963d04ca86 ("pinctrl: provide new GPIO-to-pinctrl glue
helpers")?

The diff only adds #include <linux/gpio/driver.h> and introduces no new glue
helpers.  Tagging it as that upstream commit misleads git history readers
and automated stable tracking tools into treating the full rework as present
in 6.6.y.

The inline subject in the upstream tag also does not match the "commit
<sha1> upstream." format in Documentation/process/stable-kernel-rules.rst.
Copying authorship, Signed-off-by, and Acked-by from the upstream rework
also misrepresents a 6.6.y-only change.

Consider submitting this under the submitter's authorship with a matching
subject such as "pinctrl: core: include <linux/gpio/driver.h>", keeping the
Fixes: tag and mentioning the upstream commit only in the body.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207035220.1562=
0-1-pg.radadia@gmail.com?part=3D1
