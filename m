Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505309;
	b=picfR28VKm6LSQ1sX39PhrwAhkNSFvDgGUDKzITiBf8ROaxCXFQiu/GXddfZZfHxtq5r
	 lnsGe2MG9QJp97qQuzUCRnBZ2/01Lj4JShv9Tf0qMrL9mySfHATe3JVLSQT8VOapO2HUz
	 79168Sv/RYGkjDv4+JFX1F6ptdV1q39x5cRcF0wkvZyfCd11Nqg0uoYZAdG+TdKzPWJ3S
	 lhN0zCpZpXZLM1vw0d0386JesNmV7Z4wFP0IqcXpqqy2gWJ0pd7MheP5JLqCmeyKXjf9C
	 eVuNn1nMi2ygqDKwNt3imgjV1TtLB1vQMHSWey0d+k0JwOVjddJgUasF8s7AcgbpsGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505309;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sH9zqtq+x0HfWMulYZ+DPTQL5Ek83aWhNWNwOsiCQ0w=;
	b=O0QkVjrsc/iDBe65ARLWin4i7ZPizy9cG7XilM7XuRCY1LgtJBhipgeMuBXThBlZhuBD
	 MERr/W5ZSJiWkOy49YSmpdkocK/03kKyFGdl3bU9hUb7gQEgHeRK3iWu9MTMVg8zBpdYV
	 Hj6G0bC3isCwTB2c6hHn33tp1Lw7FJQgjaCMxHnfRcG1Nt/ClPy/4FRDRC8GAxHGOxaOi
	 UQ6B821bGp+PAabY30PpMTZ7MfgOnxlg3MvEWXXGkMdwdvRNo9DOnvRu6Q4rju/ZFHww1
	 7m85PkIfeDYxyJY+MVObqhGwnrAeTAwsEfiXd1lpZ50IrRp2Bq8UnX7s4Hyh02V0m3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzGhADHk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B938606A31F
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 21:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzGhADHk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECAB61F00A12
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 21:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505309;
	bh=sH9zqtq+x0HfWMulYZ+DPTQL5Ek83aWhNWNwOsiCQ0w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jzGhADHkg1HUfHk/VvuY/R9raCvkwJCcI3WzAlsuGw/DChNFdLcHdaNvBz/VnrIJL
	 YHcuiJaBNYLz85Kv0K7c49OgFhdZD6rOXAwStLC37OS/sPtW/zyVmxMpW9E2CZnTak
	 ntXx25Hf0oJ6jIez3I1Wd8DuRRVKmJq9tcPughzUcdf5ZaZVy3ZHy6V1i8T6ek4W5e
	 lBCHl8LJ+rhZ6a0zIFUOG5bzTMLv9zESKyGqvppOfFK+vSW9PUVufNisk80/20Tonv
	 T6Px0EoDlfrEnCtmZoWsTyWtb2MpxCKXEUE+dMNmLgCo9uvHa1KLoW0/+R1hTRo3Jg
	 jJR9Rs2u8NznA==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c398f25ab9so30119e87.3
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 13:15:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGSZ/GJ1mAXky0qo+djZvZCMcbsgNzBJgUnLCAcg6mnDd//tiCCDikKSoD56UHwFnY0a6hH0ReGTaov@vger.kernel.org
X-Gm-Message-State: AB4q+uHry/E2tI6HjX85IwDF794ru1hW4LYgYY9LioRcVxBJEGHCR8Xq
	drcyJ+1+2KXlNOCjQwqJfRU4MYB1etCUYTDGvkQAzfQjPkR9LQk1LT3vZVsUWScvPARK+Bylj0s
	xAqlNCDcFPNGMsqmThVnr9ZlMnOr5hf0=
X-Received: by 2002:a05:6512:3e03:b0:5bf:b708:efc1 with SMTP id
 2adb3069b0e04-5c3861f7680mr1572094e87.35.1796505307767; Sat, 05 Dec 2026
 13:15:07 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205031111.12306-1-rosenp@gmail.com> <20261205031111.12306-3-rosenp@gmail.com>
In-Reply-To: <20261205031111.12306-3-rosenp@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:14:55 +0100
X-Gmail-Original-Message-ID: <CAD++jLkvM5ER3D1_93MGmojZPiL=GLWkVavJCXX+Q3qdjGEL3g@mail.gmail.com>
X-Gm-Features: Aa3M54r6ifyjjT5AnvJJ-wGqNCEcRTmcnOz85BAmdkpTp9UnRvaCvNvDtD2zC3E
Message-ID: <CAD++jLkvM5ER3D1_93MGmojZPiL=GLWkVavJCXX+Q3qdjGEL3g@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] gpio: mvebu: restore suspend-time irq masks under gc->lock
To: Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, Rob Herring <robh@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Ralph Sennhauser <ralph.sennhauser@gmail.com>, 
	Andrew Lunn <andrew@lunn.ch>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:11=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wrote=
:

> mvebu_gpio_resume() snapshots the irqchip's mask_cache_priv under
> gc->lock, drops the lock, and only then writes the saved edge/level
> masks ANDed with that snapshot back to hardware.  A mask or unmask
> handler running in that window updates the cache and the register, and
> the restore then overwrites the register with the stale value.  A line
> masked in the window ends up unmasked behind genirq's back, so an
> asserted level line has nobody to ack it and the chained handler
> storms; a line unmasked in the window stays masked in hardware and
> loses its interrupts.
>
> Hold gc->lock for the whole restore, as the mask/unmask handlers
> already do for their cache update and register write, so the two
> cannot interleave.  Move the per-variant register writes into
> mvebu_gpio_restore_irq_masks() to keep the locked section readable,
> and replace the BUG() on an unknown SoC variant with WARN_ON_ONCE().
>
> Controllers without an irq domain no longer have their mask registers
> written on resume.  Nothing unmasks lines on such a controller, so the
> registers it saved at suspend time are not ones the driver set.
>
> Fixes: 02af7eac17bc ("gpio: mvebu: keep resume masks within the irqchip c=
ache")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
