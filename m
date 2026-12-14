Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280133;
	b=qFwmqXyEt9MV8dC+ErobnHTYkWGXEKVS14eiiA38BXw2x2OtwcX9MU0R2tdc46Pz1Z0c
	 /OBKXmfmrdb5fD0np6uUiNNmhbUH7i+QQk4WYXOTYKoxN6p/xJsrNFwN5hZOkc5Le6h2x
	 CC77hfUAwg8ap2jVC6OFMNyK7I9w41KwnV9UfNSliYJxFXdRXPvKdOztKeo4R0/WVUeQa
	 yGM7D0rtJfDQ0Sxanlm0ly4nttnXHMDPgfCCVOKemll6j5HZuaczyiWR1UlWGNkBv8W3E
	 YT/Ay85su4xNf3RDKD6XXmz1vAD81Vyz5bgfCwKs+SfiD0CtUx5+dSPpHsJNSmCT2Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280133;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p5C2AUbJEFHPig4kZEX+V45zCRD1QYyBPxcGkH9v0i4=;
	b=SY1uGcsEQE/7EX/ulEOs7VsoXUYYM9q6W4NGClAKicXZ3/kXZj0CemVmPxNkMKQ7uufN
	 a6hpLBjnfZcCjb5XPmIntKM13uYRQ71DW3KdC+DkdLUXulYKia0UH7vgSAHTddbknAMWN
	 rxiySkyFVMJ7UfExmfZ+gKNytiHWPfJXWjDlOo0GQ+LwohvyIkGrzKHNXzUTiTbrNZR4r
	 euPFYCfojl6GtXiTT7y0E9Q7uQD363/GdmvI/1RpNgG325plJ8Ditr0SDqeVfnmj68vrD
	 YTPMNFIxSZIZuyXUyoY/z9z3hSDA8akmOF/uSq8kXLWSlliudK/wc/GGGkdJmne5Wcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioEN4nb2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E76606A693
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioEN4nb2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75A11F0156C
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280132;
	bh=p5C2AUbJEFHPig4kZEX+V45zCRD1QYyBPxcGkH9v0i4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ioEN4nb2Qy+roOs8XeRTPEhnbjwMzFFXs+P38w5YI/y8FabGAL7hm46ji8x6l/tm+
	 ZhssV9YzNpmGJjSHz6zmih76PvRQhLmxWcA9pXeD6R0x7pzyZuSXlYgG+g8VREKfNc
	 EkSFpJrtuuEPrL4soFhgnoGuZi3xgcS7RUbzQUez6Qntwppp7WRbjvI+iM5Wka9Sq9
	 npzGyBfTvSnVTJZqZ5J5yKgsLRW1sBlnupm7IJXDqDz9PyxG+YIFO0DfcTDvIC1j22
	 l/bp7U+6GnxWMZ7kTMNX3osbaVzd8VPVAF7367uSfC3WRE8lI/XTJPDMCJjA26/qJa
	 CJoH9cTeMK56Q==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so4714131fa.0
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 12:28:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHeQoB9WKsuBheUBssG8NbEJSXFQnvooGOsObhIkKphwDTbQx5cWkY1QZBamtV6VwMPzXN4CJzSzYoI@vger.kernel.org
X-Gm-Message-State: AB4q+uH0oXpV7bhAlJT/zQDNLC2sF8DLiGDICTzvnerJ6Dy9XdldP3oX
	PgpOg2yMFswUyd2bZYbBNETXahWXPCH54cJFsWElOT9FqgYq+PuKSD+x14tMzxzc+wTPxY1xqkH
	3OUmu+zFka8Ns8e0lMetUcLGM7doaFy8=
X-Received: by 2002:a05:6512:407:b0:5c1:4ef6:ac11 with SMTP id
 2adb3069b0e04-5c53ef3d774mr28766e87.42.1797280131421; Mon, 14 Dec 2026
 12:28:51 -0800 (PST)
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
 <20261213173918.1574091-1-sashal@kernel.org> <20261213202551.3974476-1-sashal@kernel.org>
In-Reply-To: <20261213202551.3974476-1-sashal@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:28:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLnQqLZ9XFoYGCq=cDpJpFWZjFW0Yczs2zixvT_cZObZAw@mail.gmail.com>
X-Gm-Features: Aa3M54roSot1c9yoCM64_SgOxeO1z3Od27FJxnWeSQZiKhyIOEmCveoeJ5T5Lco
Message-ID: <CAD++jLnQqLZ9XFoYGCq=cDpJpFWZjFW0Yczs2zixvT_cZObZAw@mail.gmail.com>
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

On Sun, Dec 13, 2026 at 9:25=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:


> One more thing in that merge: allwinner,sun55i-a523-pinctrl.yaml still
> has the conflict markers in it. Under input-debounce:

I did a classic: resolved the first conflict and forgot to check if
there were more of them.

Fixed it up now.

Yours,
Linus Walleij
