Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994554;
	b=vSfmT3/nBGKFLoucgCifv9aJ+mP6h6FsSXy1IQ2OF/N2bVMc/XMGS3xOiYx1trOHnlzB
	 WvaLuXAkDJZ71PjwECj2lFoznw4o2pD18C3Eex8sXOw8ymbpcPSicWgry8698fZmoMIuY
	 lywzdw/IuFVdDWWlXLZWI3Ae86VE8ILYB52Xdms6aGfWfT/exaMyo0IazyRgY6zF8KMVX
	 xL7q/Y+NZcyUw787J3z/BSKm5WNXZ0oBj4Gb0rFzENlmprcEfVRk9NQwMhdnVEBUXTcrQ
	 /KgxMHztyd1Nb+TDOG4+MdnOMDkJi9mJdSukL6fIGvGeTCmp+MZUNUZOO5AzTjepxvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994554;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e1Uc0dWnIrcuxuSQ6jQgGLvD601e31Bdj5j1EnEjJMc=;
	b=rKIPrlMV1lXSKTKIoy1YPTSyZ3U7T+1qlYJQe/jz8GLCXhYVNDvBAUoTc0OjCWxTCeyf
	 oY0gPphw61mfv9PAxtXoFPH4lH6Oe4AgMh3gfdLJPqTKcMJ85QLw5RJHboBBIcnrFHCJf
	 vVS3f6jTMyb57AINlIke1C3KNaEUCnwbrfqg1OzpQQ/jf5sttScSnnsAMaiVswVTqBY/N
	 cBIg8MQViIAyDOxvyiPEebMeAdjRhIarfU5X+alaAz/aR7/Ucp/T0oJrbSHh2UwHCM0+G
	 p006LEIibOihqdnYgRfB1bOgjlBeYZK2TkSt4YNxXwVNTkv4X/DuCiiE6hOW9r194LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hOdRsZ/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FC8606A325
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOdRsZ/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EB341F0093B
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994554;
	bh=e1Uc0dWnIrcuxuSQ6jQgGLvD601e31Bdj5j1EnEjJMc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hOdRsZ/xPGdOwIKFGGr9msxwiNivXfmg3tiVwKE0kdIfaO+uFs8JTU03fupMYS1PL
	 QiCJRgN6tgAwqtIStZlc5G6NX4djRzYmbscBvGVkXFhUwHWhzdEryqkNDS68F38V+3
	 85Hw8xwMztBK8jBKvJy+Z+maHfp5cEnzZu6gxFzKbMfjlKTzG4Ofx/oXT1Y/SEjeVv
	 UNM3O/IYyeQkhWkgKHCs3rLnxu4bUFrCtUIMMZ3Qo9S98AbLQqHriWMSQidPF5o0Qq
	 7D8cBmY5pLi8KMxVUXz4jKA2TkFA1xd7xzA6z2rHoBQW1TgQ8yRKwA1byeeBjPUTBj
	 DxC4ITwmOOaVQ==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso617282e87.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 05:09:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGjVfqWi10EvNobSlA/4lQv0FMiq5zs8GqF4oPqN0ZLGvOQ1MXWQ2Uy4lG3/yxqFpVU2xq1KGNDE/QL@vger.kernel.org
X-Gm-Message-State: AB4q+uHNNEkryih/x/7A7nWOmaD4qYUFt7eWI7UmAAzu/IC+owy3eZ3H
	4EZgcvVeSs4Bag98e97jLaVP/lgojXxstS7y7201zPTKoQhO2BZrQmIA/bQkXBOuOw6M9NJ5tOl
	DLT4U6amUZaCIU/k6S6Gqyr2AMeZf8lE=
X-Received: by 2002:a05:6512:2255:b0:5be:536e:cfbc with SMTP id
 2adb3069b0e04-5c505515e99mr662564e87.17.1796994553466; Fri, 11 Dec 2026
 05:09:13 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205114659.1111076-1-wens@kernel.org>
In-Reply-To: <20261205114659.1111076-1-wens@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:08:59 +0100
X-Gmail-Original-Message-ID: <CAD++jLkYqdWS1zN2n-g-GWjCG2yzhbVdTP=jjWP=AtOCeFyJjg@mail.gmail.com>
X-Gm-Features: Aa3M54qVfjiBWDqXjHF9dHi6xNsLVCustb6hNXRrh9aJuvcsqQWPHzMsMpxDAXA
Message-ID: <CAD++jLkYqdWS1zN2n-g-GWjCG2yzhbVdTP=jjWP=AtOCeFyJjg@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: sunxi: Implement function_is_gpio
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Paul Kocialkowski <paulk@sys-base.io>, Jernej Skrabec <jernej@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	Andre Przywara <andre.przywara@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:47=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wrot=
e:

> From: Paul Kocialkowski <paulk@sys-base.io>
>
> The function_is_gpio pinmux op allows the core to find out whether a
> GPIO can be safely requested from a pinctrl property and requested as a
> GPIO at the same time.
>
> This is especially useful to request a GPIO with a particular drive
> strength, which would otherwise not be possible on strict sunxi pin
> controllers.
>
> Match the "gpio_in" and "gpio_out" function names explicitly.
>
> Signed-off-by: Paul Kocialkowski <paulk@sys-base.io>
> [wens@kernel.org: Match explicit function names]
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Patch applied for v7.5.

Yours,
Linus Walleij
