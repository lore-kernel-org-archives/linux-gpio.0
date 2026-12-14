Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279972;
	b=h88jPa2LihqJGVXcsJtkgwTnxLoaVuXoCSldvpuQmpp7mpGfFrpa4PY4ZqNcMY4sq09k
	 HKzTgPwTIXqbFGxPI/iU08VUuCEFzUDZVxsxfrGzwreuHBDa6oEt+U6PQOwgbF2tEFAOo
	 1SghB70c0aVTIfv8i3s66c3HeWMr25F/zaifQk4219DN/AmiKIC8pYkjzeVcAB87rgIOJ
	 3CcfLzeDbNehqpWWFFfEXR2cKLcVuXppFxJS7MQblUVBqq/MxO+kc5qE8QJ15HBZZPull
	 SAbyI0MdnLE0xfA6WzFp2yQmgZnV6xW9RxrffE1qOzXbC6g25Op9OoQg6yU2nRXaqjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279972;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C/Fk4aofYd1O4y9O0QbkMfo6RxoU08DSi6bDwsfhWRM=;
	b=dHmU1DxHyr79wX3kNC750gMGcqDtPyzVxTTMtN3nXJoYTOKrcBV8XC1oF0FLzAcwnfZ8
	 dKd6Qn6zrAQBOwXbO+dJHm1PoJJ6wHhyOWNkkgm4LVUiV0/LndbWK3g6gGQFWEiz+cFHn
	 MudvuT+NepLvHSkPPB5zk2ZB3rEX8QrARUZCu1MyOIMGavS9OWf3Z1qLwKRk5kc6+w7Ej
	 Vrd3mI0p+Tbpn8uwviB3bcnBzadiGZNaK3jy6HsUINs+GMlmwjlNN5sBJ4ILVFHAmW4nR
	 0LJrHKeahbJ5M6X3Rnc5RvRRkMPFFDiB2V4G1QaFzCDQ4RZI42GSOrNDG+1906tz9Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKdotlku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2A0606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKdotlku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7F581F0156A
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279971;
	bh=C/Fk4aofYd1O4y9O0QbkMfo6RxoU08DSi6bDwsfhWRM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nKdotlku1naEuSfRo7VTt7UDAmNgUZQdsOlsBimoUHuMrUZa7XWAZA045CpRu0Kts
	 w4mE9nxztfgrRnNFFHPhhJaqPC4xZDW+INWFMngkerYxtfO5cFdUkcTv11KCHqslbE
	 Iqu9JIwSYIHJ2rKYH8GKvwn/pEPDFKv8OLxvyuMwf4hrsqu96U4bYh5ONR5bvextpU
	 jXRtukbnuAM7g0SmX3bCKrv0W8shBP4rodA1x+1wCvaO/yJdAH4fIGwVOy9MlkplAP
	 R+RmXKyGcG9StcMwQNzcgnaZmiBokw0LEYrAfxg3z8AQpzfHvNtQ/JY/cWgVE20x3b
	 h8W63QujIRs3A==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso2509098e87.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 12:26:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHHqx2IAjTCKa9spjgPFtJcbOwE3zrLrDrj6tsXT1BUJKmLZo02wITHxhSU2PM3ybKQa5v4jJSEbOO1@vger.kernel.org
X-Gm-Message-State: AB4q+uFRr2PxRCNeKx3Q/9h9ht0sHLo2NM0vKRnUg1zcIR243teeqMIv
	fv+mSU5EcOCUC/t8IHpOvcrSrBf5ak7zk6G4ZK/IeGhK0BLNVqx3Rck82Ki8QAQbKXcvLWuyE/U
	9SEVAlkOTq826sy+/7DvoCYliNIOp3qg=
X-Received: by 2002:a05:6512:124a:b0:5c3:94a3:883c with SMTP id
 2adb3069b0e04-5c51836048bmr2052237e87.4.1797279970722; Mon, 14 Dec 2026
 12:26:10 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
 <20261213173918.1574091-1-sashal@kernel.org>
In-Reply-To: <20261213173918.1574091-1-sashal@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:25:58 +0100
X-Gmail-Original-Message-ID: <CAD++jLmFT6A6RybmaD-ogR4=3GfKQETrNRiYj3=ivYch45M+2w@mail.gmail.com>
X-Gm-Features: Aa3M54pL6mtZd5kbhpq1xxwhhSwt5JqGtflS5RvFM_qj55bRC36T-EsFWG5Y_rc
Message-ID: <CAD++jLmFT6A6RybmaD-ogR4=3GfKQETrNRiYj3=ivYch45M+2w@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Sasha Levin <sashal@kernel.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>, Han Gao <gaohan@iscas.ac.cn>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, 
	"Alastair D'Silva" <alastair@d-silva.org>, Norman Herms <dockseed@proton.me>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mark Brown <broonie@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 6:39=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:

> 88af039582e5 ("Merge branch 'devel' into for-next") resolves the
> conflict between this and 42d8300b7057 ("pinctrl: sunxi: allow a
> per-controller IRQ register base") in sunxi_irq_base_reg() like this:
>
>         return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
>                 IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
>
> That adds IRQ_REGS_OFFSET twice, so on everything but the A733 layout
> the IRQ registers end up 0x200 too high. It should be:
>
>         return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
>                hw_bank * IRQ_MEM_SIZE;

Ooops, fixed it up.

Yours,
Linus Walleij
