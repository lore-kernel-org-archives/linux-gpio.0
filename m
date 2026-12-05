Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508838;
	b=t6ZTKvW0I5EvNjVWiQ1YBsn65qoYgq4+nQFqnU8w5Hyzh4aZI0RBkkhSzChNIY858fg1
	 gL/CeckdsBBqYQnrNXKRsJXWvMxL2r8lJGk+KlodHwpgM88IeDE6pa958s37hCRpOGhrn
	 5KVfsyj+efaZllmNAqWmAWQFHDlZcifcRbUiUprGq2nfig54t5ngXp0IjSDjHXotOzwxn
	 LbDbTcENT+4yxLtNYleMg3OB+ODIYdHzF7Qzw3MH8Su/JjVwQXLMoVaXr275rBW17UvGk
	 nDhpFJEq5nlfAu2fXjrNtoO3V/3fayNUUxtdNn54xkiCzQsI+lAH9R+FSCnYwzteYCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508838;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jsW7y+9JwcT6M5XqvD58yQ4asjyW1t6jeGT65l7oK88=;
	b=WDLFDZTTDYCe+KINgZUC8ULzNQseCL/3N1dCzC3ksOPvTkkPTEO6Ss+2kXN4gG9sCvo2
	 vQquwecS6GPQLdvfAhxB3I7t+EMoMgqbNAqm2ye7GUqZaHgHoPehg8nSNeDwlki1BOLch
	 N1g878pIytJuG1rxXHo7bwCrPs04w7uTpiZR2qvHEb+drfS/v8EliHDdAKb3Z8fxd6eag
	 ETDzs5LZLi4oKJG/dPIaaJljLr57ohiWJvQVFbO5ukmpyNCy1jxsYOWGKIbxPO+dR8zuT
	 CF9EdiVV9ERL/m5n4PKNO88QQZ55f43OIai/EQlS9aXKYL+3zCGTuOjbNo9WIaoJamg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCwRy0pO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F9A606A31F
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCwRy0pO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5111F00A10
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508838;
	bh=jsW7y+9JwcT6M5XqvD58yQ4asjyW1t6jeGT65l7oK88=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bCwRy0pOfUlDewblHuka0XzpyJNWXEACDMutB1zr+ZAK7yDvpVLEQ+S6+5fUD1SPX
	 4n53SUJPUIgwbhrNbipA7fsRpuSzZnvvgSsL2rCvMM90ATiZyBEELipFe1j5gN8BBY
	 h8qH221s4B2q4K8UEuMw8SP81nQqkQIFJjXfFEMjoI8PA6XbdBXacP244nhKm8TnUY
	 3jnaCH18dAwp6wnLqNt4muklNQOF4MNASuBxfTiulNqGo/xQ1YDpXPLRyiayHm24jp
	 XORgOalNGKGvdvf+1HvlX0JiObGjH+wpyXh/VHIDOOFA4MHR5nooG4udDoHNjIrxmv
	 NYrX896GCr4Mw==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so18577831fa.3
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 14:13:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF9DM4lr4x9Ds2XVjSbXoowLZsrYmh2I+r1+zB1AMTtXbmQa3JOw2gYHpHJET7mHSOXdAHbjXjFwB2h@vger.kernel.org
X-Gm-Message-State: AB4q+uHSM1XxInimn9Yy1YBlr7mDQRN+OqxmSd1yGJON5/6jDdcUIDbL
	frzXNtwDRmYKP9S5yMZU8ogpEaoxI6ta4U4W7lz4cjeI9hOixEas3l11e5Zazp1JMh/CkIWGRL3
	ASCDf4MUFBIPUJ140IkXNR8kXO3o1VYs=
X-Received: by 2002:a05:651c:3135:b0:3af:fe52:1b84 with SMTP id
 38308e7fff4ca-3b004430e44mr16510751fa.14.1796508837154; Sat, 05 Dec 2026
 14:13:57 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126104954.441427-1-alastair@d-silva.org>
In-Reply-To: <20261126104954.441427-1-alastair@d-silva.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:13:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLmViw2Sxan+7YRg0=mc=xs7bk_VqKffOn1B5RfC9mmZNA@mail.gmail.com>
X-Gm-Features: Aa3M54pdzIUYT7nXMOMESifCbIWacFir_zBqh4vqwLMpSjsJQF4rNHnACjW0_m0
Message-ID: <CAD++jLmViw2Sxan+7YRg0=mc=xs7bk_VqKffOn1B5RfC9mmZNA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: Drop unused parameter from sunxi_grp_config_reg()
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Andre Przywara <andre.przywara@arm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-gpio@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 11:49=E2=80=AFAM Alastair D'Silva <alastair@d-silva=
.org> wrote:

> sunxi_grp_config_reg() takes a pctl parameter that is never used.
> Drop it to match the original signature.
>
> Fixes: 8b367fc08be4 ("pinctrl: sunxi: refactor IRQ register accessors")
> Assisted-by: LLM
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Patch applied as nonurgent fix, dropped LLM tag.

Yours,
Linus Walleij
