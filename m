Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131794;
	b=HrDru4SRBZm+lVBlkq5imzyppK5JllTQilBytZw4BW3B745uLORKY1gGho21dL/DgaNV
	 7zL6+WafcE/682gbbqvJax1jYGG70t85r3EKjBaLeiL+4kdSr3jjGGfrsB9211yieMA01
	 TV0ZcHBMm6VRVKIb7u3gBEf5IaQG670KV2AYvfHOkiBTDV8/LheQP/IFJPt7s5LWCxdKk
	 1vKFVPZpak+fTgSaaieeCzW8y3bmIbPz1zpXH1n3wJopGJkOSD1E7DHans5dCHF2zuk8X
	 L/u9gmI3ZHukSxP3/XgkC6gqIVE5JxxzzfqEOwfHV1XTKxt9ghqplhSQULEo+hnQoVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131794;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p+kEgZfHAgZ1N+Hh8T979lksWVDqvEjJ9F+yQLqXFSY=;
	b=CH1q3E1j5zue4IR84JDEkuE2TD+DwxtJc8v5jGhD62qGna9jQx3dAj/9vy4+Olay7xJh
	 pf65WkBSNiRObNW/T3gQgR+YUjh/q1leflV2PkmD8Lu0m/qDo1M1u4AJSCZ8aLv4NyJaX
	 zsOLIoFmKupaqPdiwashn/ugh3cdheLgJiHl/xX/ZoGYCemI/dX9zFVzCJsUdhggWySGR
	 dSdUJqSRKWJBprpRdDHI58thfUzPyAcippLQitw53r0J2Sg0vHwuekE3Fc3G74OvYxcHY
	 zuUYQBOn8LYONYJxanDM0b29bd/OE8A8ZNfmA6ViOBKWSGJGRuOrBFjX9rRdg4KBlEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=advge2gI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B60606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 13:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=advge2gI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8951F008A0
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 13:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131793;
	bh=p+kEgZfHAgZ1N+Hh8T979lksWVDqvEjJ9F+yQLqXFSY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=advge2gIUtgBsqwkpvpPuPGjKClhjZ9ZFddUysMOBb5ijj1vpmEc85TVUm6A0xguN
	 sRIN+dB3zviLFKIQ6Xke6AOlC8sR1y0C7uZMxsf7dwCWcGjf7WkFdi/n4pO3nJnnlP
	 xZ5JrFhp+v4Q4iaID9tcLOs1j6eVGg/vUtZW+mAXg8F2wnCupBpu+GeNLdKkOwURRB
	 +9ut8cI70vtQMdfG8ZAvdoLdmchqRAu7iotwikGO75Kx9hKogeyHAHUwGZNPxidKrV
	 I4d2J28uh9dMQSejLTiX/BYsF2dLEHCEetbdj3eQ4aNu891ozAx9kST3EnaPVmYe0Q
	 nP5TqRuRltn5A==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c126f80426so11030226e87.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 05:29:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHgRgkwhkqFhlezy9Yw8iElquhswFuE/65zNocGVXjb2vr5hoRt8EOkr1fdBPFwF4p3s+RZ0zacU2/J@vger.kernel.org
X-Gm-Message-State: APuU4Z8lYuUwpN+4G9Sw84EIzghd/WplEzJHMyoPH035L8pj9uSsA37O
	ZqNYTufT1awQEDS8WNYvvAX2nIJQCCYSj1Hcls5XHvp0xIg0qAZO2jARXwKx2h2JymbBb/VgtD4
	5Y++SGxTyAL/Loy838NH1oKGNbUHSnAo=
X-Received: by 2002:a05:6512:318e:b0:5c1:5b62:8bb8 with SMTP id
 2adb3069b0e04-5c1bc8c3a0fmr11874665e87.67.1796131792315; Tue, 01 Dec 2026
 05:29:52 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125060741.14033-1-zhiqizhangg@gmail.com>
In-Reply-To: <20261125060741.14033-1-zhiqizhangg@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 14:29:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLkNte46mEzPA1RUq0EzS3fXsCWoODCOMTxkUm_AtQ5rUw@mail.gmail.com>
X-Gm-Features: Aa3M54rRQPGrcLMiHKqWZNzNGYCfY7Ik3dHwEornL8YoFTzemAeBcwdfZVjmcd0
Message-ID: <CAD++jLkNte46mEzPA1RUq0EzS3fXsCWoODCOMTxkUm_AtQ5rUw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: starfive: jh7100: Reject malformed pin properties
To: Zhiqi Zhang <zhiqizhangg@gmail.com>, Hal Feng <hal.feng@starfivetech.com>, 
	Changhuang Liang <changhuang.liang@starfivetech.com>, 
	Jianlong Huang <jianlong.huang@starfivetech.com>
Cc: Emil Renner Berthing <kernel@esmil.dk>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 7:07=E2=80=AFAM Zhiqi Zhang <zhiqizhangg@gmail.com>=
 wrote:

> The JH7100 binding allows each pin group to specify either "pinmux" or
> "pins", but not both. starfive_dt_node_to_map() uses
> of_property_count_u32_elems() to decide which property is present, so a
> negative parser error is handled the same way as an absent property.
>
> A group that contains a malformed "pinmux" property and a valid "pins"
> property is therefore accepted as a "pins" group. Similarly, a malformed
> "pins" property can be ignored when a valid "pinmux" property is present.
> Both cases silently accept a device tree node that the binding rejects.
>
> Check property presence separately from array length. Reject groups that
> specify both or neither property, and require the selected property's u32
> array to contain at least one element before sizing and filling the maps.
>
> I found this issue. OpenAI Codex helped draft the fix, and I reviewed the
> result.
>
> Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive =
SoCs")
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

Can one of the Starfive maintainers/authors review this patch?

Yours,
Linus Walleij
