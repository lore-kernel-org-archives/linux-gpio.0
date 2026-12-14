Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264733;
	b=39E1fDJ+O46Ew6rPm2mJRU4mX5mtbgtRjYmDl6z3n/HbME38fIOmqQBERo2Geo6R2qPU
	 kq75IZdh06wd9602wZqENPdQpstFoumITX192OqwVAvoNPhH1kk177rOqjrG4rBlI43Yo
	 R5Q5+IztZTz21WIaJ2QKoguQPJQXbeekcLynONLcsTf3kpLzA7qXtSNy9vdsT2AzxiCSS
	 MVPzcv2quAmTTmo6ExZqbXX1+7biI8gn6OMbSVE3nLyksIKxl9ywRw8KgUILJyMWwaIXE
	 mva3eziyFQYV/mhM/69sKp4O/wzVYiRrZn86nbEfj+2c1kyQJHwk2vBr9agApX1OkTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9h10Fvy+pD6BhRb8YfVT+kH/0v7U7yf3Y0XPnE069OA=;
	b=27TNdUUtjpeW/WdAkAhxwE+umJNqUVIoTGV/f10f/hvflzDnBHd3Gi934iYoLFrRq+V6
	 YnnFFSTAqysSIAJNeIHJipoHzuPermrKTeOmfgpv4ShdT7WcxCILMAmMDY9EW4UmKNQeC
	 7TaI27FHvfEfZP96m2VJzAW/bBdgcvPdHvT9qmNFcaIYVBM3B1+lrkKualpZhrA2ZLj/6
	 gvm9MK7wFU+YY2Dcuz+XmW429k5TkswwnsJxdcJL1NYEn7F8Fwj+G5CG27NZl/i3qHOu7
	 CtsyDPPBR8bU/JD0HU655wE5ZNfyQR23HnvNeA5AucgJEaFcPS0QCbR2lV1dvqZkM2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3012vRa;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483ED606A32C
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 16:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483ED606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3012vRa
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so2807736e87.3
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 08:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264731; x=1797869531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9h10Fvy+pD6BhRb8YfVT+kH/0v7U7yf3Y0XPnE069OA=;
        b=C3012vRaM+nSoBfmVSsg14qPEALfLFJB8kwOTZYgZ0d3cnNx7sSYvlqCYHbYxkzvLr
         NCHgVNK/UoQAdUYRZyHGR4nsTiHNEMYJJv7SJ4ejSB0hY/PkC6MzrvuL8t/GjoRDY9BY
         +usddDRZ9fn1I+YFj4JnTSZqqrylucL1ml5cBE86cWU1opCYLe/14bsVJ56MIC5W+BNo
         +cHq0/Kn+sMNgARaXvhbAd1pKuWCNLwRwT5T7BbwlXROk/gZMryjbGIFU+3xN1G1axJs
         dlFtTQFywPRRj+zz7UIkn7ijZ+5bea931bihsapY2s70UB1dPFZKcVmDFCiuxvRFrhK3
         887w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264731; x=1797869531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9h10Fvy+pD6BhRb8YfVT+kH/0v7U7yf3Y0XPnE069OA=;
        b=q4lnYYAyG5v8qEwmqZYhDqdtlEVOpdTD24e4IvV0B3b5TMc8AW1lGrue0zIIqViI5/
         ZauYhEun+AuGarIbvf5VrMX+TgagU7OAMw+F/mMJhf3p9Uxi8YHFs3AqBgBsKOE4Wuly
         AAL2j+/lonuVMxpQhWDFrAlh+s16rWJ04c1Fv+WTqf/6/m0gu+PzDDNLNgZkOSi+d46a
         tpcktaio0BYky5V5j9Y8Genteyb2tlaCc+OXYwkeveuu9vMxa19WCvl32+yrOtr+97tF
         fnjtZWK/6g2lNflnFR59oGHeWnpam1r7IbTXlprV7WgLZTh3yLM5v1FAmHsdG/kBwnqx
         6rIg==
X-Forwarded-Encrypted: i=1; AL+hErE2AWP82S2OSneP4JL5WzUu5GnW9TBErDDAK4jjJ9W/ItwB9wVMa0VUJybLUGiOQZ1orOaSx+9rhHKd@vger.kernel.org
X-Gm-Message-State: AB4q+uEO2R8u05ZeyP46ZVamfeVf5Cm+fRAhhf3BcRT1GJVIMGL1isHG
	ltNghOjuJxfgpCpFPSDT8nKc1oY3Dfs3Pke4KZ7wAAOfjo/MZJfZDRuKhqywVAFlVDE=
X-Gm-Gg: AZFdTZffiusHyMLXbHYuJrl0BQQg4oJZV2IB0JhRn9PZmGg2myStTZS2eLRWsh92Gir
	rfKhusz6Yt6dJMkIM7E7oRKkEwuDdNIYiytfpXwv8dxJ5XIQqSq5Z+E1UV3C6tpFsrX+B5kOtHT
	yzRhK3zWHyMSMzhcUizLauirzxMC5+3I6ipfGl8hTniB5hCsx0FGxcl7W+niZVJuN6ZjZxlFlqQ
	MttFoBYyis6DH6r8Y0L08y6EHjGFHU7niFJ2ED5pIiawuYYLD8MLrG3eSbH0qlcb4dxplX772EA
	cp0MoHaYhVLGISbRQF3FGqoHfPT5skZ3dvouBqsHR7fe5EYo8by3w5VrZKmqaTnCbkXMU08anNu
	JYXKpKV3ZKOPOo1+gAY9E6Sw/wZ6vQtb9wpFUM7gJ5QRJmiO9hE2daUZG8HVe+Cp6lEc8uX25P8
	k3SB1gjypT9oFHo8FL+/WtM4S25s9yNVqxfDwUrpT/cylFvHu1HH3exqzw7WQrInbH2T52Sn2Ae
	h71fkwD8yv3MJ5RsypJHG0YtaaUEgdNYntaX/KQYKb3Z1Jo8y6tPemOEJG2z49/omz5YArbhL3N
	OZvA5HH0TvlDSLuyJI+TtMO1h6muM+eh2y+LZnu3l6r4w9RzgLPmqiq3nmLOCQ==
X-Received: by 2002:a05:6000:4b10:b0:4d0:ceb6:cbc1 with SMTP id ffacd0b85a97d-4e4e6c7ff66mr13189532f8f.14.1797264683006;
        Mon, 14 Dec 2026 08:11:23 -0800 (PST)
Received: from [10.25.209.85] ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm11293187f8f.9.2026.12.14.08.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:11:20 -0800 (PST)
Message-ID: <50393f8f-8eef-42b0-9765-d02caf9d0038@gmail.com>
Date: Mon, 14 Dec 2026 18:11:18 +0200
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
Subject: Re: [PATCH v2 2/2] ASoC: wm8962: add GPIO interrupt controller
 support
To: Mark Brown <broonie@kernel.org>
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, elena.popa@nxp.com,
 cosmin.stoica@nxp.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
 <ayAB3ZP2qu7jsiwW@opensource.cirrus.com>
 <1fe88db1-d9ec-4806-91d9-ddd9ef3b5419@sirena.org.uk>
 <b0a0bb16-e6d7-4916-a958-757ca2bc7d52@gmail.com>
 <a1dc2470-bb83-4415-911c-92ce6e0ee79d@sirena.org.uk>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <a1dc2470-bb83-4415-911c-92ce6e0ee79d@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/2026 5:47 PM, Mark Brown wrote:
> On Mon, Dec 14, 2026 at 05:29:02PM +0200, Laurentiu Mihalcea wrote:
> 
>> I think we need the Kconfig though
> 
>> the reason why I added it was because we need to guard the GPIO IRQ code
>> for the scenario in which GPIOLIB_IRQCHIP is disabled. If we don't then the
>> driver won't compile (because struct gpio_chip doesn't define the "irq" field).
> 
>> What I've done initially was use GPIOLIB_IRQCHIP for the guard but then I realized
>> GPIOLIB_IRQCHIP is not user selectable so the WM8962 IRQ feature would never be
>> enabled unless some other driver would select GPIOLIB_IRQCHIP for us.
> 
>> Another option was to make SND_SOC_WM8962 select it and drop the guard idea but
>> since we didn't do this for the GPIO support I wasn't sure we'd want to go down
>> that road
> 
> Just select it, practically speaking nobody's going to care.  We don't
> select gpiolib since there's stubs for it.

ACK. In that case I think we'll also need to make SND_SOC_WM8962 depend on or
select GPIOLIB to satisfy GPIOLIB_IRQCHIP's dependency. Otherwise, from what
I've previously tested we'd get some Kconfig warnings during compilation:
"WARNING: unmet direct dependencies for GPIOLIB_IRQCHIP" (GPIOLIB was set to n,
GPIOLIB_IRQCHIP was selected by SND_SOC_WM8962).
