Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887522;
	b=PRhXpFoB659ZnYUUe/9UtkD9ZuPnZ8mTdGDKgPlS+I+rdKe9mq36GPrOkJrqWylQmiSh
	 LUMfTmOrFF3LKSrhnelb/LhFTVTLOkMUvxOLHPsdJ0QoIRMm0tYFKgFLtVnz/PTYEMxyu
	 Pe6IsYBvFPCT6Q9BGoCKuaUuDdFcmSq06qvDqDxIBdwLzh755Dub1FAxoy/QRWQqcW+im
	 qyV+PfObsZvxCe143s2pFeNspRPwzX1+We1/F7VzZazF0vpYc3/aU1BtqP9HX681fvM4x
	 tq1V56yDmE9tQ5+WjwRBW5WeXc7auXY9RYq8a8xinACaUtR03z/05VUg0gUTqtpuxJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887522;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=X0GVUfB/8nK9EUOaNu+UfJM4LuDqZQ3aQNb58vE04Q4=;
	b=gw0YAfxEh8uoVf//QRfN57bdtAzHVa7WmPS+KFHDShk7CyEXGOYawv+HQf1sAyFybrzI
	 MC8CjW7+m37sOBk4isJwBjA0xvxZ8RZHMi5UFxckr614MRFVA3+WqmGXoPbEq2CuOqeeM
	 zRr5tr9H5F16SQKeBK+WVvOURK7IINVcREUZbwNvaoGk8zJSx3IyYBhQ6yn86YUdwffR6
	 nYeKom7HWsn8X2vSe3URuZfshEJTumxHkJKzTGh8CMutvNILXBuXkpqW303ju2mHfFN6B
	 90QIj1+GYSF5ksyVUII80TtZVqQOpkd0OqOZg3BakTLt7cvPsRchbECfNg20D50goYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="WfHYcu/+";
	arc=none smtp.remote-ip=95.215.58.25
Received: from mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DD8606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 07:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WfHYcu/+
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TTYs/FG7Ek0cKF/xOo+p8YZhL2HgLLzcHtUBR7blVCQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887519; v=1; x=1797492319;
 b=WfHYcu/+yDVvY4YPKjU2hE1VnQ0EcUiExzErqZE/mPW+gU7vHusVm4JymFDWkX5S7DrlDO1P
 8ZnKWzw4WzUKL8cCTrq8ijYnIF1f28cWuxXV4iPQzscCUKM4qqOl7ocC9Rdb+w5fC81U3Tocj+t
 uit6UsJ3VQbe4dD/f/XkNKT8=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5fadfc8bab7ea928;
	Thu, 10 Dec 2026 07:25:19 +0000
X-Mizu-Trace-ID: 5fadfc8bab7ea928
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
Date: Thu, 10 Dec 2026 15:25:15 +0800
Message-Id: <DNGVGOVVPYPY.FME10EOYLJX2@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH 2/3] riscv: dts: canaan: add GPIO controllers for K230
From: "Ze Huang" <huang.ze@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.21.0-146-gb5c16ebe1835
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
 <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>
 <sashiko-outbox-257329@kernel.org>
In-Reply-To: <sashiko-outbox-257329@kernel.org>

On Wed Dec 9, 2026 at 3:29 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] riscv: dts: canaan: gpio db clock uses upstream gate instead
>   of leaf rate
> - [Medium] riscv: dts: canaan: gpio0 and gpio1 omit debounce reset
>   RST_GPIO_DB
> --
>
> commit cfaa5265e08bbc9d20fe1dc44e675d9394442e30
> Author: Ze Huang <huang.ze@linux.dev>
>
> riscv: dts: canaan: add GPIO controllers for K230
>
> This commit adds the gpio0 and gpio1 Synopsys DesignWare APB GPIO control=
ler
> nodes to k230.dtsi, each with 32 lines, interrupt mappings, and gpio-rang=
es
> referencing pinctrl.
>
>> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/=
canaan/k230.dtsi
>> index 6dcb628a960b0..d797f3a90921b 100644
>> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
>> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
>> @@ -109,6 +109,116 @@ sysclk: clock-controller@91102000 {
>>  			#clock-cells =3D <1>;
>>  		};
>> =20
>> +		gpio0: gpio@9140b000 {
>> +			compatible =3D "snps,dw-apb-gpio";
>> +			reg =3D <0x0 0x9140b000 0x0 0x1000>;
>> +			#address-cells =3D <1>;
>> +			#size-cells =3D <0>;
>> +			clocks =3D <&sysclk K230_LS_GPIO_APB_GATE>,
>> +				 <&sysclk K230_LS_GPIO_DEBOUNCE_GATE>;
>> +			clock-names =3D "bus", "db";
>
> [Severity: Medium]
> Should the db clock on gpio0 (and gpio1 below) reference
> K230_LS_GPIO_DEBOUNCE_RATE instead of K230_LS_GPIO_DEBOUNCE_GATE?
>
> In drivers/clk/clk-k230.c, ls_gpio_debounce_gate is the upstream gate fee=
ding
> the ls_gpio_debounce_rate divider.  Binding to the gate causes clk_get_ra=
te()
> to report the undivided 24 MHz osc24m clock and prevents clk_set_rate() o=
r
> assigned-clock-rates from configuring the debounce divider.
>
> Using K230_LS_GPIO_DEBOUNCE_RATE still enables its parent gate through th=
e
> clock framework while matching how the sibling UART nodes reference their
> leaf _RATE clocks.

I will switch db clock to K230_LS_GPIO_DEBOUNCE_RATE in next version.

>
>> +			resets =3D <&rst RST_GPIO_APB>;
>
> [Severity: Medium]
> Should gpio0 (and gpio1 below) also describe the RST_GPIO_DB reset line?
>
> drivers/reset/reset-k230.c defines a separate RST_GPIO_DB reset for the G=
PIO
> debounce domain alongside RST_GPIO_APB, and nothing else in the tree
> deasserts it.  If firmware or reset defaults leave RST_GPIO_DB asserted,
> hardware debounce configured through dwapb_gpio_set_debounce() will not w=
ork.
>
> Note that wiring both resets will also require relaxing resets maxItems i=
n
> Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml and switchin=
g
> dwapb_get_reset() in drivers/gpio/gpio-dwapb.c to a shared reset array.

I would prefer to leave RST_GPIO_DB out of this series.

According to the K230 TRM, gpio_db_resetn (LOSYS_RST_CTL bit 18) has a
reset value of 1. The debounce domain is already deasserted by the
hardware reset default and does not rely on firmware to deassert it
during boot. The downstream K230 SDK does not manage this reset from the
GPIO driver either.

Explicitly managing RST_GPIO_DB would require extending the generic
DW APB GPIO binding and converting gpio-dwapb to use a shared reset
array. If runtime management of this reset is later found to be
necessary, it can be added in a separate follow-up.
