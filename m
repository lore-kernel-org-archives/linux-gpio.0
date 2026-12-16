Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408241;
	b=qj42cNpSk43vsCaJmykOP81vqX4lEzebndJOpmaeDgad33snA+BnqTHJvrU+3m4x0Bme
	 IA0DgnG4vEROtaCaMoM6E9E68mxCLzd5n01LJm54vm9ctlTGNEYkOMAZeCmLbfOS+03df
	 JQFWvIl77n9rwgCGvOM3nVIBPryrGje/pXeJGDytN1LvrFY2JJyWLn/vRlC1aPP0dGeAQ
	 J1ukSgc3oUQHaZwauZv14ELszDylTDfRF4tuug6fLxTYqMmC4OHnH4mRMknJMdKQ0Fgrf
	 Q/IwgQbhKpxMpdna0F3zloxIXpVjQLdZcF7BSB2AIoSkTjr5K5BgDSgVD5D26yXQr1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408241;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=syFFlGXI6pMAMOmjJNHo68u3Arun9zzjOkKWXhW8u7I=;
	b=wKJPXBHKiXag1qzVzu9q3LsyTuOj8ZbmDMjpDieOdxMi+SuehCLOkvOS83gPgXUyUSeK
	 3U381WsUc5JF8pTJ3q6zdfywMZmJRQ5SHGL9YmahyhbYTnq+A0XI6YVlv3S9X5TQaCeT9
	 kT264MEhdrXw2Wt1Lvx/bKbxEAsw1RCBtnKVrq0ineuv/CbBMmO1TuKgyGHv/DNeqHXzs
	 o5LGQFc/bPl7YWiK7mupo5PBVE7K78NsRu8tR7E/yV6T5v8TORUuCo+zaKV4tqzNSB3yd
	 s8NWUFht3FyQT4k4Z8/pIuwvl1HqcP68R6cqQn1LDd0Wpz7sAuOxTM4+DUxze/QRNPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxHdILbJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0290160A2602
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxHdILbJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C40331F02803
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408240;
	bh=syFFlGXI6pMAMOmjJNHo68u3Arun9zzjOkKWXhW8u7I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oxHdILbJErGK3b6drNxQmwJg4KUjU0hfq3I8WFvst4cZ1xkKjoMgnV0cXUIynmhSU
	 eIuQlJQyDKi0w1YWzK62OlANj82xUIp4e5VzUwOqjmUM5fxi0nloq3XGbSkUKUw0X0
	 e+WutreZJ/o30VhPvmow6S2H7c//ySf7/Ttsfpd7yQ1qTM9ROpOIAZsMPSkuSV0+Pk
	 Z9xhmUh+6869AwOzaW/I+VU5U4mP348Qjb71Mmcz+kP5au7TJJxfc5kpxZa1eDkyeJ
	 3bLw8hwt8Nstsl9KahbFkoRXlJ0AdOOiBEmx1gegNfpHdfOCALVQ4ScsYccCi0Jax1
	 OAMaBFoKx0MaA==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so1514492e87.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 00:04:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFO2mEn1zK0Ttb3BcTe1zkk8mr9l93Gx3DNH3g5hE95kieE+5BhSq72+Mifuu0So2XNmHJZwwNSi46T@vger.kernel.org
X-Gm-Message-State: AB4q+uH7fDfIBdJTUNnBAhNp/CGy9aHgEs3NHGkKKCBCZodFhoPT3a+c
	7h4mbge9qtNmvppTeZlWEBx+gytEdvxs0yQPDIy4MNVWjtyqvrNwWsalzZxSo9d/zKLt8Uk1JLs
	p4YjACfOFscKpPr0TyIDsdXTEWiwzEmc=
X-Received: by 2002:a05:6512:2206:b0:5c3:a346:280a with SMTP id
 2adb3069b0e04-5c54bfe9b3amr576398e87.54.1797408239568; Wed, 16 Dec 2026
 00:03:59 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212104401.284051-1-maxin.john@gmail.com>
In-Reply-To: <20261212104401.284051-1-maxin.john@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:03:46 +0100
X-Gmail-Original-Message-ID: <CAD++jLnewuPBX+fHiCk6B93NWYeigGzPb=dk1K9Z7ykdCkwXjA@mail.gmail.com>
X-Gm-Features: Aa3M54qkOizOf9dKk-ZFEkZ7by7x8zsoQXMIIb78-Vx8xOUT2509jr1nrZZ2uss
Message-ID: <CAD++jLnewuPBX+fHiCk6B93NWYeigGzPb=dk1K9Z7ykdCkwXjA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunplus: use for_each_hwgpio()
To: "Maxin B. John" <maxin.john@gmail.com>
Cc: Dvorkin Dmitry <dvorkin@tibbo.com>, Wells Lu <wellslutw@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 11:44=E2=80=AFAM Maxin B. John <maxin.john@gmail.co=
m> wrote:

> Replace the hand-rolled loop in sppctl_gpio_dbg_show() with
> for_each_hwgpio(), which handles duplicating and freeing line labels
> across iterations. Drop the now-unused <linux/cleanup.h> include.
>
> This relies on commit 78fe71a32cce ("gpiolib: fix kfree() of an error
> pointer in for_each_hwgpio_in_range()") to avoid freeing an error
> pointer on error paths.
>
> Signed-off-by: Maxin B. John <maxin.john@gmail.com>

Patch applied.

Yours,
Linus Walleij
