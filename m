Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914039;
	b=ZhHkr+f2g3ypvHjSyBk2TrJ7XXEyTYhFYXi4PMoYtwch1IglYYKmanGvzWlH4Gn/P3s4
	 vOhemoSiKEGCCFCBUwbCtxkmBLt0oeBojHf1lyXisNdEixklThCulA3ZC7LAr0T8tVKVN
	 ifQeeBGqfaGvVSqCUksdTdNzB3Qg+tsMTE1d4Qea/ET0vl22uUj2ggrRLjxTYLPGNI56P
	 TPnYSzFryPL/5qDXWDWdndTzCTQXD0WSQR/lKt8YcfYvSxQboIFJDbz18KdRfYSAOfdUG
	 l36OvW3MgRrLFH9N0ARWag9HVPe0FZIIXXCDFQMlDlXJU0P76QUcc5L7Ua4N5mtzxkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4RADftvx5cMLBPxpkIoP6Ar3lxglGcHqA8zKcm4drg0=;
	b=oUdTePZQp2pMz/MMfuxWRRUg59YGqTgrDCaafkH1AmxhBw0qiGntipsyhj5+01gBi3NV
	 5TT9uw6P57c03lw4Qvo4ZUjmF7fcC3i+ygC7k0fEt5S1OOIEDtEuc1bnBP0JeJpMRU92L
	 NI+4C5cD9Py787XOMBbLDAUw7fKmHoIGE8CkvrckgaqGi+7kHbYn5hFu7Acnkxjdt+2tH
	 maQKUo7xAv5LxMBSyJYGWPd7TZozWJ3m71dwMuypAIdZiivivD9VYY+7bxgOqylHdJprn
	 M0j/sOT0W8mDfbII++dMXY1Ij3evj5CI4fuge9xaWD04GcbiCXE40YKYePZXJ4jocyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wmHDc4nd;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAF5606A329
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AAF5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wmHDc4nd
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e09aa5264so425921f8f.2
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 06:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914038; x=1797518838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4RADftvx5cMLBPxpkIoP6Ar3lxglGcHqA8zKcm4drg0=;
        b=wmHDc4nd4kGw4tWS8GPICOCYLQNO0kHl0EaLhvui70Qf18xJUFxY67GGyFX0hfUq4c
         lvyc/UDJiAdqK2DM4VPa4HSJ4xELFWsJ+TVT8e1BJd747Q6jpxMqv1nsD2LUOZwmdzU6
         EWpO4iRjIwNhrB/WVZHjDXOVYIpxXaD7Ddj7/F4L2PQA1Ky/AXj3w7DeD3Ke4D4dqp0u
         yNrpn2fzioGxfs6W04U5msdc71XVK6vyeiYjlnjT1Kxz5Uq8CIlSsD8jw6qRyWQZ+Xym
         0rIiqpvx559HyT9mpLT6p2l0MQqp6yArof0TVFYri4TaAE6Wvu6kk+jV3La8DGU1HNCc
         q+eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914038; x=1797518838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4RADftvx5cMLBPxpkIoP6Ar3lxglGcHqA8zKcm4drg0=;
        b=n1EMUTyX6hZu/7sCruU+U/rg+/TomLvRENyMkCS6tM2oWn7klRtH2DXkcynQJm2iRL
         d1vunYmHpNzCgMj/gBsjy4ZXY4ZicM84a40g5nzjLX97SEJUBIfjbUrPb4pL/gNNpLrx
         4FeIiSQmPRFBHWrc9TWftGudg5Cy8boM5SX7Fwx0ZEnEoSIhYcuNC1B1ZxuvF0RHcVZR
         4ZCb/LwFC1VQDxIs58JhcUGfVVGXuoJISYiJpKnuuemkGxZtr608QqYYuhoHg6MGKXoM
         EcWCxxKrZ6yjtCjp2fkYIy47WgflHKp3f6O92AbQHFvuO6JV+kram0FzicwzjCxIRpL8
         k+Dg==
X-Forwarded-Encrypted: i=1; AL+hErECcTFxZvJwfYqWCDO7w26OOihtv4wcLKWr3GysBOTmryApdxI7+ef88dfaKC33P58NKHpLb2EiCVsr@vger.kernel.org
X-Gm-Message-State: AB4q+uEZtnwtjtJ4Vyg4nsTmK7BQNJ+8oTU9aThm8U8EEYIzoSwZxlFt
	jQ3eBJsDF9NpBi/zCFmUs/sNwUj4dTGciUjbzL8q8I0El0ZEpHdyYJep3NQmpv3I
X-Gm-Gg: AZFdTZeG2IV56sC2j3mr3g2D9XIWm37ry1pxaNoZnsrs98Lx4sId75I26cn8IM/HuI/
	yxWMUDtUzP05WUQ5mkFxgyy6Dcpv3fTd6VRiJg9LHNPWey9UYjlsIG87iGghm+WXyQoaARAbba4
	adqxreQcqkzkWliM0ZuLpkb27YIIy5P7Uclc98wQHRDC6lxb9fgDu6awZ5Lrb4u/ztTQvL8cEAl
	sJIc1bBzjloHsYr3PC4eKl9EoIK0400+e9iQk7U57NvZ5AUXs/uIXMKGh1lUrlOxq1DiLns+frO
	zTiMUQc8KnXJjMl99wfHsrXtMq0cpR1A8NHYaiS4rryL3NuQe+CaXOYh3MMNJ6jwL4hHCf8HtTc
	0bmqTiEcIMf4D6/CB54dmV8my0Ky2awvGqqhEvjYKUsJW1qtq/SbuMmPgnSzEkxcl6lVfU5galV
	jCkX7dfAjV79Vb+8PaRbBDqKnk/VNXuQSsPc16Ilu6lQhDPwiNsbu5Q6ctyqI6oWF72z/bnEWYC
	Is3iJri9p/Dr13ITLYZHGZ1Sph8yYepsxE64MQOeF2p81qC65v3837V0DqJT2LB6MqWkaBDSjvO
	mn7MwK5xIJWH/k8J0znH/yVWlWUfQms6imj7ieDhGomJNQwAmV9dq2t7yCYXlQ==
X-Received: by 2002:a05:6000:184a:b0:4cd:f74a:cc73 with SMTP id ffacd0b85a97d-4e047c1b205mr12163566f8f.45.1796914037678;
        Thu, 10 Dec 2026 06:47:17 -0800 (PST)
Received: from [10.25.29.234] ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm13477558f8f.49.2026.12.10.06.47.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:47:17 -0800 (PST)
Message-ID: <090e9f5c-02e8-4245-a7b8-fedb527a1eb1@gmail.com>
Date: Thu, 10 Dec 2026 16:47:14 +0200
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
Subject: Re: [PATCH v2 1/2] ASoC: wm8962: implement GPIO .get/.direction_input
 callbacks
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-2-laurentiumihalcea111@gmail.com>
 <sashiko-outbox-261252@kernel.org>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <sashiko-outbox-261252@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/2026 4:15 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] ASoC: wm8962: wm8962_gpio_direction_out() does not clear
>   GP5/GP6 DIR bit
> - [Medium] ASoC: wm8962: wm8962_gpio_direction_in() leaves GP5/GP6
>   debouncing enabled
> - [Medium] ASoC: wm8962: missing get_direction flips output-only GPIOs
>   to input
> --
> 
> commit f10fea8ebc22392995bfc69c8122b20e30f6fff9
> Author: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> 
> ASoC: wm8962: implement GPIO .get/.direction_input callbacks
> 
> This commit implements the .direction_input and .get GPIO chip callbacks for
> the WM8962 codec so GPIO5 and GPIO6 can be configured and read as inputs
> through the GPIO API.
> 
>> diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
>> index 1832685aca40d..8023ac36c83b8 100644
>> --- a/sound/soc/codecs/wm8962.c
>> +++ b/sound/soc/codecs/wm8962.c
>> @@ -3505,12 +3505,82 @@ static int wm8962_gpio_direction_out(struct gpio_chip *chip,
>>  	return 0;
>>  }
>>  
>> +static int wm8962_gpio_direction_in(struct gpio_chip *chip, unsigned int offset)
>> +{
> [ ... ]
>> +	val = (1 << WM8962_GP5_FN_SHIFT) | (1 << WM8962_GP5_DIR_SHIFT);
>> +
>> +	ret = snd_soc_component_update_bits(component, WM8962_GPIO_BASE + offset,
>> +					    WM8962_GP5_FN_MASK | WM8962_GP5_DIR_MASK,
>> +					    val);
> 
> [Severity: Medium]
> Should wm8962_gpio_direction_out() clear WM8962_GP5_DIR_MASK for offsets 4
> and 5?
> 
> wm8962_gpio_direction_in() sets GP5_DIR/GP6_DIR (bit 15), and those
> registers default to 0x8100 on reset, while wm8962_gpio_direction_out()
> only updates WM8962_GP2_FN_MASK | WM8962_GP2_LVL.  Switching GPIO5 or GPIO6
> back to output leaves the pin configured as an input in hardware.

ah, looks like a valid comment. Think we should either do this or not set
DIR in direction_input() and solely rely on gpio-cfg for the DIR (which
would kinda defeat the point of the function).


> 
> [ ... ]
> 
>> +static int wm8962_gpio_get(struct gpio_chip *chip, unsigned int offset)
>> +{
> [ ... ]
>> +	ret = pm_runtime_resume_and_get(component->dev);
>> +	if (ret < 0) {
>> +		dev_err(component->dev, "Failed to resume device: %d\n", ret);
>> +		return ret;
>> +	}
>> +
>> +	ret = regmap_read_bypassed(component->regmap, WM8962_GPIO_BASE + offset, &val);
> 
> [Severity: Medium]
> Does wm8962_gpio_get() always return 0 when the codec is idle if GPIO5 or
> GPIO6 was configured via wm8962_gpio_direction_in()?
> 
> The reset default for GPIO5 and GPIO6 in wm8962_reg[] is 0x8100, which has
> debouncing (WM8962_GP5_DB) enabled, and wm8962_gpio_direction_in() leaves
> that bit set with no .set_config callback to clear it.
> 
> When wm8962_gpio_get() resumes an idle codec, wm8962_runtime_resume()
> clears WM8962_SYSCLK_ENA before syncing the regcache, so DBCLK stays off
> and regmap_read_bypassed() reads 0 even when the pin is high.
> 
> Clearing WM8962_GP5_DB_MASK in wm8962_gpio_direction_in(), matching how
> wm8962_i2c_probe() clears WM8962_IRQ_DEBOUNCE, would avoid depending on
> SYSCLK.

yes, this is why we have a comment about it for the moment

> 
> [ ... ]
> 
>>  static const struct gpio_chip wm8962_template_chip = {
>>  	.label			= "wm8962",
>>  	.owner			= THIS_MODULE,
>>  	.request		= wm8962_gpio_request,
>>  	.direction_output	= wm8962_gpio_direction_out,
>> +	.direction_input	= wm8962_gpio_direction_in,
>>  	.set			= wm8962_gpio_set,
>> +	.get			= wm8962_gpio_get,
>>  	.can_sleep		= 1,
>>  };
> 
> [Severity: Medium]
> Does adding .direction_input without .get_direction break writes to
> output-only GPIO2 and GPIO3?
> 
> When gc->get_direction is NULL, gpiochip_add_data_with_key() initializes
> GPIOD_FLAG_IS_OUT to !gc->direction_input, flipping every line's initial
> state from output to input.  Writes to lines acquired with GPIOD_ASIS then
> fail with -EPERM in gpiod_set_raw_value_commit().

... are you not supposed to set the direction later on BEFORE doing the write?

> 
> Calling gpiod_get_direction() (e.g. via sysfs direction_show()) also hits
> WARN_ON(!gc->get_direction) in gpiochip_get_direction() and returns
> -EOPNOTSUPP.  Implementing .get_direction to report output for offsets 1
> and 2 and read WM8962_GP5_DIR for offsets 4 and 5 avoids this regression.

