Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634803;
	b=Iwe9aqXmOuLTKIXdC2okrUUL5u8L93zx+p9y6INeuamJFOocmyXLY//Scu7koRPqfgs9
	 I2/odBnoDzokd4WMOh0S3mCW0nQNxq+uBKiJmOmDBSvjO2mUtZydSB9HewgEq4ARo+aT5
	 xhRLCgrVY011IaFxHC9BeYBK+omrnIOiKmKeN+BruC3wE9h4QYqmylDJ38DRQohG3ZBHP
	 Rno70ii7w2x9u/jCueO+OIYO8pGuDeOkjcTDNcUTUma0FCTVfw4DSkYSIau+37Ekm1+5z
	 hJgLPyH+MxzgmdUM8Btvjb8rX97BkrV2uXkJvjKxbCKR6tqMimBDa3qmx1ux2ME2zFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634803;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=3n6rrsF51z6jMjoBs8xE+2RLq6Esxu6gNYwy8gkxhi8=;
	b=P1cntWFaWoCXqEqgHY7tocXzJhKZU9VUOf8CWTtmysE+uZh6jQuOhMoYJU2o/TbPDDbb
	 eVJClpqbMAmFCXPedcMzXpr8TrVOd2BnIacHxI2ErhyIUf3VLVDiOuPEbfnp8POShp7c0
	 g6J+0i85AI7zKgcT7ZhnkljmG11ueEF6YzHdtNlrKXBljt/0iVLJ1WXqpqiWOG+5POp3f
	 rNUAGW2l0v8sh1GrTm5awOvBjaJznU3qIsM54GgPYDoM4DXqqlZ+BVfHh0QeD68H+svp9
	 KfEF2xWLY7ew5dJ0zHRvKF5iApNm0jKwUDxQ5VhjI1aA2xrHrlqphhvpr6H4B5rbmfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kH4NVjPZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A7934606A31D;
	Mon,  7 Dec 2026 09:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kH4NVjPZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A71C21F00936;
	Mon,  7 Dec 2026 09:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634803;
	bh=3n6rrsF51z6jMjoBs8xE+2RLq6Esxu6gNYwy8gkxhi8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kH4NVjPZQBW2M4X1mdb35JfhF2ZGbKOqKazXzdLLZSDZZ0t0Jcy9RjJnDkbsVybIh
	 +3T+Ty83mICCXlPqcky1TD8xnwGp1YVNsuVec7dvrgTlBq9h8FlAfrDah0PwbjLdbi
	 EaXmeHiFM2mDp3FWlP7pYAn8LI3+os3i/35vKD2TBj35xdFt/i0aA6ZYcu2CCzA4c9
	 4P59x0VPktr3ZfUswXOYjVA4O37oof+0DO+EK4HIxDRYyS3prSqK7lqCbSZJ8InmzA
	 fmsbsuUmqEJg+JdICKqRFmXkgEubZyEwhjDRZGnDS7skhDM8uxKWcjMN2Ik3jQgDfO
	 rMoBKGLqxC4vg==
Date: Mon, 7 Dec 2026 10:13:19 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Antonio Borneo <antonio.borneo@foss.st.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Russell King <linux@armlinux.org.uk>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Linus Walleij <linusw@kernel.org>, 
	Leonard =?utf-8?B?R8O2aHJz?= <l.goehrs@pengutronix.de>, Chris Morgan <macromorgan@hotmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH 1/3] ARM: stm32: select HAVE_SHARED_GPIOS
Message-ID: <dpkm3hdpwvecfcwxmu26yux4wqneeb5dmxts2ov2gqlcehb7vm@2b3hm6u2el2v>
References: <20261103-panel-mipi-non-exclusive-gpios-v1-0-aa862c1d71e3@oss.qualcomm.com>
 <20261103-panel-mipi-non-exclusive-gpios-v1-1-aa862c1d71e3@oss.qualcomm.com>
 <c48155add16c4e0f3d9d411e22df02eb31ac9c60.camel@foss.st.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c48155add16c4e0f3d9d411e22df02eb31ac9c60.camel@foss.st.com>

On Fri, Dec 04, 2026 at 04:09:16PM +0100, Antonio Borneo wrote:
> On Tue, 2026-11-03 at 14:33 +0100, Bartosz Golaszewski wrote:
> > Enable automated management of shared GPIOs provided by the GPIO shared
> > proxy module for stm32 platforms.
> > 
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > ---

...

> 
> ARCH_STM32 is enabled by default in multi_v7_defconfig and in the deprecated
> stm32_defconfig.
> ARCH_SUNXI is enabled by default in multi_v7_defconfig, multi_v5_defconfig
> and sunxi_defconfig.
> 
> My concern is about all the other platforms that use these defconfig and
> will then embed the extra shared gpio code, while not using it.
> 
> The driver "panel-mipi-dbi" has the feature to share "dc-gpio", but none of
> the upstream DT needs nor uses it.
> 
> Looking for the compatible "panel-mipi-dbi-spi", I see that:
> 
> - arch/arm/boot/dts/allwinner/sun8i-v3s-anbernic-rg-nano.dts
>     dc-gpios = <&pio 2 0 GPIO_ACTIVE_HIGH>;
>   has no other references to "pio 2 0"
> 
> - arch/arm/boot/dts/st/stm32mp153c-lxa-fairytux2.dtsi and
>   arch/arm/boot/dts/st/stm32mp15xc-lxa-tac.dtsi get included by board DTs:
>   - stm32mp153c-lxa-fairytux2-gen1.dts
>   - stm32mp153c-lxa-fairytux2-gen2.dts
>   - stm32mp153c-lxa-tac-gen3.dts
>   - stm32mp157c-lxa-tac-gen1.dts
>   - stm32mp157c-lxa-tac-gen2.dts
>   all using the same GPIO:
>     dc-gpios = <&gpiod 10 0>;
>   and none has other references to "gpiod 10".
> 
> My conclusion is that neither STM32 nor SUNXI arch need HAVE_SHARED_GPIOS,
> at least not on current upstream DTs.
> 
> I have added in copy Leonard Göhrs and Chris Morgan, the developers that
> added the panel's node in the above DTs, to get their feedback.
> 
> Patch 3/3 could be merged independently, dropping 1/3 and 2/3.
>

I'm perfectly fine with that.

Thanks,
Bartosz
