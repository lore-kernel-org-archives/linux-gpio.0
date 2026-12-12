Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081426;
	b=IMbOj+RqDVGybz91aUnHEflj+Hv2LSAaP+2E+YWYDaU/48eqZx5H2MRwzyFhLniJi9Kw
	 v4s44ceQIWD9ZCxR6RaP+5DhzGpsgk88BPBMr8+eTECUr7JejdozJ3x5soNWlBLuO7fnY
	 uShXpRpQlA2EbGJ0kmMcbLt4YX5FNfX9aufMS704N5YwDSYyVySCWZdX4Tob0f211TaK9
	 exVeEIRxgOET7Imv0UpSWpH13wyKIzuKiUNrqBPQAmmiuf+xzpLWCVnPn9v0Ws+Ft/Phb
	 avh8TBA1rQROkfn3MMTCltueHnhzAKFj+eVP27MmpEnX940jgsLrpU/ytYlH2dNKVmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081426;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=lU/huCFkUBXBYOAaV5QCzp2Y1EpgRi6BCotCgrGIGp4=;
	b=S9Lt/kwf4eWZ/BIhNQK/o1KYMt6k3kWWt7s4Q/VCaEUzrsNfeNfm+fFaMgCRIEM38erl
	 h9O6OHo8Nb01iT++HU3zusMUEUg9YURgDyYs1xD5Ku+Ww1Ab//zGqNEoCiEiJp4X20eeU
	 R8Jma+l68dxr921jMcsbnvmPIBoUy3kT5NhY69yIdDytzf2EotPMgHCXJ02hWx/7ezb3j
	 XF6a5biXLPwyICiD81m0xwXXL3svptGcKZm3YV2Eih0yEQpApNuKv8DYAryWSzGfgbMME
	 wTPu7B5GeBdiOcFoAHnGOjJYe5emDdXO5g3dUIdPc8oyx1hnMq293X7w9VebQr9tD+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kagq4fiF;
	arc=none smtp.remote-ip=95.215.58.137
Received: from mta1.migadu.com (out-137.mta1.migadu.com [95.215.58.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E562606A31D
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 13:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E562606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kagq4fiF
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=znCK/Vfsd0kKz/jdjxKSOm1upVLAcz8neeBoLm2ZBF0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797081423; v=1; x=1797686223;
 b=Kagq4fiFLOXQEJudaqGC4ePQCIyYOEGnVnXruCH0ZslxGH6urc/qvbytJQOpp9ZIvt7JcFhO
 YZm/1fU0CM5uKtfc8k9YxmcYi8u/YkRSxOFPUneMT3YS/M/Rnj/fJjtwFwgfZwVFEOMHwJOyUdm
 /HDjaYbCkL0qLHXN4E7pk07E=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 68574996285459df;
	Sat, 12 Dec 2026 13:17:03 +0000
X-Mizu-Trace-ID: 68574996285459df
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
Date: Sat, 12 Dec 2026 21:16:39 +0800
Message-Id: <DNIS6TNOPXNB.3F024PYU8OT1Y@linux.dev>
Cc: "Linus Walleij" <linusw@kernel.org>, "Bartosz Golaszewski"
 <brgl@kernel.org>, "Conor Dooley" <conor@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Paul
 Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 <linux-gpio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 2/3] riscv: dts: canaan: add GPIO controllers for K230
From: "Ze Huang" <huang.ze@linux.dev>
To: "Conor Dooley" <conor.dooley@microchip.com>, "Ze Huang"
 <huang.ze@linux.dev>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
 <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>
 <20261211-justice-afford-360cb953ca81@wendy>
In-Reply-To: <20261211-justice-afford-360cb953ca81@wendy>

On Fri Dec 11, 2026 at 10:11 PM CST, Conor Dooley wrote:
> On Wed, Dec 09, 2026 at 03:07:39AM +0800, Ze Huang wrote:
>> The K230 SoC contains two Synopsys DesignWare APB GPIO controllers,
>> GPIO0 at 0x9140b000 and GPIO1 at 0x9140c000, with 32 lines each.
>>=20
>> Map the lines to the pinctrl pins with gpio-ranges, so that requesting a
>> GPIO switches the pad to its GPIO function through the pinctrl driver.
>>=20
>> Signed-off-by: Ze Huang <huang.ze@linux.dev>
>> ---
>>  arch/riscv/boot/dts/canaan/k230.dtsi | 110 ++++++++++++++++++++++++++++=
+++++++
>>  1 file changed, 110 insertions(+)
>>=20
>> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/=
canaan/k230.dtsi
>> index 6dcb628a960b..d797f3a90921 100644
>> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
>> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
>> @@ -109,6 +109,116 @@ sysclk: clock-controller@91102000 {
>>  			#clock-cells =3D <1>;
>>  		};
>> =20
>> +		gpio0: gpio@9140b000 {
>> +			compatible =3D "snps,dw-apb-gpio";
>
> Please add a soc-specific compatible for this integration.
>

Will do, thanks

> Thanks,
> Conor.


