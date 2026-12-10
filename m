Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910355;
	b=3s+77/Xe7yxX+zr5xlwbX6C8L3tS3p9/rNnEM2YSpMMMkpB4zmwXJNTfvpyhJhRwf7iz
	 U0Cj/oD9kXkpDVgm0OVhf+zg26ov7dXCtbyiRPre7ir0qDbznrImrTpLAeJZE7kE865t4
	 YxKWTboF98NGP/5kEOXE7KJGYMU/icep22Z9opqo0GpahkG7AHU0woRAUBQrVPdBh8Cyu
	 vzwybqjoH5xWWlbmrYvxcO2mqOgMTvLzhjEwt6OMYsAQPvIiJJp13LMJuQsEiPq3SnaPD
	 nL4aStQtRL83SmjoP6WaReefj/OVTO1fQPrDDE4xubtxvPd9P07ITAiWiMMIvyQX1OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910355;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mV4nMSg3aGGra8GZNDgkwCUCTk3J8dAKP+k6MfgLNAM=;
	b=3Ct+S/hDXTDPtvBeN+d1/VsWZlC7C0o5fEl/ZrtoRZouz4i2MTUThKnW3VMQRFjuWk75
	 kDypqgmfNmzWhRCYjbXJuiZaJ6Vnf80IMjThICie9yquDNH0vKKxYvABCV6zatJC/KogU
	 E+JPCrKCxfyW4G9SyUsHQmSlSU487uAWQ4bhOWWeLU0zfxsDXEJ8GY30l04L2eZq7kXl5
	 4a5FCvsKFz7q12IT6TbXqMxMW3iTzygaBnV/ZjNQixICuCyKgm/L4o0w02P2gBfz8BtWd
	 4t7EoNdH/AouD0sbTjY8qhXvIaFfCEcZICDbU8SGRC91i6HgGAAzaJ/TbCB43yVu5lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yf5oVoVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3FE606A32F
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yf5oVoVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D0FC1F00A11
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910355;
	bh=mV4nMSg3aGGra8GZNDgkwCUCTk3J8dAKP+k6MfgLNAM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Yf5oVoVEA4sp3hwxnN11Uwqw3YX+47FDrX8rknJvlKvdWZLTSYIQbZRZguI1BbhfV
	 m/hAPO/n2tYLHiryl9CQ49FArNjn69Tx9NEN2+c8Xi5tnsTta2xyrkoxKH7g5ZTvdw
	 zGFCGhZWXbmbGWB+lru7a2EM4x5Fzmk8G3sd8nNFBBc/EnFu29TsetQzifuinYZ4Xi
	 lEleUVPjpI9k8au2oRxi6VLDxLbyH/EITu4N7fEtIaF0Gb0Da3DZMn0pHoQ0x/wkYd
	 Kscg4cugvqHgeUyA8PKzlW+QOaeAw5/+H3hHNfth/MaFBt0Piu2ZVZf5ZmuASwItwi
	 2TJcbQSTstJfw==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso1834619e87.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:45:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHSR6XnJ8/W7Dd+D8Q3LdYSfIFINeyI6XY9L/X5liqHN9iL5+MswL5cNEBAA4k05x6PozvFk9acmxcL@vger.kernel.org
X-Gm-Message-State: AB4q+uH2z+YcEioU4zV8dSuprZ+pSw7p4Sc7ipAeV3OhsYx1Vxgbz1K2
	D6AVzanVudyH7PmJnmKKUM32/3wESSMYVF8UC3q/UwJJen0ZR6cIL5cG0bu6aOfxaYd1nL0WM/T
	wsrttK1to5YsCviOkGFyxy8SvBragVyM=
X-Received: by 2002:a05:6512:2353:b0:5c0:d78:ebb5 with SMTP id
 2adb3069b0e04-5c3b4bae999mr1566895e87.66.1796910354168; Thu, 10 Dec 2026
 05:45:54 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202130845.30868-1-vikrantyadav4802@gmail.com>
In-Reply-To: <20261202130845.30868-1-vikrantyadav4802@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:45:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLkD4FsHFhwpTBg342EiyoRn0sofx26UPaz=zos9+fs=AQ@mail.gmail.com>
X-Gm-Features: Aa3M54rGKt7_Rg2Fj5AYl6yAa6w5gtXxYSDKyNF1FSMUmO3XBrGuijsE4B_FETQ
Message-ID: <CAD++jLkD4FsHFhwpTBg342EiyoRn0sofx26UPaz=zos9+fs=AQ@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: airoha: fix parent IRQ vs gpiochip
 registration order
To: Vikrant Yadav <vikrantyadav4802@gmail.com>
Cc: lorenzo@kernel.org, john@phrozen.org, 
	angelogioacchino.delregno@collabora.com, benjamin.larsson@genexis.eu, 
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 2:09=E2=80=AFPM Vikrant Yadav <vikrantyadav4802@gmai=
l.com> wrote:

> The parent IRQ is requested before devm_gpiochip_add_data(), so the
> handler is live while the gpiochip and its IRQ domain do not exist.
>
> On unbind, devm releases resources in reverse order: gpiochip_remove()
> runs first and frees the IRQ domain, while the shared parent IRQ is
> still registered. gpiolib does not clear gc->irq.domain, so a late
> interrupt makes generic_handle_domain_irq() use a stale pointer.
>
> On probe, the handler can run before the gpiochip is added, while
> gc->irq.domain is still NULL.
>
> Register the gpiochip first and request the parent IRQ afterwards.
> The IRQ is then requested only once the domain exists, and freed
> before the domain is removed.
>
> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>
> Reviewed-by: John Crispin <john@phrozen.org>

I already applied v1, I think it's fine.

Yours,
Linus Walleij
