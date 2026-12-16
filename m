Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412919;
	b=FS//cbuMiJPGH2DiCiAHbDQlTmY0zp9sUON45e0yRT4Ww6yhtjoYYYUIdNMMhyTIV+5y
	 TMg5gwRlqBY06CLmKtkxzpYcG1LQ8kADXQR5fGWrer+9+m1xIe2YyXQz7uBBQsRjLLQP6
	 IJS+eCbI7MM92R4bnLHbaZdQZaE0cM8zCLZCssheBA6ynnuIs88FFESyKmkJxg/otYdV4
	 MSnwUq3Vo2OXmb/rS4SrjLuS52nj8l5LtIs7uE1eP+sLuHAkx+hVmMMF95xSAtWZTOazR
	 a+3ITPgy96ldkIHU8cyyLmkkRe8MKLVVeuxDekz6DTKhHS9+L/8L9iEIrnac6tOoGcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412919;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CKZIdvHCH46PyEa6kiiKd3T6WHoYE+3SXcDazw0WHak=;
	b=oW80qTq9AL3Qlv9hEf3XtnjVfmt9imIVK9audPlOYnRxtSXGN709ZD5mPbFQ0zUrftjo
	 fY0/RdGfvG6Tv73ZSbDzhYdaLKEiAxvRSePyn9FqL+cVIHt58LIuhAdLi2qVAoOT0N/gV
	 yP1WBkf5OWLhAql50ivVOID+2wdo/A4mSnGBX7xfKdaO5joNsLFFcgaMnUnl9byKLoxnr
	 U5CHmmPi2d5Y7M9gS7oZYJj9wlQwwwdQegGf9aqAECvR8almfQzKnFZXFXTA52kxSLQMn
	 NRcqoUyOinF9uq2CiKiLngpoqpK4g7qTq9kCm+G51pBu5HH6qWQH3sGqHb55J2HqzCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3vXbkzw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F91606A320
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3vXbkzw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB1651F00936
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412918;
	bh=CKZIdvHCH46PyEa6kiiKd3T6WHoYE+3SXcDazw0WHak=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W3vXbkzwYjd8YP4uZffV4cIt1rfmFnA7xBJkBy+yrsv9/ezWLvPwvNiaww2d501HX
	 E5JVEufHZGGUMCRWGmBZmGFSDatvqs+q+yExmzPGxmt3Y2aXcqBF0tQSRQfPV54/bz
	 ex/wywM26IQzkRr1caLGJJABnPkxUpjEvNGj42/GB5pvKUHYCAJUoq6CPkupbQo2Vw
	 fCRSm6mjEum2JNE7b2FTw09ghsU0FZvYIZlTeZ4SwO6rL2TBu4/Kvr9fAo4O1U9Be0
	 Uu3ABVHYFEENuOk/0HPal2fvG+8beBh7ul3ZF39BBuiWdaqE1xTzkM46wh2NsVA6Ic
	 2FQD/iuPRVBAA==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so1079442e87.2
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:21:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG3lKrlp3qXKLJIBvSysWVde8LwnXCBki36muM+ynBbgU7KUQNqSYt+s3o0S+F1lFibH+AHo3dzvuLR@vger.kernel.org
X-Gm-Message-State: AB4q+uGNrc4TP6yFfRJ3wy6c8b3DEqkwXVha5hYWu8cGJ5ZwZ+tUupRD
	83uy31sPb0XPB2l3hiNBS+8Sqbsil+T/D39a2xDPMwRoZWx++J1CsKzR/mp6NU7BrFASbf/ci4I
	gg0/ChBJSbI9cVluB4htSRx4AbVluBlA=
X-Received: by 2002:a05:6512:a35c:b0:5c1:c192:906 with SMTP id
 2adb3069b0e04-5c54bc9a9e6mr439491e87.4.1797412917735; Wed, 16 Dec 2026
 01:21:57 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
 <20261216064457.101474-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216064457.101474-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:21:45 +0100
X-Gmail-Original-Message-ID: <CAD++jLmGoMbj-ULZe+pxzn2+=JycqR=8HMNz3+KMcjeW2p+HiA@mail.gmail.com>
X-Gm-Features: Aa3M54rEiowMVzbKIRTdtkMcuJ58t912Nl_I-8TM_VmWu7yXPMSMWmo64Wf7Cv4
Message-ID: <CAD++jLmGoMbj-ULZe+pxzn2+=JycqR=8HMNz3+KMcjeW2p+HiA@mail.gmail.com>
Subject: Re: [PATCH v2] gpio: uniphier: Use raw spinlock for register updates
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Kunihiko Hayashi <hayashi.kunihiko@socionext.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masahiro Yamada <yamada.masahiro@socionext.com>, 
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:45=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
> .irq_set_type(). These callbacks run with the IRQ descriptor raw spin
> lock held. uniphier_gpio_reg_update() then takes priv->lock with
> spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
> an invalid wait context.
>
> Protect register updates with a raw spinlock. The lock only protects
> short MMIO read-modify-write operations, so it is safe in atomic
> context. Use the scoped guard helper to keep the lock and unlock paired.
>
> This was found by static analysis; no runtime trace is available.
>
> Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver=
")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
