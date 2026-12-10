Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906002;
	b=E6pmTKeXzX2f+x8gNDE8GEcAWP2CXILk+ta/GFhLTeL/QxhZXhNZQFGvbNz991du/R/e
	 vsAFJJ3roGAMthLxBVMsZGXip+18Q/lZy2GBoh0d+FUjL87byw890XeNfrUwnmHBeFv5N
	 bd+ep8FXCptwlxDw1019ufZVEW13hDZBugYHW8BljK/ItL894kNbcaQNEsV1nBGaWLZZW
	 +XpC5prgRRIOA/MA+I9ktcYgYPqmOdo31MJdy+W5w/NGZLKnqRAxL7VAV68k6OWg4MZiU
	 SJkPtmWevDxla0HyCSRNpqMQRxjK8x/3tpIwtOcekkfKcVtLV3dEJTf6a2Nn2TUmEgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906002;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yqp8b1/jqEeixdQ2nqxKP3pIciYEcjx+YBJJW7CALeI=;
	b=xHkyviIrx31JTdge56miZ7DgTRdrjztCuXycly1OiKjput5+K1ztVg9ka2VYVJhqZYox
	 +0L5B9N5bmJsBql/OO9md4QmHygX4vdQynJ/npVe0ibe9ZMCqiHkWk5ICyFa+jnRGTUDy
	 pSoEtqjIILKskZ4MpOV81eShI+IrWjF9BqKV99vc1VpkVwheaC5VEooDBg+vYa+nPXNNl
	 5j6ZXl6kbuuC3cON6czE3RnmdxZG+3dwrt7usORwYZCSlXzoHRBTQi3YdeAusjHSKuPiM
	 o40wHt+PI5pXLLQfCHV7lNmNOPAbL+IXTnldRvzFMmaeK1VZ+5Sd0/+PM4kU8HuSZMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBwUXuB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4752606A329
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 12:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBwUXuB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44AEC1F00A04
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 12:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906002;
	bh=Yqp8b1/jqEeixdQ2nqxKP3pIciYEcjx+YBJJW7CALeI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kBwUXuB6Hnyro5pSXApAyvA41RXBCjRGt2p41CYBKeO4zfHC5xFLCLR2rMt9EGhzr
	 +dFtUbDu7kItRRbm+XkN6BrYKnVjIHL5v+c1lLJTIhR01+gHSX10vwcvobS/1CTcNS
	 FcJMzMhp8bhe4VnoSPgoD93koPQNxESrIh5XnkGWCCuHNjY/Y8CVP0/ToS6CQvwaMz
	 s1Gb03FHUsM5t5p8Kj3zEg+eu9RV76xPaluXsSwSVb/43eq7Bt+pZM3LqxN23ZH9G8
	 grfb9GyIhZNV7GtlNhQcGS9RnCRglok8rPbhJT7prbeeCrMpIakdFFdiD/1UETXDe4
	 7rMwWLErYQVFA==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so376703e87.2
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 04:33:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG+Lvb/28gOnLp17GzL9+iNElgayGTRjLVcVNAlNcZJnZL3czuH9cLjE/IT5YkRWnxjk36prSjZ/6wC@vger.kernel.org
X-Gm-Message-State: AB4q+uH8KgWHJ+Ube1ml3ERVOgFUn8ZxPai4A4/6DEKn0uHaCUmti5He
	U/fOgLFHXqvIGQeMBV4huc+Ud3OKgAERUetleevR/6oktjnbhEq3uJkbjkFzWBm2ylZHb3MHXSt
	NGRkyE0VC06BXtBWrIEaEdQ3CBCaZeTw=
X-Received: by 2002:a05:6512:1395:b0:5c1:4793:bf2e with SMTP id
 2adb3069b0e04-5c3b4bc59f5mr1749166e87.44.1796906001097; Thu, 10 Dec 2026
 04:33:21 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117091944.12082-1-hsyysy@163.com> <20261117231807.264348-1-hsyysy@163.com>
In-Reply-To: <20261117231807.264348-1-hsyysy@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:33:08 +0100
X-Gmail-Original-Message-ID: <CAD++jLk1PskJ+ABqqPQ84Hk9LQwLjH0QLSvQeC84vOgEB=ZrYg@mail.gmail.com>
X-Gm-Features: Aa3M54oVVB6nlyuAtb8oRCy1mqUyPLi3wNDHBCNYuKa-MhuxjpNnSh2dNcnYU58
Message-ID: <CAD++jLk1PskJ+ABqqPQ84Hk9LQwLjH0QLSvQeC84vOgEB=ZrYg@mail.gmail.com>
Subject: Re: [PATCH v4] pinctrl: sunxi: request the per-bank supply optionally
To: Yang Siyuan <hsyysy@163.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 12:18=E2=80=AFAM Yang Siyuan <hsyysy@163.com> wrote=
:

> The per-bank "vcc-pX" supplies are optional in the device tree: the
> binding documents them, but notes that many boards do not describe them.
> sunxi_pmx_request() uses regulator_get() anyway, so the regulator core
> falls back to a dummy regulator and warns for every bank that has no
> supply:
>
>   sun50i-h616-r-pinctrl 7022000.pinctrl: supply vcc-pl not found, using
>   dummy regulator
>
> The H616 R_PIO is such a controller, and its PL0/PL1 pins drive the
> R_I2C bus, so every H616 board hits the warning during boot.
>
> Use of_regulator_get_optional() instead.  A bank supply that is described
> in the device tree is still acquired and enabled, as it powers the
> physical VCC-Px rail, but one that is absent is skipped without a
> warning.
>
> The OF-only lookup matters here: regulator_get_optional() also falls back
> to a global regulator-name lookup, which could bind a regulator that
> merely shares the name with an absent bank supply and is not the supply
> of this bank.
>
> Skip the free path for a bank that never obtained a supply, so the
> refcount is only decremented when it was incremented.
>
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

v4 patch applied.

Yours,
Linus Walleij
