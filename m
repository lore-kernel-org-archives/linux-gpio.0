Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976947;
	b=5CiwCAqGfpNqRcxLp6tkrT0X7t+bhE3Y4in9Moq1KtQxLE14Zpm5NpXJcDxHXZuv968l
	 6Qs8KFQltbZVtWERIeQrGZtbTym4XaqRku0ulWuHxiloPAA7vlIcNEefkbWzJSWmZy2n4
	 +qvj8YY7XxaSG4BInqJok15sHXnoEFPgPGKPnxH5X5qJOWe1M9mMfBDw9487bJDpv5gJU
	 bx/EIOfgSasc+r7vFECjZfYUkJnZ6YUpW+Q+xjaPITY1YkD750gVTTKeSdiRVp3Y3Wm21
	 uzR54qFp0mA6A0H9krVsP5aAL319t3cZ134Lkl4SXPoEEC5e8NY1bl/1hrkm0u2jlGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ubNM5hKKsTdI119CODR1nUstTU1E+7lRmYY0cDC103k=;
	b=atdGhX0ipTePLuYUqfG0BhiPZCnv6r96bszrpRULTy+WA1+zaOmjjiXi5u8fmUaS7wx/
	 LYcR+P//YFPtNV8Dta+iiZ0QMdlorNzhSwiiN17FIw51+9YFsHIveAa+d4qBu7kJy5cx0
	 XNaUBQD9xfXNHYN8GMvrI9/yQqUNcJjwdbZLK7ttt7qOiRlM3FEUMCeL0Av50fcGVqhbu
	 Np4w2/lARd3iptXrzSdZvnpYNDNlecvD82Xu5yFhT5ms+wKFiz5rn1S7QkO56IngGALle
	 w0eTnMPvoxX/IeVxKuV11+CdRipHZOVmqgU9zaS7YsRA6ckelbSXzv2GBdwTdn5o/mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BOkSHd5N;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB359606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 08:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB359606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BOkSHd5N
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-864455b5ab8so159104a34.0
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 00:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796976946; x=1797581746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ubNM5hKKsTdI119CODR1nUstTU1E+7lRmYY0cDC103k=;
        b=BOkSHd5Nim50UmMY0AMFLr6EtKkbC+CLvxgkfNhGt8z+IzuyvVhunmKss4gVa94ZYm
         CgUSxQqi9EnTvVdoIWaykl3o+ZpM9oRt5XcCtTP/I5Lly3OGFPbdELV40zUOZriveUVj
         KNgF6WXdbLOLbvR5LPjBPlWZfUrZBZ3CQM5cr7kT5LXJipf2xklfh8H+c13zBAzxwyvV
         cm2xKYc+gaNg7gP/Ff3n8cofB2WdHUso6Yn9ehW9wET9pCmFNQEsbZvxpFXUX/6VI0//
         6yhPORhoPqqEC7vnT4pSFUuXxJBtTXGnDtqIpRfS6Qs6pUOGfdXH0AibvZCVWkckLaY9
         bv2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976946; x=1797581746;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ubNM5hKKsTdI119CODR1nUstTU1E+7lRmYY0cDC103k=;
        b=zz5W2ZAkwNWdapirONm7KRPBPaP4JKzdmnH91XC36sSDW4V7xwyH6u85aHf+GPBfci
         vbeBHqJY7m4uoA9lH2ki/knl31iqa/NIg3jF3/0bLWxEJGUy9iN1/yWicvM9XOkWScS6
         +BqsCcCcbrbLQuXzQ/lIxIebQzp6O1f6khUBQbAlAV6mPfQfh+zdvJG6j11FkH5qhYnW
         6qAEW6oATqvn4sheGkTio+5NsFc7i1ncISTv05t0OECNQI4WZIaXOiW9IET+/EDruI5B
         IWulMUOjkL6du82Hy3+AHTE0BmWX1F2tJRpyiozwCcxWhOyHM1bFnPZ8ARQpzdnkXJxk
         Q4HA==
X-Forwarded-Encrypted: i=1; AL+hErH1WxlvS8z/mal4/Ox7ET5zwZpUsmc4HTHb0uOFiON6SGAcCEaBbNRqEDG0V1gh1iG06iRouYM+h33b@vger.kernel.org
X-Gm-Message-State: APuU4Z8GsaMLr9xjrYx05zxjDGUYoDHl5l9GyaWSJCTDiU+Cet3vP7FG
	cJhjZA8MlXDmCKxPdYlRe1mlRyj8wM4zwJj2PNf1OXc7PNBnhqnrFnM9
X-Gm-Gg: AZFdTZfE32UBnDnMG7qjLx1b4tkgI+MlvFxmxKTpiWkMNWgw9VagZlNrGBpdsOBXc2u
	dYTuY4pNLeCyp3KzjR6Ge94cgXrGUPK1HgZsZwCcpme+OSoR3DZ1xv8mJiH/A8LnPO56C9URf8O
	5JW2SvYPMwV3ZkwaZCheWJw+fnGPbcIrrOsf68AsvF5HGcfwfEUDFIit5mJuis8yNrnDVV6aEAw
	2hNhBHs6W2lTJB95qg6Pd1ujhTmpuSJSkt2N1lYLE/svh2fYZqbwvpmO7nCmoMsBZ7mqchZ/uaI
	/TfSk0XznWWOOBmqFljXX+MI4y1qoDBN5JgkYAYrmhthz6e2tZIjHKwGIlKHLblfjHNYkNAFyvh
	b4aDgeH+ZgiXaKHF8+Oq4fuvfOAcivI5lFsskOSyQHsNfgR3E4FZQsQ3E/0ztDm1jHaChNgY795
	o7/fDAdFFL6NpfMxe07+Hi6StcK0CdENl0PovRF657k+iSA/dneHlEPaKLL1MSs6cvnBFdryrvo
	bZ8CYTOc1uFq3H30IBc7cJLdHvTQ3Yj9ZvdCGdCa/XNaNt5bJsAnpzf2Rq1fmWJN4BTyxTsjdO2
	awdLMO8WRmpGxStgtnvFlb+ueS9jSozu
X-Received: by 2002:a05:6820:221a:b0:6f4:9618:bada with SMTP id 006d021491bc7-71c4cc27390mr1365950eaf.0.1796976945780;
        Fri, 11 Dec 2026 00:15:45 -0800 (PST)
Received: from [198.18.0.1] ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507db1ffsm1120115eaf.13.2026.12.11.00.15.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:15:45 -0800 (PST)
Message-ID: <fbffb4c3-4980-4c7d-b57b-f9690a6d69fc@gmail.com>
Date: Fri, 11 Dec 2026 16:15:40 +0800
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
Subject: Re: [PATCH v2 0/5] gpiolib / reset: resolve GPIO specifiers via
 gpiolib
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Linus Walleij <linusw@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261205064355.137581-1-cyan2254650260@gmail.com>
 <bzfl2kte6xd2jhxskzqwnfjzclkrarnjngfxilijusxjfba2eq@cve7m3udcghy>
Content-Language: en-US
From: Pufan Jin <cyan2254650260@gmail.com>
In-Reply-To: <bzfl2kte6xd2jhxskzqwnfjzclkrarnjngfxilijusxjfba2eq@cve7m3udcghy>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 10:49 PM, Bartosz Golaszewski wrote:

> On Sat, Dec 05, 2026 at 02:43:50PM +0800, Pufan Jin wrote:
>> As discussed on v1, drivers/reset/core.c should not call
>> gpio_device_get_chip() or chip->of_xlate() to parse reset-gpios
>> phandles.
>>
>> This series moves fwnode GPIO specifier lookup and translation into
>> gpiolib:
>>
>> - Patch 1 adds gpio_device_find_by_fwnode_args() for OF and software
>>    nodes, translating specifiers and flags in gpiolib.
>> - Patch 2 makes swnode_find_gpio() match a consumer's parent
>>    gpio_device when its fwnode matches, so multi-bank controllers sharing
>>    one fwnode resolve the bank selected by of_xlate().
>> - Patch 3 updates gpio_shared_dev_is_reset_gpio() to match the
>>    reset-gpio software node offset against entry->offset.
>> - Patch 4 makes reset-gpio read fwnode_reset_n_cells from platform_data.
>> - Patch 5 converts __reset_add_reset_gpio_device() to use
>>    gpio_device_find_by_fwnode_args(), removing the #gpio-cells == 2
>>    restriction for devicetree providers and the flag check in
>>    drivers/reset/core.c.
>>
>> Changes since v1:
>> - Moved specifier translation from drivers/reset/core.c into gpiolib.
>> - Added support for non-2-cell devicetree GPIO bindings, multi-bank
>>    single-fwnode controllers, and OF flag conversion.
>> - Updated gpiolib-shared reset-gpio matching to use entry->offset.
>> - Derived fwnode_reset_n_cells from platform_data in reset-gpio.c.
>>
> In general, I think this is a good direction. The fact you present two users
> for it is an additional argument in favor. Apart from sashiko comments: I
> would love to have the new API be a bit more high-level, something like:
>
> struct gpio_device *
> gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
> 			      const char *propname,
> 			      struct fwnode_reference_args *args,
> 			      unsigned int *offset, unsigned long *lflags);
>
> Where fwnode is the firmware node *referencing* the remote GPIO
> controller, propname is the name of the reference property (for
> instance: "reset-gpios")  and args is for storing the parsed reference
> arguments. This way we could move the parsing of the reference into GPIO
> core as well.
>
> I would appreciate if you could include kunit test cases covering the
> new API.
>
> I'm also Cc'ing Dmitry who at some point proposed something similar.
>
> Thanks,
> Bartosz

Hi Bartosz,

Sounds good. Moving reference parsing into gpiolib via
gpio_device_find_by_reference() also fixes the Sashiko comment about
dispatching on the consumer fwnode rather than args->fwnode.

For v3, I will rebase onto gpio/for-next, implement
gpio_device_find_by_reference(), address the Sashiko findings, and add
KUnit tests in drivers/gpio/gpiolib-kunit.c.

One quick question before I send v3: should the API also take an
unsigned int index parameter, or stay index 0 only? I will also wait a
bit in case Dmitry has input on the signature.

Regards,
Pufan Jin

