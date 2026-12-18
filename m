Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556569;
	b=FiJ3Tmit2XO+dBFAVcN6vtPmPMhGv0sQOIaYS6G6rVD43OMaT2PaxO1mJTwuCxu8fCl7
	 E5XD9OfH3RCCeiPRtc0aJRHPZGhoz+G8VoDrJfO6/N9y9p8dTflm/76IdOsszqcS+wnH2
	 bu/ilzXIgV4Y2UfKD3v3EewqvDx7uEzLKKYwKfxTtU5/y68eElSynBfWvZH2LOrGoTygx
	 MYAV8yGB59Kouz37204yPbYVzqtnlTYu9l7IzBtUnVXk1rHL5Xja0mg0ks+VFoiftCGR/
	 l4/gJPSy2g2BoEuJFUpYoBMtEV+Bs7sK0alaucbxVu1fvvXLD5nSByZYYuHEDzv+ZeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kPf6CCZQws6QOJGix5SxKUNOcfA4RQ37U0CEiRCA/NU=;
	b=So3aEnsAuywBUcYbRVTC3WcsZirzhcBq1pPUVvZ1n8KIN9gBOeQfPTQtpuZczI7vHb4v
	 ZDavDn7gmrILfvPfcf/XHNtNXyp6+DuKWfz+760GL8ldaWBcaf9GIMzS8nfWMLrRSU9VQ
	 ztNVr1qumiaGuQmGRYq730J6Kqlsy82pRx3bE7DdpI+FqLpLn1bI6mdZ4II3iiYzGzkkF
	 /cBwcFGdiuzIKH84+UfC7VcYsLq0w1QQLKCttwLlCMO6VYI+RFPM/2l8e8dozi4+XQc2w
	 xgCtmcJ37jkh3FdQw0Dd0osA0b3b3CJTBFk7j8WwcCigz38bdbMYBt5upDaQWRMMzBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GaViDKoN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5C3606A32C
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 01:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GaViDKoN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8569F1F000D9;
	Fri, 18 Dec 2026 01:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556568;
	bh=kPf6CCZQws6QOJGix5SxKUNOcfA4RQ37U0CEiRCA/NU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GaViDKoNyGGdCDuH/52Gbm82ifGHhF16WRUMHtT/Ie9pqzhpJMSr+KQuiG8Fnn3Ci
	 pyCTJTbph/2SehzONMjUa8oVTTj24dREnpkV9+XGQIxb3+aNdfx2JV+E0DbU6VeXF5
	 x/m8Bemc4o87kqyvHuvnsmrF1k9Tj7a/hdfGfV/M/yk0iwxtDbnoZe3ZP1kG8oTLTA
	 S4gogZXCAo7hjNjuj9sMrYxyUT2a0hz9foD5Qo6s1O/KlhACxuileYE7ZZoUxcYpzI
	 mkykTys8h0uk6uS4MIaGZQ70h41d80tWAtFmvQCKD5+GjOV8d16ETipSXMRlDGiZUY
	 VHLSTPj7/5FzQ==
Message-ID: <sashiko-outbox-276504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: cgbc: mark the chip as sleeping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261218011016.1669155-1-sashal@kernel.org>
References: <20261218011016.1669155-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 01:16:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpio: cgbc: commit message falsely claims gpio-virtuser refuses
  *_atomic
--

commit 2332c2efd1505a4b2798aa654417fae8bab31ec4
Author: Sasha Levin <sashal@kernel.org>

gpio: cgbc: mark the chip as sleeping

This commit sets chip->can_sleep =3D true in cgbc_gpio_probe() because the
driver's GPIO callbacks acquire mutexes.

> Set can_sleep. The aggregator then makes its forwarder a sleeping chip
> and uses its mutex, gpio-virtuser refuses the atomic attributes, and the
> character device and sysfs interfaces already use the sleeping
> accessors.

[Severity: Low]
Is the commit message accurate about gpio-virtuser refusing the atomic
attributes?

In drivers/gpio/gpio-virtuser.c, gpio_virtuser_create_debugfs_attrs()
registers the *_atomic debugfs files unconditionally, and their handlers
do not check gpiod_cansleep() before queueing hard irq_work.

In drivers/gpio/gpiolib.c, gpiod_get_value() and gpiod_set_value() only
emit WARN_ON() when can_sleep is set and still invoke the chip callbacks,
while the direction accessors do not check can_sleep at all.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218011016.1669=
155-1-sashal@kernel.org?part=3D1
