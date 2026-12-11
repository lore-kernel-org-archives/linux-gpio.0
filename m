Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985036;
	b=Y0au8LyM4FnL2JwxTDEfZsd4wGz4Gc6VCZfXc+bWyay6knSzuR7v2KjKaVPbb9jJzcd7
	 7aMGEWQXZRvzmqCTwNA4/9B6QQrQobE4L9XP0TsUTjlJ4d50tl5xwezymItbnsoLe8qKJ
	 MWbtnPFhpsqxoqhtEPB1EOrdfR9gKa3AY1hQ5Lyi3RhskDkmv2awo4Pvgz9tnr9J3C8Dn
	 SsANRrjH9x/FO9AKGMQwdpurp+AKkd5iuWFJzWApm3ZoKdUz17KCSZ3d0Ak1nRKjdjeUu
	 WellZkDDrwmE6yupuH4Yq0VYrrOuPnZl8N7Ozw3OoWjmjh9WanO7e2zD+KqiDIh1J5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985036;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yGZhz2S6YDCtlyAbyUnAyYhjZU8tghvX5tx1HStS9Tk=;
	b=ZZ8JupK4xvx5ZaCwZV6aaE5B5V4uMopa2pMXMIpEo2YCKH/SO8sBJiuw288M8+77Q8cV
	 rGRjA511liGb+Cy+3FClcdqYeCxPCPdoH3Q13tPXuCH4HXpBbahv119R+8eyJZUKOxAYK
	 13WqKpJmiYyp5JqkJkfZPpyuK6wLYOipSY53gjoI/iNIcsiZNp/dMSLC8cJoW3jR7GLBu
	 S1AbGQNoVLNxROyueoaA/ixP54+92UXsYPnUwjfdWUMKkDL/xWjEnWTNtyJmr/uKC+mxI
	 Q9jkdZupFCQdShTCs7+JbF3QChXFNPVLcfvNv1T/HhAFM5x7ctkwnoqr8eMHqJupU/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uEtd+dnk;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16D76606A336;
	Fri, 11 Dec 2026 10:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D76606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uEtd+dnk
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ADCD71476;
	Fri, 11 Dec 2026 02:30:32 -0800 (PST)
Received: from [192.168.178.23] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 226623F86F;
	Fri, 11 Dec 2026 02:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796985035; bh=Affp5QlkZNAnG28ikVCeJgXZAJuhPTUdFnrP9wRZxvQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=uEtd+dnkIquxFoHp5ur+AkRuZjTp2sdqCywZdm8hWhj6uWioNv82zRevW1A1cUVWg
	 7K5bb0Lt2xD6AVYswug2WxRjUe9klKr6ilkh/C0mb+bG1+JbPFBvh+YvmftzmMgmVH
	 wSuQ+VJbSORJjNxUHQcE1SNN1xQFKUgJUp64L8tE=
Message-ID: <9cade694-e474-4636-9022-85f5e2b8b414@arm.com>
Date: Fri, 11 Dec 2026 11:30:30 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pinctrl: sunxi: use new disabled mux value on NCAT3
 controllers
To: Alastair D'Silva <alastair@d-silva.org>, Linus Walleij
 <linusw@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261211090257.3110337-1-alastair@d-silva.org>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261211090257.3110337-1-alastair@d-silva.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/11/26 10:02, Alastair D'Silva wrote:
> NCAT3 pin controllers (such as Allwinner A733) use 0xf
> (SUN4I_FUNC_DISABLED_NEW) as the reset pin mux value, matching NCAT2.
> 
> sunxi_pinctrl_irq_request_resources() only checks
> SUNXI_PINCTRL_NCAT2_REG_LAYOUT when selecting disabled_mux. On NCAT3,
> it compares against SUN4I_FUNC_DISABLED_OLD (0x7), leaves reset pins
> disabled, and fails gpiochip_lock_as_irq() with -ENODEV.
> 
> Check SUNXI_PINCTRL_NCAT3_REG_LAYOUT alongside
> SUNXI_PINCTRL_NCAT2_REG_LAYOUT so reset pins switch to GPIO input
> before locking as IRQs.

Ah, indeed, good catch!

> Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO register layout")
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Cheers,
Andre

> ---
> Discovery & testing:
> Discovered on OrangePi 4 Pro V1.3.2 (Allwinner A733) when requesting an
> IRQ on reset-muxed PD9 (HW IRQ 73, PD_CFG1 reset mux 0xf) for the
> HYM8563 RTC.
> 
> Before:
>    gpio gpiochip1: (2000000.pinctrl): gpiochip_lock_as_irq: cannot get GPIO direction
>    sun60i-a733-pinctrl 2000000.pinctrl: unable to lock HW IRQ 73 for IRQ
>    rtc-hym8563 1-0051: irq 195 request failed, -19
> 
> After (arm64 build on OrangePi 4 Pro V1.3.2):
>    PD9 switches from reset mux 0xf to GPIO input, locks as IRQ 195
>    (sunxi_pio_level, HW IRQ 73), muxes to EINT (0xe), and rtc-hym8563
>    probes cleanly.
> 
>   drivers/pinctrl/sunxi/pinctrl-sunxi.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> index 44495de02573..b33503ebf063 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> @@ -1137,7 +1137,8 @@ static int sunxi_pinctrl_irq_request_resources(struct irq_data *d)
>   	muxval = (readl(pctl->membase + reg) & mask) >> shift;
>   
>   	/* Change muxing to GPIO INPUT mode if at reset value */
> -	if (pctl->flags & SUNXI_PINCTRL_NCAT2_REG_LAYOUT)
> +	if (pctl->flags & (SUNXI_PINCTRL_NCAT2_REG_LAYOUT |
> +			   SUNXI_PINCTRL_NCAT3_REG_LAYOUT))
>   		disabled_mux = SUN4I_FUNC_DISABLED_NEW;
>   	else
>   		disabled_mux = SUN4I_FUNC_DISABLED_OLD;
> 
> base-commit: 0caf783ff13f7742f816097f9beab830026a5983

