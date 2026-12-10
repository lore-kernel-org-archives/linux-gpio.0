Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908489;
	b=KSpoJTBN6qJuH/kUobVFO59vQYi6OqJRgn4iWV124MpjLMfGxIFXXAJtpSILAu2RYY4v
	 rrVS83eAKRfmTwdWUCdrq/Fs3IG3n9xk+CLaZ43K4AmD4XBkrHMqdcNlIMRFuaEXoq7m6
	 vMYXQh1E8WcPObE1LAMGYf1pfWmYaDwW6grfzssfmLjnpqHgst0DI4YaZN4SxbumQpFDn
	 TA8fTjaKkLWLNYP4MpqHi3FDJg5J/Trh297eRBuMhDykhQWeUQXH7dvmAbgT3s97D2je6
	 9T2hRPVLYkYKZc5K4QX7ArrWqLHZnWSbOy2QOr1k//0/F4Qntvok4s2200gxgNJpY2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908489;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J4zMoEdqVUZsrQ4eL1cMRppWNhBh+oRaiMZmu/cDIGk=;
	b=GwL9o/Z10ZctsW6lBQvtiril+CArja1HJUrnmgKNcTujDblELWIUM6rwpDA3pa0doURp
	 owxrcNKtKasb3Fk+q/sn/GunU73OceCTnV9cG+iq1uuSZc72+bYIwmhjdPTju2opX2qhX
	 eosE4FuGTaMjANzmvpl7AvJCl+nd974CH/iPOey86fNlifldj7IAalFtM6VjqyoUEZYxB
	 RDgyTiS/yysWtGJ1DJ21RKPseQH5qjJUDgNxnRn95ldPSDGF4VNzrTjnwBoxK6ppVlSiV
	 5CzEk4ZSvZQj6e+U0qlfqVWnIWphLhsg/YOyToC3t1+GQrzQYFf43GTTjwejXFREwEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+IW4lle;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76210606A32D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+IW4lle
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17D1F1F0092B
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908489;
	bh=J4zMoEdqVUZsrQ4eL1cMRppWNhBh+oRaiMZmu/cDIGk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=N+IW4lledLKCLIQyX0VfvzvyUM4abH5+3H0eJ9w1GPnkXgjrd9gIikWrZGeNldAu1
	 HgZutqIIVyvGlikQdkRktEI4r0KBUq8SVI8sVMWecnHZ3F3BRk/VVTSFvhWFhul/Vg
	 5rUE0VSCD+kiaWait8I4ckfYyaBassuuDqdXdbwjYhlGmDE6ifugi4sO8uDQ0Cnfof
	 EyClz2mNhiJzFrl1SulDz5o+XYX4PBAt80U4k6ES1c2ydbzYe8OqcTOJrrPv2xQO/d
	 isQ06DEWKiJkLkJLYMvHKdR+MKFQl1JUhfC3eqXG+uFJssjaK4tcXqn45vuLBQcXst
	 4xz5IYHXVJcuw==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so1608724e87.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:14:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFXKYOwakO2Wtogij0Xluci8yjIGmMhhCDXIV1riTkdjGfyO6nSAEsynjBMjRCgWIFrDhpQXqBkb8OG@vger.kernel.org
X-Gm-Message-State: AB4q+uFyJAdMZLW/d92aN85dD8U3bmkaQCeJgCRPBWNIYnRoIUHMdy7i
	YtbxOyY+fBJIzib/p+7BdmTceyj7DQwd8yck+S5f8ZX8Mka/CfetYi+aO0q4LKnwj0NHQHb1vfB
	hQ7QxOGPhLbpofHKGE6iDj9ijFaAZry8=
X-Received: by 2002:a05:6512:3d8e:b0:5c3:b41f:8d6b with SMTP id
 2adb3069b0e04-5c3b4946e29mr1453052e87.0.1796908487921; Thu, 10 Dec 2026
 05:14:47 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
In-Reply-To: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:14:35 +0100
X-Gmail-Original-Message-ID: <CAD++jL=UmhmFCZye9B8a8mqZ5UfnaERPPBo+XE8qEz7_MWKC2g@mail.gmail.com>
X-Gm-Features: Aa3M54oNkQ4iePmEaKd0YeRolBwaSm7ya2t01hK-mnuUT9sBCqEeQ5PPFYBPKTg
Message-ID: <CAD++jL=UmhmFCZye9B8a8mqZ5UfnaERPPBo+XE8qEz7_MWKC2g@mail.gmail.com>
Subject: Re: [PATCH v8 0/6] lx2160a: change the pad muxes through the RCW override
To: vjardin@free.fr
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>, 
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shawn Guo <shawnguo@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	imx@lists.linux.dev, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	Ioana Ciornei <ioana.ciornei@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 12:00=E2=80=AFPM Vincent Jardin via B4 Relay
<devnull+vjardin.free.fr@kernel.org> wrote:

> Vincent Jardin (6):
>       dt-bindings: pinctrl: add the NXP LX2160A RCW pad mux
>       dt-bindings: soc: fsl: layerscape-dcfg: add the LX2160A pad-mux chi=
ld
>       soc: fsl: guts: add the RCW override of the pad muxes
>       pinctrl: freescale: add the Layerscape RCW pad-mux driver

These 4 patches applied to the pinctrl tree for v7.5.

Yours,
Linus Walleij
