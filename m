Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180645;
	b=Jm1aHG5FVrimS6KrOOFv7lXf3aFZxjwWwyKQE2Jx4RTU42rPiYwHVNvdhSOYD9s5Qh5I
	 ax9FZXn2+Px1Z9OB0cc46k6K4N6vmlU6jMkOm7XsVfEDSMaV2YO8RydD8y6uU4wtyu1KK
	 PUnTjcKMGsSVgUTVKyguTbvMvbs75iL3Lu2FaaM2Wr3YoDnkZvUZqjGh3BeaOqOJH+loj
	 R5vMdeKXCBdlHt/IgtOXya9KUSXVSlgUC3mcs8ZS3Y67qnq0jU/G35HHXQ3r9QnmjD4Il
	 bjhobjD9FrhyJiUkkqfEGxeZr/2UWGBYZhgtHC28z9NCSdZR3l3syZ31b3Lk+tYgLAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180645;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lqGDjELeeLftBGjHYM15bHkuepd09re2e/ZDLK2rB9Y=;
	b=i5KOyN/k0VAZnX9vpY72l/UKyl5lK0vEFBqyxbyg/ppy+ShjMA3yK7oqZ0xVzYwOhiiu
	 UL5B40V2kKVJmmXt1ZWiL61Z2RaHQCsFKVe1MeRynJpywf4fiItxVLVo2tQmPFUTvoXjB
	 CG29dCGaRenF+GdeDzyKlAuZWZAe1hTc6S/UzJHnypkFKyy4k4fUyBL2QrVMeNU3pgZKE
	 n+9ExsScnS1meNzQkFqgF0zFDy4yXb+AelxzZkA3bV/ZfGO2IQEDzUBv5/bbfIagSN3m+
	 fHKwsqIOlaLLAQiUHRudpZrE4pys8ETTHrACNrJjSrrGTy1O/YkXxxuy7RrbFIOvRSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2iCNSdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91F2606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 16:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2iCNSdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFC751F0156E;
	Sun, 13 Dec 2026 16:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180645;
	bh=lqGDjELeeLftBGjHYM15bHkuepd09re2e/ZDLK2rB9Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=c2iCNSdWjO2ae52e1JuVfau07CxVerzk4c4V8TbkzA5ppwg/SRtU38kmbJegZxyxk
	 Cj3dxfRoRh8dvQWp785sV+nwpvRnEnmq7HeV9YPKTHfp++9hbT3eb+vKJnAQHjlWBz
	 AY2qO6/yIlq22UZlau7MQksVdGrFXnJ1/vY+eTdfIdbOPgYDEXaRpbuC1VUqRu2cKy
	 8nDaMyzSAnaXAoJB+9CXocb/5+h30WlJp9NExCMN7g8jDF28MMl8KkJ2qeGLc32urX
	 dbv0+7Wgpdw1jNq0aDR+nUzQPkq3FIX9im/DVENERanaBa/RK2Z2pZOXR3C8aCWDmX
	 AmzRz2NtLhkxA==
Message-ID: <sashiko-outbox-266989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] gpio: mlxbf2: Embed context save registers to
 prevent suspend NULL dereference
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-gpio@vger.kernel.org
In-Reply-To: <20261213164134.3360665-7-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
 <20261213164134.3360665-7-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 16:50:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: mlxbf2: unlocked ModeX in mlxbf2_gpio_suspend() and
  mlxbf2_gpio_resume()
--

commit 396e2b7740eb9751fe2a3a0faa80e837b9d2f513
Author: Lee Jones <lee@kernel.org>

gpio: mlxbf2: Embed context save registers to prevent suspend NULL derefere=
nce

This commit embeds struct mlxbf2_gpio_context_save_regs directly inside
struct mlxbf2_gpio_context and updates mlxbf2_gpio_suspend() and
mlxbf2_gpio_resume() to access csave_regs by value instead of through an
unallocated pointer.

> diff --git a/drivers/gpio/gpio-mlxbf2.c b/drivers/gpio/gpio-mlxbf2.c
> index c9e08a7c5ebaa..9c772ebf05144 100644
> --- a/drivers/gpio/gpio-mlxbf2.c
> +++ b/drivers/gpio/gpio-mlxbf2.c

[ ... ]

> @@ -440,10 +440,8 @@ static int mlxbf2_gpio_suspend(struct device *dev)
>  {
>  	struct mlxbf2_gpio_context *gs =3D dev_get_drvdata(dev);
> =20
> -	gs->csave_regs->gpio_mode0 =3D readl(gs->gpio_io +
> -		YU_GPIO_MODE0);
> -	gs->csave_regs->gpio_mode1 =3D readl(gs->gpio_io +
> -		YU_GPIO_MODE1);
> +	gs->csave_regs.gpio_mode0 =3D readl(gs->gpio_io + YU_GPIO_MODE0);
> +	gs->csave_regs.gpio_mode1 =3D readl(gs->gpio_io + YU_GPIO_MODE1);
> =20
>  	return 0;
>  }
> @@ -452,10 +450,8 @@ static int mlxbf2_gpio_resume(struct device *dev)
>  {
>  	struct mlxbf2_gpio_context *gs =3D dev_get_drvdata(dev);
> =20
> -	writel(gs->csave_regs->gpio_mode0, gs->gpio_io +
> -		YU_GPIO_MODE0);
> -	writel(gs->csave_regs->gpio_mode1, gs->gpio_io +
> -		YU_GPIO_MODE1);
> +	writel(gs->csave_regs.gpio_mode0, gs->gpio_io + YU_GPIO_MODE0);
> +	writel(gs->csave_regs.gpio_mode1, gs->gpio_io + YU_GPIO_MODE1);
> =20
>  	return 0;
>  }

[Severity: Medium]
Can mlxbf2_gpio_resume() restore YU_GPIO_MODE0 and YU_GPIO_MODE1 without
acquiring YU_ARM_GPIO_LOCK?

On BlueField-2, YU_GPIO_MODE0 and YU_GPIO_MODE1 are write-protected by
YU_ARM_GPIO_LOCK until mlxbf2_gpio_lock_acquire() enables writes. Writing
both registers directly fails to restore GPIO direction modes across
suspend/resume and skips the YU_LOCK_ACTIVE_BIT contention check.

Both callbacks also run under DEFINE_SIMPLE_DEV_PM_OPS() without holding
yu_arm_gpio_lock_param.lock or gs->chip.lock, so they can race with
concurrent direction updates on the same or a sibling YU GPIO block:

CPU0                                 CPU1
mlxbf2_gpio_suspend()                mlxbf2_gpio_direction_output()
                                       mlxbf2_gpio_lock_acquire()
                                       writel(..., YU_GPIO_MODE1_CLEAR)
  readl(YU_GPIO_MODE0)
  readl(YU_GPIO_MODE1)  <-- torn snapshot
                                       writel(..., YU_GPIO_MODE0_SET)
                                       mlxbf2_gpio_lock_release()

Similarly, mlxbf2_gpio_resume() can clobber or half-restore a concurrent
direction update. Taking yu_arm_gpio_lock_param.lock and gs->chip.lock in
mlxbf2_gpio_suspend(), and bracketing mlxbf2_gpio_resume() with
mlxbf2_gpio_lock_acquire() and mlxbf2_gpio_lock_release(), would fix both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213164134.3360=
665-1-lee@kernel.org?part=3D6
