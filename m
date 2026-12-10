Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884967;
	b=M7YyyWh/wDJ1y9l6Vq7vlQpOTPEsMjz4zGtGKxJV2vYvwR2ilBKXMsgLV6w94yadm1EZ
	 QhQlqNLu1umALb0CoaHzM4eV4k6kHm2mygqK4xdy79Ato4jj6k/tLNTSajD57gNEWgfSD
	 nuIigMgC0iJMyPWTHgWIhE4fw2Ebf/WZAUq1n+U/oh47oNRHOr1uReeC6xZVm/RGUHVga
	 vIziwdzmRR6MS8+KT0ORO0obPgOiuszvCNsql+iGO0MYGtuMxHnjFf6AYU87CQ3vGHqoo
	 No9J303cpm6Cn6IBThkKJXEbPNiminUxPucCunSdRfIdb/FLnrJecr1EhyVokk5Nc7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884967;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To;
	bh=9OYkokFZ+f90by67Yzxw53wgjpftF91B85oET25vIGI=;
	b=BdVX70CstzHx11Ms+qrPpy7jwXNeSMhSWZaYlfstH5RQnSD51jwPbPJIxVpTZZhJ2omp
	 J8OYampwDVbdRFoBO3/MM32bR7L/JB1V9nvUbcVDAYD/L5sE0/VWAHeGve6vRvEA6fgIe
	 80Cex/2pNxj1qTMDimtKdnnrfdkhXGRxbujQiWIvcz1IxX3oxwnj99ZfVoB4RkJuSwkAR
	 dDyumDuiTLYmyNm3NeVbw/yYY5yeB1kUFXYgp5RmaKjfBd043Jjv0l9VVKnsP42sPr6Zv
	 KXSN1Bwhg2aPGs3pSL7DgB6PTs3lliROgjqR9caWtGDAja9zgeYopEsnQ4vevbrM0uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i2C3MclN;
	arc=none smtp.remote-ip=95.215.58.167
Received: from mta1.migadu.com (out-167.mta1.migadu.com [95.215.58.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D349606A336
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 06:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D349606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i2C3MclN
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0rzOk8tAUojZijOiyrJEOBuP9iR2y1awOL+IzZV6fPQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796884964; v=1; x=1797489764;
 b=i2C3MclNdQw4/lg6TDLk54r72pKHnCVsDHX8imlUEij8eqkwP6dNcz0BQv1RfH7YHS/EY7BU
 xQl/nATY9NvN3pa9/XGrPfbIUqAqTwI12dk9yW9JvygXGC9MT3T7MmiIv+T0zSgwHOz/HhVjhzS
 EmDmLf+m+LpleKsFxlQHJlxo=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d87f49049a0957c6;
	Thu, 10 Dec 2026 06:42:44 +0000
X-Mizu-Trace-ID: d87f49049a0957c6
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 14:42:40 +0800
Message-Id: <DNGUK31VJ63H.BB3OES7UADXS@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH 1/3] pinctrl: k230: Select GPIO mode when a line is
 requested
From: "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.21.0-146-gb5c16ebe1835
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
 <20261209-zehuang-k230-b4-gpio-v1-1-f9689c56d2f2@linux.dev>
 <sashiko-outbox-257327@kernel.org>
In-Reply-To: <sashiko-outbox-257327@kernel.org>

On Wed Dec 9, 2026 at 3:27 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] pinctrl: k230: strict pinmux lacks function_is_gpio for DT GPIO
>   states
> - [Low] pinctrl: k230: k230_gpio_request_enable() leaves stale pin
>   drv_data
> --
>
> commit f4c70db0cee31c5271277bdb5fd892f251b76654
> Author: Ze Huang <huang.ze@linux.dev>
>
> pinctrl: k230: Select GPIO mode when a line is requested
>
> This commit implements gpio_request_enable() for the K230 pin controller
> to select GPIO mux 0 and enable input/output buffers when gpiolib
> requests a line, and returns -ENOTSUPP for PIN_CONFIG_PERSIST_STATE.
>
>> diff --git a/drivers/pinctrl/pinctrl-k230.c b/drivers/pinctrl/pinctrl-k2=
30.c
>> index 668bb3c4dfbdb..7fcbd9ca2fc82 100644
>> --- a/drivers/pinctrl/pinctrl-k230.c
>> +++ b/drivers/pinctrl/pinctrl-k230.c
>
> [ ... ]
>
>> @@ -458,11 +460,24 @@ static int k230_set_mux(struct pinctrl_dev *pctlde=
v, unsigned int selector,
>>  	return 0;
>>  }
>> =20
>> +static int k230_gpio_request_enable(struct pinctrl_dev *pctldev,
>> +				   struct pinctrl_gpio_range *range,
>> +				   unsigned int pin)
>> +{
>> +	struct k230_pinctrl *info =3D pinctrl_dev_get_drvdata(pctldev);
>> +
>> +	/* Mux 0 selects GPIO on the IOMUX */
>> +	return regmap_update_bits(info->regmap_base, pin * 4,
>> +				  K230_PC_SEL | K230_PC_IE | K230_PC_OE,
>> +				  K230_PC_IE | K230_PC_OE);
>> +}
>
> [Severity: Low]
> Should k230_gpio_request_enable() clear k230_pins[pin].drv_data on
> success?  k230_set_mux() stores the active peripheral group in drv_data,

> so if a pin is later remuxed to GPIO here, k230_pinctrl_pin_dbg_show()
> continues to report the stale peripheral group name in debugfs.

Good catch. drv_data is used for dbg_show and can become stale after
hardware mux change. Will clear .drv_data if mux is no longer gpio.

>
>>  static const struct pinmux_ops k230_pmxops =3D {
>>  	.get_functions_count	=3D k230_get_functions_count,
>>  	.get_function_name	=3D k230_get_fname,
>>  	.get_function_groups	=3D k230_get_groups,
>>  	.set_mux		=3D k230_set_mux,
>> +	.gpio_request_enable	=3D k230_gpio_request_enable,
>>  	.strict			=3D true,
>>  };
>
> [Severity: High]
> Does k230_pmxops also need a .function_is_gpio callback when .strict is
> true?
>
> Because k230_pinctrl_parse_groups() requires a pinmux property on every
> DT subnode, GPIO pins that need pad configuration such as power-source or
> drive-strength must bind a mux-0 pinctrl state (for example key_pins in
> k230-canmv.dts).
>
> When that DT state is active, pin_request() checks ops->function_is_gpio
> on strict controllers.  With it NULL, pinctrl_gpio_request() fails with
> -EINVAL before k230_gpio_request_enable() runs, and
> pinmux_can_be_used_for_gpio() reports the pin as unavailable.

Yes, with strict =3D true, active mux settings are treated as non-gpio
when .function_is_gpio is absent. This will cause failure when request
gpio with mux-0 gpio settings.

Will add .function_is_gpio in next version.

>
> Implementing .function_is_gpio to return true when all pins in the
> function's groups select mux 0 would allow GPIO requests on GPIO-muxed DT
> states while keeping strict exclusion for peripheral functions.


