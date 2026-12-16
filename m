Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413162;
	b=WxiKRUuLIF6mnaCV+/H8RMNu6rtWANIX1K774kGQrEWCGOl9Byep+jolNZViQL6zt+eO
	 OayX9Dk4kaRuwtNQf0Z3mk2waBURRdBydajxcrEOKGGw1y7gXW+vjoGgUWvgOjLlWbe70
	 ZwMQ+BNyWB/dcTyjoy0Xr4EZ8eKiknrCMwzbgKP4ZQsuKaXPDVri+PhhgbpDqz8/GsA17
	 arY8eTqtn7RNq4jiCTGJ6vkVZMmS/zTpeta2nBeUoodZxHLfln1O6ojDeP/i6nimo0g97
	 hvgvwVcfjaQ5qoujen9G2LUtKM7gDDRAVHWDP2Jt1X+6WW7/NnrjsqrNDnyoyU4wqCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413162;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9vL2JUyBBLPlq6NBl2rWF6QfljiIdDRTrwLssKseeFA=;
	b=BcsXfuEArRl+020cj2vG1CWy4F88fYYXPjZLAB1dO1Hx/u9PwYB0TI8qm2mc7fs67rGO
	 Xjwnf4+YD3MIA+cSx7wB6IYREpwiR57JYqK48vWghQgK4rCsC7VYxabUa+kXHtqUl7g17
	 zQ6BnHQFdWCXrJLchd9EORJ3roBrqxbKVtJKzJWcCt7sJ6OPIL6o6vOfaI3H8Jobts9mn
	 DDf+xxi1px0c8KWDcdNOiWRcT//i/L3ZyBemqEq67XGOcF4r9HrKQYulvdwtr0454iTlY
	 OYeg3N/w8Ve/wBThpg8zvIPO0iuZdgaKAnkIiqr5CxHaF7mVFpz0fYHGAmc0Np8SNlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDs9gDWo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C44606A321
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDs9gDWo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 208271F0156A
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413162;
	bh=9vL2JUyBBLPlq6NBl2rWF6QfljiIdDRTrwLssKseeFA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IDs9gDWomcNaZR3N8gCGs+HCRJ5h1k392E2+uFvRHlbfM8wS9K8EH+Kfscqz64pB1
	 N7rWqTmrWch37pbfVo6z9+hpNvE82FnBZ5n4Wwzi0YrOSbfwis89AEaRQtGpj2Ks0M
	 qz+nXFAe/iJuYM1lr8qKilMyHoAFLxto5xl/jSPeFyniVpKJqAkwE1P5P7eoY1xYg0
	 Dvsc4aW5QFruGBZCw+wECaB6nbws5t3E1IH5B6QoY7r7cZL5DpgRPm0W6fNxceE3/r
	 5rDDZFK6I0MEyqDbK3QRc1E6sErdFa/P3KZYDFW+1pV3cyVHsIbFmqSr+ANyOrBIPV
	 E/gzbY7kU1s3A==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so1217197e87.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:26:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEA2A5xLRjyMEoX+uCNtR/ech2WC0urUtTvPjl8mG37GOtObj9urDOtegqlk/JfilYPdJhZJ+PAXnBP@vger.kernel.org
X-Gm-Message-State: AB4q+uG9Pbs0oAdy7JeyuuVFL3i7lWiXgLSZiwWDcMjk0kACSjQ+CO72
	3J/pXVReKBfs0Fxv4Ud4uDfyMc4SQYueUkuc8JqwfPG3RFzGUFuIJPEvh7IFAux0LGY5UiKyoQz
	vvb3dHLVKC0C3ZrtQBnh+yUZV5xYZjG8=
X-Received: by 2002:a05:6512:4012:b0:5c5:4fe7:f474 with SMTP id
 2adb3069b0e04-5c54ff73852mr311621e87.26.1797413160859; Wed, 16 Dec 2026
 01:26:00 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215163318.2861664-4-conor@kernel.org>
In-Reply-To: <20261215163318.2861664-4-conor@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:25:48 +0100
X-Gmail-Original-Message-ID: <CAD++jL=c999Cfb06FwXLZaq80e809JyrpTHO4J0niAoxRFRdhA@mail.gmail.com>
X-Gm-Features: Aa3M54razXj_3JeM73YNwMOI2y4_pRCPL9VxjoybFwPwkY3CcpmdyZivoqj_xYk
Message-ID: <CAD++jL=c999Cfb06FwXLZaq80e809JyrpTHO4J0niAoxRFRdhA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pinctrl: mpfs-mssio follow ups
To: Conor Dooley <conor@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>, Jamie.Gibbons@microchip.com, 
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>, 
	Daire McNamara <daire.mcnamara@microchip.com>, linux-riscv@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:33=E2=80=AFPM Conor Dooley <conor@kernel.org> wro=
te:

> Some stuff pointed out by Sashiko on my recent fixes wasn't worth
> dealing with (IMO) but these two are.

Patches applied, thanks Conor!

Yours,
Linus Walleij
