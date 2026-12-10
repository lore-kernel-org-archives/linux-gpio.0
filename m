Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924673;
	b=S/XcfT4jLd8CB/pLvWpDAUeuxU+RHtCpjstX+Jt+hwpElLQNq299Hr7A549NBJ834U1u
	 qDgbuptxBIYVwisjFOOjhD3RJUxFs9mPm1FRRdu1J39Rofmf1HiHVtqv1mOk5X1G8qCQh
	 dqiQy8AlWeJOe7Zb1vjADU2xFvAQLyO2KbaDiGbKw1iJFnAQ2iHxo7wCrNVVoq/qEQIhR
	 SuH+bi0Njy8MKDAiMDu7qBAu8RFUd/O9ZMg4uUnWLWj0JO5iYaCXZQnfu7r6IXTDQhSh9
	 dOBazw/3UOrfVUjDp1cn5FTNp6qj8hVfu1Hx2X+tsM5+2CJeXO0hPK+VreqvA0bgOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924673;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=P4jI3Xy23iMXjCEhDpTL4Jy375AEZDmiyDhCPnSa91s=;
	b=IGuDlHVB5bumlDnAunSidU1hKZlX63EIizugu+9nHYU+4PHLaffAPczXTgS/CqMO55fl
	 z8H/y+4WFAlzdx7b5pgPG2RhVn+pNuuI/N4I25jmevSdIHzLaYP1s59AoGOjxP6byf+Ig
	 dWQOWquhuIS8/VCNiBt1Lo32SZXDrc014wy0U16HkRrBwlxMVe35aW1WLPZQRu2g4mdQH
	 Ekma2E3c6xkDezwsUk4iXCdPJQ35ndLYXl8KtyM50Boa9yT89V5SKHQdCN0bIawUN41VD
	 GHV9wQI5hWaF8rNCH0oiGaCvhaDbkHF0JGndRmvixUmyXk9bJnZBiw8tYNU0hCbzm7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t2OUMo+e;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B076606A31D;
	Thu, 10 Dec 2026 17:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B076606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t2OUMo+e
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6B57D1476;
	Thu, 10 Dec 2026 09:44:28 -0800 (PST)
Received: from [192.168.178.23] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5126F3F7B4;
	Thu, 10 Dec 2026 09:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796924671; bh=SEx1Qk+imoR3VP/ycXWYEC6s34U7J2MQdvQeEwgSwi8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=t2OUMo+eBfhWco9ziJ6ydfFvifbONE78s+tJak3tsX8WWJxn70nhmgzpOd/bsW2ET
	 O6qZ1kEhe1kRbxfEv1w5/z4V4MFWnkvn8uabcPGnf03KqDNz2G+gA6SylrF6r/c8mz
	 IQx8/PlWMTXQfP977qvfmom0CANc9ncL7Jftl6Vo=
Message-ID: <0c985be7-ea65-41de-9d74-0f3bddbfc6da@arm.com>
Date: Thu, 10 Dec 2026 18:44:24 +0100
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
Subject: Re: [PATCH v5 0/3] pinctrl: sunxi: number the IRQ banks from the
 first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: Alastair D'Silva <alastair@d-silva.org>, Norman Herms
 <dockseed@proton.me>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
References: <20261210152926.355111-1-pmazzini@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Pablo,

On 12/10/26 16:29, Pablo Mazzini wrote:
> The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
> around that, the A733 would need the same, and on both PK is written
> past the end of irq_array.
> 
> Number the IRQ banks from the first one that has IRQs, map them to the
> hardware with irq_bank_map on the A523 and A733, and drop the PA
> interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
> PD, PF and PG) then needs no made-up interrupt.
> 
> v5:
> - rebased on the pinctrl for-next branch (Andre), keeping the V861

Argh, I just see that I mistyped this: I mean pinctrl/fixes, since this 
should still go into v7.4. Sorry for that!

Can you please rebase this on top of the current pinctrl/fixes branch 
instead, and then repost, as [PATCH RESEND v5])?
So that patch 1/3 applies cleanly for LinusW?

Many thanks and sorry for the mess!

Cheers,
Andre

>    irq_reg_base in 1/3 and its minItems: 1 in 2/3
> - 1/3: add Fixes tags and Andre's tags
> 
> v4:
> - rebased on the pinctrl fixes branch, where the A733 no longer sets
>    irq_read_needs_mux
> - 1/3: only start counting the IRQ banks at -1, comment the A523 and
>    A733 maps, and explain both in the commit message (Andre)
> - 2/3, 3/3: add Fixes tags, reword 3/3 (Andre)
> - add the review and test tags
> 
> v3 RESEND:
> - rebased on v7.4-rc1, no changes
> - add Rob's ack on 2/3
> 
> v3:
> - apply irq_bank_map to the A733 register layout too (Sashiko)
> 
> v2:
> - give the A523 and A733 an irq_bank_map, and drop the PA interrupt
>    from the binding and the A523 DT
> 
> Pablo Mazzini (3):
>    pinctrl: sunxi: dt: number the IRQ banks from the first one that has
>      IRQs
>    dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
>    arm64: dts: allwinner: a523: drop the PA GPIO interrupt
> 
>   .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
>   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi            | 3 +--
>   drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c               | 6 +++++-
>   drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c               | 6 +++++-
>   drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c                  | 4 ++--
>   drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 6 ++++--
>   6 files changed, 21 insertions(+), 12 deletions(-)
> 
> 
> base-commit: 1f6b42ff9a6d50b4fdc385a5b0ad2c7581b50fa4

