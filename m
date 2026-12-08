Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741887;
	b=4aCCiucjjJk0++3pzHeLvNGi30v+Ft5/chr95KyYE+otcVfyD5Mh/vKi+RiSmrpRiLwi
	 UGVgvzX2OrLT7sAKt1f8LO1pjZBMBaQw6xh7PzAHjLc87s2zeoKyjMEKe7mSq/6taGXMX
	 fnCT32I4YynEmS8p2Li2KzkWwZkG2mVqsub4UQpQxpRmoKsbM6aoxtk4imHamhC65lXFo
	 6V6IUSPFQwlEvLwIxfNIQm9KV2I8jYoBTP+o+qgFNrqeQk4w41S8cndo9FKdbqYmJPzmU
	 M2+96hZUWdK45b4DWGvyBgmJh1PhUVSR6SyD7fz38yL+DdnMtbjjAIzfDbhtizwVJqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741887;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GOr0qXMnJ2vcFtV4BYPFAX9rWYL5Ct57X7Tgn9fyzXM=;
	b=ec/Sm5n+1LJJ/jhfphL8AEBJDNQto1x+qd9SYjDzlr6gVQgkB3DYhC9YOr6BAFCdWBmQ
	 tqjFs+o5A+2ZMf0bm/Z4LxLPTf69rDEMnA0fzTquISzsW52EWGo/WfOUslPbRUFR3VXT/
	 qpan/sCI7NMuGy0Z+S7irxlVSsEuLttresKV8/6Q9WYJlBlCCwcC6WxLYDs9oGFcwfhSS
	 ooUBG2W8ZDxBKxFxI68JcgXJb6sFji8tceK+jhLNJ+Q1hd/muscn+D7s+zqsCYEy9wTWo
	 KY49SA4yppSa6jzRrqIaSU2yaEyuHosgp7CCuNQeaaxr8JkWgULVkmypZxm5M6i3bog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfB4mPJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6910E606A32D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 14:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfB4mPJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C8D1F00A04;
	Tue,  8 Dec 2026 14:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741887;
	bh=GOr0qXMnJ2vcFtV4BYPFAX9rWYL5Ct57X7Tgn9fyzXM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CfB4mPJeGNRmZ8tq6dtMSirHjj2uutUn5ybFgYnkqWPrrggSt/RBnFvn9deHZ+odW
	 fUhKTl9oKIi/IMrSH/kb9ctIFrITowI+hqA+pnABcTvVq1m49MsQpx0ABPMANiI7gi
	 ds6L51vVGinMHcG6TUkIhrdpnqqPczmSwcY+RXmWPZERAuZmD8JmcoGmlDBDJPymZH
	 wBXfjHIcHMztfbx2lLDrPjpEytoq52uKfM7yrdybgk/yhotlnl8hEaYTrHWUPs3AxA
	 GHyLxAhbkkD0w2GPea+wJpnvcIj2D3gm4XZoLvWahM+u0pmY5KtXBYVNJn1TRHbtul
	 GuJDLmN9AudCw==
Message-ID: <sashiko-outbox-256817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] gpio: mlxbf2: Embed context save registers to
 prevent suspend NULL dereference
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-gpio@vger.kernel.org
In-Reply-To: <20261208143729.732005-7-lee@kernel.org>
References: <20261208143729.732005-1-lee@kernel.org>
 <20261208143729.732005-7-lee@kernel.org>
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
Date: Tue, 08 Dec 2026 14:58:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: mlxbf2: unlocked MODE0/MODE1 reads in
  mlxbf2_gpio_suspend()
--

commit 1747b005d4e0d695bce48a9c3dfbda3a58e4b6c1
Author: Lee Jones <lee@kernel.org>

gpio: mlxbf2: Embed context save registers to prevent suspend NULL derefere=
nce

This commit embeds struct mlxbf2_gpio_context_save_regs directly inside
struct mlxbf2_gpio_context instead of using an unallocated pointer, and
updates mlxbf2_gpio_suspend() and mlxbf2_gpio_resume() to access it directl=
y.

> diff --git a/drivers/gpio/gpio-mlxbf2.c b/drivers/gpio/gpio-mlxbf2.c
> index c9e08a7c5ebaa..9c772ebf05144 100644
> --- a/drivers/gpio/gpio-mlxbf2.c
> +++ b/drivers/gpio/gpio-mlxbf2.c
[ ... ]
> @@ -440,10 +440,8 @@ static int mlxbf2_gpio_suspend(struct device *dev)
>  {
>  	struct mlxbf2_gpio_context *gs =3D dev_get_drvdata(dev);
>
> -	gs->csave_regs->gpio_mode0 =3D readl(gs->gpio_io +
> -		YU_GPIO_MODE0);
> -	gs->csave_regs->gpio_mode1 =3D readl(gs->gpio_io +
> -		YU_GPIO_MODE1);
> +	gs->csave_regs.gpio_mode0 =3D readl(gs->gpio_io + YU_GPIO_MODE0);
> +	gs->csave_regs.gpio_mode1 =3D readl(gs->gpio_io + YU_GPIO_MODE1);
>
>  	return 0;
>  }

[Severity: Medium]
Can mlxbf2_gpio_suspend() save a torn YU_GPIO_MODE0/YU_GPIO_MODE1 pair here?

mlxbf2_gpio_direction_input() and mlxbf2_gpio_direction_output() update the=
se
registers in separate writes under gs->chip.lock via
mlxbf2_gpio_lock_acquire(), while mlxbf2_gpio_suspend() reads them unlocked.

Because mlxbf2_gpio_driver uses DEFINE_SIMPLE_DEV_PM_OPS(), suspend runs
during dpm_suspend() while unfreezable workqueues and async suspend callbac=
ks
can still change pin direction (for example via
acpi_gpio_adr_space_handler()).

For a pin starting in {mode1, mode0} =3D {1, 1} (open-source):

CPU0                             CPU1
mlxbf2_gpio_suspend()            mlxbf2_gpio_direction_input()
  readl(YU_GPIO_MODE0) /* 1 */     mlxbf2_gpio_lock_acquire()
                                   writel(..., YU_GPIO_MODE0_CLEAR)
                                   writel(..., YU_GPIO_MODE1_CLEAR)
  readl(YU_GPIO_MODE1) /* 0 */     mlxbf2_gpio_lock_release()
    <-- torn snapshot {0, 1}

mlxbf2_gpio_resume() would then restore {0, 1} (full-drive output) instead =
of
either the old or new pad mode.  Taking gs->chip.lock with
guard(gpio_generic_lock_irqsave)(&gs->chip) around the two reads would
prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208143729.7320=
05-1-lee@kernel.org?part=3D6
