Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071374;
	b=xrLrA1efAYfZnPYPEWE6cFkF+QIS++MLuVLcdAbRJFwgaNqcKJvaLs8tKuqs+a3hl0UV
	 6nU2fEhNvlqPplH2+pcvs4lZAbLOrxKnX69/J19ETM9kJbPgrcWCkoYiN6BeAt8Ks0cPG
	 6DesauRyhKsY+r4AVvOYSJfF8babworFg1/MrYZM2rRjfgZxRWAm460hLxY0RTMtQbqOp
	 UjtZBNVpTniZhslMvau0B68qXkRA+PE/aJ2PM0ExHCdwv2PEKfZsnv4fMUT/6WitlK6ZI
	 z/I6nHgZp4WyCm+c5heo5/TNWmL6Rh8ITNFG1JjR+izNuQgEvNnQQtjReLUScCuf/Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071374;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hM/N7OIzJy7W96t9t/k/UjxsnS+mGevYeMsTCou/8ss=;
	b=tjRnh2WqbBYaPF/guATQyi08YtxZt7bICLAG799PVSfqXRVu9Yy++dx5YLWUV/6AKpg1
	 C0ERxsGpdKLJvfEZAy7v0zC+ze230fR63XUQ21n1SLzwV60yRUNnw3KIZgbvplQ8Ysn99
	 c4qG50XwYMgzNEJ4Rds41nZwkH3gqELpjONrqfRLfrLTul3HzbcV29wIlYnhhSDIjoKrz
	 7db69ONCIrcdJWPo1VBVfCiG7MWAlcQCxfWlTEjcvrBVYHuKcvqoC7S/Uo/61AK84ubkC
	 nJErV+/XTYESUIGoMtcU1idozSuKIkZSwRZCHSoBlY4mw463GelpHYysxFtqDtxRggQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hP4xxIj/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923C5606A320
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 20:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hP4xxIj/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682381F00923
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 20:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796071374;
	bh=hM/N7OIzJy7W96t9t/k/UjxsnS+mGevYeMsTCou/8ss=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hP4xxIj/jXDIvCcOdAhtiW8aDwUO8u1LOgbIY1YUAGT4rNf8TzvwUKOCUTULgJ2pM
	 AXH+C6K+J1aBAGVw4fchryZfCQan059fPjNb/KWQlmXG+T8YkvhgH6mzO+mXWP2/oj
	 kL7vGV0F67u4SOHbgd8BcSr4KnjU/Xhtujk1j5c/Va06ER8Ag8X5WouFSV9AjDy/R7
	 Wxb2ZraKf7/4zTMJ9X2CIz+TNMKmx5uTMBSRfyPrdTet3aX2USNT4s+Gdgf34qEk8T
	 WwB98t40GtxQ5QVM6UN2C+W8yhkZ/MssRQKJMBl682v3IGYtd+DrWfwvD5UsAP1+xh
	 kONPQaSV1VPJQ==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c344258d79so1836440e87.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 12:42:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZY/1dtlmGpDr/J0yH0ofx2NY4wSU9vwvp/WjjOc0RJujvffSRKoUdgQTb9a0wwebTNNJCDYxaMv/K@vger.kernel.org
X-Gm-Message-State: APuU4Z+oDY2Lf1hhilk05ckKqFZbhZ75U1BQdgGffYqHdjHWsIyxjRM4
	FdpdOulHyTbqyQcgyq7n/GgjxJIsiTqi1lGHLCndU4kU8Ej+NKKM5oDO2WrE3JHrnbgERLxhxZ7
	bQnu+kfYOEF2Jb7N08DVZ9kIsBGOVUT0=
X-Received: by 2002:a05:6512:114c:b0:5c1:4bb3:afbc with SMTP id
 2adb3069b0e04-5c1b7c42d53mr9310510e87.26.1796071373067; Mon, 30 Nov 2026
 12:42:53 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-pinctrl-mt6895-v2-0-0728c4eddcac@gmail.com>
In-Reply-To: <20261118-pinctrl-mt6895-v2-0-0728c4eddcac@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 21:42:37 +0100
X-Gmail-Original-Message-ID: <CAD++jL=XK=V2vVO=HN+TtAcyC+spXTsGFJWCAJ3o1D8x+OjBMA@mail.gmail.com>
X-Gm-Features: Aa3M54qfsERzy2BsijqfDhWihIu67gF80I12Gtc7imuF9axRXafVJE0WuWfO0Ys
Message-ID: <CAD++jL=XK=V2vVO=HN+TtAcyC+spXTsGFJWCAJ3o1D8x+OjBMA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pinctrl: mediatek: Add MT6895 support
To: Alexander Letuchiy <asalde.le1@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 5:17=E2=80=AFPM Alexander Letuchiy <asalde.le1@gmai=
l.com> wrote:

> This series adds the pin controller of the MediaTek Dimensity 8000/8100
> (MT6895) SoC: the binding and a driver on top of the common Paris code.
>
> The pinmux macro header and the pio node are part of v2
> of the MT6895 / Xiaomi Poco X4 GT initial support series [1].
>
> The tables come from the MediaTek driver in the Xiaomi kernel source
> release [2]. They were checked field by field against that driver and
> against register dumps from the device running the vendor kernel.
>
> Tested on a Xiaomi Poco X4 GT (xaga) on top of next-20261117: pinmux,
> pin configuration, GPIO and EINT.

Same story here as for MT8163: no review and the driver looks
OK so applied the patches so it gets rotation in linux-next.

If someone objects to the driver or has comments it can always
be dropped or augmented with additional patches in-tree.

Yours,
Linus Walleij
