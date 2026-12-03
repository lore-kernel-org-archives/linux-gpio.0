Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303130;
	b=pYhPdAC1gxrPoxgT+vtpQsX9gXo5Ecx/nhnGrvDtSE1Gd0FxCCK3LZyDThQBtm9OMpjg
	 70FlSUHNY+DGCYF9kYk3tjrffHzSM2FNiozGnKPa9Yi9HvUEpmKca69QY6da1TMa5WyZR
	 M0ipwGhbnrFt6RFV/Oo/0l977oJRXbRHGXAamq3jCbNNKuMwacRDENZ2QwoExtOMKO0El
	 A5pT2MtGDtsHNhPrq47M4Y7iq4kFpPk+Fzk6j5bPNwSPG75E6JWw70FA1IuTUSf3B6qcs
	 KBj7LLHrdw52P34CrCdzXrKNrAbmGYraND667vCjLhzF3CVfkZmJphRv4Lx9KoBSGVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303130;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=0D4cwUDlvK/WBAuEMvCW/wN3fNLPGu+C2LdV09HvxbQ=;
	b=VyYU447t1bFO+iADYd8R/thuVYXWgjV9FO5M2gKCBYMBYeDu7uKhBVTVNW5Crc16mjI0
	 a7oTqfeGGeEKXvfxFzu6zB5T+9dFKBmEMiy/FU/s2jPUpk2eUT1tjRwyv8n1o9ZcExXLc
	 zf+4d4dOqVD8Llwj/9+JbJVZjKWxe9KGFffj3z6TW4QryrHkK3awWzHoAri9ythPF4wYw
	 vPMsVLxkDfhWH3eB7KEQf1IAXaBgbgODIhbgLK5ShppjLQ/kKMqV35R3Fzbb0S0jLjVAJ
	 5QtKPaMohccbL9OZo0Who5PieIKC6eAxgHco4aKG6poiFBtwp+fj4MIAqDSfUBqn4Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=LvgVzAI9;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35162606A32D;
	Thu,  3 Dec 2026 13:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35162606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=LvgVzAI9
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 89CEA1FB26;
	Thu,  3 Dec 2026 14:05:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796303121;
	bh=0D4cwUDlvK/WBAuEMvCW/wN3fNLPGu+C2LdV09HvxbQ=; h=From:To:Subject;
	b=LvgVzAI9bKfSTlYVt/UIF3zwM5jT/L97evueH89WmfjgXjb5MHFFxyTm71pd5T6Dc
	 GjUThjQOGclil/XXGMN003MSeCh4Xi3CGVA5Ek2LgSBP339rr3AsoKdyxpfsHh0wVR
	 l6ZhBxemQqnp7EpL8HJHo62P591aI2Vp+WBwwHFLYI/V2P692N7MOS8nBRp+vGVbxM
	 JeaTOXDi5If4nXrM7StQLmkDq7ZMB2nlhfZ8EdqRgd1FjH+t4+cwfFPJ7AFS7mlGXL
	 D3sGIrAYPB8AzN5aHRvjSp6JNOAtTDirRseIHhILJnnc5uOWeA7zch/AD+HhzX6BAD
	 5Q+2vWSHHUTSw==
Date: Thu, 3 Dec 2026 14:05:16 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] gpio: fxl6408: Add interrupt controller support
Message-ID: <20261203130516.GA189372@francesco-nb>
References: <20261126180315.98034-1-gianfranco.mariotti94@gmail.com>
 <20261126180315.98034-6-gianfranco.mariotti94@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126180315.98034-6-gianfranco.mariotti94@gmail.com>

Hello Gianfranco,

I would suggest to look at the sashiko findings. 

Anyway, I had a quick look.

On Thu, Nov 26, 2026 at 07:03:15PM +0100, Gianfranco Mariotti wrote:
> The FXL6408 and PI4IOE5V6408 GPIO expanders feature an open-drain
> active-low interrupt output asserted when an unmasked input transitions
> away from the state programmed in INPUT_DEFAULT_STATE (register 0x09).
> Reading INT_STS (register 0x13) clears all latched interrupt status bits
> and releases the INT line, requiring the input to return to its default
> state before another interrupt is generated.
[...]

> @@ -206,12 +276,43 @@ static int fxl6408_probe(struct i2c_client *client)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "failed to write 'output high Z' register\n");
>  
> +	if (client->irq > 0) {
> +		struct regmap_irq_chip *irq_chip;
> +
> +		irq_chip = devm_kzalloc_obj(dev, *irq_chip);

this needs #include <linux/device/devres.h>, not slab

> +		if (!irq_chip)
> +			return -ENOMEM;
> +
> +		irq_chip->name = dev_name(dev);
> +		irq_chip->status_base = FXL6408_REG_INT_STS;
> +		irq_chip->mask_base = FXL6408_REG_INT_MASK;
> +		irq_chip->config_base = fxl6408_irq_config_base;
> +		irq_chip->num_config_bases = ARRAY_SIZE(fxl6408_irq_config_base);
> +		irq_chip->num_config_regs = 1;
> +		irq_chip->num_regs = 1;
> +		irq_chip->irqs = fxl6408_regmap_irqs;
> +		irq_chip->num_irqs = ARRAY_SIZE(fxl6408_regmap_irqs);
> +		irq_chip->init_ack_masked = true;
> +		irq_chip->clear_on_unmask = true;

Race condition if we unmask an interrupt with one already active? The
register clears on read.

Francesco

