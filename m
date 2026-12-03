Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281308;
	b=tsW+xIxV7B4xIS869WggBsDjDXMRy+5ebWo8VqnBP/qGGKIIBcri7VZC5STEZlXDBbsy
	 tyivg9ETKj5N5AcHn1N6l0/YNTXBchBZO3pwHPQhldVbXBfW84kPtQp7/WO0E27nx/ZMz
	 yxzovtXIv74cMGBcITkQAVoz/n6VoiF1+DIzPU/+DFZv8r9jrBq/zGVTX2pNR6kxdsd78
	 Zqg31+OoV46TsOtskfah9yxczAB9nk3OV6JI77vlWtjM6YMOe+VaHbM4o6efaMhdd2VBX
	 IMUYpSc+/GN2yUFYfoPX3hzshV0StYYa/S3de3O2go2vw6fZ5jhUCT/KoXCqI02wfsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281308;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jQUuJzD/D44TBT20qjYLVKOU+AbfnsZXBap4Zu8TcE8=;
	b=2wP+4MGqw2RR7fYt6O6DLEOEQngDBJh1pFlWy2Fe8XjwmTp47uojGJCdpcQVe8tLFTCp
	 ZoTAv/BDr9BMif+w7Ecr+xLO5PFi9iv8EXMwucuaQhZveGvFOq0SJzT4ZX/fZOdsvvjZG
	 kowIno2TGR0OaVboPnzfEn7Iuj10hw+2d7QEYj2JCDshuboactviyA4CBT+SdHPMGscmg
	 BCshEg3yOdtI6lUVhsaa7Sf4FKrUv6tUv492Q4Xb1xgG9WtR1LLyTb4Ug4egpF1R+3adB
	 Vsi5aVtMDVGrdUN4AQv+goE1SRgWRq3kw8Bqiiddi3PBGhZjrsrd1hboadzHoxYZ9cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="en/6Drz6";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41026606A32C;
	Thu,  3 Dec 2026 07:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41026606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=en/6Drz6
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id E96C8403AD;
	Thu,  3 Dec 2026 18:01:35 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796281296;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jQUuJzD/D44TBT20qjYLVKOU+AbfnsZXBap4Zu8TcE8=;
	b=en/6Drz6DTt5A913PUpwoy5hdanKTugzkObzZSRbj5T2hWEAFkyq/lsW4fmNu9G81s5suf
	5ASrTVoul3sr8x5eMjUCv9IZMkGTNj21bDzSxZSBVqDs1m7RxkE6IZBTpnFhxAn6fd5bvf
	N8gqSYZwLlX1Tjl+5BuQsRTOirQ+D57a1n8FMvuVpRIXRYPfzO6FYqjqNjqjgmb867Rjlh
	nvB0VeslLh8UyjpZnJOeGZdbpPwDuS34/bRpAmqg1Qub3+Xdpj/sVYq6MMm+b3hd2GFVov
	XB6TkfbD1J7shK3zIgOW0PEvIy97Dtw2hQ618bqjbmDtvMv5NagiDHAgVNLJbg==
From: Alastair D'Silva <alastair@d-silva.org>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Norman Herms <dockseed@proton.me>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu,  3 Dec 2026 18:01:35 +1100
Message-ID: <20261203070135.3740142-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-2-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com> <20261203024338.13729-2-pmazzini@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu,  3 Dec 2026 02:43:35 +0000, Pablo Mazzini <pmazzini@gmail.com> wrote:
> prepare_function_table() starts counting the IRQ banks at bank 0, so
> on SoCs without PortA the first IRQ bank gets number 1. On the A523
> and A733 this numbers PB to PK as 1 to 10, and PK is written past the
> end of irq_array. Start counting at -1 instead, so that the IRQ banks
> match the interrupts in the DT.
>
> irq_bank_map then maps them to the hardware, and both SoCs need one
> for different reasons. The A523 does not implement PortA, but has IRQ
> registers for it, which its map skips. The A733 uses the NCAT3 layout,
> where the IRQ registers are part of the GPIO bank registers, so its
> map gives the GPIO bank. Apply the map to that layout too, which so
> far ignored it.
>
> Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> Tested-by: Norman Herms <dockseed@proton.me> # Radxa Cubie A7S (A733)
> Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
> Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro
> ---
>  drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c | 6 +++++-
>  drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c | 6 +++++-
>  drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c    | 4 ++--
>  drivers/pinctrl/sunxi/pinctrl-sunxi.h       | 7 ++++---
>  4 files changed, 16 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
> index 001bd42afa3e..9ebe0136d736 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
> @@ -17,7 +17,11 @@ static const u8 a523_nr_bank_pins[SUNXI_PINCTRL_MAX_BANKS] =
>  /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
>  	{  0, 15, 17, 24, 16,  7, 15, 20, 17, 28, 24 };
>  
> -static const unsigned int a523_irq_bank_map[] = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 };
> +/*
> + * The A523 does not implement PortA, but has IRQ registers for it, so
> + * the map has to skip them.
> + */
> +static const unsigned int a523_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
>  
>  static const u8 a523_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
>  /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
> index 456d9170c2a2..1540a8420e13 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
> @@ -21,8 +21,12 @@ static const u8 a733_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
>  /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
>  	{  0, 14, 14, 14, 14, 14, 14, 14, 14, 14, 14};
>  
> +/* Maps from the interrupts in the DT to the GPIO banks. */
> +static const unsigned int a733_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
> +
>  static struct sunxi_pinctrl_desc a733_pinctrl_data = {
> -	.irq_banks = 10,
> +	.irq_banks = ARRAY_SIZE(a733_irq_bank_map),
> +	.irq_bank_map = a733_irq_bank_map,
>  	.io_bias_cfg_variant = BIAS_VOLTAGE_PIO_POW_MODE_SEL,
>  };
>  
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
> index aeaf5534cf80..ea90eb28d9e7 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
> @@ -208,8 +208,8 @@ static int prepare_function_table(struct device *dev, struct device_node *pnode,
>  	 * Assign the function's memory and fill in GPIOs, IRQ and a sentinel.
>  	 * The extra functions will be filled in later.
>  	 */
> -	irq_bank = 0;
> -	last_bank = 0;
> +	irq_bank = -1;
> +	last_bank = -1;
>  	for (i = 0; i < npins; i++) {
>  		struct sunxi_desc_pin *pin = &pins[i];
>  		int bank = (pin->pin.number - pin_base) / PINS_PER_BANK;
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.h b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
> index 7c2f29e75519..09ebf67767c0 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
> @@ -257,12 +257,13 @@ static inline u32 sunxi_irq_hw_bank_num(const struct sunxi_pinctrl_desc *desc,
>  
>  static inline u32 sunxi_irq_base_reg(const struct sunxi_pinctrl *pctl, u16 bank)
>  {
> +	u32 hw_bank = sunxi_irq_hw_bank_num(pctl->desc, bank);
> +
>  	if (pctl->flags & SUNXI_PINCTRL_NCAT3_REG_LAYOUT)
> -		return pctl->bank_offset + bank * pctl->bank_mem_size +
> +		return pctl->bank_offset + hw_bank * pctl->bank_mem_size +
>  		       A733_IRQ_REGS_OFFSET;
>  
> -	return IRQ_REGS_OFFSET +
> -	       sunxi_irq_hw_bank_num(pctl->desc, bank) * IRQ_MEM_SIZE;
> +	return IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
>  }
>  
>  static inline u32 sunxi_irq_cfg_reg(const struct sunxi_pinctrl *pctl,
> -- 
> 2.52.1
>

Re-tested v4 on Xunlong OrangePi 4 Pro V1.3.2 (Allwinner A733):
- Both pinctrl controllers (2000000.pinctrl and 7025000.pinctrl) probe.
- MMC0 card-detect on PF6 (sunxi_pio_edge 134) fires on card insertion
  and hot-probes mmcblk0.
- Bridged PL6 -> PL7 on the 40-pin header via /sys/class/gpio with
  edge=both on PL7; toggling PL6 0 -> 1 -> 0 -> 1 fired 3 interrupts on
  sunxi_pio_edge 7.

Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro
