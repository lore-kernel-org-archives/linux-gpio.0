Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081732;
	b=efODf6HjWX2yjWUPDv3wsreilPSbgeqD2r4oBEk1kyAZ0ztR1d77VPQXPWrQyVWgAPh7
	 Z5kxG4uQ0Z2wiHnKaBnK/vd3Gswp/WjmX+SisUiTi8ImGA0TjqPVgu5iOzjZst2MnrsoS
	 UcMDJlXqaj2UZFUDQyjj5KKaObcVW1ro6BZUXUxEio5ogceDlCZFvVis3YxFY1uWiCme9
	 U4tIVUXXWVwThzknCbvw6ARYJZqC9U1eeidZIQtEYsX4v7Y+Kvi5Th+b6q0BVzu7qDPVI
	 MuVmtu+tOUlw52E9TAr5HwiRFTVvt5x4dcjL7TvINUOYc/lhYA4mkIE8oZxNoBkjd+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081732;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:References:
	 In-Reply-To;
	bh=h8L/KFgVqzWa5bdN3LdvVY90Xx6L2bRNphrVesIV1yA=;
	b=AtvS9uFxpSAw2oGYqmikal9sbetnE2wGEyIBIAp84AZ2Aqo9yrCJ7VZR6qXl8fNwpH1Z
	 vBsvq/b7FanWtx/P97L5NgAYYp44oJkB3lw5IPLM8HVC3/3mP6WZmwHsjNzkfNghDrit8
	 ZhR1vLIXvy++mZfH/dz04d4SQ4RXfFtCYfjxZgX5NMc0FrXN3l+kl/MYacaJk8Et9w54Z
	 wWSKIbWNb+ecz/fbbv5yxxzNhKjk+E3EIrGx0/aAqF0Nro0hUWoMwddNddPDrqp6i/ZG7
	 3AzLAOmpw5ad2A6qtZLNT1kZj1zOG/9MzSilU2UGMUYNNS2Z1ZZ8oyrSnzib6d+IM1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZxzQr7X3;
	arc=none smtp.remote-ip=95.215.58.168
Received: from mta1.migadu.com (out-168.mta1.migadu.com [95.215.58.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB5E606A329
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 13:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB5E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZxzQr7X3
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rfUi8PHl4WXwX9xh87gIYiGwTt5EQ4f89DObLa3Z04s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797081729; v=1; x=1797686529;
 b=ZxzQr7X3+qf0heMA9M04bPvAeR34JzZNIW4RpuM85SIrPINgvAUN0EhnGaQbkyENUTH81MDl
 yZpGEw8zZ1Ajuu7M4v3Ta1pD8oYoW8MLKRmwKgUZfD89U8PlTCf7G/xGxjrIHQocMpA9sS4DSYZ
 Ae+NvRAVLMq6T73uPb4DFLO8=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dc3501a5c57c8756;
	Sat, 12 Dec 2026 13:22:09 +0000
X-Mizu-Trace-ID: dc3501a5c57c8756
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
Date: Sat, 12 Dec 2026 21:21:41 +0800
Message-Id: <DNISAOOAWIPL.3OGKB7XMHB0LD@linux.dev>
From: "Ze Huang" <huang.ze@linux.dev>
To: "Conor Dooley" <conor.dooley@microchip.com>, "Ze Huang"
 <huang.ze@linux.dev>
Cc: "Linus Walleij" <linusw@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Ze Huang" <18771902331@163.com>, "Conor Dooley"
 <conor@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, <linux-gpio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>
Subject: Re: [PATCH 1/4] dt-bindings: pinctrl: canaan,k230: Describe the APB
 clock
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev> <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-1-1412e6c93649@linux.dev> <20261211-party-puma-0287e137b79d@wendy>
In-Reply-To: <20261211-party-puma-0287e137b79d@wendy>

On Fri Dec 11, 2026 at 10:07 PM CST, Conor Dooley wrote:
> On Wed, Dec 09, 2026 at 03:05:35AM +0800, Ze Huang wrote:
>> Describe the clock used to access the IOMUX registers. Leave it
>> optional to allow existing DTBs without a clock specifier.
>
> Sounds required to me, without this the hardware won't work properly?
>

Yes, if we turn off APB clock, pin controller cannot mux pin funtions.

> Can be optional in the driver of course, but here I think it should be
> made required and have a fixes tag.

Will make the clock required in dt-bindings

>
> Cheers,
> Conor.

Thanks,
Ze

>
>>=20
>> Signed-off-by: Ze Huang <huang.ze@linux.dev>
>> ---
>>  Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml | 7 =
+++++++
>>  1 file changed, 7 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinct=
rl.yaml b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yam=
l
>> index 0b462eb6dfe1..e7b7cdd3d872 100644
>> --- a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
>> +++ b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
>> @@ -21,6 +21,10 @@ properties:
>>    reg:
>>      maxItems: 1
>> =20
>> +  clocks:
>> +    description: APB clock for the IOMUX registers.
>> +    maxItems: 1
>> +
>>  patternProperties:
>>    '-pins$':
>>      type: object
>> @@ -108,9 +112,12 @@ additionalProperties: false
>> =20
>>  examples:
>>    - |
>> +    #include <dt-bindings/clock/canaan,k230-clk.h>
>> +
>>      pinctrl@91105000 {
>>          compatible =3D "canaan,k230-pinctrl";
>>          reg =3D <0x91105000 0x100>;
>> +        clocks =3D <&sysclk K230_SYSCTL_IOMUX_APB_GATE>;
>> =20
>>          uart2-pins {
>>              uart2-pins-cfg {
>>=20
>> --=20
>> 2.56.1
>>=20


