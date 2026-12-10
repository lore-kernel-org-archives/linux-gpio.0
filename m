Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938085;
	b=fjRSLtLNUwz5NETXy3fb6vmu/mzTfFgF7X0OVyx+58vT0GNIO+WXdhTwZDo4VAnycX/E
	 723VT6r1uGtDyFBKbydpyPHg6E8x3Okf4AvzTgWqSPOPmd8OIOuSpGEhr5drd1+NFjeXf
	 7XPjvJbOb8oPfQg9Loqf+Ti4jp1A+Qq/OEvfC5iDSVAy9No8+uupLO3kxKCLyXpMQ02oC
	 J/+TvpkwjQ9v75J9ymidbxT5is+GmzBEL6IriE0yFFhxLytrNxqDLfUBCG9saVWTszOFQ
	 EVYqe4+vVmdslqEg17agTVlucQr8NYRX8qfM5iRYYaMi0bATLL2xzDET7fciyOZ7BFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938085;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rH+zNz0oWGptKIt6+rcPngAKT6WuTIacrpqzLb52MX0=;
	b=ePCQb3xp09EvWccIXJKKYKT4xbduCNsaAvp+ilWbZIVDSL0rzGB7cCDohrQeyKRQBrXY
	 sDRZ7yhW+dJg9Ujgcs41e9SusiDA245y2Cjc3WYo0H/n6hUJBYUCTGGykswx/3PJ80uXD
	 g8JpUqcH3f29U7s+psHcI5dbfBmr5lpwcIHWo4nRThBINKVyMEd/pZfmeOylbEMCLl4Hx
	 uijaq9eUJjmGe4zCXqU87+BFKRibWRz6kIlJDFezykS9fX8JsoOsR1TGpZM3J1M1NQueq
	 iSAHxR8xAzb2DKfjxow+TaBkS1KyOZGu0deXgwOHj4T5EE9ybor4K+/hIOwr43xMYEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3RvJFLb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DC4606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 21:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3RvJFLb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E58171F0092B
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 21:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938084;
	bh=rH+zNz0oWGptKIt6+rcPngAKT6WuTIacrpqzLb52MX0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K3RvJFLbB5/BYMhh9yidfLDL/4kcx+oJyD7GRlwMRlyHaQlh5ArFuV2yGywRxtNmh
	 5B5bSlbxGesU/p+Za1hkQmE/0Yxku4Ek7Zd8d1lR0UZhg9a7aGIKuDyTg3ghdk/KLa
	 gSDvj2sORncEVBRR+jcjx0TtNzZYNXhMaVWd9yvCbi3Fwx/bir1GUX0ps02udh9Lj5
	 vyQgBFfsESGpZTIC1aSIXqRaRUytro0Icxbsma018rYwWXVsP+cDGLXjbJQwX036X6
	 1jaFi4VtDpVhxnAmD9UXFY2zDm06hJqNUNubXhI81Ck1/HbjjMRKdL8YxofoT0uHwR
	 AWEFo19uqnMlg==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso2448131fa.2
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:28:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH1u09Ww/CVt9nqvzzUeROwar1TsQZM8wXxrCrHxZvLcfEnPBcGeynkUScTXdPEpsPUnxz7oWtMFAQn@vger.kernel.org
X-Gm-Message-State: AB4q+uERHPSA+9LbUmo3d5D8RXqIxL3BStQsUQucNW2YsxnNgjP5v2Ku
	qdYxkwZZMnyPYzs7lEFMquQH6nforh22sJXpE9K2YgnW4DRXVuRnE3s1e6PiwNHae0RNFlRfJDn
	Ke/lMRGQ7rovwbiJkTJzWbBTvYXqg6XA=
X-Received: by 2002:ac2:4c4e:0:b0:5bf:b5a1:3c09 with SMTP id
 2adb3069b0e04-5c505500999mr102822e87.31.1796938083709; Thu, 10 Dec 2026
 13:28:03 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208143729.732005-1-lee@kernel.org> <20261208143729.732005-9-lee@kernel.org>
In-Reply-To: <20261208143729.732005-9-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:27:51 +0100
X-Gmail-Original-Message-ID: <CAD++jLkob-mKXivB5n35QueCFVaFg3dZ2kSAyLkq2CrO4FN6Pg@mail.gmail.com>
X-Gm-Features: Aa3M54oW7qccA1n2nefD5bgJZpyXsLIvc04hwzAecHSFVTGmBsyuYKXQoWjsQHI
Message-ID: <CAD++jLkob-mKXivB5n35QueCFVaFg3dZ2kSAyLkq2CrO4FN6Pg@mail.gmail.com>
Subject: Re: [PATCH v2 8/9] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Mary Strodl <mstrodl@csh.rit.edu>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:38=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> gpio_mpsse_set_bank() and gpio_mpsse_get_bank() pass stack-allocated
> buffers to mpsse_write(), which hands them directly to usb_bulk_msg().
> Performing USB DMA from the kernel stack triggers warnings and transfer
> failures under CONFIG_VMAP_STACK.
>
> Duplicate the caller buffer with kmemdup() in mpsse_write() so
> usb_bulk_msg() always receives a DMA-safe heap buffer.
>
> Fixes: c46a74ff05c0 ("gpio: add support for FTDI's MPSSE as GPIO")
> Closes: https://sashiko.dev/#/bug/linux-0aa65a1f-4c07-4943-92c9-c25c317b1=
625
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
