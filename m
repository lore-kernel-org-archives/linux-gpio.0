Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158008;
	b=G/Di/dlYQZ8PubQ95HAp3r7AENBpmYOAChKXPJ8g5p2J1e9zIiV+p6u/GhOdUts42Cjc
	 Jz3ZBOzwPYz96TyDrN4xPlA7/IiTW2B0o28XSQWdGX/SBncoIW80eL9oz536xOlwHsB4X
	 4u+jx/E/cu1H1nTTrnbNV0k6AJ3w8lFsufd/CCPB0GyXoug1k6Pj5q588Op7cimnNANmf
	 Ml0bao6WOKara4Q9JghOjWtTUEnp/dUbIFQS8+W4S5vLxugSjATNjB3cUv+uVOAAxn6vv
	 rd904+MQZB4Of8x1LRtP0GEUcZilX7kMQDX62zIMdMVibL4UhjmrvOS2SpKldCmDbWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158008;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lx2DPF3iLOHFbug2yZveoJWHK0XF/DwvVfy9DL80YsU=;
	b=body3kUXiNB3adNP56eP5KwSri7gOuanpyPXbPkvFrYx2RnPAJnCmVF+qO130IECJlRx
	 idf5w0QCleSjiOy5hmNoI+ePNTxELKrgqGBj0ce7rlq6kpyRh3fpCM6DTlan+gK66BG9K
	 VZT9wWwUMains1kxcZoZ2ixrii+Gp6jOwOa1+AEJxEbJp1I+M0rh1jvVaTxWohMl3iI9i
	 i1gAS7J2MAg0EVoMJcX2RO4iLeVXDnaGVJVhpoS1DQk5/coNKH6XzsZiltjKEGqfaq/jP
	 R1VGYR5VPm+JzGdDC1c0krnu+S/83xezeWVkq3W5vGEZLkAykUetR5/pDcfnzgcXMIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqGy8otE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958C1606A686
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 20:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqGy8otE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 330551F00923
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 20:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158008;
	bh=Lx2DPF3iLOHFbug2yZveoJWHK0XF/DwvVfy9DL80YsU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SqGy8otEFOKDurRGALACQ8fRPKtczMaxr5pbj73I7wad+T2rcRTmZ6V72Z7pyKetk
	 Z9ZWsbZ04aq7rU4aKpmYwhmf+sc2fbzNNSkuag94PHC+vDgiSruJJpLyN8XxMGWhuW
	 SH9ZXOD7jGqbDVIzS0ZNX472QLQsmBNUQdgGReWOEEEtBcPIJEN+WMLd48p73SEkwW
	 0FjxlE1PRlTHng5og7kyk9dvBJ0yzO6a+sg5Cj9gkwC7t3yncoqV3wgGoIjIiRcV5G
	 AcJoM3QwGE7KcwT5Nyljm+Uv2pZpJ/dxq9cTFqr5bvC7zoIbl3W8IwN52SUE1+3M3G
	 6+l7FJnnPbtTQ==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3afa1c39d76so68562351fa.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 12:46:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGOXD7CqbOWM+l6UQmQreQ50OZLpYj/9pqlPVY7P2hzfrylz3SF/ACNjzI+luzqLWrh2/QUTR575rz9@vger.kernel.org
X-Gm-Message-State: APuU4Z/rREnr5u+KRepZkFYDM7zUJlptGESuD1kYRH3QLueCDcebxF8j
	462X826YuqFTqVzXBnAsdHfsBSTzdmkj1JP6/mj5+KkAF4wSP982tvwqJwFhbFA+AORfes4MQAt
	uu7KkW/O6e3PZuP0ho+7X1t9MuDMy9C8=
X-Received: by 2002:a05:6512:3f18:b0:5bf:c9c6:b079 with SMTP id
 2adb3069b0e04-5c1bc8f0b49mr11579332e87.60.1796158006978; Tue, 01 Dec 2026
 12:46:46 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129094738.1691730-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261129094738.1691730-1-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:46:33 +0100
X-Gmail-Original-Message-ID: <CAD++jLmpcQ4XXSLW6tS0e5vvOZkPAp_HfYNcRMoiEhyEykSSFw@mail.gmail.com>
X-Gm-Features: Aa3M54q_0QZhpWvluUynsynNQgLM9mZ3ajDHq62AjLZGdTwffET5zuuDK2WDSYo
Message-ID: <CAD++jLmpcQ4XXSLW6tS0e5vvOZkPAp_HfYNcRMoiEhyEykSSFw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: st: Remove the GPIO banks on teardown
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: patrice.chotard@foss.st.com, srini@kernel.org, broonie@linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 10:47=E2=80=AFAM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> Each bank publishes a GPIO chip backed by managed storage. A later
> probe failure or driver removal frees that storage with the chip
> still registered. Manage each GPIO registration with the device.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 701016c0cba5 ("pinctrl: st: Add pinctrl and pinconf support.")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Patch applied as nonurgent fix.

Yours,
Linus Walleij
