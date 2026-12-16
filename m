Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429919;
	b=zoZnGvs+gJQIOKTuZTxSsN3ZxGqKQvSS/DVjkBPx6Vy6gMBwvgsy2mKkCRIIPYNcS+lt
	 DtdmU1yy5YsCTvClokOJWnKJszkI9NPJk4sOHgjhVlHbMhx7vzhPaPjYI+XvdYb5hjA1D
	 3+wFHknQwOxw1IqUZffmotvmsUFFb1xSqCbv5/4qq/j4KuiVY4d/9zbGiirq0dn0GlZcp
	 qQY0Fw2zPNxdtvlI5/pXOoW+Dci/p+Z6mxcpAsmbzf2mkPuy/WKO81DZkfzcL/wSMTz3a
	 gStvFHvvpoAKF8rb/iDUbv3dbjnxK/a6GsS4mAc7pEzWwCXWQxz0ugLEKgibzd3QWNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429919;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=otQX1Sgt/1IGAPECr1U21MhXviV+NL1H7HlHdAjKQN0=;
	b=dNcluSSk08V4LYofi0kC81HqtD81ohFAJQR0qBf3ZfFHz31UhVVbo5RgJ5oVIInigUN0
	 cNTjV0127UY/imsaGE+J1Q3DDEk4U7dSuaybmdh6mxQHPH8WdP8k3y9tOD0fl2fybT70f
	 aSJdJhROCTwBEldGaEp51w9Wz7WDijUcZytOo+mjepqE2JsbVq/TZJfQBnC3pYlEn6Uet
	 sc3AMIUeDz2msNomGiXwhlOGZAbMdzt2aKbDRWqOU5ylqEglYI4b/8YHkgyjVWUDVEF9V
	 H6UTh5voah17yrBQW2AbvyT0SwwGHVWxpLcXI4hdSNG1iC6wi48XmqJJyKge4EFh2Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/um7MBa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE73A606A324
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/um7MBa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A45B1F01565;
	Wed, 16 Dec 2026 14:05:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429919;
	bh=otQX1Sgt/1IGAPECr1U21MhXviV+NL1H7HlHdAjKQN0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q/um7MBaDjMZNgZZJe9Z7xVHN8pzp/3edozYl3tzDJt5Bmm51qMVmVjXtWKl7XNIu
	 TnYOIyDcc3/coKw5QGGCf8keCQyzpBKrG5iVd0UaU/RXsgHecudpWcB3HinPfMUuXJ
	 noWTL6sUFHe+qQKBRCya1NpoSqvFzkKDxdL0xaT62gkUJ1Qg17JXd4ZGsRFL/HFVQ6
	 lovFuxSMHaVfBvgJfmd1wQqqvrZ7vXcLO9Os03k1uQBh7qnwci/4cW5Iw9TBb+ljWo
	 8jF6dSJjv9uP5udoNLA54HFd+TRhaJetfZfu/1JsfbBtSse6IER1L8tPIsjBHqQDRs
	 XXNxQqQr8JFIA==
Message-ID: <sashiko-outbox-273155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pinctrl: pistachio: release bank nodes when GPIO
 registration fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtZ3Bpb0B2Z2VyLmtlcm5lbC5vcmc=?= <linux-gpio@vger.kernel.org>
In-Reply-To: <eQqVDhNKWHprcNylXNkN5ZXJT5dCwMfiQlewDgB6gYJjBkAuQjZH-TiTOYU8PbTsmsBUSaEFcmRZo1HGZ0c2L4nRBtThr05IZh1nBGQAvcs=@proton.me>
References: <eQqVDhNKWHprcNylXNkN5ZXJT5dCwMfiQlewDgB6gYJjBkAuQjZH-TiTOYU8PbTsmsBUSaEFcmRZo1HGZ0c2L4nRBtThr05IZh1nBGQAvcs=@proton.me>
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
Date: Wed, 16 Dec 2026 14:05:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: pistachio: Fixes tag cites 1074e1d23a5c instead of
  cefc03e5995e
--

commit 38f6927e28b262474e716457f30cf7bf577f670a
Author: Minwoo Choi <binast.c@proton.me>

> pinctrl: pistachio: release bank nodes when GPIO registration fails
>
> device_get_named_child_node() gives each GPIO bank an owned firmware
> node reference. The early validation errors release it, but failures
> after assigning it to gpio_chip.fwnode leave the current bank's
> reference behind. Error unwinding also removes earlier GPIO chips
> without releasing their bank references.
>
> Route all errors after acquiring a child through one put, and release
> the earlier banks' references after removing their GPIO chips. A
> KUnit reproducer makes gpiochip_add_data() reject a zero-line bank:
> the child node reference count rises from 3 to 4 before this change
> and stays at 3 afterward.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>
> Fixes: 1074e1d23a5c ("pinctrl: pistachio: Switch to use fwnode instead of=
")
>
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

[Severity: Low]
Should the Fixes tag cite cefc03e5995e ("pinctrl: Add Pistachio SoC pin
control driver") instead of 1074e1d23a5c ("pinctrl: pistachio: Switch to
use fwnode instead of")?

Commit 1074e1d23a5c ("pinctrl: pistachio: Switch to use fwnode instead
of") only converted pistachio_gpio_register() from devicetree helpers to
fwnode helpers without changing which error paths release the child
reference.

The leak on the post-assignment error paths and in the err unwind loop
dates back to cefc03e5995e ("pinctrl: Add Pistachio SoC pin control
driver"):

  Fixes: cefc03e5995e ("pinctrl: Add Pistachio SoC pin control driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/eQqVDhNKWHprcNylXNk=
N5ZXJT5dCwMfiQlewDgB6gYJjBkAuQjZH-TiTOYU8PbTsmsBUSaEFcmRZo1HGZ0c2L4nRBtThr0=
5IZh1nBGQAvcs=3D@proton.me?part=3D1
