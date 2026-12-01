Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796141588;
	b=ktckUhB8myCzEouVy9m8CFHwODx8dMipSM+8+09eJjRsZPHtakA82Rgh6tIrFCDMsKKT
	 oxoTWKdt/GNbhUEMC6vaWFEt/OoNG5kvmSROJj+Uoqok8fj6sbZfJZpb20ADPfgfRFtZh
	 n5xSoS2jPW0zbN3ByHjZaxUzo/FA5TEmiWwiO2FXPqbBt4XSZOXNIUAYUp2Cet/57lt9J
	 ncfbkcmwxZgCoi2XKSg4lGovp30sHO7Ir5iGAlRDktNAKX5+I9S+ukaUnN1vpheufp8+J
	 RpyuqwMOwrM4yAISZcwzh4W7aDihQ9m6Lvs/eydIIt5LGJJuGD8C9UIBcn3IL1+7aig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
	b=sg2NL5CS3yFR+n2TsJwb1+85Y75EyU8WgvX7+ZlKI+VWLlDboHBPzEsLj3IGVOmJf/SR
	 WhTD28Kj2HFUjrOtEe0VYHb85Ujhcx22zicjG2jOn6fhyYYvWcTN2dG6CkFwBrhVfiRA/
	 3jVF08ornqNesKy4OXiF2Q8867B48YzBWHGsA0Q4RXGj/vzzLMW5zEaKUkvrpnF2QzZP+
	 VWyx5hJnoo76afOw/sTTo27b3SMolbl5IQGH7W17/2tLe0POiw9NuZbv3jHrYHNTF60XW
	 +dDCTK8ttrRAz5EAcpQx3CVw7wff7MmXw7Rc4MHb6YWER5HWAeUcbBlA5USpQzMOkoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEAcCEX7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A541606A322
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 16:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A541606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEAcCEX7
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so3740489a91.3
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 08:13:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796141587; cv=none;
        d=google.com; s=arc-20260327;
        b=J591U7If7uBDn2qwa+l5O91Z96JcSsk/lizEn4W0Ya0HXOHCoMOEYHZsRL2cJrJGzT
         V4NSwV3hFdHh6raPoOsEhSFy4JBmwTflIOt6BfEYA6d5LqWJ6imsMAqf2CIxNdayHPxf
         wDi643Yvb9VBk9d7sgAX3BUynuwmMC8Pr6Nwh+4q+9LgeLBvOu9E1uX2E5237u7V6FRw
         btqQurIe07gEncVJbHwdbUPDc3dRMRW2jzz/Q32WebnECvsOCzcHy/BJxhY992AYQhRu
         uQkB9rttUjPJaiUR/kuXXbTNOQaK2+0avfe3QKkyFHZs3xcl0SDB5uDxdziX67hCJw7v
         0Rlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        fh=ftQhz5/tHN4B9U9fSczaufoXCpjTlBDmMN6yAEO6G/4=;
        b=k2E5Moc09kKq3UCYuZv3wdgYY6azu9HO3NWiCVCRqKYSWvT5J2bbWShH3y1NuJAXc8
         z1sUt4LrRgLFKi22+Fai23pcqxwMiYPPFui7ZKfi5VujEax+tbV64V7tzIueu8/wUGv0
         Gywfyo8Tl0ORHJwEv8FMleGAe43ERAJyN5yhsIIzhrtIwOMDAgmyTpQBeaRGtZC2n7OB
         fcjAYI6zMSzbWMKH+JE9XiWirh5k+eXbJuPyjVTlypJONpNseVs85uXup5wKtOaoxnYZ
         /REc57KL4k2gCpa2VF3S1DhMqH7MSpn2WcPZ9jYYFPhTe7yf6hliM581O+En2/RTiWbI
         TVYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141587; x=1796746387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        b=PEAcCEX7GJgKzkr8uYacW++u/pY5I+nlkzYZBQ3yd48jqWAtj6Vzo71BcGVgoALquh
         Y5hiydZE+yFd/Lu7WVHXuFLfNRVKTPDxWCZm+PIuaQMc9GJUQmz+hzCV1RqDmwGoEjvm
         eZWJntiXOObrcfM3VexGv6qqREslO2dL/LKWWA6uShVLrBy9dyjFPLdg2RiDixskACrB
         hqxveQEaeBqi8KTaAZTRW1jFIoDczWe+7HsiAcPc6KL2GE7YIabh3DpMB/9JnYAuG5zq
         HDhLXigpdnUjldRrX893BbXPv+PM79ow3q9/PtZBK4B7E9hf9wa37rHgqYg5rzr8+yUf
         NFww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141587; x=1796746387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        b=lHif6f/u6WmrC+7/ueOLRaVmeCr4Ms/oZPin6Y6iFgNKBQtTNnciOdiWcIKYPaZEjn
         yeE50X7u8F/ntrQWtQQezC8+QtNdzO8g1pxWPlnXvjRhEesjnG7TBNFan1VBufzPU8JZ
         DBDCitCo4ZoMeEAz41O6nPU5ahxxDtIMs4zPxcZ9Fcaux6vlJ6sZnH5J8aBeyjKx36P+
         ij1OsqDOF17VW1bqOuSOQn4BGkc2br+xen1WCiNarfxyTWK+GpZhhPX1kawZ3ZWDnP8E
         B/YBPUmN2WqeV2IoAqBSfTjj4bY/xJ5PDXh7JD2g/XW7akOErExzRp8l8HlElr4S0Yic
         7oXA==
X-Forwarded-Encrypted: i=1; AL+hErHpAP3zuUlHmjyCztmyl2o2YfXcQQOVOF8BYBFhkWhyiqRcxTy87ms8KbDxUgEkootZ0XC4Xm3Ok2Em@vger.kernel.org
X-Gm-Message-State: APuU4Z9rGex8uiW2KmuqMafrb2k9qM5ul2yZ0/nxL6V+wpNa+0wBF/Z2
	Tu0O/1S1P4gJN2xNvbzzUymOjrD1++bSx/nTCdIw7A2of9XG7N1xx64PT8rtogsvYy4JlsoVIoi
	mDYPUHhNyQ39qXBiqKV48H0pmza+hxjc=
X-Gm-Gg: AZFdTZelrvdC5X+adBrKaDVytu0BiOpMSuEHvQmmYaae0W9x/HdFF57u/igt8iu6gRH
	A8QWk/P6UNiUuPvxmcG87aqXm7SyfMzGxSPc2PNSCEXU+rdiJHCs+J4CWCaCDII2CDHazXCG6jO
	yAzLUiuqyaDa8A4zV22H5x4H6WRAws+CPEkm5FSvTtZWRWmTNBE64sPhME2vxGy+u5IJHJARMuF
	2L46RzO5npcpvgcKvUAm6ALsNapd141tvEpxrKymeDuSDiR2M4U2u9hshlmcj1QcbghRDRQms1F
	VpwZo3+S5wRoJRoW7BKTaiCrcLh6Lh18ehwXxwJPzI/iLFFYDEUH2isLX1DYWiiBcRf7XOhG2bx
	/ocEy4R0b9Wv7Vu1yOfCwRmREZWEQVPQG0NLhSseOJYmikmPqZezO
X-Received: by 2002:a17:90b:2e49:b0:3a4:b0f3:6597 with SMTP id
 98e67ed59e1d1-3b41c58ae4dmr37000270a91.0.1796141586951; Tue, 01 Dec 2026
 08:13:06 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
 <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
 <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com> <afa809f9-d849-405e-9fd2-e017a82a374b@arm.com>
In-Reply-To: <afa809f9-d849-405e-9fd2-e017a82a374b@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Tue, 1 Dec 2026 16:12:04 +0000
X-Gm-Features: Aa3M54oT3EovQpZvmtdyZrPzQ1ALDQXXvkjnnND1_4RNDXRJm-z-ODW-nCpXl94
Message-ID: <CAAxh=jsuxaUG7yx2sk66Z5cr8D_Le862tSGJG=-BcEqrgU1iRA@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Andre Przywara <andre.przywara@arm.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 12/1/26 14:42, Andre Przywara wrote:
> Pablo, can you wait for a bit with the rebase? I have some comment on
> the IRQ banking patch, I will reply there shortly.

Sure, no problem. Let me know when I'm good to go, and I'll send a v4
on top of the fixes branch.

Thanks,
Pablo

On Tue, Dec 1, 2026 at 2:43=E2=80=AFPM Andre Przywara <andre.przywara@arm.c=
om> wrote:
>
> Hi,
>
> On 12/1/26 14:25, Linus Walleij wrote:
> > On Tue, Dec 1, 2026 at 11:48=E2=80=AFAM Linus Walleij <linusw@kernel.or=
g> wrote:
> >> On Tue, Dec 1, 2026 at 11:47=E2=80=AFAM Linus Walleij <linusw@kernel.o=
rg> wrote:
> >>> On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmai=
l.com> wrote:
> >>>
> >>>> The DT pinctrl helper numbers the IRQ banks from PA, even when PA ha=
s
> >>>> none. The A523 got a DT interrupt for its unimplemented PA bank to w=
ork
> >>>> around that, the A733 would need the same, and on both PK is written
> >>>> past the end of irq_array.
> >>>>
> >>>> Number the IRQ banks like the static drivers do, with irq_bank_map f=
or
> >>>> the A523 and A733, and drop the PA interrupt from the binding and th=
e
> >>>> A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> >>>> made-up interrupt.
> >>>
> >>> Patches 1+2 applied for pinctrl fixes.
> >>
> >> Uh rather this goes for-next because it doesn't apply for fixes.
> >> I guess depends on stuff merged for -next.
> >
> > Andr=C3=A9 tells me these need to go into fixes so I'm awaiting a serie=
s
> > based on my "fixes" branch:
> > https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.gi=
t/log/?h=3Dfixes
>
> Ah yeah, that one irq_read_needs_mux patch trivially conflicts, I think.
>
> Pablo, can you wait for a bit with the rebase? I have some comment on
> the IRQ banking patch, I will reply there shortly.
>
> Cheers,
> Andre
>
