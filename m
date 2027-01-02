Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899067;
	b=sO6f1mj+ZSXx564L3gLdqnIHmx9F/a82q6ZVVU/IPguLHk8k8flI9ASZqkZxNwYHsJgN
	 5QBGMSS3tW+gXyV3RIUjl+Tf6PBrcSvJ3tOgdC1W30xvqwKm86ly8SPpEzoQyJPsMgdhu
	 hdEWhbCX1kDweZlhmHgKLAHKkGv80DNXy+2gVohVEj4WgbuCV9S1hnjcyjjBfiPUyiFB0
	 czoC1W8XiwfUUUW8JLQ1CQv4vxn6X2RJkySFt4ACH6D3r0YAzPYGSDhsTeSKIXCtXqlCZ
	 NXcYUGiMJWyR2Mjw+LQtJN3RZ8fd2YcueXk+W0moJL5Drlk7R9JJdJZmqhGKyZNT2EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899067;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vHR9kfIdQ+SvwGj2FjMlvt5YwxBlx2nPhhGw/fBg6kQ=;
	b=ICMApixW+xBaRIRhMW7mHYG9lhSWE/Qe5CI2ItcW2UlgrWSleukar7caJexbEeLLx+xU
	 bGwWHg6A6tfONjEnQJoSIEekU1UhD2MxU6Pdj7qGFaDuYpKg1MZAS6d5v4bumIHYdSqye
	 GXkcsgyTeqylPEAEDwGV+9y36knIa77CvIXvtFmC6lWVB8qT2A+Ba4iSmeu77cUFDtH+q
	 O/QgeelUaDwQ8s6cWy4rDvj/dYIGxX52DS1sMOHfc5KapH8joAtS27IwwOyv27ZrXpPlU
	 LyaTkBPmPA+okMIOQHmiFzBSB5icUMXJ1NqyshtPA8u51+GBqyWtBxskdhSJoQhgZWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iy4gHj5S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169F1606A31F;
	Sat,  2 Jan 2027 14:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iy4gHj5S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72D91F000D2;
	Sat,  2 Jan 2027 14:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899066;
	bh=vHR9kfIdQ+SvwGj2FjMlvt5YwxBlx2nPhhGw/fBg6kQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iy4gHj5S8SVYk7Ikpyhoix4dpRvZ52R+1tmdtnwdw0IKS10TpS02im6Mw3dA8ADm4
	 d9C2/XW4VvoLco7qXaok6ktPPksMPnDMM9LvDl4Zr0nOVqKI+9www4JW/80u2JNhnr
	 Mt+2YxSKWxy0YsX+XVcf+fUYnaI5Jq+Gw21HRyzvMdwiQV7UFqV0DsOHwapBS96XXo
	 wJp3hnRh8pUgmMPM6DE0qrMGQPduhpbZT4nEdHsDnSnyGt4YA3obKs0S/uSy+8ugM9
	 /WxFiFqHDTppeZC/IjLDKIvsSL7e6KUz+1UezOXeG7ScgMCa1BnY2mMPnEwbOts/To
	 xVIUBN2iJlsjg==
Date: Sat, 2 Jan 2027 16:11:01 +0200
From: Mika Westerberg <westeri@kernel.org>
To: shore <shorezero@proton.me>
Cc: Lenart Kos <koslenart@gmail.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	linux-acpi@vger.kernel.org
Subject: Re: [PATCH] gpiolib: acpi: Add ignore_wake quirk for Lenovo Legion
 Pro 5 16ADR10
Message-ID: <20270102141101.GB253857@baal.lan>
References: <20261126104936.GO191152@black.igk.intel.com>
 <20261228234641.6575-1-koslenart@gmail.com>
 <20261229075049.GA2848@qnap.lan>
 <uLIG07eux6GdAPTW_JkM1yyNtl6GLNFyxzYniVk2eWhl54-kAs-VFp2wYVUoY-j6gqHDzeSv8S1YUtmV3USpvfFLv4zo2PCm32oEkvA_u_o=@proton.me>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <uLIG07eux6GdAPTW_JkM1yyNtl6GLNFyxzYniVk2eWhl54-kAs-VFp2wYVUoY-j6gqHDzeSv8S1YUtmV3USpvfFLv4zo2PCm32oEkvA_u_o=@proton.me>

Hi,

On Thu, Dec 31, 2026 at 02:53:49PM +0000, shore wrote:
> Hi Mika,
> 
> Sorry for the late answer.
> 
> On Thu, Nov 26, 2026 at 11:49:36AM +0100, Mika Westerberg wrote:
> > Below is something that I hacked together with the LLM that I hope handles
> > this so that we don't need to keep adding the quirk. Could you try if this
> > works on your system?
> 
> Lenart is right about my laptop as well. The 16ADR10 uses S3 by default:
> 
>   $ cat /sys/power/mem_sleep
>   s2idle [deep]
> 
> My report was about S3, so the draft does not cover it.

Right, I missed it. Sorry about that. Then my patch proposal does not
apply here.

> Without ignore_wake, on 7.3.11, on battery and with nothing attached, S3
> woke up within 3 seconds, two times out of two:
> 
>   PM: suspend entry (deep)
>   Clearing debounce for GPIO #4 during suspend.
>   Timekeeping suspended for 2.845 seconds
>   PM: Triggering wakeup from IRQ 7
>   GPIO 4 is active: 0x30047c00
> 
> I also tried s2idle under the same conditions, in a fresh boot. It stayed
> asleep for 58 seconds, until the RTC alarm (one run). So I can't reproduce
> the problem in s2idle here, which means I can't show whether your draft
> helps.
> 
> One difference from Lenart's 16ARX8: his laptop wakes up when an external
> display is connected. Mine wakes up unless an external display is being
> driven by the NVIDIA GPU. In both cases it is pin 4, and its _EVT handler
> notifies the dGPU (\_SB.PCI0.GPP0.PEGP, 0x81).
> 
> On Tue, Dec 29, 2026 at 09:50:49AM +0200, Mika Westerberg wrote:
> > If it fixes the issue I don't see why not. Although always better if
> > there is a way to avoid the quirk completely.
> 
> With gpiolib_acpi.ignore_wake=AMDI0030:00@4, which I have used since
> November, S3 holds, including sleeps of about ten hours, and opening the
> lid still wakes the laptop. Would you take the v1 quirk for S3, or should
> I send a v2 that says in the changelog that this is about S3?

Then it should be fine to take it but now it's middle of merge window so
nobody is taking any patches. I suggest sending v2 after v7.5-rc1 is
released with an updated commit message.
