Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561111;
	b=DorIyZ6hQGO6/ozTcqVP58P3L43v9i/PPTEVoeEys1peVNFpzzjkOBWEBvSp83n/EkNE
	 x4AVEi8Md4Qe80Zt4YWUFYgW4euBnE1s69Unk46awPLei+L6lICrAkfqCK4KxTlVqtBvo
	 QlzYVgNgC4LnTqs7cpiyg1bbYV3APPN6Kuv1kA3RYQUC5TEpBsG4vz3rcBf7xvBF9zYTq
	 PykVGXuuzYTLtfwVEzLTZ9aa3fCIlS62lniu+rEQsspgymCuU4UPlT50y3WgiJG5pSEYq
	 vu2oOg8a9aO/I3dEqUeBBKn24Mdjop85IUKiHACttYIGqIyhePnjfywu5LkE0I6LaVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561111;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WzAcCyrG/JSVZyBIbQd4251QaGiq/C6x8gd98Fnf/lA=;
	b=VkmXagPWkukJQUoVMey19vej36CkEC5VPrfF3xfZNCmZTrJ/fSz+RqHPqscnFhSK1TTM
	 GA9TySwm8kXv7+6argEB42LtQagZgyftPPeEdwBdy8NRbVLZAg7ejWIkieJClAL4dp1J4
	 kHDTt2mmPyJ1u5OJT5r+mIU401CZv0kVZGCv5VlRmgKks3eQO8WKvMaaFu/ZajBtJ/J2a
	 KRdP6FEnXIhpCWwcaonipC2f+dGKNCCHiiLycFAuoazLt/xlwtVH4D78CcN6jxpRaCubt
	 wli2wn9OiGxN9tYZHUNWPgB2UkHrHi5j3a2RZI6aYHXR1KVMsjRcwETfub6WBzIGGDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfU0pwzc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4D9606A31D;
	Fri, 18 Dec 2026 02:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfU0pwzc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A85A1F000D9;
	Fri, 18 Dec 2026 02:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561110;
	bh=WzAcCyrG/JSVZyBIbQd4251QaGiq/C6x8gd98Fnf/lA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZfU0pwzc4GpD7O9GR5Ybz8qFl7KHmPZ3scj8Z4vPpvh5LUmNUg3vUYNUKas2/qqym
	 bLSlyBHfYf6lrjSs70irCNJB79zxKSCa+mH1ehSD3OhFBiVz7VoHvKT296hOQnvdtN
	 yi9KFBe0DHnJOarp/4mznVTZbhP1tKfJ622umv+pR/EQaRAoAC7rFoMwvE+H5QPZk/
	 oKctidNc7g69/5SDTPsd3t2M2SWzTLtM8oCwqgr5akSXbNFaT842Xn1nCS6kKCEcpy
	 2WD+x0ZdTPB836YKRhJUqYy9fv6C+zBDApVpORCWqGRRMIjw+bSnqLfCYhGoPxLT1u
	 v+LSQs4d0Hf8Q==
Date: Fri, 18 Dec 2026 10:10:28 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>
Subject: Re: [PATCH v5 0/4] pinctrl: berlin: add Synaptics SL2610 support
Message-ID: <aySWFDwWCvt8QAw9@xhacker>
References: <20261216135207.18344-1-jszhang@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216135207.18344-1-jszhang@kernel.org>

On Wed, Dec 16, 2026 at 09:52:02PM +0800, Jisheng Zhang wrote:
> This series adds Synaptics SL2610 pinctrl support. It is a subset of
> the thread "arm64: add Synaptics SL2610 SoCs and RDK boards".
> 
> Hi Rob, Krzysztof, Conor,
> 
> Due to MFD_CELL_NAME() usage, this series doesn't rely on dt-binding
> ABIs, IMHO, even the compatbile string is for the mfd driver rather
> than pinctrl driver.
> However, I still want to get your ack to see whether we still have
> chance to let the pinctrl driver in 7.4-rc.
> 
> Could you plz review?

Hi Linus,

It seems DT maintainers ack won't be gotten for this series. Then,
could you please merge subset of this series, I.E patch1, patch2 and
patch3? They don't rely on DT bindings. I would continue SL2610 pinctrl
driver upstreaming once 7.5-rc1 is out.

Thanks in advance,
Jisheng
> 
> Thanks
> 
> NOTE: the dt node will look like below, it follows Conor's one "gbl"
> node for clock, reset and pinctrl suggestion:
> 
> 
>      syscon@f7e10000 {
>          compatible = "syna,sl2610-soc-syscon", "syscon";
>          reg = <0xf7e10000 0x10000>;
>          #clock-cells = <1>;
>          #reset-cells = <1>;
>          clocks = <&osc>;
> 
>          i2c2-pmux {
>              function = "tw2";
>              groups = "GPIO23", "GPIO24";
>              bias-pull-up;
>          };
> 
> 
> since v4:
>  - make berlin_pinconf_group_get()'s PIN_CONFIG_SLEW_RATE set
>    enabled = true unconditionally
> 
> since v3:
>  - make PIN_CONFIG_SLEW_RATE reject arg > 1 with -EINVAL
>  - pass dev_fwnode(dev->parent) through struct pinctrl_desc.fwnode
>  - check platform_get_device_id() return value
> 
> since v2:
>  - add comments to describe DS/IE/PE/PD/PU/SPU/PS/SL/ST meaning
>  - convert the 8 bit form to the 10 bit
>  - Rebased onto pinctrl/for-next (which includes "pinctrl: berlin: use
>    u16 instead of u8 for the offset")
> 
> since v1:
>  - remove "pinctrl: berlin: use u16 instead of u8 for the offset" since
>    it's merged now.
>  - remove link_consumers patch
>  - add suppress_bind_attrs patch to address the unbind issue per Linus
>    Walleij suggestion
>  - fix sashiko issues of v1
>  - check 'enabled' before updating *configs
>  - address David's comments about PIN_CONFIG_DRIVE_STRENGTH_UA
>    implementation.
>  - swap drive_strengths_ua and num_drive_strengths to reduce padding
> 
> Since the v4 of the above thread:
>  - split as Linus Walleij suggested
>  - address sashiko reported issues which are related with pinctrl
> 
> 
> Jisheng Zhang (4):
>   pinctrl: berlin: enable module build support
>   pinctrl: berlin: add optional pinconf support
>   pinctrl: berlin: suppress sysfs bind and unbind
>   pinctrl: berlin: add Synaptics SL2610 pin controller support
> 
>  drivers/pinctrl/berlin/Kconfig          |  18 +-
>  drivers/pinctrl/berlin/Makefile         |   3 +-
>  drivers/pinctrl/berlin/berlin-bg2.c     |   1 +
>  drivers/pinctrl/berlin/berlin-bg2cd.c   |   1 +
>  drivers/pinctrl/berlin/berlin-bg2q.c    |   1 +
>  drivers/pinctrl/berlin/berlin-bg4ct.c   |   3 +-
>  drivers/pinctrl/berlin/berlin.c         | 317 +++++++---
>  drivers/pinctrl/berlin/berlin.h         |  23 +-
>  drivers/pinctrl/berlin/pinctrl-as370.c  |   3 +-
>  drivers/pinctrl/berlin/pinctrl-sl2610.c | 769 ++++++++++++++++++++++++
>  10 files changed, 1065 insertions(+), 74 deletions(-)
>  create mode 100644 drivers/pinctrl/berlin/pinctrl-sl2610.c
> 
> 
> base-commit: a0987aa7885d85c73e85e509507f029d971af1c1
> -- 
> 2.55.0
> 
