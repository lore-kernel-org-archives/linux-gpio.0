Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075546;
	b=KH51wz2jLgIuq/CzVXID/ondDguW6TO8KDDNbeZbvyrqw36HdHma9EMrZPQf/C9uJ25F
	 NX9ZXXx1VPCpRZT2wpamExSLIz/J4oj1rpDKP9uN/Jci78RnvUF6+Zlj1RaheJXUtiL6B
	 j2UuAXZBma2EgMnNoaaPDuNpGh+wwnhrPuGM8npeQsxr/QYrxqb2ySMJNQxjEmXRK+5XE
	 FoRvuEBdWT2Ebs/9yEp9zpoN3QY7LFAn4Bh6JNEd80+1xqVKYthL+e8RFMRcET+xpEoZ1
	 f/1BDD9/NqbXkCoEVuyfLL3LkFam8dUrxGsjJbONmxh9RNJkjqEAQRUEFa+Vn5i+jEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075546;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NZ4LTfQgTuylmziniQgbfZMUEWZtY4k+mvs+cSKnYBs=;
	b=urk1G5ts2geac0UwL/bripAgmwJ/rLLe2BsY2tiNiYDrTLPkpM4vArd5pjqljQHDhCE7
	 42Jqs4/eUjy/ZoEYcSg89yRiT+K6FAB1K2gu+APZ0yCnP1dyzCYFjYuRj90JKslgOu+Vd
	 2+kItOV7tFTIZCkW8PJdlu7Y7k19LTPVHGdk8TtXZjHVDfTGskXsgx8YW5SCJ/sNmG9S2
	 1hTiGhx/wZcCCHzpPqeznBQulJRgIPJ2xVOnT/PsfRxdIN2bqkPLOTfXV40z2gVGi4bzP
	 rJU5aWqg0B2BDDKP0XsyveeDiCaoDxMIAi2Vc2rWttnUwOnkdNiVvFoSO6timW0BTHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnioPUF8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A23606A332
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnioPUF8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353241F0089A
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075546;
	bh=NZ4LTfQgTuylmziniQgbfZMUEWZtY4k+mvs+cSKnYBs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KnioPUF8AUtc4ZJFCV3rMlP+K8TNQvEHZpCCbpUv8aPWYCgQ5UCPqoRUmGHOj3Vaj
	 Q61CTxZiHhM/kEjJcdJr2ZJ+43Mn30wTce0yMwkhEGui6hv7jhBVVVBHVtYVubo7Rd
	 r9hGgFnBT8nO4U5+XU6pS0AsmZLUuOCwtUUR2rY+nN8YRcH0CLGWwvCN79uSCr7hVX
	 4RrJ9kt6wJkzLyitWi44tdq7tyXpAK6XwuGj138JACAhpCgEPGmqEUY09wjHHHK+WC
	 11uEisa4C1E8S19rs3PwruSUtRp9C086zmLZA+64wVI1vQ8bEYMtMimKrTgbSaWdBi
	 V9iKH7rmpLcrw==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso10463431e87.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:52:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGXFUmEZGJc1tZ8feTK/M6/8JDUuq5YrEt09WruKHuEvlRlytuY5bixTb2jzxIMht2N3+6GFNcmh5ul@vger.kernel.org
X-Gm-Message-State: APuU4Z8l0F/KF0g0c7eaXCHaAmDikrI6wYPF6GkDp0a7D4gFgsxQX8jY
	f2vBaQlZpkyyPIjaIMElZdx8FQW+o6pGNfMvZgzVNaRTGKlaSkkICGfc/32XAq131LnaR076iZI
	toXMi6PhchNVUP+bvgrJM5thflI6Slg0=
X-Received: by 2002:a05:6512:1247:b0:5bf:cf80:aa76 with SMTP id
 2adb3069b0e04-5c1bc57644cmr10377502e87.0.1796075544968; Mon, 30 Nov 2026
 13:52:24 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120165908.3204369-1-shubham.paralikar@mediatek.com>
In-Reply-To: <20261120165908.3204369-1-shubham.paralikar@mediatek.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:52:11 +0100
X-Gmail-Original-Message-ID: <CAD++jLn2znz5gRT9DENbzrnwD9ZaB6QaKAH0Zeao7Oe_uSrrJQ@mail.gmail.com>
X-Gm-Features: Aa3M54pYtUABpOcMfwyH8G_AH_XjjEtYC1vJWqwx9pLHE2a1oU1GtYQyQ1ARXV8
Message-ID: <CAD++jLn2znz5gRT9DENbzrnwD9ZaB6QaKAH0Zeao7Oe_uSrrJQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/1] pinctrl: mediatek: Add MT8901/MT8971 ACPI driver
To: Shubham Paralikar <shubham.paralikar@mediatek.com>, Andy Shevchenko <andy@kernel.org>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Sean Wang <sean.wang@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Arnab.Layek@mediatek.com, 
	Fred-WY.Chen@mediatek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shubham,

thanks for your patch!

On Fri, Nov 20, 2026 at 5:59=E2=80=AFPM Shubham Paralikar
<shubham.paralikar@mediatek.com> wrote:

> MT8901 and MT8971 boot with ACPI firmware and both describe their
> GPIO/pinctrl controller with the same _HID, NVDA9221. The existing
> MediaTek Paris pinctrl drivers only probe from devicetree, so neither
> SoC gets pin control, GPIOs or EINT interrupts.
>
> This patch adds pinctrl-mtk-acpi, a small ACPI probe helper for Paris
> pin controllers, and two SoC drivers on top of it, pinctrl-mt8901 and
> pinctrl-mt8971. Each driver matches NVDA9221 and passes its own SoC
> data to the helper, which reads the "ChipId" from the controller's
> vendor _DSD and returns -ENODEV when the device belongs to the other
> SoC, so the matching driver binds.
>
> It also extends the shared Paris, common-v2 and EINT code for ACPI and
> for these SoCs: resources mapped by index, ACPI _AEI event interrupts,
> fixed-stride pin register layouts (MT8971), skip-listed EINTs (MT8971
> PROCHOT), wake-event EINTs, EINT-only virtual GPIOs and bus-hold bias.
>
> v4 reworks the driver structure following AngeloGioacchino's review of
> v3 and fixes the problems reported by the Sashiko AI review of v3. The
> full changelog is in the patch.
>
> Known issue: MT8971 suspend behaviour of EINT215 (PROCHOT, owned by
> firmware) is still under investigation.
>
> Build tested on arm64 with both drivers as modules and built-in, with
> W=3D1 for drivers/pinctrl/mediatek/.
>
> Shubham Paralikar (1):
>   pinctrl: mediatek: Add MT8901/MT8971 ACPI driver

Interesting. It would be great if the ACPI experts (Andy, Mika) could
have a quick look at it at least.

I know Qualcomm have some pinctrl drivers probing from ACPI
so looping in Bartosz as well!

Yours,
Linus Walleij
