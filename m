Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073419;
	b=njo1024TByFCNva8fNr8pDogNIA3R9bYIb2s6igqaNTytCqDEfY31Fc8CisPR8u5+84B
	 /5IEPkDy4QvQyYXFLOR5pVmlhKj6PjWmSuSTMECZlzRsUv27xC4E1jeWnEWkXL7TvGZKg
	 LitszAkrC89h7v8Aj6aa9/+KqF+AQgoObKzl1vN/6scPx9TrTFO712OFUGwSy8Ra9SS0D
	 Qi0h4w6+6WEI1dOCEIr/Mfgxb+tPTT9zgliOL2g90EoPCH3bOdlIUJSSiUVU542TUQyG3
	 Mlz2n8KCbG0XsBBsx69bXdBe+vbHyd6CQH5bQcg3TdapYWrzparx/FaLsn3s736Rw+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073419;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jm1tv6PoSdmn9yQ70InV8birvVhBjDEsq45D6VeEOQw=;
	b=DdruBT/YsuhlCiAsJ0WAJZj43oMPXuWXQNxVJCp/3YOKek3i52yflxwxwIGDxOJh6vpY
	 hztDMRheppyfGspqpLgEcP3d16ucs22EGVBdWH3xIu5a2PCpcx+QAUC4wdlhYAGHFTggR
	 2aszLm6wAoG8ZRuOZZuMDEcS/y96luZcWraeTblOkHKOOxYE4e71E9OefsCUPwsIG05V+
	 TbA99dFroW1/JlnHb3Uen7Dv1HhSFXwUrwFX17H8FDMmH8sMgSnB2UE5GVR+HH6pSNggg
	 y9FnxHy8cudISr6oWNeK7NaRquyw45M8gFXvnhMWtH5SqCmHE+EnzBi5F6NnUImhC/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVwZD+nQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBB9606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVwZD+nQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B910D1F0089A
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073418;
	bh=jm1tv6PoSdmn9yQ70InV8birvVhBjDEsq45D6VeEOQw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WVwZD+nQ+68KZmY6RhDk4bEQZLUJAFk8Jh4h3T54rxhz69rIDpQeYh9o2F/f+mhZL
	 oqr6eeHraY2eOxwB281IS6RGeSpFU7a8unDtFDVprofTNnwD0Sg/6k7eNGjqBjtXpG
	 7CF02DhQ1PKtAAmzk6X/YZne4TMZvItGuJGoyV9KqIP0vifruJw2XyPD1R1HkA2zNz
	 C3WH4AtGuzicjnz++Zx1DZh7LAZi2DwLr2yT0o39ljV0ewKeDWiVSvcWMdklNFKrVD
	 do49vIMvk6iwNzZxuzndFY//5UtbC6LydIqDb4C8E6jGApb+LXZngRG0rUTQAXEE1A
	 VBXll11SALA0w==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so105827791fa.3
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:16:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH4IRK0b5zOtCQd8fKJuMOvCjga5SzjMshsWXsyXzw5LzMchDYFPtQNfG+fJscIuIA2Tf0LxKJ/vIRW@vger.kernel.org
X-Gm-Message-State: APuU4Z9Qcyuot4Sfll4pRUecJ9FEjWntqCLETLceV2zn/TSv7Xv4XiYM
	eCE0oDwDaA+4F1v5+h5i06GFnFGOqhMwfK7z7NLmN6zOoDpKgnK2Nfi9p0wMqV872rRIW8L1NmO
	kmgCPXqmz7VAMIETjooCw4JRdh1I56ro=
X-Received: by 2002:a05:6512:85c7:20b0:5c0:ca1:46c3 with SMTP id
 2adb3069b0e04-5c1bc7d205cmr6451851e87.22.1796073417527; Mon, 30 Nov 2026
 13:16:57 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119211739.566874-1-jonas@kwiboo.se>
In-Reply-To: <20261119211739.566874-1-jonas@kwiboo.se>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:16:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLngMkvCib80nc6VUdNFp6b44TAQNaAg_9aOWjChCNSNOQ@mail.gmail.com>
X-Gm-Features: Aa3M54p5wwqOfqXXuebJd1DJbFA7v2iTksMozbfr0WFxRJyjLTy8nRae7wGYhNI
Message-ID: <CAD++jLngMkvCib80nc6VUdNFp6b44TAQNaAg_9aOWjChCNSNOQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rockchip: Fix RK3506 pinctrl support
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Heiko Stuebner <heiko@sntech.de>, Ye Zhang <ye.zhang@rock-chips.com>, 
	linux-rockchip@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 10:17=E2=80=AFPM Jonas Karlman <jonas@kwiboo.se> wr=
ote:

> The pinctrl driver added in commit dbd2317d7b9f ("pinctrl: rockchip:
> Add rk3506 pinctrl support") depends on a rockchip,ioc1 property not
> documented in dt-bindings to work, i.e. it expects the pinctrl node to
> look something like following:
>
>   pinctrl {
>         rockchip,pmu =3D <&gpio0_ioc>;
>         rockchip,ioc1 =3D <&gpio1_ioc>;
>         rockchip,grf =3D <&gpio234_ioc>;
>
>         gpio0 { };
>         gpio1 { };
>         gpio2 { };
>   };
>
> With the commit 63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl
> support") the driver gained support for using GPIO bank referenced IO
> control register blocks using the rockchip,grf phandle of the bank node.
>
> Change the driver to work with dt-bindings documented nodes and
> properties, i.e. something like:
>
>   pinctrl {
>         rockchip,grf =3D <&gpio234_ioc>;
>
>         gpio0 {
>                 rockchip,grf =3D <&gpio0_ioc>;
>         };
>         gpio1 {
>                 rockchip,grf =3D <&gpio1_ioc>;
>         };
>         gpio2 { };
>   };
>
> Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>

Patch applied for fixes!

Thanks Jonas.

Yours,
Linus Walleij
