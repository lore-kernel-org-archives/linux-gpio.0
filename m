Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911233;
	b=ICdSRRLlY3UEIqEYmTfN9IdNOfSgBUKX0d3E7Q+Bv+me60Tzwtd0LSOhc7Qk3NUpbSut
	 rT1S/VmogpMQUkWm2YgwUUj+0qRCR97OzeksnJjspfS+8NSeBT6iCXEWUdIusW4NeW6L5
	 WR7scXmhrwDiHM2Alki/gei61sDoAvI7QtP2SjCMXxAmkQ0nqENC0ySbtejZCa2u0d79G
	 QqoWVKpz2veCvdi0EuezO3I9b4rkcYRrqaKo69yA84MSBx4wkNzSlIgPIUqzS0TiEredQ
	 RdKPgnSNbC3pNsIZ4cBB4x+HH66FUZ2PhoR57KWa7R5fuLo+V+q213QbRzGyFBWY3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911233;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jsJe4aqkjS2fDm0lw/ijgH4w3HpR1X822Mi9D7Txj1c=;
	b=dWgccgZLa+BqfPGfO15O7QERqXFC62rWHpP4lqT3P+DQJKtXmPx+dZNonFqChTsoBatu
	 bg9pBrabE1aunbVK3RiRpztFW1XR6uqbBF//9Sm8fGP2j9IXuH6LprzsJnRaeL/bHjkrB
	 sPP4QOlXyrKw8c4ZTaXrCai0+sQYyfMaL7aXjBlr5NsDmchDhIOz6flUXz9PGJTfviXe8
	 Yex/h6QbX5ELLm8Lx481jclwSJJUopAqPGHkYQzTCigpLwT/5EPKIbC7Z/WBopjR2LkVh
	 mlHLLNimhbPKfcI2kNrVtD9SsbQx3X32GXlLQhJW7trMhSwrMn4rsZ/gyeli0lu8Yhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6yDTS1Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694F6606A329
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6yDTS1Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C0E1F00A04
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911233;
	bh=jsJe4aqkjS2fDm0lw/ijgH4w3HpR1X822Mi9D7Txj1c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=i6yDTS1ZfnerDK003ml22a60p8cAXkcZGPXsa7i8wumZFlHwngU4ZS9PDyztsmJIp
	 GD1hetTPr4jL/wB3GzokTAewr7DQdTwi1Mv49z1L7ba3K4ixaV7jZ0DiQR4wYoEEI2
	 K6cCN+SBdgOfcyoFMMLsqYK+qy8NPN9MUzY8oEaNOTQR22OyZDjUJaqkXhyyixCVoD
	 c15LRyKt7AfeyIaMr0xD2dzG7u3tIOaYynxlSd9si2QGakvS1GoTZ66g4zaldh32vn
	 ckhQ1Z2kcE4akEJwsP6DrqEJcdw30WzFqCDfUQCoFA0LZJDfYZVT0DWliQZuDOyPZQ
	 /3ExOJYKYMY9Q==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3974c774fso1533515e87.3
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 06:00:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFG9nqvHwAHPmq3mQaVTQh3S/+E38Wzy+oUfBULETg8IGupP2fSakYC5gUdbn5U2Erj0jocBNB7HV5a@vger.kernel.org
X-Gm-Message-State: AB4q+uGoYFsr3PQZNuWHL0HFotgPD3HzrBjWnm9L6KCTle8avqjA5GEi
	96goxYZ8ojIyda5cjj7/RJzpnklWa8RfelOND5ZhIwcP2mM+kAFGb7mAsSStrfJGSG44HwDqAL/
	ktj5MALNAJw4GSQNgZkeql6ATtvaTfdM=
X-Received: by 2002:a05:6512:3090:b0:5c1:53bc:cb65 with SMTP id
 2adb3069b0e04-5c3b4c7b5f2mr1480583e87.52.1796911231555; Thu, 10 Dec 2026
 06:00:31 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127105346.729300-1-flavra@baylibre.com>
In-Reply-To: <20261127105346.729300-1-flavra@baylibre.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:00:18 +0100
X-Gmail-Original-Message-ID: <CAD++jL=e+50Ugz3Jx9sv-6YcZ0PQN3Y+-P0jB_Nfs-9+50dSHw@mail.gmail.com>
X-Gm-Features: Aa3M54qOOUj2M35gWVLs5hErxTrN1ZCLmDAfDgcft6CzW36T4pz7ywSf_PaAQxA
Message-ID: <CAD++jL=e+50Ugz3Jx9sv-6YcZ0PQN3Y+-P0jB_Nfs-9+50dSHw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: mcp23s08: Protect temporary masking from
 concurrent enable/disable
To: Francesco Lavra <flavra@baylibre.com>
Cc: Dmitry Mastykin <mastichi@gmail.com>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Francesco,

On Fri, Nov 27, 2026 at 11:53=E2=80=AFAM Francesco Lavra <flavra@baylibre.c=
om> wrote:

> In mcp23s08_irq(), the code that restores the set of enabled interrupts
> after temporary masking can potentially use a stale GPINTEN snapshot.
> Although the save/mask and restore each happen under mcp->lock, the handl=
er
> releases that mutex before calling the nested handlers and reacquires it
> afterwards. During this unlocked interval, an IRQ mask or unmask operatio=
n
> can acquire the same mutex and change GPINTEN. Writing the original gpint=
en
> here then overwrites that change.
> Add a `irq_enable` field to struct mcp23s08, and always use this field
> under mcp->lock when modifying the hardware mask; in mcp23s08_irq(), remo=
ve
> the gpinten local variable which is made redundant by mcp->irq_enable.
>
> Fixes: 7b0671b97f08 ("pinctrl: mcp23s08: Get rid of spurious level interr=
upts")
> Signed-off-by: Francesco Lavra <flavra@baylibre.com>

Can you look into Sashiko's comments on this patch?

Yours,
Linus Walleij
