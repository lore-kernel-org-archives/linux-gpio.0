Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513282;
	b=g5yJNgT5r4VjLbTMY8TF/nyCLqJ0OJcRuelcsUVLRbCA4Uhhlclh3OHGoF5IuwT/g3B9
	 0fyoNUrX+eKudmpiYp0ZTZr1tRRHZ+FD/Lwv1nM3/gRpJH2OBq9WIRC4Kb5wLZLi3dAkB
	 3ySdLLbD902SvhOrFtSQmXZOxERJMLOrrLwiHimjUYCsVqm5GeRiIAdXExPoLBqXBxAiZ
	 nmMuBiD7s5t7av4e0cGIe6A3VBryhyeKDatV3R81YrITRBcfRfF1lhSLF5g5pxhHlF53z
	 YZ2Bh8vrvl5duwQ91G9RIr2K+I3I7Rr0oeCOEU8XUvz7D/s3vRf19kCcMgR/dfgYrsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513282;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ynzBjHLgcacpC2xOrdTWUJi0g3SnABoOUz/FSJca3xs=;
	b=QsAgU07Y1IFHDnbut8dHP15lWinO1a/3CDkkFvgRrFeSn4wYNysGODIj15eTvXZ3jxuA
	 SxpNDwoo6ZHLxdjn+76xcQrmj8sWNgGBNIh+dPsjvqU+IjT3PBO1hH83qyDkjCz0dpoyB
	 zza7zKSsAncNuEwa6VIDG4wpPV1eEpZ6qk6b/kZBu+kkhUQfyIJbCp2BU3cNvEn8j8M6z
	 HK4pzl/YngfHFajr33PGKrFB/3ZpAv+wMbIbgLZFE7X5mDYE7o4GKAqeS1AK6KWm4L/hS
	 /rjalaTv4di0ChdWSx8q53ez9oCx6oms/x2hyQKa5x6nCOeUa2t1UDFJeyk9kqtWSpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVj1uNR1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEE8606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 13:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVj1uNR1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290A91F00936;
	Thu, 17 Dec 2026 13:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513282;
	bh=ynzBjHLgcacpC2xOrdTWUJi0g3SnABoOUz/FSJca3xs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eVj1uNR1rNPdfR5I1ONGGnuuHQqMV88O5H1yTeUAlRmud8vBxpzum/GxmN8cQWbDo
	 QaBne6VW881lUbFunRycGARzVYVf2z5+L34jWHnjToZy8oMsRtozxWaJQZEpa3pyWM
	 t55flR9vUF1Y+vFSaqabGzqXkysVua9aQUZUszc0AeF8ka37fLZLf63pOgGtI4E13X
	 vXsWEqPc3tdsOYy6c27P6gry+B5+ZijZZCdSlJtiGnWu4MG3lDA6HQJhsnuTbkDEAA
	 h4RlLBcRQdsu3tM5L6W/Q6o+MxwxLsx+V5hc0BfwmRKB0f4nWZY6zQNNs3hw9D5df9
	 2Bpf47yCN0B6g==
Message-ID: <sashiko-outbox-275313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: mockup: mark the chip as sleeping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261217130413.2741290-1-sashal@kernel.org>
References: <20261217130413.2741290-1-sashal@kernel.org>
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
Date: Thu, 17 Dec 2026 13:14:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: mockup: commit message misstates gpio-virtuser atomic
  attr behavior
--

commit 43882ccfd686ba817f58550a620248557dc0e6c4
Author: Sasha Levin <sashal@kernel.org>

gpio: mockup: mark the chip as sleeping

This commit sets gc->can_sleep =3D true in gpio_mockup_probe() so callers
know that gpio-mockup callbacks acquire a mutex and may sleep.

> Set can_sleep, as gpio-sim does. The aggregator then makes its
> forwarder a sleeping chip and uses its mutex, gpio-virtuser refuses the
> atomic attributes, and the character device and sysfs interfaces
> already use the sleeping accessors.

[Severity: Medium]
Does setting gc->can_sleep actually make gpio-virtuser refuse the *_atomic
debugfs attributes?

gpio-virtuser never checks gpiod_cansleep().  It creates value_atomic,
values_atomic, and direction_atomic unconditionally and queues hardirq work
on access.

In hardirq context, gpiolib's non-sleeping value accessors such as
gpiod_get_value() only emit WARN_ON(desc->gdev->can_sleep) and still invoke
the gpio-mockup callbacks, taking chip->lock.  The direction accessors do
not check can_sleep at all.

So setting can_sleep causes gpiolib to warn on the non-sleeping value
accessors rather than making gpio-virtuser refuse the atomic attributes,
and the gpio-virtuser hardirq mutex-locking bug on gpio-mockup lines still
occurs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217130413.2741=
290-1-sashal@kernel.org?part=3D1
