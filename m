Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281029;
	b=bfLoxIBIdqOiEeE6WMOCnbAho63wb96IbsMYtHvuaNFtE4eTqeu5RZXK8O9T+3NjvVWJ
	 BnLlY7dtF6MSzx9PfWRKhrAM4YtbOgqHmem0i93pr0t1e/B9S/NreUdcrGWPGM8OTJ/F6
	 n2z6NRc//cx9ufjriHI40av6rmJDB3wUUJo6kA+5u+GtFPLvGLmwb6BReepoamAleYEVM
	 s6Aq7WscTQ94mZI0unVT0uIvoY3lOkGs4+Bn8VUc5V36IqezA34mBvq+W0gnVvo7OzRCC
	 Y8xXqsOfJbTt0AMlK56Q6Thwx3SX32Fv5t5pWtz3qGni0hnUS8sMQSa9OBJARkGllXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281029;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oIRO5YWhFNXf/Iif2Yp/RmT636FkpiJ353LO5mSZJfg=;
	b=U8MhnGWRSR1l67GHQ1J6GK0TqIj496/1nymUyEGX0nL8/QKC7w0/uSB3W7AZdNRBnJHO
	 aP2Cp3Zwvs3o4YR3wiesWYvAoD8UGfpvOs81kmDAY83WgSEw9gkLpDAdzf53X6YqSbxzO
	 jDDrmkbpoq0uaH9uMxO95Kb647fnvlZu07QPVLPTVn8khye8UzrWh3rzxOLZlEfoGBW0r
	 nWfvljoxbZgVnqacfZt3ecQmDb9Hjdd5Tx7UxDN4KXyMbYfrcIlpHu0d0n4Le69f9Lvqo
	 eHKdiRpgjjebHMm0+LFNWhpMWGd90CYM5Mmy06QDwFwTbv3skh8ibyo2/uXSXuX9tpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtMJbGHL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC19606A321
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtMJbGHL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856B41F0156E
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281029;
	bh=oIRO5YWhFNXf/Iif2Yp/RmT636FkpiJ353LO5mSZJfg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YtMJbGHLDAfv0XRgtSwYAd3whzL2bvLQ2Tx8qlXGsegdUHlGoSpf4oufeNQjZTOw2
	 KqyT8fJFn0LZEn9+NyKCcEx4TuqyUV7ry1rdsyu+/IiF/QfOxNAH2PydKhupemBJrh
	 pwjZYWQupDualPb4Zjyu5WNAdpVMV1gpargDqLvNCijl4G1u6zb+tj1xp2KRSRGfs4
	 l1rQ674NpuNXXD6ieqPehouRW/U9Tfuyk2GmXzP1f+EC1DPpjVu16T+Fhsotu7feav
	 ym6daf42HB5jTBeSCIxgX1SwUx94YON+z1v4rYjFpDDRjy2qgwGYixeuuZYqHT+aS1
	 R6wci+aYF0djw==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so4058159e87.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 12:43:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGVhJs/iH/+jRZwOb/0YFA8idmFSdG0dZFYoqG2tiQpw8yUBipquCTG/LLCIE4TUJVULUraESM/0NaH@vger.kernel.org
X-Gm-Message-State: AB4q+uFMYceEK3i1jf75xshPhNRvmIPzI5BRg37nripcR1ILp0V1I/Y1
	CDpeN482kmHfNXubdFtsFZbB3ijB+kik1t6I/gvaOciTqCfRSug2zA3+SdESn1Msa8SipBSm2Wk
	w6chNeD5W9dIf/15QKoFATeZLhZBn2Mk=
X-Received: by 2002:a05:6512:1192:b0:5c3:384d:e2c4 with SMTP id
 2adb3069b0e04-5c5189d8f2fmr1989787e87.61.1797281028306; Mon, 14 Dec 2026
 12:43:48 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213093103.176418-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261213093103.176418-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:43:35 +0100
X-Gmail-Original-Message-ID: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
X-Gm-Features: Aa3M54qCRp2G05fI0uQCmnLuO35LZbCDbYt5d_AWtFrChGk1opK7kgW5aWeOh9U
Message-ID: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
Subject: Re: [PATCH] gpio: uniphier: Use raw spinlock for register updates
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: brgl@kernel.org, hayashi.kunihiko@socionext.com, mhiramat@kernel.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	yamada.masahiro@socionext.com, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi ShanShan,

thanks for your patch!

On Sun, Dec 13, 2026 at 10:31=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
> .irq_set_type(). These callbacks run with the IRQ descriptor raw spin
> lock held. uniphier_gpio_reg_update() then takes priv->lock with
> spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
> an invalid wait context.
>
> Protect register updates with a raw spinlock. The lock only protects
> short MMIO read-modify-write operations, so it is safe in atomic
> context.

Makes sense.

> Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver=
")
>
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Weird newline?

> @@ -62,12 +62,12 @@ static void uniphier_gpio_reg_update(struct uniphier_=
gpio_priv *priv,
>         unsigned long flags;
>         u32 tmp;
>
> -       spin_lock_irqsave(&priv->lock, flags);
> +       raw_spin_lock_irqsave(&priv->lock, flags);
>         tmp =3D readl(priv->regs + reg);
>         tmp &=3D ~mask;
>         tmp |=3D mask & val;
>         writel(tmp, priv->regs + reg);
> -       spin_unlock_irqrestore(&priv->lock, flags);
> +       raw_spin_unlock_irqrestore(&priv->lock, flags);
>  }

Take this opportunity to convert this to a
guard(raw_spinlock_irqsave)(&priv->lock);
using <linux/cleanup.h>.

Yours,
Linus Walleij
