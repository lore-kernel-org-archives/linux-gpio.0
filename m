Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996611;
	b=F0u7fDmkP2zTQJUJ9S3JLX5mvkXh2lf0XnN1vsARdE9/bXcqEr+29slSQN08TxzoC29/
	 8n5jg0ioPELOllwO8Y9nvBEcF+3xAQs7W4kLC5+oJASqL9a6ooLwXjGrqDBKeZcoodEQ/
	 oJJvVqvnwrDkKhxm+lwQs7qbg11uVKIpf6EA2LcP9jOdBWlEfWASJQW6IWH8UQK5r9QYC
	 8l+NJvvyQwX9D3WLFUCENdLVc0lDW8NtNX0QBWkcTXTo9pVVRNSvHXgGReHvBnnCvvG/E
	 J2aMSS+rWrgnJnQIHpusWrxoxnI/4V7OTiN8ESg/Ybx9uZ1BKmLp3PaY6To/jtUQhQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996611;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d3Lp339xGUKiUgkMAnA6h/LaXCfzMMoAt3ITs8PoYTc=;
	b=XfUf0mKRT4HvVr7pOou909jgqQO4O14NioEB0/3HsWE91/mQlI5zogOK1Sdvtcvpc5eU
	 qs6W36tulrQmckLKbpGUNx6fiQpNmuvy2F9Oy4iE5MGaaX/wqbR2BKkY9vQjC4xJzz0ex
	 yXVRUrn/6EZ48s9+AdW2vVjsUjQ4zahicWc829LztP3W130Dkti67IKHVRUHto6WygYpV
	 n/DagNmX5YOfjKo8aTFcoI4nuFQdqGhuZ0cqF0wge/hrgJu3ePLW5W8aCZV6iD57BxCWV
	 +lG8PKzkXThWY0j+TtTa/3H+jfT6JKiFpCBkzTA42Gx91/6JtZPuXJvph7J0vZFwTcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZssZi3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208F3606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZssZi3B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F141B1F0093B
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996611;
	bh=d3Lp339xGUKiUgkMAnA6h/LaXCfzMMoAt3ITs8PoYTc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NZssZi3BSAOtakGcKLMm4yCuu+nmrBYB5XhJWfWCv/FmnBE0xkq71PRomdWO0jG8x
	 sOxYwlMG40n/MwZ30N0ybUPSgBhFaedyD7/OU87gXzzewC9zyiZsomqnaoJAzOIxji
	 8M6acOYIgWzWKJzABbXIlqTQRMx/7XOlV+0UlkV3Q4IqO0s0lWe5sttf5Jd84MipJQ
	 U7JJ7QzE0J4iuAfP1LE8t6g7dRjz5beCUXtGZ8Ch/AhHb2Wo7zR8Ic0jVcqG3n3Dnj
	 LJBENB66ncWCTWEQkiq8zrGsuZupO5UAYfZU6bAQOUwQHEdXLUzi7ch5ZrfGI9HKvp
	 f+0jK5pScGFSA==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b03e9a2e78so7957581fa.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 05:43:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGL6MvPKc1SH7LqAswVl9peidUoPmuBCdzo3b4D2lfRnBpuNlEfXHqRpdfsyQUth4OTtU9kQd0Lpyi/@vger.kernel.org
X-Gm-Message-State: AB4q+uFbc7Y+OXfsbLbp9Wb6AaxXpg/soZWuMwYLaPMnrsEhr3D7x48T
	6Hgkx/8hQd8yQXPEHwpyvowwrehAsqKul7SlD9dnaq1ao9sDNFYvvMKeJHjSe/sepclvyUE9Egc
	Mk6mzlRjGWpd5r/2Fc2rgRSNTklE+nUE=
X-Received: by 2002:a05:6512:3f10:b0:5c3:3b88:33bb with SMTP id
 2adb3069b0e04-5c505462068mr641057e87.4.1796996609747; Fri, 11 Dec 2026
 05:43:29 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205165253.4264-1-25031212351@stu.xidian.edu.cn>
 <sashiko-outbox-251752@kernel.org> <irx4ye4pabhmrqzmmaxoxugndrhpwnasc3zzjh2kvq567h5evb@ikhp25gr6vow>
In-Reply-To: <irx4ye4pabhmrqzmmaxoxugndrhpwnasc3zzjh2kvq567h5evb@ikhp25gr6vow>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:43:16 +0100
X-Gmail-Original-Message-ID: <CAD++jL=MyyecUGziGZ-Lm+pEb1TdQsbnE8qvpnM_hm4mFL_6Wg@mail.gmail.com>
X-Gm-Features: Aa3M54pe_1hmZ-r1U780jJ0jOThiBbQvlbaI8zHFEWxTbh54G7iClHVc4clbrOY
Message-ID: <CAD++jL=MyyecUGziGZ-Lm+pEb1TdQsbnE8qvpnM_hm4mFL_6Wg@mail.gmail.com>
Subject: Re: [PATCH] gpio: viperboard: implement .get_direction()
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, 
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:30=E2=80=AFAM Bartosz Golaszewski <brgl@kernel.o=
rg> wrote:
> On Sat, Dec 05, 2026 at 05:03:49PM +0000, sashiko-bot@kernel.org wrote:

> > [Severity: Medium]
> > Should the WARN_ON(!gc->get_direction) regression be fixed in gpiolib
> > instead of working around it in gpio-viperboard alone?
> >
> > Commit 471e998c0e31 ("gpiolib: remove redundant callback check") remove=
d
> > the !guard.gc->get_direction check in gpiod_get_direction() before call=
ing
> > gpiochip_get_direction(), exposing its WARN_ON(!gc->get_direction) to
> > normal callers such as sysfs direction_show().
> >
> > Because get_direction is optional, every other GPIO driver without it (=
for
> > example gpio-da9052 and gpio-vx855) still hits the warning.  Returning
> > -EOPNOTSUPP without WARN_ON in gpiochip_get_direction() fixes the core =
bug,
> > leaving this patch standalone without the Fixes: or Cc: stable trailers=
.
> >
>
> Sigh... Maybe it's time to accept the idea of reverting 471e998c0e31
> after all as it seems it's not possible to reliably provide
> .get_direction() for everyone. :(

I think in theory everyone should either implement it if they can
determine it from hardware, or just return what is indicated by
test_bit(GPIOD_FLAG_IS_OUT, &flags).

The one valid case I can think of where the driver actually cannot
return this is if the hardware has write-only direction registers.
Even hardware which is input-only or output-only can return
a constant.

Yours,
Linus Walleij
