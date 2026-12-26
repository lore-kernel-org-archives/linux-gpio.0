Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308561;
	b=1lmoOCClDQNZFquaEv2Or5tvgmeELZNQhiofDjKADVTXs08XnhPLu7a56WQr1UbAOJW6
	 UF8UHLs+2NwTAcQ1iLX0+XGfm0cYrY9+3IeVcJ1iUaG0yULOV4G5IV5h0TDqLYJ7/bZgQ
	 /T5/Zh1+diGmikb5lBzUdaBS0m9N+3O4d3jywa1YRb4qn07HnyZdch0zN/wM+U293wjE3
	 LbQ+iJc++PKn3jqfS/0RdZ0UgIHA7963bMjMFvbdmYAD3afd9z3re6aklWxwMNBCLOAPT
	 OTK53AgniMD6hg+NrgudDAQTFA61/mi3mmWlXaLvL60eWOroxo4IxNMT91F70T6LfwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308561;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tpTi6NcIiGiKjvDOXmI0zoXq3t4ePlOm2q/wR5zTtmU=;
	b=XIBkqdVwbpV0OMgTMMvpWP6Frc/v+31YZQHDZKfOUyjrYbiktuYfXlUIzbVVX9cjxm43
	 dXGlg30fVfAUHL3NHoEMzU18+7TOM0yes/cpkbetHtNjYxTZE3boflRJJKcDh1JwjlTW3
	 8EcBwTgcYXRreBUEhi8iUK/T1MUadUB1kvCbotU4gLNpFb8awDw5AEFvni18BPK6RhP1Z
	 yPavasxr0D4pb0c71VjfDrJkTYd8OQXhy8Neegznhmx9V4uNGpFPm5ilBC2wiU/mzjMqa
	 DniSeMFoJPlxm8Ap/DPzhH3OdDfhv8dRrmsMC+8A/et0DhKVwk98Hw2hDkNMs7EuvFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hYwploux;
	arc=none smtp.remote-ip=95.215.58.108
Received: from out-108.mta1.migadu.com (out-108.mta1.migadu.com [95.215.58.108])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C639B606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 18:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C639B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hYwploux
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZQstxr0rpx10JB7rU5E5pg0TXLzMan5eeoHUXziQOvs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798308558; v=1; x=1798913358;
 b=hYwplouxA1TbOvck0mQGWiJx7L5m3g8Y9qakf4M3vAyLiB4mYODc7YpleUKaamaxXvhLe2uT
 vdNHbOLgN+X9OxHnO4H7FISDEQx8cAtQ6WyizUdx1KpNGWHtzgwbIMenyvxLQzM1OZuUhATW+jB
 0CBkUtUsLNGHwrUn663wG36g=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7065284d9d42b359;
	Sat, 26 Dec 2026 18:09:18 +0000
X-Mizu-Trace-ID: 7065284d9d42b359
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 19:09:17 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org,
 Trijal Saha <trijalsaha2012@gmail.com>
CC: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_3/5=5D_pinctrl=3A_samsung=3A_Allow_?=
 =?US-ASCII?Q?banks_with_fixed_wakeup_interrupt_numbers?=
In-Reply-To: <sashiko-outbox-289112@kernel.org>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com> <20261226165841.95848-4-trijalsaha2012@gmail.com> <sashiko-outbox-289112@kernel.org>
Message-ID: <9D291808-5BFF-40F7-8C9D-09A878B72E24@linux.dev>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 26, 2026 6:08:24 PM GMT+01:00, sashiko-bot@kernel.org wrote:
>Thank you for your contribution! Sashiko AI review found 1 potential
>issue to consider:
>- [Low] pinctrl: samsung: unnecessary eint_fixed_num flag retains global
>  eint_num
>--
>
>commit a4e91ad39e786d08b567cb693499cc217b7047a5
>Author: Trijal Saha <trijalsaha2012@gmail.com>
>
>pinctrl: samsung: Allow banks with fixed wakeup interrupt numbers
>
>This commit adds an eint_fixed_num flag to struct exynos_irq_chip so
>wakeup interrupt numbers can be taken from bank data instead of the
>global eint_num counter, and copies eint_num from samsung_pin_bank_data
>into samsung_pin_bank.
>
>> diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c
>b/drivers/pinctrl/samsung/pinctrl-exynos.c
>> index 6b8ee7c3905d0..5e75564861f49 100644
>> --- a/drivers/pinctrl/samsung/pinctrl-exynos.c
>> +++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
>> @@ -41,6 +41,7 @@ struct exynos_irq_chip {
>>  	u32 eint_pend;
>>  	u32 eint_num_wakeup_reg;
>>  	u32 eint_wake_mask_reg;
>> +	bool eint_fixed_num;
>>  	void (*set_eint_wakeup_mask)(struct samsung_pinctrl_drv_data *drvdata,
>>  				     struct exynos_irq_chip *irq_chip);
>>  };
>> @@ -728,8 +729,10 @@ __init int exynos_eint_wkup_init(struct
>samsung_pinctrl_drv_data *d)
>>  			return -ENXIO;
>>  		}
>>  
>> -		bank->eint_num = eint_num;
>> -		eint_num = eint_num + bank->nr_pins;
>> +		if (!irq_chip->eint_fixed_num) {
>> +			bank->eint_num = eint_num;
>> +			eint_num = eint_num + bank->nr_pins;
>> +		}
>>  
>>  		if (!fwnode_property_present(bank->fwnode, "interrupts")) {
>>  			bank->eint_type = EINT_TYPE_WKUP_MUX;
>
>[Severity: Low]
>Does struct exynos_irq_chip need the eint_fixed_num flag instead of
>converting gs101 to fixed bank->eint_num values?
>
>gs101_wkup_irq_set_wake() is the only reader of bank->eint_num, and
>gs101 is the only existing user (12 wakeup banks across gs101_pin_alive
>and gs101_pin_far_alive).
>
>Keeping the global eint_num counter maintains two numbering paths and
>leaves gs101 sensitive to probe order, where probing far_alive before
>alive selects the wrong PMU wakeup mask bits.
>
>Populating eint_num on those 12 gs101 banks would remove both
>eint_fixed_num and the global eint_num counter.
>
>-- 

I see. We will do this in v2.
