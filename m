Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999657;
	b=KjQ3dE+zBlGVdYvWyOz38GAtSVGxOm/jdWsvBOODOAtM3pWSLh5KQc7XQ11nWU132f3n
	 jM61eZDQ7pd7wEeE2ht32HGu3oestL7vJjFef9QCirPTvYGMQIvOv2ajKLeZBM9XrGrbS
	 q+PNEur/hvxoqvHhfYabY0xpsLArsxOXV/QRbK7EvnWYWYGoKbCF3HRi4ChPGtPeidjsL
	 z9WPJd/kMJOViTJ+BMj4MGyQz6btiijE+8CT4sctpmDHLbotLCxDZIjKtMMCpQ2GDkqnf
	 fCKkNX1/V1jpa9fsIlAzrCR4nCj6FQ+47H0LN8BsU1WSEbC5JgldOeuHZIoZChPYOXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999657;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WN1VzRrkiwPXyhXfeScOK2qXTVxz/xFw3EWw+RId7R8=;
	b=Ig91QS4oDtHU3RxAUMAgjzoN3hnJecW/TPqLM9JDdUwXgFUbkG75JKBLYVPkFl04kJGV
	 rt7xCkG6gLRjR3RUPWuXNPrdUdvqqnmq6iiIDcd8tOjIZYrnXgbM95IVYEqzBHMwPylK5
	 d0FYDZkL96lWjNnH4A9JRqHid8O3l4cPXKIRIxs+vXCrd0zn+zxuNsGCIrh5wDlxn7yMs
	 fhERAK5KPqkz7YiQiw0j0soYQf5rnxptLuvRCnSHLRIbXPxSoaZ9JZyYEcDioCV70YOWn
	 eEorMbwkFjv8w7D03MyfF0T5bWv0yvlkK83ipRihMNbOw1rl0u+13AIhRribXRJbbzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXNKViN7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FA9606A335
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXNKViN7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4FC81F01563
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999657;
	bh=WN1VzRrkiwPXyhXfeScOK2qXTVxz/xFw3EWw+RId7R8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oXNKViN7HdMMYTWVJslpJ0Jr/8PhqBV1sCYVr4z3zodVA2rfZ/wwGqokPgXKIR5Bm
	 +/4dX5OjpzdVXNGLFfzteZzxu6LN/4yAnAgdpI4Br8Dlov/jPpDdItFN2uDWgOgdsU
	 j1p3f94A29eSPwtG1wu/spBTfwuTqre0EXQ9/pBFaJ30n62EjEueTnFYU/K0DYT+zu
	 8NUCXN/0BJFoTP7+gwaEWlnCI38VGWVEAZLg4rOtucjfzNp1vLoXaGgZJDRQpSTsQn
	 MHQX2FFcu6SmMpfeTFX1+OPYp4zyQ9aCKVzt9W7OgoLfgEu4QwpSl0IYCiMsSx5rsE
	 6kf3Azc6z24vg==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so781845e87.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:34:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERUu4sXesHCSC+LjsNI86JiTwcGio7V8LTUl/O3zl7Qzn9JdZmsmOXmkkii4moFmJ6MUznp1tKw7oI@vger.kernel.org
X-Gm-Message-State: AB4q+uFx3AnKX+wsUcM9heKeJVR6MCyujhKcmfvBMcch9cPCuLnxyBbe
	JS8puhEB78ocu/LBraHAKvW9D98VS7+MyPh4f3SCFHiSSCHpLcxzNz0EFyhbuuenaksWtpK4sA0
	ljFs/8HirSVg6+zy5HcvTm19tMIokHeM=
X-Received: by 2002:a05:6512:b07:b0:5c3:a38e:cafb with SMTP id
 2adb3069b0e04-5c50a86d893mr341065e87.40.1796999656562; Fri, 11 Dec 2026
 06:34:16 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210185707.1506443-1-flavra@baylibre.com>
In-Reply-To: <20261210185707.1506443-1-flavra@baylibre.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:34:04 +0100
X-Gmail-Original-Message-ID: <CAD++jL=B25=Cqp=qTGT7cLC0=aJFBv--43XfPdBEjhUrnqaRFA@mail.gmail.com>
X-Gm-Features: Aa3M54pBjfPudsS4EP8Wuv0soPJZowg2qBDwO7QXHNwNRyGn-CJCSPptC-kvtYI
Message-ID: <CAD++jL=B25=Cqp=qTGT7cLC0=aJFBv--43XfPdBEjhUrnqaRFA@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: mcp23s08: Protect temporary masking from
 concurrent enable/disable
To: Francesco Lavra <flavra@baylibre.com>
Cc: Dmitry Mastykin <mastichi@gmail.com>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 7:57=E2=80=AFPM Francesco Lavra <flavra@baylibre.co=
m> wrote:

> In mcp23s08_irq(), the code that restores the set of enabled interrupts
> after temporary masking can potentially use a stale GPINTEN snapshot.
> Although the save/mask and restore each happen under mcp->lock, the handl=
er
> releases that mutex before calling the nested handlers and reacquires it
> afterwards. During this unlocked interval, an IRQ mask or unmask operatio=
n
> can acquire the same mutex and change GPINTEN. Writing the original gpint=
en
> here then overwrites that change.
> Add a `irq_enable` field to struct mcp23s08, and always use this field
> under mcp->lock when modifying the hardware mask; in mcp23s08_irq(), remo=
ve
> the gpinten local variable which is made redundant by mcp->irq_enable.
>
> Fixes: 7b0671b97f08 ("pinctrl: mcp23s08: Get rid of spurious level interr=
upts")
> Signed-off-by: Francesco Lavra <flavra@baylibre.com>

Patch applied as nonurgent fix. I see no documentation that this is a regre=
ssion
so it goes into v7.5.

Yours,
Linus Walleij
