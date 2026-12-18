Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617720;
	b=Qxs/2xB9vEzgVYNUHLZHYAWBckYeTC7h1RyongaUSBSLFuDzPRX+9ija7233NrVZyC1q
	 +SuyytYZZfjoM1Vk6Ie7aNw9e29YtFS/4laaBNlUfF/0fgUnszCH9YmSNpIs3wnq6157x
	 /CaRkA2XhDoRja76R/R2uBWQULEXThcU0gwnRU6uf/jb+z4sjAYLq0Q186s7OV9jcNS40
	 Rr8fDs1uBdZ2T1mznW1f5CFgcf86vPceX9vtb77jK+/CujGplxtsXsp8RyibRo9fjHp9B
	 7zn6h/NcE3dm7vb0+Te8dbjFprM+0MDKO9/xxjgAPRb3IWg20VPUvw5AMFalaXngtPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617720;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=mBGe2+QIKz0YGYDYnSj28KEKuAtWspPHPXLFoOudR+w=;
	b=cIiBfMRgpLVObeZN6iWAhpDg+mtWGAZNZ/53hTb7+UlNV2XbIWUTWrVm+7c/c9+IM8VD
	 9YBEH7xPMl9fOKOu942PG3KYDiUYweUSzcM9ixUfh1YL/DA7GSyilAvoWXQXJ2yXOBFy0
	 nHHU/xd2ue4Kea1Iu3vHEW+fhNnrPJv1PYeN57KPFph4DvZH6NEwllMiMaVZLBHmW0HAw
	 KkHi9Q+B5my3DO1zXAUcRu5XFP6uX+7yDNDqNvJuj7WvSt0eunt5+bwiYEoDmukggMRcP
	 2boRBpyNDWDVf8nU8TQV36BjhfDkFne+fa4UcSKYS7dnpK4vYRVNxoEpO74Aw0CnJhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ip963AbR;
	arc=none smtp.remote-ip=95.215.58.82
Received: from mta1.migadu.com (out-82.mta1.migadu.com [95.215.58.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87BF606A332
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 18:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E87BF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ip963AbR
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8eRpf+4g3ifvMC34wKI4M0+G5YCmUuioTeelxgjGgJQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797617717; v=1; x=1798222517;
 b=ip963AbRGnuJhVqSM+6f6j/EiAIIR9E1L4cbhz2p/+F6sWDpJwEWm/0wZeKlCgon9MAu17b1
 xaK8zD/IycFZgtbFgw0O6uoWoZlf2z+Bd7gwgo/lTnu7P1I/BNzn+KGhtnd6jP2Um3sJ5shZwds
 fA1Dysb9uscCrYGi6Ir5ih4A=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d93370bade2bd285;
	Fri, 18 Dec 2026 18:15:17 +0000
X-Mizu-Trace-ID: d93370bade2bd285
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
Date: Sat, 19 Dec 2026 02:14:37 +0800
Message-Id: <DNO2A8F2CP11.HZFN0JF8WGQA@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH v2 1/4] dt-bindings: gpio: dw-apb: Add Canaan K230
 compatible
From: "Ze Huang" <huang.ze@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
 <20261217-zehuang-k230-b4-gpio-v2-1-e12d4ad43fe9@linux.dev>
 <sashiko-outbox-273565@kernel.org>
In-Reply-To: <sashiko-outbox-273565@kernel.org>

On Thu Dec 17, 2026 at 1:08 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: gpio: canaan,k230-gpio cannot describe both K230
>   GPIO resets
> --
>
> commit ce4c808c91c2fdd5eb5d7f4567a9825f602765c6
> Author: Ze Huang <huang.ze@linux.dev>
>
> dt-bindings: gpio: dw-apb: Add Canaan K230 compatible
>
> This patch adds the canaan,k230-gpio compatible string to the Synopsys
> DesignWare APB GPIO binding with snps,dw-apb-gpio as a fallback.
>
>> diff --git a/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yam=
l b/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml
>> index 55069533f6d91..a93d1b9ae1a62 100644
>> --- a/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml
>> +++ b/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml
>> @@ -20,7 +20,12 @@ properties:
>>      pattern: "^gpio@[0-9a-f]+$"
>>
>>    compatible:
>> -    const: snps,dw-apb-gpio
>> +    oneOf:
>> +      - const: snps,dw-apb-gpio
>> +      - items:
>> +          - enum:
>> +              - canaan,k230-gpio
>> +          - const: snps,dw-apb-gpio
>>
>>    "#address-cells":
>>      const: 1
>
> [Severity: Medium]
> Should this binding allow both Canaan K230 GPIO reset lines for
> canaan,k230-gpio?
>
> include/dt-bindings/reset/canaan,k230-rst.h and drivers/reset/reset-k230.=
c
> define two independent GPIO resets, RST_GPIO_APB and RST_GPIO_DB, matchin=
g
> the bus and db clock domains.
>
> Because resets is capped at maxItems: 1 with additionalProperties: false,=
 a
> K230 DT node describing both resets fails dtbs_check.  Omitting RST_GPIO_=
DB
> instead leaves the debounce domain unmanaged if firmware does not
> pre-deassert it.
>
> Separately, dwapb_get_reset() in drivers/gpio/gpio-dwapb.c calls
> devm_reset_control_get_optional_shared(), so the fallback driver only
> deasserts the first reset unless updated to use
> devm_reset_control_array_get_optional_shared().

I'll keep the binding unchanged for now. I replied to the
RST_GPIO_DB question in the patch 3 thread.
