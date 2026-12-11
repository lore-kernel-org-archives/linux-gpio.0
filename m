Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987342;
	b=4l1iHJkfh3o9YCXN9E1P6LgUCPOM2B1oDAq30UD7wsr7zKAztvVBMI8SqDEcL7eDF7VM
	 KxXXDwKUzAE8DB74nwPqZITPzbaZzzoCuyJY9FpigEN0S3SMieOlsBvWQ9M/0Li0kXGfM
	 dEaeHYokk8kN3D1LXNlXuL3BzubTClTwg4uN92aM6FMO1Hfva4+gxOCThexUNt7YKKE0m
	 IgFhvBtb5hg0iVnKjOnYvcmey01Be7oL7BjugOPMgVIXMiBZxO9ZuUrqxMCMnq6sdvF+K
	 BV6GrpjLYBswXtAgCzzAuJgIGBXXmqMzJ5e7+anxWMOclVV6d42qSdDtOsInJET7HSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987342;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/v+pGa6qAuVknD9CefpQ6CKlWdE65q0McZkVmu/judk=;
	b=VMRSKHx8VjdgTZGTh9/HiDYZXsIR7t+qyNhEFbPojMMogzRzzp3RUI2LktsPIkzVTZ7a
	 ZO404ZiIjL6yQBwKT8KG+OAwX/UOBHZQsjTq+F8mvSBOOCEB/ogV7uGUQWb8s72c1iKaM
	 ZcHk2AZb0yh/qF//7Azd9YPWhKy6GObq6p4TDaAIxj010ycotpl8fiBHZWkgfp9Ysvb0c
	 2zFS9S4Fe9p4r15THFxCzpmIPpq/uZ2jyZJ0ian+50N+D3kybrNfJONh82JCPAtBQW5Lv
	 2c1AB11rNdE8vuNf91JpkEmDLVp2Twye2/DAWWw1V+lERYDFDnnTYwE3JdGoyam3FXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nxO/lyn8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A15606A329
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 11:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxO/lyn8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69BE91F0092B;
	Fri, 11 Dec 2026 11:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987342;
	bh=/v+pGa6qAuVknD9CefpQ6CKlWdE65q0McZkVmu/judk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nxO/lyn8nrzo2MOT8gxowHemvNj9yYKkUSiuW8z/7p6Ep8d9eWQcVZVFhMlrB+NxA
	 GH1EpSmQ5Pr1iV/Cm09lJGJzDEOSh+ts9bsDeQ65Z92Q57saQju5OYw2Fg9UDbFWfu
	 g8cXQ862dW1I9zxT7krw2SbYolvPOI6GoREHzqy3F/V2xvEnwco9LNpt6xtm15Gg1B
	 XVha1u1yV4l+oAe6OnmTYl0YP+nUkLDK1dIZxglbgJ+vPRdKyQ0FuAonFgj7vqOSaL
	 QpzGGlfeHOHpChRyyJgaFaGCPdy80eUFpQaxw4+gZKUz4A1Y7+E5cYGj9Ra/YyJjHr
	 NYvQV/Sj+k88A==
Message-ID: <sashiko-outbox-263227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] Documentation: gpio: pca953x: Describe
 level-triggered interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211-pca953x-level-reenable-v3-6-5faa8dccbddb@flipper.net>
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-6-5faa8dccbddb@flipper.net>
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
Date: Fri, 11 Dec 2026 11:09:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs: gpio: pca953x: level wakeup suspend-abort claim
  contradicts driver
--

commit cf7eb64981030f983d37dcf915d6eebd2504844e
Author: Alexey Charkov <alchark@flipper.net>

Documentation: gpio: pca953x: Describe level-triggered interrupts

This commit documents how the pca953x driver emulates level-triggered
interrupts and outlines the resulting limitations and suspend behavior.

> diff --git a/Documentation/driver-api/gpio/pca953x.rst b/Documentation/dr=
iver-api/gpio/pca953x.rst
> index fa4a57aa82a74..43c68defd8c85 100644
> --- a/Documentation/driver-api/gpio/pca953x.rst
> +++ b/Documentation/driver-api/gpio/pca953x.rst
> @@ -598,6 +598,29 @@ level change at read time, and may not be attributab=
le to a specific edge. This
>  does not reduce detection compared to the generic path, but reflects inh=
erent
>  atomicity limitations.
> =20
> +Level-triggered interrupts
> +--------------------------
[ ... ]
> +- A level-triggered wakeup interrupt still active when the system suspen=
ds
> +  aborts the suspend, as it would on a level-sensitive interrupt control=
ler.

[Severity: Low]
Does this suspend-abort claim match what pca953x_irq_suspend_noirq()
actually does?

pca953x_irq_suspend_noirq() does not read the live input register; it only
calls pm_system_wakeup() for bits recorded in chip->irq_level_active by
pca953x_irq_handler() while looping on an enabled line.

When another device sharing client->irq (requested with IRQF_SHARED) calls
disable_irq() first, pca953x_irq_handler() saves the active wakeup bit in
chip->irq_level_active and exits, and pca953x_irq_suspend() then clears
that bitmap with bitmap_zero() so suspend is not aborted.

The same happens if a consumer disables its nested wakeup IRQ while
leaving the line asserted (as fusb302_irq_intn() does), since
pca953x_irq_level_enabled() exits without setting chip->irq_level_active.

On a cascaded expander, an already-active wakeup line likewise never runs
pca953x_irq_handler() and will not abort suspend.

Either qualify this bullet so board and consumer authors are not misled
about wakeup abort guarantees, or have the suspend path check active
wakeup levels directly without clearing already-deferred bits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-pca953x-le=
vel-reenable-v3-0-5faa8dccbddb@flipper.net?part=3D6
