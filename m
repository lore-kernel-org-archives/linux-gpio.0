Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995963;
	b=OfBkvM8TmkvuPA2fx+3lB+/Rfvbc7kG3CszphlYKkSJr59yDhwOUAS2Onkia3GKGSgc2
	 HhSUjLa3riQh4CzY5noCKz9AweWPVLaAxwilM+urqdywWlstDK9q0kuLt1N/az6CPleHn
	 MwbJ1Gr3wNtazkSkTz6a10TwONe0ckz29QCj3vNiTwX4ihuTW9kDvCmrSflZEKnNt9h7B
	 LDlpzhM3P2hCp6XP8ewg24KF2/l4oRUq9CdTPYFKIhfQ//utRzosO/YTtIRlEDxSdbKhM
	 J73ik2Vfsmd9hQFOEAmFodbIIdwCOzY3Up1vjuKdfYR5teuNTQga0ItEKLjeQTVw6ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6AFU8Pu3yr0fZ+xviw4MHUm55RctmJphM1SLB2Oi0uQ=;
	b=jOB3x65uRPaXO7r+L73UL9LHuhw4nQTvfA4kBrGNWZ/BmR5t7u3PZspTo7oXymKVWTV4
	 OUkfKpoZHjU/ZhmFZTUVXN+PvaHPvIt8f2Zxn63n6TBzmH+zrQLu7viANH0oTjU62WqZ1
	 bT6uxsLAzMFXt+6XxA8M9UuG7hNtkrsdrLEMjNpU3fxs4PXjjl2UQFsXWrBpACtowHOwo
	 NGJTKnOmrN/XBMJYiwjBeQkRkvFNR9z6KMKE7keCwzDbW8L97h8T0AXmAIzDESmHvnSdT
	 096ZXPQau4yUfcV71eWAq3boYLf5VHPjt1A4Pm9qNPHpSF600uKZbE4Xtq35jFHCnOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9+hbwNF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4DD606A327
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9+hbwNF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31761F0093B;
	Fri, 11 Dec 2026 13:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995962;
	bh=6AFU8Pu3yr0fZ+xviw4MHUm55RctmJphM1SLB2Oi0uQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B9+hbwNFrcm3qMRqcgyaSVWQoPf38O8N2oTUqRyXmK+n8P86fb6TLB76AXrNZ9oqO
	 44QW8t1cFv01CdC66u7mjiC8l3HpRq7QiUrXFKFMN222MGq7w4+tKjqIi7CCz64d3Y
	 e1MHtkMxnpedgM8zSmOQULEMZr7cI65BZMonWPijVwnEJaqHS/gPcAjyiNOpeVtSFC
	 sau7iNltd4zA0a/5DKAbGDKAcyWbPA3JqqPy7s8OEa5AeyGxWT9cxVAGROy9ku0l2S
	 NDAnXK9KVU4aKLRcm8qlxQVdXE8XsBg6egtTv3cLBWmJ7uLk/ZhDtcb2eV12BcfHHp
	 GyWfInx/2i0hw==
Message-ID: <sashiko-outbox-263524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: shared-proxy: make the module built-in if
 building the onboard USB hub
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com>
References: <20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:32:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] gpio: shared-proxy: default y if USB_ONBOARD_DEV evaluates to m
  when modular
- [Medium] gpio: shared-proxy: default directive does not enforce
  built-in on old configs
--

commit 6f787cdf27d62aa866d601d1981677f7c14008b0
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

gpio: shared-proxy: make the module built-in if building the onboard USB hub

This commit adds a Kconfig default to build GPIO_SHARED_PROXY into the
kernel when USB_ONBOARD_DEV is enabled, to avoid an endless deferred probe
loop for onboard USB hubs that use a shared reset GPIO.

> diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
> index 221f48e6c2768..b9fc4c1891268 100644
> --- a/drivers/gpio/Kconfig
> +++ b/drivers/gpio/Kconfig
> @@ -2224,6 +2224,7 @@ config GPIO_SIM
> =20
>  config GPIO_SHARED_PROXY
>  	tristate "Proxy driver for non-exclusive GPIOs"
> +	default y if USB_ONBOARD_DEV
>  	default m
>  	depends on GPIO_SHARED || COMPILE_TEST
>  	select AUXILIARY_BUS

[Severity: High]
Does "default y if USB_ONBOARD_DEV" actually evaluate to y when
USB_ONBOARD_DEV is built as a module?

Both GPIO_SHARED_PROXY and USB_ONBOARD_DEV are tristate, so sym_calc_value()
clamps the default to m whenever CONFIG_USB_ONBOARD_DEV=3Dm.  For example,
arch/arm64/configs/defconfig still produces CONFIG_GPIO_SHARED_PROXY=3Dm and
leaves the deferred probe loop unfixed.

Using "default y if USB_ONBOARD_DEV !=3D n" would evaluate the condition to=
 y
when USB_ONBOARD_DEV is either y or m.

[Severity: Medium]
Is a default directive enough to keep GPIO_SHARED_PROXY built-in on existing
configs?

GPIO_SHARED_PROXY is a user-visible tristate symbol that has defaulted to m
since e992d54c6f97 ("gpio: shared-proxy: implement the shared GPIO proxy
driver"), so existing .config files already record
CONFIG_GPIO_SHARED_PROXY=3Dm.

Because Kconfig skips default properties whenever a symbol has a saved
value, oldconfig and olddefconfig will keep it as a module alongside
USB_ONBOARD_DEV, leaving the deferred probe loop unfixed.  Enforcing a
built-in driver requires a Kconfig constraint rather than only a default.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gpio-share=
d-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com?part=3D1
