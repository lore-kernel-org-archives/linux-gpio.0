Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826597;
	b=S/ARs0wkP9hheXr3Vi9EW2+OvoSyHur5EPK+u0dDk4geUN2qGDDzSnudIMGH+KQ6QBcL
	 Xv4lJ4CXnaOrxU6YS9eaQyEjymmbAoC2I9sQJMZ1Izp60GNDj2AQKJgVgjDklQts8vXi1
	 DaqHKm/5H346RByzAF0uR4JMnpqII/gE2RBknDXshcM7+N54bhI8ucsigMNtYzQR7zFqf
	 K6k5SxcZ3IJCzE7uRSSaZf+D+Tyf4+nWJaPRcFI3Jnc3km4vA9atqXcJ0JZRdGHMTihD2
	 DGFe3sriGyX/T1UnTuJ2WhBC61qUKdlR5BJpqs5nDVvL3oLr5tN9LstdtjmDYB4tLeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826597;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yD6IEa17kUU+UaCu7tq5Pq1OhAGqj/Ab9+MEPgW6SqQ=;
	b=Z5Zb6oji0lwivOIVeGE2yYIMw6GPb6LsnSI+eLYe12jjzd2BfGD4MzBJHCTxeE1uLy/M
	 UAcmbgkRgCOBIj7e7bbWL2CmoPq1RQCqODPXo5t264eYJFEYk8bcWuyOveeNiiHV8KNTH
	 kJVhE59ByWeAK0oEXwjaYCQj3mk44Bs943TBDzOGToxLTO3QW/LjWQSw8a8NPoCupyOP3
	 Rb9HwyTN97r9ypLoKbIxE5wxovJgbgijALGr7M0XO9DZlLmrmnQ3zspwf78RmBvtVOWVu
	 IEgTVXEYhANSsC3pO/mS6x1We4v9DoV87dPY5ALt+4c0sKoyD/ccVv7VdLc/OqRFvog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=asxQqudd;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07EF2606A32F;
	Wed,  9 Dec 2026 14:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07EF2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=asxQqudd
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C8B5B1476;
	Wed,  9 Dec 2026 06:29:51 -0800 (PST)
Received: from [192.168.178.23] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8E4A43F7B4;
	Wed,  9 Dec 2026 06:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796826594; bh=yEQh/M3PPjBOHaNG/GZg3c3jC9Y3gpp0BrYCmy5mqSA=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=asxQquddx3UjrPaSL9DGr6x9WAKcvXiDdPc2m4W1ADN0CrylBmHsxuo9Kz8DL+SYd
	 q3lVR8cSgX9L3qyk8uaWo3Bs+cBFlW5D7AIaMs4BqxaEhuRlgAvxtYAe0Ram9LXuM+
	 w3XxRCgb+9WcXzbLVo2UI36vakC5lCSFjjZhEu3c=
Message-ID: <e8eb351f-00ab-4525-91c1-311d77edb776@arm.com>
Date: Wed, 9 Dec 2026 15:29:51 +0100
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
Subject: Re: [PATCH v4 1/3] pinctrl: sunxi: dt: number the IRQ banks from the
 first one that has IRQs
From: Andre Przywara <andre.przywara@arm.com>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Norman Herms <dockseed@proton.me>, Alastair D'Silva
 <alastair@d-silva.org>, linux-arm-kernel@lists.infradead.org,
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-sunxi@lists.linux.dev, Linus Walleij <linusw@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
References: <20261203024338.13729-1-pmazzini@gmail.com>
 <20261203024338.13729-2-pmazzini@gmail.com>
 <95d61030-bf40-4508-9836-946333f08211@arm.com>
Content-Language: en-GB
In-Reply-To: <95d61030-bf40-4508-9836-946333f08211@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Pablo,

On 12/3/26 16:23, Andre Przywara wrote:
> Hi Pablo,
> 
> many thanks for the quick turnaround!
> 
> On 12/3/26 03:43, Pablo Mazzini wrote:
>> prepare_function_table() starts counting the IRQ banks at bank 0, so
>> on SoCs without PortA the first IRQ bank gets number 1. On the A523
>> and A733 this numbers PB to PK as 1 to 10, and PK is written past the
>> end of irq_array. Start counting at -1 instead, so that the IRQ banks
>> match the interrupts in the DT.
>>
>> irq_bank_map then maps them to the hardware, and both SoCs need one
>> for different reasons. The A523 does not implement PortA, but has IRQ
>> registers for it, which its map skips. The A733 uses the NCAT3 layout,
>> where the IRQ registers are part of the GPIO bank registers, so its
>> map gives the GPIO bank. Apply the map to that layout too, which so
>> far ignored it.
>>
>> Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
>> Tested-by: Norman Herms <dockseed@proton.me> # Radxa Cubie A7S (A733)
>> Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
>> Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro
> 
> So this looks good to me now, thanks for the changes!

can you please repost this series, now based on LinusW's pinctrl/for-next:
https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git/log/?h=for-next

And also please add a fixes tag for this patch, and the tags I provided.

Thanks,
Andre

> I tested this on A523 and A733, where the GPIO IRQs are wrong without 
> this patch (assuming the original/new A523 DT), and are working with 
> this change: verified in /proc/interrupts while pushing the buttons. I 
> also tested on H616, without regressions - as expected the H616 and 
> others are unaffected by this change.
> 
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> Tested-by: Andre Przywara <andre.przywara@arm.com>
> 
> LinusW: this is good to go into v7.4 fixes as well, though it conflicts 
> with the other fixes. The resolution is simple, but please just let us 
> know how you want to handle this.
> 
> Cheers,
> Andre
> 
>> ---
>>   drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c | 6 +++++-
>>   drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c | 6 +++++-
>>   drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c    | 4 ++--
>>   drivers/pinctrl/sunxi/pinctrl-sunxi.h       | 7 ++++---
>>   4 files changed, 16 insertions(+), 7 deletions(-)
>>
>> diff --git a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c b/drivers/ 
>> pinctrl/sunxi/pinctrl-sun55i-a523.c
>> index 001bd42afa3e..9ebe0136d736 100644
>> --- a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
>> +++ b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
>> @@ -17,7 +17,11 @@ static const u8 
>> a523_nr_bank_pins[SUNXI_PINCTRL_MAX_BANKS] =
>>   /*      PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
>>       {  0, 15, 17, 24, 16,  7, 15, 20, 17, 28, 24 };
>> -static const unsigned int a523_irq_bank_map[] = { 0, 1, 2, 3, 4, 5, 
>> 6, 7, 8, 9 };
>> +/*
>> + * The A523 does not implement PortA, but has IRQ registers for it, so
>> + * the map has to skip them.
>> + */
>> +static const unsigned int a523_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 
>> 7, 8, 9, 10 };
>>   static const u8 a523_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
>>   /*      PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
>> diff --git a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c b/drivers/ 
>> pinctrl/sunxi/pinctrl-sun60i-a733.c
>> index 456d9170c2a2..1540a8420e13 100644
>> --- a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
>> +++ b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
>> @@ -21,8 +21,12 @@ static const u8 
>> a733_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
>>   /*      PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
>>       {  0, 14, 14, 14, 14, 14, 14, 14, 14, 14, 14};
>> +/* Maps from the interrupts in the DT to the GPIO banks. */
>> +static const unsigned int a733_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 
>> 7, 8, 9, 10 };
>> +
>>   static struct sunxi_pinctrl_desc a733_pinctrl_data = {
>> -    .irq_banks = 10,
>> +    .irq_banks = ARRAY_SIZE(a733_irq_bank_map),
>> +    .irq_bank_map = a733_irq_bank_map,
>>       .io_bias_cfg_variant = BIAS_VOLTAGE_PIO_POW_MODE_SEL,
>>   };
>> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c b/drivers/ 
>> pinctrl/sunxi/pinctrl-sunxi-dt.c
>> index aeaf5534cf80..ea90eb28d9e7 100644
>> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
>> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
>> @@ -208,8 +208,8 @@ static int prepare_function_table(struct device 
>> *dev, struct device_node *pnode,
>>        * Assign the function's memory and fill in GPIOs, IRQ and a 
>> sentinel.
>>        * The extra functions will be filled in later.
>>        */
>> -    irq_bank = 0;
>> -    last_bank = 0;
>> +    irq_bank = -1;
>> +    last_bank = -1;
>>       for (i = 0; i < npins; i++) {
>>           struct sunxi_desc_pin *pin = &pins[i];
>>           int bank = (pin->pin.number - pin_base) / PINS_PER_BANK;
>> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.h b/drivers/pinctrl/ 
>> sunxi/pinctrl-sunxi.h
>> index 7c2f29e75519..09ebf67767c0 100644
>> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
>> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
>> @@ -257,12 +257,13 @@ static inline u32 sunxi_irq_hw_bank_num(const 
>> struct sunxi_pinctrl_desc *desc,
>>   static inline u32 sunxi_irq_base_reg(const struct sunxi_pinctrl 
>> *pctl, u16 bank)
>>   {
>> +    u32 hw_bank = sunxi_irq_hw_bank_num(pctl->desc, bank);
>> +
>>       if (pctl->flags & SUNXI_PINCTRL_NCAT3_REG_LAYOUT)
>> -        return pctl->bank_offset + bank * pctl->bank_mem_size +
>> +        return pctl->bank_offset + hw_bank * pctl->bank_mem_size +
>>                  A733_IRQ_REGS_OFFSET;
>> -    return IRQ_REGS_OFFSET +
>> -           sunxi_irq_hw_bank_num(pctl->desc, bank) * IRQ_MEM_SIZE;
>> +    return IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
>>   }
>>   static inline u32 sunxi_irq_cfg_reg(const struct sunxi_pinctrl *pctl,
> 

