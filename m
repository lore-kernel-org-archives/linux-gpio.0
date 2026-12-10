Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923556;
	b=DkGWVRgMr2j9TklFKphq3yMNUldxZ6oM6R4uQRI1rlQ1KoawCDmtsJHUaooDmhZxoD5m
	 IhsD/nousltVuFI6uKr5kgR7xPX0EdLQ3tpQqHXVoFTfZUC5UzqiTW6Exs/LBVyA0Ntiq
	 5QCiCJ6bgCmEn4CeswAuKCUudmmCWDOKCRPLT2jdlNRXs4OMEkz7G5sl7ofgeazlr9N+u
	 DiOr8srICYPzP0JaR0HrgZTzq2ceXm2NROrtVtwSlEiQoWnFQezsJkjlyt0xo02T+ySbo
	 aPL380o74R+eHDQNhQYYoIxR7C+SK1IbkjsvivL71iS2r0W0Ntu1baygThRs4QJ1IzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jrOghI25VUCYWH5z+9+wRV6Luto2hvkr7qnlM9tDwNM=;
	b=S20hdj0e0PS7Pc2kfa0csHp8OwoBYaCZ9T5nggrkbSYMxCLRLBjB+pqLcnFuDFN8L+iF
	 Ag/u3ahS1O7Kw0p9AOi9oZR2SjSGvr+BZ7ImNLkSRLX2aVP3iUqLdEneVo5yeD/rvRLXE
	 VeM9cDNcAO4Dig8l5btUOnZ0LyEGw7wy0Hl/NvW7SyI013Ms1JE3uaS1rLlD572TQpJ/K
	 HEImA749ad/TK23HkGPVJ3EwuIaYQUu5GvzB8hFzfzyazFEkvBFMVkFmpFxr9LvVTeFrz
	 08AeyVyhowxttNQy8QXRXvZ98nBZ5YLF/Ks5VomBYqKYfEiZevZkOueZzZvC9hlom7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G+qhMWkV;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D5F606A33F
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 17:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D5F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G+qhMWkV
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dee593f18so736217f8f.3
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796923554; x=1797528354; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrOghI25VUCYWH5z+9+wRV6Luto2hvkr7qnlM9tDwNM=;
        b=G+qhMWkV5kA9dZzHtJik/lR4z75AtAVVECLgLyc6PzBWEyc7MMzRh0wHggctMnnJfE
         yIuLT2yxA+NGHTaibA20m5OfhcUg0AOzGmCbUdTrubu9a4jasq3BFbJRk6JOWCqgy9sk
         jpTCK2/huOxawIdzwTu6GceUwscUpX0aOOLEdU+A5CuaLUGQerCyjV1AxQ6Im6XE255U
         SVJPLZWdMju86VsDEzCNHYPT7xYMHDtay6yaY09B3XgZ5oECZbZfpCFN0zM+oqL2uuIT
         tQNDjlqSoorg/aMpTlXFN4uKBCGnWFHjSprf9X8s2S979QWrjHhEloahbCwxPp8lxyuM
         fPIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923554; x=1797528354;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrOghI25VUCYWH5z+9+wRV6Luto2hvkr7qnlM9tDwNM=;
        b=GL5ZaMMR3ROMJtiFSbdMyY+CYqlaKGOFCn/JqNTHXGJMIrGpKAO/08wJKhNp6qrL8F
         38JI++By5MRZHV2St4/HX8kwvyf7YJwvBIVZG/2D6t7awZJs5zoFpeKVP3TQ8nVGF6tD
         3lawfqPU2mNkcw2MJA4hO2fS7tlZL/fRudDwHNqaeGKWVtu/QgB+3ul4oVgwoFaHRV1/
         0955kfQ1uhh5uwdEz8AiMtNPJ3sV5hhd/WSCpoA9ZiYbLyel8n7Yof/qnFCkzHYD3u+S
         ZyfR6APq6hhWttqEAvyma0mXma9BCOatej5dqBaTsq6uICQ/Pjy2glw4zxRThpGJUljN
         RLsA==
X-Forwarded-Encrypted: i=1; AL+hErEhDT/BqGBEO3EX8gF8aPXZPOh6UnPWj357m6FEQSuQ3aoMw6f/6ZJh84tSxd3As7xmPoLQ1uXJTA54@vger.kernel.org
X-Gm-Message-State: AB4q+uG1u+TeNdGs+5YLxSTV9Oeao9x80AIJsnnW/al5U6QkkhGcD6ol
	hR4byzvvOsQ2Ry+miHIUvOex3sgSmhC9d6aHW7FkTT+43n5JwF5tXKxiOv1GyQHO0uY=
X-Gm-Gg: AZFdTZcgUhlU3QIBKUQ5K62RuaKEdI3dhHkByvI0yn4+g633ovyqznI29W0QZjVbdci
	aXRsnjHtOAGTVJmeSnNaDgmvsbtKvZnHqRGDZ50HMlE5J6MZRCsmG6XA3ie+i6/JP9rCc9pHV4P
	6pxPI2zOdxtMFChKnqNkuZ8pGEemdg1XqM+EAn4HnnBMyPOGQB9sTdes4l/jjJq5fQxgUxNfqlN
	sWd7ZWKEO0e3PBut/rEz2ZjepBjXy+EltyzyDTe1XGyZTe/0XR/Sz02uID7p3t/yY4oWwEUHhOB
	0dqEK2e6SoMmlgzkw2xsipljcSI4AU2gIpCYWPwCAFMbCG9dsG/u1PuInw/3YkxUhrVlabe7q4X
	U6k6kw3S6J64nuGQ2ZAwlgESToZykBDftdaxhtebxKurIsRb9uRRyVja5ba/Gfajbdsp2x3X62w
	SGc1uVgZLpFtRBM0rprzV9riLXH+i4GWE/8KujHa3ZuQuZs0WytjUGZvEf+ywZSqTj/aWdtEH75
	Rbm1yPJQ4sSrsHFWYlNQ6nF3kQ2QUxYP730M+hNEf1ewJ2JjFAxI3kyB+M52mE8oUQ/JZ9WaB7c
	5Cfug4eTpAvDexWvd/W+XMnFdiPT
X-Received: by 2002:a05:6000:298d:10b0:4d0:6857:b96a with SMTP id ffacd0b85a97d-4e047fecc57mr9185813f8f.16.1796923553748;
        Thu, 10 Dec 2026 09:25:53 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5b8bsm14916852f8f.9.2026.12.10.09.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:25:53 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:29:56 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	andrea.porta@suse.com, iivanov@suse.de, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the GPIO and
 RIO regmaps
Message-ID: <axrhlJF_lA8KGaj-@apocalypse>
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
 <20261210085905.3478639-2-wangxiaolei01@kaihong.com>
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
In-Reply-To: <20261210085905.3478639-2-wangxiaolei01@kaihong.com>

Hi,

On 08:59 Thu 10 Dec     , Xiaolei Wang wrote:
> Not all rp1 register accesses are made from sleepable context.
> irq_set_type() runs with the irq descriptor's raw spinlock held and the
> driver also takes its own raw spinlock around the register writes. On
> top of that the GPIO chip is declared non-sleeping (.can_sleep = false),
> so ->get(), ->set() and ->get_direction() may be called from atomic
> context as well; they access the RIO registers through
> rp1_get_value()/rp1_set_value()/rp1_get_dir()/rp1_set_dir().
> 
> Both regmaps are created with the default spinlock_t, which becomes a
> sleepable rt_spin_lock on PREEMPT_RT, so a register access from those
> contexts triggers "sleeping function called from invalid context".
> 
> Switch both to raw spinlocks so the locks match the contexts the
> registers are accessed from.
> 
> Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

> ---
>  drivers/pinctrl/pinctrl-rp1.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index dd0e85c2ca33..1cc037e38eb4 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c
> @@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpio_regmap_cfg = {
>  	.rd_table = &rp1_gpio_reg_table,
>  	.name = "rp1-gpio",
>  	.max_register = 0xb11c,
> +	.use_raw_spinlock = true,
>  };
>  
>  static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
> @@ -1702,6 +1703,7 @@ static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
>  	.rd_table = &rp1_rio_reg_table,
>  	.name = "rp1-rio",
>  	.max_register = 0xb004,
> +	.use_raw_spinlock = true,
>  };
>  
>  static const struct regmap_config rp1_pinctrl_pads_regmap_cfg = {
> -- 
> 2.34.1
> 
