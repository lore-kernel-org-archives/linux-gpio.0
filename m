Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262146;
	b=Y8v/IPux7yJbelUdG+yPgi7gJVjzD0Pj6iIpYjUQowxrxbOPjgE99zzoinxc2BdioUhA
	 bNXgollqmPoMOzzuRYhrR8XSF7H8ydqx9QlH6dvKSqh2xruWVHFMwcIjPGwwj+ymQYhFu
	 AvLvFYWRq6f6PIjBJIUYOq9uKg5bjV6rGbuz1ieurcLDI6L/w7bGRnoXRcs3m4g56a/XJ
	 cdlfL2xJRxhfFOtrz5NvvNBKoVBDfEbYE2cAv3/qjLzjJ1SoMKCEtSIuX3r0OVJDIjy+v
	 9zgoIbsliPtTlUezjl9ZhtDbPtMqS6rKQrxJSpsq17CRTbU0N3D88oSiEeHsH46KhEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=G16HYiXiy13xRhEsLkxNl3cZyAxDm4VoDJBoRNbBl6Y=;
	b=jVqzlaN46RVuxBI87XzZdGr8mObjYCUAxvtl8C0LVpBO6cNvXZOyP+AzwgrwadmvK1Kt
	 y2Q7JoqBmp2lVWw2bJmOxhl5aH4y1AD/t/lG+6Bvw4v/R7E7gk59oMN9bsg4B0HeqIebH
	 6XfrEhvF/ikCYJWtoWBwHcjK6GDu/tskqqBIuDGQM2QuX6WNfzxxkBkzK7tx4HA3NQDOT
	 bt6KOPsnCAN0ebMxEEbRa8xoBjxh15fay1BX3O+yMgLDlTV3qNjjG8Set+S8CvtI7Jm3d
	 IH0/i/n4SOpF/1Y6rC/6BgxaYn7ZtXoiQUr+0JRRjX1KkDpibuV85G7zt5VlL4YMGJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxQcnuFE;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84199606A32E
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84199606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxQcnuFE
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2287092f8f.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 07:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262145; x=1797866945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G16HYiXiy13xRhEsLkxNl3cZyAxDm4VoDJBoRNbBl6Y=;
        b=sxQcnuFE2KNWU6sfQ7o5VCUNZwEwn3Mf4g7Vgm/yVmrErSzoLk2qNuj0f6EvXSxJSY
         DX5l3tnpY25dfPfmRdYnr3Kz+fwemS/gGeRiG6Wg3w8jyaWw504RoVsbEt0sfDiBJjQi
         0opcL/3pCVR10Jl0D23UhnjjRHCnWWH7S91FztXdLqHPqcO++x6Ym8PbxcIxEHQ9aNz9
         WAyh5vIKlntl1j8XrYiiG80h071dMsw5TXMfartgS4KGT3p//Td0Ssj3iDJ1PpmPejig
         3MdUWhcyzLM7f983SxDh088YcShDqXc8yCFoJb6fkmquHyk02M9f21LOD1O8URdx7jWc
         G7mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262145; x=1797866945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G16HYiXiy13xRhEsLkxNl3cZyAxDm4VoDJBoRNbBl6Y=;
        b=PVhxZk24EdF5xCFqNQDA+juEWW+szzhovt2zsJx5rKygyQGlTDzGW+VbMVvOYh9pgC
         A07h7HgXVrUM/jx1nHc+gK+L//sXXCGmjbz4VQfg/HvMOulXKD/BuFdZG5Veag7C3DLX
         YEO+MeYx8sWROGiHOQrqkHRS22XM6TeIonDZJ4ny7vCMogo66GMXOEepFIuK/+b3gqZt
         HUQ/A2dk79iGZJFRvmlKiHhKAKjoV7n01wE4X8prIaTLArTmEejeDiNq0u+zwj+XHo7C
         +YWScS4z+v9YYo4pA9ATMXVst0JFxICV7WxFFmvyTQKV6YXb6a4KUmSExvse0kfdGFJF
         wXpQ==
X-Forwarded-Encrypted: i=1; AL+hErECF2wu+15LSNtnZyEUzraV3Exjy2+NmhHcL90o4zGP2jD8WWP6b28yE29/B/nOjLVEniNVV+QgOP72@vger.kernel.org
X-Gm-Message-State: AB4q+uGNc9So95K+IM4Brx/YBEyV9O7PCEdYEA/oxTA1UBD/4HCps9Z1
	CXQmZ8JH256Xgvho3OKCaoD2/zao6+zdOV0S/Y3ZzkM5l9b7enxlsrZU
X-Gm-Gg: AZFdTZdrzh91+9Slq5LbEXcUuXGJMizfsnuxo8xYY6CLkd+DezA1T5gzccDgEhamV83
	WbG/6MItkwnYbBro6OSMb1wyhHKIApnYSbxMZC2Xy0nsgwdXFuVybx5OfD9jgmQlAFHHKC0MuPN
	VhjZHfjZ40ftSNkm+iFkSkEVKKQGWfiMwM0IeAWCyxE18OafDPtGbjogc1OxhEKlBnT+ldr0jnK
	1Sztd92fvcfZP6s8iFt3DRfUbeRHgSAIp1oBYgHcJOZGBofXR6yBCEETWkAy5/YV0VBWsttQkQC
	oyM0dR2g8Vl+TkF5ubzVLEt2PtxzT+/ufW0tYSA3HWdYsL/6Patrxe93v5PfSrfBei0wHXzL18f
	xH+B8+Pfc9p8gsjyOgbyk6ftj2IHytCR/PZe625XPGcKT9N8Ys/5/wLvB0yoqQgZ+4O3r8MKWUo
	Azjk7Lbwcfmj9jjvzdb2tJvHosjrGYTHY/Qy4LstxCxc0hsDPJanbAKB2A++EC4RwnDK878+Kff
	nVhY4uSpWYViXXCR7jS5NtDfi81Ul90/hihzBZEqaPTpCcCosj9+Y0SEOrHNZSIMu/oG7UP0HU3
	g18y3EcA1LzfsQ7VRB1aB3QuR92xBkpYfuGpn0mjD7hqwd5tF2P4BkxR6yRd
X-Received: by 2002:a05:6000:288a:b0:498:bc2a:8f31 with SMTP id ffacd0b85a97d-4e557c7fbd5mr11186944f8f.19.1797262144772;
        Mon, 14 Dec 2026 07:29:04 -0800 (PST)
Received: from [10.25.77.218] ([74.221.138.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152790sm11085183f8f.5.2026.12.14.07.29.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:29:04 -0800 (PST)
Message-ID: <b0a0bb16-e6d7-4916-a958-757ca2bc7d52@gmail.com>
Date: Mon, 14 Dec 2026 17:29:02 +0200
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
To: Mark Brown <broonie@kernel.org>,
 Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, elena.popa@nxp.com,
 cosmin.stoica@nxp.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
 <ayAB3ZP2qu7jsiwW@opensource.cirrus.com>
 <1fe88db1-d9ec-4806-91d9-ddd9ef3b5419@sirena.org.uk>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <1fe88db1-d9ec-4806-91d9-ddd9ef3b5419@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/2026 5:10 PM, Mark Brown wrote:
> On Mon, Dec 14, 2026 at 02:49:01PM +0000, Charles Keepax wrote:
>> On Thu, Dec 10, 2026 at 03:56:27PM +0200, Laurentiu Mihalcea wrote:
>>> From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> 
>>> +config SND_SOC_WM8962_IRQ
>>> +	bool "GPIO interrupt support for WM8962"
>>> +	depends on SND_SOC_WM8962 && GPIOLIB
>>> +	select GPIOLIB_IRQCHIP
>>> +	help
>>> +	  Say yes to enable GPIO interrupt support for the WM8962 codec.
> 
>> Apologies appreciate this is probably mostly my fault but I think
>> it's probably ok to not have an extra Kconfig here. I think the
>> other changes mean this is now basically a no-op if no one
>> requests an IRQ. And probably better to build a couple extra bits
>> in than have to worry about maintaining the driver with and
>> without the IRQ support.
> 
> Yes, that's probably sensible - I've already applied this based on your
> previous review, if someone could send a change to drop this that'd be
> good.  Not the end of the world if it stays.

I think we need the Kconfig though

the reason why I added it was because we need to guard the GPIO IRQ code
for the scenario in which GPIOLIB_IRQCHIP is disabled. If we don't then the
driver won't compile (because struct gpio_chip doesn't define the "irq" field).

What I've done initially was use GPIOLIB_IRQCHIP for the guard but then I realized
GPIOLIB_IRQCHIP is not user selectable so the WM8962 IRQ feature would never be
enabled unless some other driver would select GPIOLIB_IRQCHIP for us.

Another option was to make SND_SOC_WM8962 select it and drop the guard idea but
since we didn't do this for the GPIO support I wasn't sure we'd want to go down
that road
