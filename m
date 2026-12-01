Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131557;
	b=p+v8wB+FQY21kohT8cFfLhn8NLZqlcLkG+Z4kZPprg43ZcA3OSPkh8+kx8SaPa/otbjv
	 TY6IULdyjI5LAC/5D5bstkUx1yfBGG22i5iMpVwVZJI8iIY1M/2hSeuAslrGn82/VuVsZ
	 QBcee4hULTk4nbIXoU1IT6CVE9cykPvpj7gTAUI7JdX4GG5XGzkyUjo8RCF/IkiBc9bdp
	 6Crro9dsNRacOouF1mj3SXQE2mmzZuyLKpX+vu2E0s/IIDGpuxbppXw4yWkXGaSQNnnde
	 ujwHCm7Kaa0Eu/CXuVUZ2JCNM4vGFvs4FHa8oGPbDP4rTtv9inBKCOVfmtiMhF1Hgtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131557;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8kLohyUZgvP8rLGzuGLGcHPUB6wKYoehXfBscOg/vfs=;
	b=qWegojes7i3HmjzX+u8D5F4FcTh/9d5MDmfOP1HGVw509+UYW6JijzqbiYSQ4HVzjN/p
	 cCIBJ4k+sLk8wfE+RkM+f8ECNxtcEBG4gftsCBGdRAMsWOrs2t+s+G/kudYPTRu/ahFlC
	 UoeHkFMt3GknV0P7zOfihNATfky41QC7bFFf4fF3ptlCfQTD+FeADbNxfxIfDISbD/kkP
	 VttTpDONMKFTCduJPb+HVTZns+TYE01q6LfYS53+TDD/c40ER+ma5WcYk6r8lXXIDNza9
	 QM+Ja3AwnqCOo3Q18mP9dF96S55KG6IyV99FayiF/NeMq3PZB68ePKd5OtuBFV6vZUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=df0GDhoo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99899606A32A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 13:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=df0GDhoo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3FE91F0089B
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 13:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131556;
	bh=8kLohyUZgvP8rLGzuGLGcHPUB6wKYoehXfBscOg/vfs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=df0GDhoocFXcANYv9SD+MVHL5brE34m2VAJDy/EziX6VDzQ5pVVx3ca3ctP5eQTZq
	 3Mqs0Fezd65+nSBjZb4kA0Z/rW6yXqt988ekR6vuuBQNs1XZByGsM8p1QqGXaGW76D
	 E32r7NvweZQbjLoebuUEZmLpqAUE69Xmjpbs6g4S562spQnA8mZE+Cn8NJEVK2ZU8p
	 cBudjXBJSZcj0GRWhJ1dQd0xSDfY9RefmwprhZuBfgMaC8eMqnozc4evFIvV45X5NZ
	 RxptRH20OUcN3vH2hO3A38jKFHCxA9rBJPlwPLTzOdn0lRjZ0RgfJY3Iclh0jlNL1/
	 DXlr41adt19KQ==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c31369ae36so4787762e87.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 05:25:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHrK0YZCzrCfMkGuQSXbFTW0K2PgVgoBw5cI8Z3GLjdNFjblCUTPhnQ8PUvNS4AXJaEfOjUInhVcC8t@vger.kernel.org
X-Gm-Message-State: APuU4Z/QqntWaVPg1NK2R4m+3YeSjINQKszgJnyc04c7PUTlVUyh1XyA
	1Fumg7hTF/hvZ6UODfngnB5hxJDCVabxzUnC+dFF25nZvRvHwTHXT/CvKNnjdBqiCl21kVvryWT
	6RcB+/9kGqtEL6Yo3L5av9I+fC/9GrGg=
X-Received: by 2002:a05:6512:3087:b0:5bf:f2ec:452a with SMTP id
 2adb3069b0e04-5c1bc84e69fmr10513146e87.33.1796131555603; Tue, 01 Dec 2026
 05:25:55 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
 <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
In-Reply-To: <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 14:25:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com>
X-Gm-Features: Aa3M54rEI_T_R437JXPDltmyIdlyUKIiiinjfPTSVvNWb5EVj6RLx79b1RS_zds
Message-ID: <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 11:48=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
> On Tue, Dec 1, 2026 at 11:47=E2=80=AFAM Linus Walleij <linusw@kernel.org>=
 wrote:
> > On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.=
com> wrote:
> >
> > > The DT pinctrl helper numbers the IRQ banks from PA, even when PA has
> > > none. The A523 got a DT interrupt for its unimplemented PA bank to wo=
rk
> > > around that, the A733 would need the same, and on both PK is written
> > > past the end of irq_array.
> > >
> > > Number the IRQ banks like the static drivers do, with irq_bank_map fo=
r
> > > the A523 and A733, and drop the PA interrupt from the binding and the
> > > A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> > > made-up interrupt.
> >
> > Patches 1+2 applied for pinctrl fixes.
>
> Uh rather this goes for-next because it doesn't apply for fixes.
> I guess depends on stuff merged for -next.

Andr=C3=A9 tells me these need to go into fixes so I'm awaiting a series
based on my "fixes" branch:
https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git/lo=
g/?h=3Dfixes

Yours,
Linus Walleij
