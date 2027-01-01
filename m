Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835509;
	b=jvteHGiRJWXYkH+dcN0QQ4kyV3cqjs16S0RdxkpnyBMmNwmPUEfS3HnDkjcHSupkVjug
	 kVPPQmn7iAanSks8H4t4OfzKAgeIz2kIIIHfYoUXK9RPjLO+hB8m+AqnDZ2Iq4v8cFr6D
	 AJjljlotjVAO01SwwNzXCV7G6OyDI4dO83DfOoUI2T/3ZL/jgtSIUeL+PfAqQrqfSc4Gx
	 aYk70bKimaiuoraynWoptqvg2ZS+jVQZymUu4il2AQJRjZ/nRD2YBDzzqH/Wq9/LdW4cj
	 4qRtyvsCt8VzM5kOaXU1HN37h0lsG7n6JDsKqiFjJyjI9s8WoRjXk0yYu55uAy9XgLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835509;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2qmttxsaLX96mIUcEBMRNBldT56nAjxOHwsovfZVdsI=;
	b=iWSZ1UlwC8poJ/n7eiFRiy8hJF/OFbEYVE1A1NcuNRE37Kg6VnbfAOdyxioO6pUV1P62
	 XJn5lkd2rJcYgQOf+IW6LdsCUEshst/LxRx6IfB51AReKLl2wffm7MG5glKVBu6MzXwas
	 fcROJb9Krssn9gczUjUHE8TYj/w4u6CIzrwFFSHWIPTMXPDTxa3TCqXBnAIb2PQLxhPnQ
	 SZ+onEirSNMvkqVWMcsAPJqQu38gWeD8ZTzorZPcTsnPHpiRxJjhIgZswCC4UUCCY6IPZ
	 fVgVua8uNkb+WQwtgPlBI8fWHuobP2l2EhjojwSTIbSAfiNp+V80ZesPabgDqCYqltg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBGopaM7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66220606A31F
	for <linux-gpio@vger.kernel.org>; Fri,  1 Jan 2027 20:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBGopaM7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D5CC1F000D8
	for <linux-gpio@vger.kernel.org>; Fri,  1 Jan 2027 20:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798835509;
	bh=2qmttxsaLX96mIUcEBMRNBldT56nAjxOHwsovfZVdsI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RBGopaM79P40mn36tWHbeJYEfEgJW3Px/o3hDX8MYjpY9P0DXRaWWLXiQ2LSrIUJx
	 ZGpf66D+pzN/SxktYukQaFX4bNG6o37/gT50aX/Ij05f0wAajP+QThueBEeHmMDbwG
	 1BqJT6zQBvtujXdk3ZxoMJvknJKi2lM/ITjCUDModA69v7PwRtafxapyQCGH7xrtWo
	 Ywb1aItOrwW61u5kxMifnCY9Qp/fAIBvDWLiwUqJMv39oUwhbAUHf6QsTtYED8bVsB
	 01DE4Z/LpMpGYhuGcShpC8iwAnQpSl+1BsPddtQNozAcD54SauZu78we0Gyd/ZvShL
	 gaEeOk9+607nA==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c5c022939aso6209367e87.3
        for <linux-gpio@vger.kernel.org>; Fri, 01 Jan 2027 12:31:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEKo58FeIEG628OWAK69DBrcWh4mnh2opCSfw0kVfx04LiXFKgg9Be+q/Yy7F06JxhDWnJSZJt+lSzW@vger.kernel.org
X-Gm-Message-State: AB4q+uEGZ7K/s8sQuWArCRzbzPJjVTrN9jeCuJfpxtOpaiYwdknRIU5a
	sUkQU3aEPDalwavlgqk6rwMU+DKdBbPvrxXwu6eZFt5NKPkQCkTt6VzOX8mw2f8njPhkgnfLSpf
	8cApSTMTD/Cp7vH8kGzVN4lKCqAOQgOU=
X-Received: by 2002:a05:6512:1310:b0:5c7:51e4:3be3 with SMTP id
 2adb3069b0e04-5c751e43d72mr2476092e87.44.1798835507776; Fri, 01 Jan 2027
 12:31:47 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229-gpio-f7188x-better-helper-v1-1-d200639c4dab@bootlin.com>
In-Reply-To: <20261229-gpio-f7188x-better-helper-v1-1-d200639c4dab@bootlin.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 1 Jan 2027 21:31:35 +0100
X-Gmail-Original-Message-ID: <CAD++jLmn9ioH34KWW7C26r3cbqjwt_w+-Zvg3UYwwaL93vcbbw@mail.gmail.com>
X-Gm-Features: Aa3M54qk65LCSRSN4R9w3e5OFAZIm8rUN9o-0-OUCgHAlun-hBlq8JOgAJaJuxw
Message-ID: <CAD++jLmn9ioH34KWW7C26r3cbqjwt_w+-Zvg3UYwwaL93vcbbw@mail.gmail.com>
Subject: Re: [PATCH] gpio: f7188x: simplify platform device registration
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 5:03=E2=80=AFPM Paul Louvel <paul.louvel@bootlin.co=
m> wrote:

> The driver performs manual platform device allocation, platform data
> copying, and registration in a private helper, duplicating what
> platform_device_register_data() already does.
>
> Use platform_device_register_data() and keep registration error handling
> in f7188x_gpio_init().
>
> Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>

Looks right to me:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
