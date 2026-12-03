Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307066;
	b=j0LPo2Gnm4rsnoCkXvanJMag3cgfWEDo07IZnpBxML0bsxYopRMPr9EQgYj9sjHEFE/c
	 3HY9s/P+/RFxNjtiyev1Migg90LgJQ9F7GzkCB98W0vtkltA0zjc0yLfTBub8TzU3Zhl0
	 j2c940HdihSKV73BpZtfSwe/tm7gXdkwqOk8RSXkKgJnEsnNwmo5++JRAqhMALY8YY5fh
	 WDIGPhhxvBXLy44x5bDYdpjVMn+i306ov1XA/MJvjbp/cCbscXHMM/JO3M6bue82eFpxz
	 dvTcu7l0koczjrMIRonIL3wHgEkdSjK10wA/M4XKNkWfBXGb/JAgwbSlHp59lRDtfTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307066;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=JCPvKvfFS5yiRE9H03v8K3zI4lQm3t1hXTLAeRlIgUs=;
	b=JZVAvjSLjeIItvSt0IPhF+oRIM5i2w78ghUBUTuMmbLYqaYeKE4ELB9lEjLPKF1SsWph
	 K3rRARO+JCOa+CMKCWZwu90b5u4FvhSE/mHflct4TA/4miBuVgz0Y4qTQaMkqQQxjiJuk
	 E78ZzdGJ5QauDC8Tj9W7u0NpkKrPwGxFRtPdDaPsE+/QUZ5pg9LC8W4F5z2O6o/0XO5MH
	 w9vB7ueDSxP97WVJ4+TlTDAtQAfKyL/m6BibhkL2E4NdZT9iazJ0XuHt7xyjWGwfVBBLM
	 UGd0BtW97KeRnah0vKw4Q0dZF/CIw+ZLDHpWE/s/ferpv0mTbrkRCkZQZ4KSU9viGFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYRCbsAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F7C606A332
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 14:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYRCbsAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A3D11F00925
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 14:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307066;
	bh=JCPvKvfFS5yiRE9H03v8K3zI4lQm3t1hXTLAeRlIgUs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MYRCbsAVZlzwrqqjv072WzzVNjVRCAWoLoyWV7lXSawkhvoVvqAL912xDDVKGZFoL
	 OZhc8oqmmw+A9zCczHP0rmHQtNcncZS7bWKMz+MQ5Y4D+dbPqBxpLDZB3l7emclaGq
	 pErBaqHf02p0C6tfSx74YKIrrKZC6n9w1XEcab43HvzKjV7+NoSzbEyqlJ99IN3yVi
	 EpTx0xUT9Q6XhznM4a20b+iF46GDsbhI6ErulhLugF0fnbhYS+6orLaEbRVBm+NfMO
	 VLZ15pEiaB5z9GlQorV8g6yQyPmHTsu/pnjpTwpj8z5TpVfAQfSl6lybaM/IjMuKQs
	 m55q8ombV2Jog==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ada7d53082so11332411fa.0
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 06:11:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGbbA0884t6xUefvPPbdQLzoN16FSdYFLONNelZ4aVG+G3RwGtdzAhzZXUk14xQJyPsSz7A1cbRck4q@vger.kernel.org
X-Gm-Message-State: APuU4Z/DZIQjGGSVNXnJvjlJLAIF6We848/D9ZXc0NAMf1bjwVV8kBB7
	crnaD/Sv5UTaggDZLNVE7MecRayyaHfOJWrgNBy4SL1s3A5OPxPeUF5aXU57sJFf4BCdIkjY5Qg
	VsVjbgciqXsjo/U6GmOhveVR8X68BG8M=
X-Received: by 2002:a05:651c:1552:b0:3ae:25c8:dce3 with SMTP id
 38308e7fff4ca-3aff0838b69mr6801931fa.0.1796307064794; Thu, 03 Dec 2026
 06:11:04 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125222549.1447825-1-elkin@google.com>
In-Reply-To: <20261125222549.1447825-1-elkin@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:10:53 +0100
X-Gmail-Original-Message-ID: <CAD++jLnFx-_zyp+GbsaLVcbyR_4CzthEbsWvYwFoExrhRo7b6w@mail.gmail.com>
X-Gm-Features: Aa3M54p9dCik1nisF84IXkUdDYe8veIxSimk2G4MavkTrU0Ss95damHiBAqqPvE
Message-ID: <CAD++jLnFx-_zyp+GbsaLVcbyR_4CzthEbsWvYwFoExrhRo7b6w@mail.gmail.com>
Subject: Re: [PATCH 0/2] pinctrl: tegra: fix Tegra186 AON bank index and add
 bank bounds checks
To: Elkin Cruz <elkin@google.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org, 
	Aaron Kling <webgeek1234@gmail.com>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	irogers@google.com
Content-Type: text/plain; charset="UTF-8"

Hi Elkin,

patch 1 applied for fixes, patch 2 as nonurgent.

Thanks!
Linus Walleij
