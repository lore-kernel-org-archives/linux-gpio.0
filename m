Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508383;
	b=gsJZU1llWWT9/KC+f0CMB253RPXPxhG2rVrF2+ZhgCBQcqgc9xDlrSXwtFIOEHgnLqOo
	 YeUJOjOUffXKQBiIb+pqFUAUcEhkGJCqtHJG73O9l93b3dBIlc7G17PN4eyiRsmyelM4a
	 Uhe4t0PlIdBqftfAdXVWQ1dR3zOHnRLdk2LP5fhujSmeDzu+TGRg+6D3pgz3WggVFcXis
	 5t+8XRMtb9KfkZqQp9DY4/zAyIaIc+fiBaxa/17lZM0MMnxwl4Ut2vnc8JPeRvXbqFK80
	 BjqxC3cwlh5hCjcSjl4umXs2ZyBkTv1ow9spwbEnB38lTDWDiZmg9f1gq/RWc+xJyoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508383;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MPsFk7nAK4fX6rwVXbUrQTd2tQ5+5TvbNoHFrD7iumI=;
	b=2FVZXrF9o0Knqlu/kRZOPdqC6vtwBI9wKxnH3AMBFgqcbWeL2Y1CE7EZCObRiNxR+FrN
	 apOzkAUe/06WB5xRnzM2Pv82N9zUx8XGAX0EKBndb0MyhqlNhU8cx2KraoDiB884ZTnzu
	 zGXMR3KkHvFRGCT5yYmRjfMW0zweO5L/V4IAWqF2bD2uUwyTTqlP7hZWdA+qUDaE4BffF
	 afLkMmsx8QdeAJ9b2jn/JLM8a/pP3jhFiQqQr59FTBP1qgff/bfwepkEYsJacZ0wj3Bbc
	 Do4mcWzYHVcpOjRrd6w9U3Fw77fZz3koNe0iXIvZfsSKA+fiHraYqTY0TZ3jZxv45yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHw0ghzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143AD606A322
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHw0ghzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF3941F00A07
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508382;
	bh=MPsFk7nAK4fX6rwVXbUrQTd2tQ5+5TvbNoHFrD7iumI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZHw0ghzP/4w0wmBZ2r3Qx+P+QNVGfppv6w+n+EZAqZsqKJrhwrmD43NEryHK4l9Za
	 kIU+vaExKMFfdQh3AFxi0gBuVROmoVqUM0X6K+2XS1N4SyjxmZCWh0Xn57VbgyrXX0
	 zGxaIFkjN420SwjKPqHT5xflfHD+lnpmWuSb85VNmczaBD38p9/nyJJXHv/IT4Cmex
	 nlS2tBtV3vDdTbeT7yHLJd04eZsvj+2DssRItEggWfe0btamd+uXytc9PgeDw/7E4u
	 ysc8KZYFc/SNmTUQIgPNr/NBkEtXydQFUMCYwqG3xORYzqfmJYPnOSWEyoFj2T/6V6
	 pJkr9Nssvb8xg==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c37d986d43so1296854e87.0
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 14:06:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnIDr4M7MAcV4UnPI3G3ZnP00zkA7Edr1qQEUVHfLdpMf2brGS/WJqE7b4d8wVmlrNodzBGHKfy7Zf@vger.kernel.org
X-Gm-Message-State: AB4q+uFmCllguoehT4tqHkJJAzlWQCbtWhPqitwRdRCiM+3DBF98M8zU
	OQ27r42Qa0fPE2fp7g2GtRCnVIHtFTvAGBqCQZvWjorRs1a2MYwi9M0NaGSwp3/8cpKWFlrLKmP
	Xd+/XaKJeOAyR1i8ed90T7asHFeMoJ44=
X-Received: by 2002:a05:6512:3e1c:b0:5c1:5976:1d30 with SMTP id
 2adb3069b0e04-5c38619f285mr1492914e87.57.1796508381673; Sat, 05 Dec 2026
 14:06:21 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-v861-pinctrl-v2-0-b1875a6a9bb8@iscas.ac.cn>
In-Reply-To: <20261126-v861-pinctrl-v2-0-b1875a6a9bb8@iscas.ac.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:06:09 +0100
X-Gmail-Original-Message-ID: <CAD++jLkDDbt1KkZp6VWGWZzdp9PxzF2hmdcxtzLtBwpFm4Jvhw@mail.gmail.com>
X-Gm-Features: Aa3M54oJ6_LEC7C9-qat3qlR65p2dOthUnF3a73Nw_zzFl2ZX3vaGSR74ZUGKrk
Message-ID: <CAD++jLkDDbt1KkZp6VWGWZzdp9PxzF2hmdcxtzLtBwpFm4Jvhw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] pinctrl: sunxi: add support for the Allwinner V861
To: gaohan@iscas.ac.cn
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Han Gao <rabenda.cn@gmail.com>, Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 2:41=E2=80=AFPM Han Gao via B4 Relay
<devnull+gaohan.iscas.ac.cn@kernel.org> wrote:

> Add the pin controller bindings and drivers for the Allwinner V861.

Patches applied!

Yours,
Linus Walleij
