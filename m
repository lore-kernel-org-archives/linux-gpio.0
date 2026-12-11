Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994320;
	b=gvTSgyB0V2UnRktze6W1bispD9LVck5ZQvaEFgvGKKbFFWAGjy6YirB1k27odHiMA9xt
	 vK8HgTm38teTGuOyf664VhaDdwfKJPZpCGJ9sop6K5nKZ93ndslWQODhtRZbt4yyqZQU4
	 GsFrjp+YFcz+/+Z3g+lT8Y5NUVhtL6TcuDXZIZ5XO9ruznuLoPNL9EnNG9lnJtuN69rHQ
	 5SjbymhhSXmbT1I8yqpBfUdIBXf9n2FcwKfGVmNmRpNXEL7ETUsei9jHOvXh1mCVRS2pS
	 7epUKRiSzJw9DlsbbVaIwnkRkzQAg0j6fffOKF9yWxX1N5lNtJn4zC1EzzEz9GlT04g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994320;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oxMo/sNyQk5n67WIQxEsemyRKo9eXqp3RUI97mChb4M=;
	b=EijsJtw+IEJInWgVaoI9IFY0GH79ohvZx4U062L/XZdhQDOXIon/i19eDimQVtQ1ViVL
	 rpoLhtpDh9L+yS5VU66wF7AaQQ1Kw1xM0UKWRZ2avhcGNx9d7qRScheqiycNJo/nrUul2
	 cIZSpU7zoLKUa45yF16elJhKlhqdpBo6OeZNqlZfDLgjfdZpKL7mr/KkDZLYfibnKfB8Q
	 qIBj8Alfxb+DrT6YADjngYHWnezdyZ6ddxRRPZ8nJFxAfdbHptGHsiqf2e5MdqdZtuaWe
	 WuIcD4lmzKQ/hRiNioF28cwMxz4JEwZOrbUYydnFLMelSGu8pVK91z2ZcAsEiNMh+TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkMZQJAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCE4606A329
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkMZQJAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901971F0092B
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994320;
	bh=oxMo/sNyQk5n67WIQxEsemyRKo9eXqp3RUI97mChb4M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PkMZQJAeDCTKOqN/lHFKZPAsTcRkkPIJeaF8OSxyPmuQNUbzrY0gAHdTwGoXitUKT
	 N8gPWfcFeEsNAw+AbgARQIkxT4i5Ovlr+rBHxk5Fn9Lj6nCSKL5oXhFp1KExZSEazD
	 qKq9Rrg5+HNe4oVXkFFuXKd7iYOK6aAEEc2m06Q9y7OcAcQFbkdI4qEVxpiqu1BGQJ
	 g4vry7duuXWcMmOQdIa3ZImF8P+B+f13d7ZLF3TvJWbnZorPanUtgjA8zWRgab4U5c
	 rbYEc2TGlqIV1Yjw4yeONw5izm5EATqb7wGIvR99OVODlvbRSwV/DysaZKl/m2BYaK
	 KT1Z3yoBqJ/pw==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso594303e87.3
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 05:05:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHfbUyUPg65abB80Fk+5RPrmTGL8088OAilM9KtFfMD5rvdeuHuIjTgE0+y5URn36iMLA2nT4qv/bQC@vger.kernel.org
X-Gm-Message-State: AB4q+uGtTLvBBCS1TYdbJ4V0isERW3ImPH+8os3NFWCqYSJ6LtYrdzxZ
	tmnDbb7JhYpzPgw/u9zPU6sc+TKs/cTKrDt9jrv0lEV9JCyb033G/Yt9Mx+6tfWPrRoSbSxmacd
	K6IMicpEB5BpigPiJYCpofMhrcMTe39Q=
X-Received: by 2002:a05:6512:3e08:b0:5c3:a778:9d06 with SMTP id
 2adb3069b0e04-5c505561c6fmr690327e87.64.1796994319286; Fri, 11 Dec 2026
 05:05:19 -0800 (PST)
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
In-Reply-To: <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:05:05 +0100
X-Gmail-Original-Message-ID: <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
X-Gm-Features: Aa3M54oxQWYdoPswsyPquOOkWIERfI8zfpYicTrpzfZlAirMKZJch8xHmBuDg48
Message-ID: <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:03=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
> On Thu, Dec 10, 2026 at 7:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com=
> wrote:
>
> > The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> > PortA. The A523 got a DT interrupt for its unimplemented PA bank to wor=
k
> > around that, the A733 would need the same, and on both PK is written
> > past the end of irq_array.
> >
> > Number the IRQ banks from the first one that has IRQs, map them to the
> > hardware with irq_bank_map on the A523 and A733, and drop the PA
> > interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
> > PD, PF and PG) then needs no made-up interrupt.
> >
> > v5 RESEND:
> > - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
> >   carry the V861 context
> > - add Chen-Yu's ack on 3/3
>
> This v5 version applied for fixes!

BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
you want and means less trouble for anyone as well as long as there
are no conflicts.

Yours,
Linus Walleij
