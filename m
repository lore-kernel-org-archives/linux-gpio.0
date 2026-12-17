Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525382;
	b=kwh8KdgI+FVdr01fRlEChJcWbjDtLWoSrrRqPtedX0Ps5Iz3N9v721EwN8TNRA0T480e
	 Nya4xNBaNWBO8htp852XAhOaL86aoukyLlSdKK7756RJBzpFYo4dneZnbsZbLjGImw7LO
	 ZebUA3GqTh5VbFkAoDk2XoaeMdszqm+Jks88lQfzQXIycJTjIQoO5nt+twZhexku0Aw25
	 TAsTvMA88B3/R43BKX0HAq8m5SiHEyn0mhaZMP0bNQhU3NyRn+tldExE3W1s6Quyqz7aQ
	 Q42hA+dVGlcfe8c0N5pdKuTGLAolqtzCW9nQcytu0BylIxcWs6DW82ael51XUHeYb4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525382;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=h8TzqmNnf+u2LKFJJXXQtUN/cv1EZLd6Z5HQpwMztqw=;
	b=t5aOldBqsoSisaWHSHExwCLlmPE9wedK2Yuh98Ugho3C4YQ4yZuERlo8bNjUQoraN/mc
	 XktlmGkPTTqdJdH92DGB5iRuXTXO6auvFJS05JXF+ZFyC2v5pNie1hUzzXbXgufzlzciU
	 8eoa8+cRZMMOZHzjDnElHz+14j3aVYk04zwaKKERmQP0vIgnlVI+HRJ1V1OXhSZn3j7n1
	 usdU/6z2hpIGWXlytxDs9xYMdTrQQ7rtxi4WQGx79E83IejeqgIe6qyS1P/HJDaT/AWGY
	 vDlJqbOAqiM6YK3xf30t7Q+x2F5BAuWkmclU6sugFUhdcKHZ59CP6yd2Y7qHRQTGiRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AH1HFVRZ;
	arc=none smtp.remote-ip=95.215.58.97
Received: from mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1D8606A323
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 16:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1D8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AH1HFVRZ
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=noWHeSNKGxwVh3J9Ek/nfEzkHrzSnwPA2oNDGdpBtZQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797525379; v=1; x=1798130179;
 b=AH1HFVRZphl5OwQFVKACCb68TViLqYk6WVaMohBATyY5I3Be8RI0i0q8vLzEeMAb0Q+cA6ex
 6elAZwDiQim31lIdvE+rxPLQES1Wx6cDgpn0GyCIWvsJRCzGgcpjkrlSqLn++0jZe54B6X1m9bx
 D1r95IGirUX+iU3WUyFEH7Fw=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 43e9ee7edc57dc6d;
	Thu, 17 Dec 2026 16:36:19 +0000
X-Mizu-Trace-ID: 43e9ee7edc57dc6d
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
Date: Fri, 18 Dec 2026 00:35:40 +0800
Message-Id: <DNN5JXKYN2F2.1UT4BZ38XW2H5@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH v2 1/4] dt-bindings: pinctrl: canaan,k230: Require the
 APB clock
From: "Ze Huang" <huang.ze@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev> <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev> <sashiko-outbox-273571@kernel.org>
In-Reply-To: <sashiko-outbox-273571@kernel.org>

On Thu Dec 17, 2026 at 1:10 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: pinctrl: requiring clocks breaks K230 DT ABI
>   compatibility
> - [Low] dt-bindings: pinctrl: Fixes tag predates canaan,k230-clk.h
>   header
> --
>
> commit 3fa2da2e8188f6ae70f3903a698d033849b71c28
> Author: Ze Huang <huang.ze@linux.dev>
>
>> dt-bindings: pinctrl: canaan,k230: Require the APB clock
>>
>> The K230 IOMUX registers cannot be accessed with the APB clock gated.
>> Require the clock in the binding so DTs describe the hardware
>> dependency.
>>
>> Fixes: 561f3e9d21a1 ("dt-bindings: pinctrl: Add support for canaan,k230 =
SoC")
>> Signed-off-by: Ze Huang <huang.ze@linux.dev>
>
> [Severity: Low]
> Should the Fixes tag pointing to 561f3e9d21a1 ("dt-bindings: pinctrl: Add
> support for canaan,k230 SoC") be dropped?
>

I'd keep the Fixes tag. It points to the binding that omitted the APB
clock. A backport would also need the clock binding header introduced
by 44730eac1778.

> The updated example includes dt-bindings/clock/canaan,k230-clk.h and
> K230_SYSCTL_IOMUX_APB_GATE, added in 44730eac1778 ("dt-bindings: clock: A=
dd
> Canaan K230 clock controller").  Backporting this patch to trees without
> that commit will fail make dt_binding_check on the missing header.
>
>> diff --git a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinct=
rl.yaml b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yam=
l
>> index 0b462eb6dfe16..ffc3a8e148b67 100644
>> --- a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
>> +++ b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
>
> [ ... ]
>
>> @@ -103,14 +107,18 @@ patternProperties:
>>  required:
>>    - compatible
>>    - reg
>> +  - clocks
>
> [Severity: Medium]
> Does adding clocks to required break DT ABI compatibility for existing K2=
30
> DTBs?
>

Older DTBs without clocks will fail validation against the updated
schema. The driver still accepts a missing clock specifier.

As discussed in v1, the APB clock is required for IOMUX register access.
I'd keep it required in the binding.

Thanks,
Ze

> The canaan,k230-pinctrl binding has been published since 561f3e9d21a1
> ("dt-bindings: pinctrl: Add support for canaan,k230 SoC") without clocks,
> and pinctrl@91105000 in arch/riscv/boot/dts/canaan/k230.dtsi omits clocks=
 at
> this commit, causing make dtbs_check to fail.
>
> Later in this series, commit "riscv: dts: canaan: Supply the K230 IOMUX A=
PB
> clock" updates k230.dtsi and commit "pinctrl: k230: Enable the IOMUX APB
> clock" uses devm_clk_get_optional_enabled() for older DTBs, but deployed
> DTBs remain invalid against this schema.
>
> Keeping clocks optional under properties would preserve backwards
> compatibility and avoid breaking make dtbs_check if binding and DTS patch=
es
> merge separately.


