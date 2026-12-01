Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136181;
	b=2LZXAlb7j2n7R+uDzugPvJ7G5BhON8YEwHIjVoM7A3hlCCeiRnTkuX5RBfxZd0swRb6Y
	 y/b0AGuK8vaPYZBEIJv1Y9Fm3ZawwRuPnngGorzlH8Ellcs6tYu8dbpX1ZZX7Nij/VACW
	 uOmBjAT+HIoY1YOOFyQWvjrnALtLoXc2KmYkLGb2mr8tTB3HJeUFundSuGE27eZePYfXa
	 PU6ZUa29DElMiU51unzfpBNIV8ywORiCP6UNyUOA1zfPK5oXeYsU1eoRlAq47mPtabwc/
	 CHO0CQ7HKZTfJmSLQfClWhc+0C7ZuqnnDysrAZwUbTbllgDqelQQ/LiiwSIGzrq5NeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136181;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nfxGgJOMFCMAODlOnYgMCtevgeAkmDQ50FPPjN7H4S0=;
	b=wkls1fDZHYdNF0WLzPaC3PA3k6xHiyCAaQvdf1tSf4/ohf69mAk5jVv7fxz60qo4ea10
	 W2oB8AqyFiFpyyx2vZq/DlIr2pUAyWQm6KnVcUbuZFuUrIl4dz8mwCUZafNIDyMwq985b
	 T3BUv69WNYc43wzZZnlCojwIHhHXPeHQ63uSE5qZe1NWvgbuJ6BsYWBjqUYsjUuCwmtHy
	 G2xPk9Nrr3ynKKsobs5POeBVDAil92e195Qfro32jUFFuj4+yJ6b5Go9P6QmE+LUuKGRh
	 NvXDWoOeJwog4ry37Lyu6zUDeA9ucq0m/qAmfcIoRXkEjbAHmJ4LZw2hKNLiMFC1W4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hgpr83j9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2A7B606A334;
	Tue,  1 Dec 2026 14:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A7B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hgpr83j9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 32C0A152B;
	Tue,  1 Dec 2026 06:42:57 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id ABB1D3F86F;
	Tue,  1 Dec 2026 06:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796136180; bh=PAVbh4ju9O3mn/vDAk3WAxqjdFRCOGe5Xhs+fXQuv5k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=hgpr83j9zRVvvYG3+ln2FnN0tvz/c+1B5JNiBHSQz0n/e7x45V6QRuBVRSG2RvZYC
	 qGCzZ+xPr09yYvp70wtD0A7VBn4WfjcB0l7i2LLvz8z9GQfA0ciAk5TbANo38D2zGE
	 ovzQq7GoAM9qIzghmgXaQpZ3F7jhAEdAOBXC+DFY=
Message-ID: <afa809f9-d849-405e-9fd2-e017a82a374b@arm.com>
Date: Tue, 1 Dec 2026 15:42:56 +0100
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
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Linus Walleij <linusw@kernel.org>, Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
References: <20261124215048.42074-1-pmazzini@gmail.com>
 <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
 <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
 <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

On 12/1/26 14:25, Linus Walleij wrote:
> On Tue, Dec 1, 2026 at 11:48 AM Linus Walleij <linusw@kernel.org> wrote:
>> On Tue, Dec 1, 2026 at 11:47 AM Linus Walleij <linusw@kernel.org> wrote:
>>> On Tue, Nov 24, 2026 at 10:51 PM Pablo Mazzini <pmazzini@gmail.com> wrote:
>>>
>>>> The DT pinctrl helper numbers the IRQ banks from PA, even when PA has
>>>> none. The A523 got a DT interrupt for its unimplemented PA bank to work
>>>> around that, the A733 would need the same, and on both PK is written
>>>> past the end of irq_array.
>>>>
>>>> Number the IRQ banks like the static drivers do, with irq_bank_map for
>>>> the A523 and A733, and drop the PA interrupt from the binding and the
>>>> A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
>>>> made-up interrupt.
>>>
>>> Patches 1+2 applied for pinctrl fixes.
>>
>> Uh rather this goes for-next because it doesn't apply for fixes.
>> I guess depends on stuff merged for -next.
> 
> André tells me these need to go into fixes so I'm awaiting a series
> based on my "fixes" branch:
> https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git/log/?h=fixes

Ah yeah, that one irq_read_needs_mux patch trivially conflicts, I think.

Pablo, can you wait for a bit with the rebase? I have some comment on 
the IRQ banking patch, I will reply there shortly.

Cheers,
Andre

