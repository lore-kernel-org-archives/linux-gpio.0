Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909119;
	b=3EVtkUUGgIcIfNB6NNLS55t87pq1VkK2aEVf3YOmKHQi6unZvWo9NV5khjE37lk6ySRE
	 x1ULo7yeah/wV9+anvPu8cfw3G5+BQgoQQycuuAGeGgSN//g8S2tOV005OK+IyR6Ee+v/
	 AA2Nya/l1/PWGnJAZvoJ69Nb60HP7v7qdLqWsqXk0Zhq25NHiKz7l/OQAw+EcK+9cA08Q
	 6Xh89AdjenkuLOxPuvx70fz1zLvaBkw/kwGTb8MgPSdh6WeQpKvXF05o9M9oedaHQR3SL
	 HPpSNlzqTBg5YstF9c5WjAnrUaZcMTs1gGyLOcaipzdMl5/yuvpmkAv/wSWeMNERbrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909119;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YyprmJgsDWe4biyzkFjWyoZyx2jiSVWKFyQHCjRxk/M=;
	b=iWtanlhsGoOC/Mp7jAG/qY/AbLTWyBA1PMOoAE7s8BPxMrqaZrRYTNYG3iMmrA2YDTq9
	 sMWbFOBSiFI+U0c3yKnUX8izwsXGI5XzmtvsPERinCZhnPiKptSTzZyb88VlB0YBIUg1S
	 iLmPZSNKZQIttz0EutnXqPZYSr6tmjgSAO8UchyV14NRYQaHy3U+e0gCcpIkKocw7jBEt
	 YxL2N93clusfiMSNvLgbuKq2YMgkyrMnFVDYC2TzMbCc3lrW/WvxAN2gmJArwoBJHd3Ji
	 7eqS+ExCU+TrL2ApWBFTStYQ5yFjjaXysWY9FFX8+6zhJ3ydTVSU6SYx/blhztwZ12Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVxk890t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BE7606A329
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVxk890t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A721F00A07
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909119;
	bh=YyprmJgsDWe4biyzkFjWyoZyx2jiSVWKFyQHCjRxk/M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CVxk890tiL1YHnPKPiOM/Lam93ix7+skNhhdLzM7rhOTPwiyLqKCAHeTynkCFDJe5
	 uXfhbkb/OoC7yjjXNmMiHzrK4E0BDb/PXO3MN9fjYXkMalo3AtHGz9pe5ZcCOzor1t
	 E1FbjSemKcK9m/XdXFSdQL6jSbZRt5+pIi2SScntyr8bnEkuLLWE6cX3nr8Y4VEfCw
	 Jt4xYNTZwfyF0yVcq3SgfclONdtPrl1IC8cPf6PLBL0PG0vbYYYANsl1ctnzzqLTNP
	 INi2sermFA/iMHZAOZ3ubMpvjx7Z9FuP9mYBtNscjVeahU2ATk2NO1JTJFvjSvzmh1
	 jio5fSeC+sLgw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39d7480d3so1763592e87.2
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:25:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7en4rahCAr1GyNaWxPNUzHLumkItZuDItizHDjXQCiryl2lkNWR5U/gRO8zmxXAUmNutUICKZXeYw@vger.kernel.org
X-Gm-Message-State: AB4q+uHScGoJ2V5jVS1esF3blg/cXeRsO6o8D69aGc6aEhEcg1LZkaHd
	2oHERSxmNkF3aCFnYKQsvq6dca6Pld/+nhttVOtGbB+kZviswMJ/zwn1uxqx9VE8q8ixnLP40b2
	N9TRRNBTr1fX582ZdGge7rCNoxqIYBFU=
X-Received: by 2002:a05:6512:31ce:b0:5c3:97bf:f3b8 with SMTP id
 2adb3069b0e04-5c3b4b7a400mr1431091e87.47.1796909118067; Thu, 10 Dec 2026
 05:25:18 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:25:05 +0100
X-Gmail-Original-Message-ID: <CAD++jLkGS2D4r63rieNrqS7XWECfOXMh19XF2FV7Q_bpOsjcfQ@mail.gmail.com>
X-Gm-Features: Aa3M54qf-LQeD2oY3Z2GTD9xmqzqmQIfb3WKDOR3_Cg8xzAdO8HTFF6Oe5Z8rIU
Message-ID: <CAD++jLkGS2D4r63rieNrqS7XWECfOXMh19XF2FV7Q_bpOsjcfQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: spear: plgpio: Unprepare the clock on probe failure
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vireshk@kernel.org, linux-arm-kernel@lists.infradead.org, 
	soc@lists.linux.dev, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:23=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:

> plgpio_probe() prepares the clock before allocating the parent IRQ
> array. If the allocation fails, probe returns -ENOMEM without undoing
> a successful clk_prepare().
>
> Set ret to -ENOMEM and use the existing unprepare_clk path so that
> the clock preparation is balanced and the allocation error is
> returned.
>
> Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpi=
ochip")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

This doesn't apply to my "devel" branch for-v7.5, please rebase and resend
unless someone else fixed the same problem already.

Yours,
Linus Walleij
