Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285527;
	b=ObjNwCXuAwlIQy22J8asfZ5NicDyZIFHYfnYsBjGoasFLwppHCrbGPIJhqrW9/ETYkXK
	 XseyY4kcSU8w5UQgMUKwiQnog71p0x8X2UqemWfOhawIqaPGPX+XS/o3hOy1xrlR/Iy5B
	 S3J7zGDiHKHfmHsUFDi59RK3bIy1aKCyJmJqm3uyCzRyOGxWs5w5Vw4XkHiLH74ZbQ6rx
	 6l2Za1L4FJcEF1UE6fApadYivhCHyrbdal/AX4Em1+ZM+LFUaE4T9pC5jZDgIJaVE1paM
	 NXQlRdGSlisjh9/VFZBl/Bf+AcvIdAk+bqqOl9EpV0gKBdW8iJtt+bzGxHqGOWKtrRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285527;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MejG8IlGFBqV548pRRO9i/ObdmEGXA6og/Eey/Pv+3A=;
	b=XFYXRwv79VnYfIEbl5T1gVdPd9cSlOpZi2bfGs1l19aYTeJziTMV4cCFB7HvLsUZ5N/2
	 RZ2bCznRKkd79/eH8k2GisyV0N7dVJzEiiUK7gBQleusFGxGh+vf9C9ldW8qSJkrWqcC4
	 /nERHKLxlGc4FfpPHRli09sjKJmcHdjym/hxz7SC7LA/eJX7WxbrZ+/DFHADefbTKRGRB
	 jVSc0+YwrDl8GcNj8SYrIdK/PyUVFpuDMeoLAqx9pBnyIEfCgeykpo61ZZ99Zi/en2Rrc
	 x7aDfHdLChso7CJgo5cbAGai39fdlmhJkcsQdy52hLF/zpap51RS10AF2+2bVcvLveQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzCzH1f5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D27606A32F
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 08:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzCzH1f5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2B311F00893
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 08:12:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796285526;
	bh=MejG8IlGFBqV548pRRO9i/ObdmEGXA6og/Eey/Pv+3A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WzCzH1f5YtLkfFgUzzPrd44+o7k0PTvvy/aQRnbFoAk0R/y9XWo263hXp4f6p5c7W
	 mU2aGhpe4fmRR5UF979Fc+6qhCdFBCvi5LazDMcCv9bBK0OqIfs1kPeyxvYQ74WHkL
	 2ch3+/rhySXI3UotICMxrI4GGGhTLCHQRnCaO18C0O/28bPdtb3xs1r/CuVfX/KjAN
	 C0Yy8sPtnmd93yW58uGWabB4iPOl6/yv4v4ygYniVM2SE0J2vFKhFq6q//lERfEodu
	 ycz413edcSHSA7OxFawVrXc6T/Yorg43NxEKxmwGvXdM5OdK/fdOG7LjlvWD6XFtrJ
	 FHAEOflxH0/TQ==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3acef9307c7so118995691fa.2
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 00:12:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG1x9gpBnm7y5Lz0DfhqQaiLIDUQeE7gVMQTdsEbDusTNRc8XARDUxIb8Cp1IkQ4b+gBpCxK+eBTxDO@vger.kernel.org
X-Gm-Message-State: APuU4Z/3/CaDGLyqPJo+Lw2uXI732X6KBWe+VZvE/6m1Gf5g7MnE0+eb
	4Vy7CpG3hykCRe28ovdm1hHUx9Vrta7mzSnTQm1gIl/KFYdm7WMbGUXgCRmBIlgdtAqIrwaX2FL
	FrlpnScnEm5XrjND7ALFplEcAMx4tXws=
X-Received: by 2002:a05:651c:43da:20b0:3af:9509:b62b with SMTP id
 38308e7fff4ca-3af9509b65fmr61511791fa.20.1796285525599; Thu, 03 Dec 2026
 00:12:05 -0800 (PST)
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
Date: Thu, 3 Dec 2026 09:11:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLm6Gf9kvO8PiW+LwURv=3EUiMYE6oJFwz1S-q3Ywoz9ng@mail.gmail.com>
X-Gm-Features: Aa3M54qvtVbBjQ1uMZHrzU4TvEiLwhi59HpaLJvHg6mz_5XcKOZH63F45DSBO3Y
Message-ID: <CAD++jLm6Gf9kvO8PiW+LwURv=3EUiMYE6oJFwz1S-q3Ywoz9ng@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: starfive: jh7100: Reject malformed pin properties
To: Zhiqi Zhang <zhiqizhangg@gmail.com>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>, Hal Feng <hal.feng@starfivetech.com>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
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

What I want to know is if such a malformed pinmux property and pins
present condition passes the device tree schema validation for this
driver?

I guess we should check for this kind of stuff to some extent but it can
become overzealous and bloat the kernel with runtime checks of
device trees that wouldn't pass validation in the first place, and the
boot chain should protect against attackers inserting invalid device
trees so it's not really an attack vector.

> -               if (npinmux > 0)
> +               if (has_pinmux) {
> +                       npins =3D of_property_count_u32_elems(child, "pin=
mux");
> +                       if (npins < 1)
> +                               return npins ?: -EINVAL;
> +
>                         nmaps +=3D 2;
> -               else
> +               } else {
> +                       npins =3D of_property_count_u32_elems(child, "pin=
s");
> +                       if (npins < 1)
> +                               return npins ?: -EINVAL;
> +
(...)
> +               } else {
> +                       npins =3D of_property_count_u32_elems(child, "pin=
s");
> +                       if (npins < 1) {
> +                               ret =3D npins ?: -EINVAL;
> +                               goto free_map;
> +                       }

Three copies of very similar code?

Create a static helper function to check the property count.

Yours,
Linus Walleij
