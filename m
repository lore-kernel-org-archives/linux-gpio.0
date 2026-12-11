Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011111;
	b=TojGzZpPDX2jNvlg1oD886n0J+/gfgPs3p6kxC2rJhLgG0mzJgBqxhbcIIK3K7CrpuQ/
	 XZYZlNbLJtIKUBwOqOjpKbf425uWAJvWt8LV0km4dhrjiQ+ZLVE2gZVSejrGtCSPr4YfU
	 eAnIE0h7G6Fr/WQSXPsvohfWOji7EVuAtrffj2SgWtdNPVN6i1EHQm8YmTe8oQ3JqiLKV
	 RpFrdck+G4SNIHlSiEHW4KL/tU/L0bsAffsoe2npTU33tA0fZ00Qk185uP3Y0hhr3qgts
	 WZORiyoGSOumjUtSiKTJOPCHeenqaNqf8XpNulukyyXwuq+sE0WTOW/t5+zUFknUTdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JR/qW7P/ISUCsobJK2abw4FFbvL31oaswtmW0CZ7WAQ=;
	b=diSfFxRoHFccf8sKXLBZySnYYKmtv/C0OPysx8LMJXPnLC8YYF3+2DvtWBuVpzKJDmrV
	 8474mWVfPeC3pDUU5viGfbr3BJRvA3SC7hpE7JwhtESQaTUYWYMhyW+EnR3GlBOer4LQT
	 /QZjFm7Af6/RvlzNViiORRbl8BR+iQybs+dr0N2KhoPtVTuTUw0jOvBudOCz6G2jOD0Zp
	 UAt00kmg+Ixius0pwuqlBRbt5Z//c5aaLDVEW53nXtFJCO1eYVf6RtFGvrVf9s8o/pSzd
	 Onbni+GpSnidI71RvqfWme6zrANng1GX2YDCo9rpKpbl2fhFdOiFHLSbSe0YAO0ksjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZVJBZ3T;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9765D606A6BC
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 17:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9765D606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZVJBZ3T
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so662253f8f.3
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 09:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011109; x=1797615909; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JR/qW7P/ISUCsobJK2abw4FFbvL31oaswtmW0CZ7WAQ=;
        b=DZVJBZ3T4yNaImg9yXub6DZtHCGNHWDex4K0MburbZ8gnNm1qUMalLbCevlWLTsOQv
         Mb0zsLHaCyrKzSW9iM0v2z5Efw9p2HBgPgPQC+W83rHE+Y7SUOQXyx47zxZ/N18A0/mV
         68X1455h28s+ndMMV9iPO1AiGGGDX8wjGaMionAJ81KlgZIKmFeSnnIXM+Hvj3ibdokX
         zzuAupWBBexxYsmUsQrajL+EnM9LQHa9Z0sArZxjhyjdwxa3+3WYiqd+KSm4NduReJ9X
         rhfGdQaJcMdyx+AEXKXx+1XJiLoSZT2Cv7W4ngSaxLRktPaIPSSBng9cbrdTjd9f7NUN
         NQBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011109; x=1797615909;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JR/qW7P/ISUCsobJK2abw4FFbvL31oaswtmW0CZ7WAQ=;
        b=wSAzIC57voCfxCRSs1lAT1KxmzLsAoYuJ54IRaY9SNrxCZisV0Tu1FfF6qIkhvk4qr
         1NrlZmCAkK+WK7MW47MQyvFNZpHQKdFpD7I3/mjHtilFZ0lBce5oRiR4ILdqLmaLw2Fw
         435tZFXT6xaWK+FxrujnEHEbLp2cKG65Gj9O+aNrFXxU9OoGVKefJ9J1TXVhRnODwJ8S
         4hrrojZI8fzqqsKBDVyA4adUG/OUXD+N0DmhpJHgL/ufpUv512vQ41UsgCIsUoDe2Prd
         gNKTZFNNqD9ND9WAjbvMbq9+0eZ8nnkiAo41SF3wk/09bMGYub9lR5v+2CleyM+xzPsb
         76sw==
X-Forwarded-Encrypted: i=1; AL+hErH0G+AAXl+G2Rk5PJhydlpR+JxShHaGKg+sTQZ5g+jy33S/e4C0Z2ArwR62w/oZJEajjs7WrInvJraM@vger.kernel.org
X-Gm-Message-State: AB4q+uEyyOh4UNcaWPACqfZA5ULAaSJ/DS6995HeUAzS8J+RGJed2CwW
	hM3vCVu5kL9LrCcEVpi6VGaUdPyQhvaHzrcasYpj0Wa+HHfaI2LUTazr
X-Gm-Gg: AZFdTZdC2zCiCt43aM1Mzva7En8rb4d1Ykh9z+CFxniqK0eHVLxnU8h31vyqk+hgOLS
	L2F1pDoWzA45tOR8Um/Uyyp+Wtrmr3uwGct/aZk9OWg4/V49Vno2oHdInm5sFtcOsqjcHBZLt/q
	8pG6ulWz7bsMqh+smhXt+skXWVN6X4qZCAvroekE93zdM4M0Cvr5DWdPmt34aZybILU/eM9+hj9
	OA6QUfm61osAKwqj+UnaGPIVRKOkWmJOFOoF6iPstU7uuiEDxbCn/Ll7QRtZpi+lwxeQ4KELZ+c
	VF1dmRkfEYszaJkc8Szk4aVotOtJa14vosj5lhx28K6ggaJncIbKb5CNyb4rwqnkGxoHyJMxB+P
	tVKyW5SLue6/TPlvZUr6845zZv2mbGQeQUYHUZqGUZKLLuMMTNOKT9sWIx8JPL7KSQsJ41NRaT/
	kK023ueALkzRfHXFDT9jBBIKo+Qr5tGlZHiw/QMSODbCNsr6nXMt99zH4TF9MGo56A/horHlWCo
	79wphahSGhkDxBnB9uCcepwMKNjnl+XAoGOrOZ6tP27MrzXUqmsgGuna+TVP2fkmObiobHU+qnX
	KujMd5c1W8liO5l9MdicTbd2gbfUywqfyVHtHxCqWt12iU59ED+fgy6jXbQ+hRpYvw==
X-Received: by 2002:a05:6000:2c12:b0:4b7:6a63:89b2 with SMTP id ffacd0b85a97d-4e33cc9ec33mr6580970f8f.20.1797011108856;
        Fri, 11 Dec 2026 09:45:08 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm8729620f8f.39.2026.12.11.09.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:08 -0800 (PST)
Date: Fri, 11 Dec 2026 17:45:07 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH 3/5] pinctrl: berlin: add optional pinconf support
Message-ID: <20261211174507.379335fb@pumpkin>
In-Reply-To: <axwhnq0PREZXqCaP@xhacker>
References: <20261210170630.7887-1-jszhang@kernel.org>
	<20261210170630.7887-4-jszhang@kernel.org>
	<20261211103447.794636e6@pumpkin>
	<axwhnq0PREZXqCaP@xhacker>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 00:15:26 +0800
Jisheng Zhang <jszhang@kernel.org> wrote:

> On Fri, Dec 11, 2026 at 10:34:47AM +0000, David Laight wrote:
> > On Fri, 11 Dec 2026 01:06:24 +0800
> > Jisheng Zhang <jszhang@kernel.org> wrote:
> > 
> > I spotted an odd return value, then found a few more things.
> >   
> > > Add pin configuration support for newer Synaptics SoCs.
> > > 
...
> > >  
> > > +#define PINCFG_DS_10BIT		GENMASK(3, 0)
> > > +#define PINCFG_IE_10BIT		BIT(4)
> > > +#define PINCFG_PE_10BIT		BIT(5)
> > > +#define PINCFG_PS_10BIT		BIT(6)
> > > +#define PINCFG_SL_10BIT		BIT(7)
> > > +#define PINCFG_SPU_10BIT	BIT(8)
> > > +#define PINCFG_ST_10BIT		BIT(9)
> > > +#define PINCFG_DS_8BIT		GENMASK(2, 0)
> > > +#define PINCFG_IE_8BIT		BIT(3)
> > > +#define PINCFG_PD_8BIT		BIT(4)
> > > +#define PINCFG_PU_8BIT		BIT(5)
> > > +#define PINCFG_SL_8BIT		BIT(6)
> > > +#define PINCFG_ST_8BIT		BIT(7)  
> > 
> > I'd reduce the common part of those names and expand the two
> > characters that describe the bits.  
> 
> I just used HW naming, then people can match them with the HW doc
> when reading the code.

Most people reading the code won't have the hardware doc.
Even people who have the hardware and are trying to use it (or fix
something silly) may not have the docs.

I worked out what pretty much everything means except SPU (which is
always cleared).
Even a comment on the definition would help.

...

> > All the (conf_bits == 10) conditionals are a pain as well.
> > Someone shoot the hardware designers for adding bits in the middle.  
> 
> I can't agree with you any more ;)
> 
> > 
> > Did you try converting the 8 bit form to the 10 bit one before
> > processing (and after for set below).  
> 
> The bit layout of 8bits and 10bits are different, I can unify them
> but then I need to do some decoding, so I keep the conditionals in v2.

How about:
	if (config_bits == 8) {
		/* Convert to 10bit format, most bits shift left one */
		val = (val & PINCFG_ST_8BIT) << 2 | (val << 1) & 0xf0 | val & 7;
		if (val & PINCFG_PS_10BIT)
			val |= PINCFG_PE_10BIT;

	}
and:
	if (config_bits == 8) {
		/* Convert to 8bit format */
		val = (val & PINCFG_ST_10BIT) >> 2 | (val & 0xf0) >> 1 | val & 7;
		/* and the same for mask */
		if (val & PINCFG_PU_8BIT)
			val &= ~PINCFG_PD_8BIT;
	}
(I got lazy with the constants...)

Personally I'd always keep track of the current register value in the driver
so avoid the (very) slow read from the device itself.

My last 'day job' had a PCIe card with an fpga on it.
The read latency was getting on for 1us (ISA bus speeds) so stalled the
host cpu for ~3000 clocks.
You really didn't want to do reads (single writes are async and ok).

It isn't so bad for config, but you don't want to be doing reads to
change the IE bit on the fly.

David

	
