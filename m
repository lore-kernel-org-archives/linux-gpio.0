Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122058;
	b=TPFfSwhenKCgiw8fc/hUuwyRl/r+fdCVk0f9HCq9oE/0icHJ6yO9ibNerPnBaahOXtI1
	 E3xxmPlPhiVa+slYq1KuJj4yJsqY3UGG5zlIhDerMC6bZ8KvSZydyavflCigNHOR0w3op
	 C/6gy/NCZf1BQUGoLon8U038FSB1tFspRPVgTsRcP8F8a1kpDT2sh8qMSK7KL1fOvjI27
	 5dex0bzMOdsQU/5Sj6fnqTLM1ETzWATfNty85NXS6jcYHS99lY5J+i+7mz0PVWuTyoCU8
	 voI+MWjn85zm5+BlLe/9nmhxrdprcQ+PU6h6p/mkXu7/QiHcC3pt4bD3xaRE6/LpPTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122058;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Co626y0PHcMb8ydI5JPzBCEHUV3e47xNeU1E0sZN9rg=;
	b=5QIfWGDQYlfjtlkoctlP9xI8pDb2uFGVsa2Ak1n8yoHwOlC4OscdthF5dH/n/QTtyFzL
	 hDm+Hu/8sBQ9BVRNYJ6bSX7cG/MSJFqUTEeGjybFdaawdf79ROcVA5MK3XB6soEi/1JE6
	 +bcKVxX2zxU2N+zqXmHb6EVcoYWXimjzS2BpiyD8d+vjglvZJB3eQlgIoMXEBIVsIWrzg
	 2+empCUIhlyu9nAxebGMGn7GoFAFvH3at8xykcCRcJDCjk39ROWm43DsLAhkXg5OcRxlf
	 xWqFWRe6piRVpCMknbSd0psdwFRZgj6vrgyjBPDNwwfFqtg23a5hJian6tOgbgwIrvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhL6hVpF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3903606A320
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 10:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhL6hVpF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 910E31F00923
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 10:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122058;
	bh=Co626y0PHcMb8ydI5JPzBCEHUV3e47xNeU1E0sZN9rg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nhL6hVpFGjTxINNYghHJoPG8YZQMK5nJtI7y4FF9Fru/IqnzF7heMXfQrS8RGYUGS
	 UW8neVfx4JGcWbLgV9n2aNajssLj88xGGq21AhsQnp8dSNdPbzvQ9hTDvCpV9R5gjC
	 xZnE+S88eu+wAFcLRAi1apkRd7hrO3faYaWy9f7K4uSnJBS8Xwd+hHREOxycpDcZbN
	 +QPN3vGOUMlTiKLmaAVWKQS8RZYRkTtmwkXcl3SOAVQ6je+uoTGAV8CtYvRzOa5tuF
	 hLjgkKdHvdTblqEnB2DCKC9g/4GM7QZ7Zv8HNevZBIhzVS9SUxfchYj6Gbiax+75lj
	 4pUBoTXQWDjLg==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso13202054e87.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 02:47:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFY8MyE52zfjKCcCx5D6y3iqLZjxEVX0/hgWrsdGAKzx7mYY9WeZHFgK6AZaNjY03jFLOTdoT46RY5A@vger.kernel.org
X-Gm-Message-State: APuU4Z/CliAfjgO1fHv9nKWVKwVJ6vuOa0JxLFN2I8gjBFQoEzV3dihp
	mVupc5qPbEJdtQpwz9XWDZRpGW3BNTmbcUS9uO9v0qR3NZnL5Lc419rYHgwVlCKKer0Gk6wMqcD
	UXrghjRQ3DPtCOUKUV6YqN8lWorw8sPg=
X-Received: by 2002:a05:6512:1192:b0:5c1:a96d:911e with SMTP id
 2adb3069b0e04-5c1b79fccd9mr9685183e87.5.1796122057340; Tue, 01 Dec 2026
 02:47:37 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com>
In-Reply-To: <20261124215048.42074-1-pmazzini@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 11:47:23 +0100
X-Gmail-Original-Message-ID: <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
X-Gm-Features: Aa3M54qcw2-vCfq_73jfD-2-GPI5LM1E-E9Q1epY9fKeEXb64Jm00xnDdcx7vW4
Message-ID: <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com>=
 wrote:

> The DT pinctrl helper numbers the IRQ banks from PA, even when PA has
> none. The A523 got a DT interrupt for its unimplemented PA bank to work
> around that, the A733 would need the same, and on both PK is written
> past the end of irq_array.
>
> Number the IRQ banks like the static drivers do, with irq_bank_map for
> the A523 and A733, and drop the PA interrupt from the binding and the
> A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> made-up interrupt.

Patches 1+2 applied for pinctrl fixes.

Yours,
Linus Walleij
