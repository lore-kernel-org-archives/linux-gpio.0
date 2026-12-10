Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909172;
	b=AdruwXrgGWNRLOafCiUYAUzJ1DimvZEvuPt5djJylRBW9JrB5U0uV9OT73U8kHbnr8Gb
	 7np0fjcNiGRDX5DZSjXzsch2YzfGwBKTVBUp1G0+jbCOjzHAsMJy/mzTTNfDkzAQM6qKX
	 x+VvBssqlPcAtk0M0EikgBYdnTdxqCfkuTM5pZK5aLclMb8Fgkps2vcUiszcyRM8328Ds
	 N/hkf4K9h/5e1PZ2eRUC6umpJQgfPWJsMQ9TAhdJeGzhEBM/0hTvrTC3mXdzlIhqv6N4r
	 TYDNw62oR9tZRLrwsnT3eY0J+jT8Kx8ckSmDWBAw+uhZaxjXEQvXn9JPWCtiYwGp7OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909172;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aipfBDzU2a1/zm//R5gpJrVyPpfxyp2WW5vpZnIchuA=;
	b=u4VhmhmdWHFxOKE/E5Pp20gFo2qUOsAP/2NRC5OGk9aIWU9LdpqESI4IYO5FD2BfkAPe
	 UJggIB4Miu80Isk6OZW3P0akGCeyCE1EDnBdZoXV17KqzlYRRuO7su/Jo9SSqES+nzDMJ
	 fQdYPJQRSnK5Hp0sVlnvqkAo/R5R4TN23HZiZUa3NeppNbKR0rcllzQqxls67slRBwTeQ
	 ME0KCWeT1OPXjS7ROnOfx2EVLlBgKOkRND9gPt+glP6P1e98s+kE9Q974PssfT34Q1c9g
	 QiJH8ENDw1lHuhUBYShjVg20M+TC45zPNJt0djRXC0I4IVAvnNpjYIx8oLImx577xyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivC0HIz6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F25606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivC0HIz6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D50101F00936
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909171;
	bh=aipfBDzU2a1/zm//R5gpJrVyPpfxyp2WW5vpZnIchuA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ivC0HIz6QsgQ6RZQELoL7gotrZCm9AqXouGAA67yDTrat0m6UIddjT3SzwDxEbcyX
	 bn5V/jTXYyZ1mMZ1/NcuLn57y3cSfZRb2GE5DrAX8bo4Q9e6e1YiKVPENqXv5X3uGW
	 i9XnQPrvsc1/+L6xisz+suy56aam2YlV+taTd57pka9Mz8vXEdC0/yHOtc6c5fRsDV
	 YQ3cOgj3bvwO72RmExZau3jXNTEQjlC4JjQ4N40aadc58C/ItnM56aNEOJDrRf9RJG
	 MF3Kd9BdBQUFi/PSqlMbQdVcuZml3S+TnrjKY8L9mhM2SguEPGFfHyVXfMnJc2MVmE
	 SKtM50nXwL3oA==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so749016e87.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:26:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG/v7HtoEH3Vw1bZz87XeYybLk5qfzGURQ3dcenSfUPLBJ44sKAcpJJHqpFnA1Z+kRbGsVi7NpeTd+t@vger.kernel.org
X-Gm-Message-State: AB4q+uEn2S7kqbSo5qlmGXT06tv8KqdB0WSFb2gM3aZ9ubI2W3QmCevf
	Gy/x/XPouI0aaeh1MjK3cyKPI0f0myfEI4eO4tDjuBAZIZckb4cUjvi+8o06EWmWOs9HIIMGFQf
	DdNtEj6vkutQynHXH6SA0pZ2SJX/MDa8=
X-Received: by 2002:a05:6512:3e08:b0:5c1:53b5:92c9 with SMTP id
 2adb3069b0e04-5c3b4ba7beamr1739665e87.12.1796909170649; Thu, 10 Dec 2026
 05:26:10 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201145624.30092-1-vikrantyadav4802@gmail.com>
In-Reply-To: <20261201145624.30092-1-vikrantyadav4802@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:25:57 +0100
X-Gmail-Original-Message-ID: <CAD++jLmPLvJ6s8zf3GmOYdnKNzE9AAwtApkQ06q_KAReqaegiA@mail.gmail.com>
X-Gm-Features: Aa3M54oAL36vW91Hje3IWa_YN17BIqwv_bn7wV_znITHbwDnX-VgFOybDBC3YS8
Message-ID: <CAD++jLmPLvJ6s8zf3GmOYdnKNzE9AAwtApkQ06q_KAReqaegiA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: airoha: fix parent IRQ vs gpiochip registration order
To: Vikrant Yadav <vikrantyadav4802@gmail.com>
Cc: lorenzo@kernel.org, angelogioacchino.delregno@collabora.com, 
	benjamin.larsson@genexis.eu, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:56=E2=80=AFPM Vikrant Yadav <vikrantyadav4802@gmai=
l.com> wrote:

> The parent IRQ was requested before devm_gpiochip_add_data(). devm
> releases resources in reverse order, so on unbind gpiochip_remove()
> tore down the IRQ domain while the (shared) parent IRQ handler was
> still registered. A late interrupt could then call
> generic_handle_domain_irq() with a NULL domain.
>
> Register the gpiochip first and request the parent IRQ afterwards, so
> the IRQ is freed before the domain is removed.
>
> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>

Patch applied.

Yours,
Linus Walleij
