Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611876;
	b=M/WGdZHxUuU/rfP8NppAvzwL2hM1NyjQYgXGGQoBIVo+EW4mrsE1hTAVtJgYjGvXdcpT
	 cNqrQXlSES9tpQ5sOVzL1kNx+XKEQTkXPj9iEmyGkK8Ug1pvGKO3Q8J2GKRXXmRRAer/W
	 rSJjaXP+7EwLzB16ybfKlQPTpAfd8jBPtQ+SYe/YDjUgoxzSurBb8HqfJDKHoyVgo5psF
	 XfQq2S9CR6FD9qPEeJrdUCd3mF0HJjYzV/A9YfLmMOWE1D8LzvbJjK98OfsVOy+DqJ0vw
	 fBNVbeaLy5nZ+3IL6j4hPea/XizDDJH7yW3smn4N9LYvVeOyPCan98v0nqA8d+/CYcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611876;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:References:
	 In-Reply-To;
	bh=ppqOqmxTR39l+4HH/od/v8WoyBOUcMomF6GbUySLwT0=;
	b=rnjwwV2Nrg8EGQEn20oLH92i1NHsy4dJUqjBjpmZ/wDahKpE5as4i9SNjFppB9Gfirar
	 JyrH10qMBOyXMt8GbfrL/p7iqBCD0+A2lVUfkLbKpgphTPscHgVnf3d7KTp2DeCuZ4Dp6
	 9oxpVDUiLaNnG1M8wMELW5yrXWipsXyn3Vblij6ob5KmQ8tF+3YK8/hYpC4PDgrf5cfHG
	 XzBFWyahVJmvO1U2dG2ONjsbrXR9ofE5e2Uw4pP+yjVbtM/OjWkdQdEuUP9o/oFiYJT+V
	 uUzaZG2XBFM6encTbpUx1IqEe8fC0DoOa8R78NcCEVzyxaqwxTYJwSXLZMNEM9kA5Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FSidiso4;
	arc=none smtp.remote-ip=95.215.58.58
Received: from mta1.migadu.com (out-58.mta1.migadu.com [95.215.58.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B612C606A32E
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 16:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B612C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FSidiso4
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NZ4EQE4Vcv9jQWvsZuPOSLlDAtiiP1of8GImpJg6ERs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797611873; v=1; x=1798216673;
 b=FSidiso4MUbcXDzkvK3uf00sXuXiqzlrmANVBxEq1tN+/nI0jcNZiBlMB0ur/dfhwT1rQr5i
 e7O6cI1c5pQFSLqWxiytIYISmJ2sjXubpCyrl0DDUQA39/nXCeedixkMNMJVcpDFF61EXpKg697
 Ou+RimQaGCoo6BLAfbuItaJI=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id be0aecc012a745c4;
	Fri, 18 Dec 2026 16:37:53 +0000
X-Mizu-Trace-ID: be0aecc012a745c4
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
Date: Sat, 19 Dec 2026 00:37:13 +0800
Message-Id: <DNO07NW9HB6E.3NMNNEM2WLND1@linux.dev>
Subject: Re: [PATCH v2 3/4] riscv: dts: canaan: Add GPIO controllers for
 K230
From: "Ze Huang" <huang.ze@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
 <20261217-zehuang-k230-b4-gpio-v2-3-e12d4ad43fe9@linux.dev>
 <sashiko-outbox-273577@kernel.org>
In-Reply-To: <sashiko-outbox-273577@kernel.org>

On Thu Dec 17, 2026 at 1:12 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] riscv: dts: canaan: omit RST_GPIO_DB reset in K230 gpio0 and
>   gpio1
> - [Low] riscv: dts: canaan: gpio0 and gpio1 placed out of unit-address
>   order
> --
>
> commit a3f36fc468895deacb7f114590b68cc89220b5cd
> Author: Ze Huang <huang.ze@linux.dev>
>
> riscv: dts: canaan: Add GPIO controllers for K230
>
> This commit adds the gpio0 and gpio1 DesignWare APB GPIO controller nodes
> to the Canaan K230 SoC devicetree, mapping their 32 lines each to the
> pinctrl controller via gpio-ranges.
>
>> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/=
canaan/k230.dtsi
>> index 6dcb628a960b0..86929ad3c5286 100644
>> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
>> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
>> @@ -109,6 +109,118 @@ sysclk: clock-controller@91102000 {
>>  			#clock-cells =3D <1>;
>>  		};
>> =20
>> +		gpio0: gpio@9140b000 {
>> +			compatible =3D "canaan,k230-gpio", "snps,dw-apb-gpio";
>> +			reg =3D <0x0 0x9140b000 0x0 0x1000>;
>> +			#address-cells =3D <1>;
>> +			#size-cells =3D <0>;
>> +			clocks =3D <&sysclk K230_LS_GPIO_APB_GATE>,
>> +				 <&sysclk K230_LS_GPIO_DEBOUNCE_RATE>;
>> +			clock-names =3D "bus", "db";
>> +			resets =3D <&rst RST_GPIO_APB>;
>
> [Severity: Medium]
> Should gpio0 and gpio1 also specify RST_GPIO_DB alongside RST_GPIO_APB?
>
> Both nodes wire K230_LS_GPIO_DEBOUNCE_RATE and gpio-dwapb exposes
> hardware debounce in dwapb_gpio_set_debounce(), while reset-k230.c
> defines RST_GPIO_DB as a separate reset line from RST_GPIO_APB.
>
> Nothing in the kernel deasserts RST_GPIO_DB.  If a bootloader or kexec
> leaves it asserted, debounced GPIO inputs and interrupts remain held in
> reset even though PIN_CONFIG_INPUT_DEBOUNCE succeeds.
>
> The v1 discussion noted that hardware reset defaults deassert
> gpio_db_resetn, though that does not guarantee its state across
> bootloader or kexec transitions and leaves the devicetree incomplete.
>
> Supporting both resets requires raising resets maxItems in
> Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml and
> switching dwapb_get_reset() in drivers/gpio/gpio-dwapb.c to a shared
> reset array.

As discussed in v1, I'd leave RST_GPIO_DB out of this series. The K230
TRM says the debounce reset is deasserted at hardware reset, and I
didn't find any code that changes it in the public CanMV-K230 boot
firmware sources I checked.

>
> [ ... ]
>
>> +		gpio1: gpio@9140c000 {
>> +			compatible =3D "canaan,k230-gpio", "snps,dw-apb-gpio";
>> +			reg =3D <0x0 0x9140c000 0x0 0x1000>;
>
> [ ... ]
>
>>  		uart0: serial@91400000 {
>>  			compatible =3D "snps,dw-apb-uart";
>>  			reg =3D <0x0 0x91400000 0x0 0x1000>;
>
> [Severity: Low]
> Can gpio0 (gpio@9140b000) and gpio1 (gpio@9140c000) be placed after
> uart4 (serial@91404000) to keep the soc child nodes sorted in ascending
> unit-address order?  Documentation/devicetree/bindings/dts-coding-style.r=
st
> requires bus children to be ordered by unit address.

Yes, I'll move both nodes after uart4 in v3.
