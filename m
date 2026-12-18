Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585142;
	b=4kLhyg+WwcuQiHFwLdqnbZT8ugRpcfyNGuE2QC3k/z46XuT2nbweh1JQ1/A9m7eqTuXL
	 nP44f5bZGLqOk7Bx6lgn52N4IhvJ/sn6oEr95+MwK+8xf0EZJYcMgDyN61gtMrPkui9mK
	 i42cM+NOk1e3aVsPHP1Ql4YL/+sWteJbcLo/IaC4jv7N+TN8ifh4cRHnJ12Iu6oWS1zho
	 qKRxMLr+DzRW8yzNbYcNoDp5B4GckRoY63itsooEdxn0BGmlE5PXD3VzfWc+7g+ZhkofM
	 Bf1sWQlkgeqfFwfH72IMMN9mvHghZDoUWC80rZmlVgf/mNfQs2Cdt2rMnmpcDQnQUKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585142;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=COThzhAyb1CmaX1reI2tFz96GY+qbvepUHcmS2EscfQ=;
	b=A+IGPtCBZLEFf6D9isU0yHXUUxpL2LZxKyeSNWw1ifjmVXadsW4oLgldIrnpTtQOnr5c
	 QfW43H5Gzk//vSBOYPUZsHCNtGPIc1Avoe+4BVk0oSloyA0WpwaFjjm6IUD3GUgLw8pCI
	 1MwkccoWqTNkZypSoOR7tnsfKAPtgMBaGLHV08YrzbkEWBXDHhYgbdernhjN2rTtU/yXo
	 9o4dckmusby1dU9Laxm3qi4fPlosGDBfa5JuIHYwu8rmL2e2Z4bqnAepJ0EvVbYIp79F6
	 2Ys3wQMFpE8AciK4wyWpww+cHY10zoLaIkwItpGCWcFSCXjyEkjddxqWZyNB2zwA5lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=TIZ+Vu+L;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=I3iFUFgE;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71199606A682
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 09:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71199606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=TIZ+Vu+L;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=I3iFUFgE
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id CA5C31300530
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 04:12:20 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 04:12:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797585137;
	 x=1797588737; bh=COThzhAyb1CmaX1reI2tFz96GY+qbvepUHcmS2EscfQ=; b=
	TIZ+Vu+LGhi/98I0Ubhm9M9oxShZd/7EGJyPstExWF8b9TJ1jP/qjiDZkxbngihW
	VXWx9nG4R4N8JbiF7KCjPkL0OunACBw97JyuQVDLt5eLJcCmshgwDsJaoSxN3vlH
	tvh1oeOm9nz/jGLwnLmEhwMDtB/lt8hiortUkwhSr0C3+DNKCvjEbcC0p2adRswI
	dWCJFP1/VcQDo6ICk8wB899IOI6FIZ2GrXy2beAeGLtdSG8rkrbd+EFdNKcgipoq
	xaD5QtY9eAi8msSFx4QaLjoLdnwq3E8JskEBF23kpvi8FWuSfM1UKNsoF7nDa3U7
	vo0RiL1puHaadVAnALi4cw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797585137; x=
	1797588737; bh=COThzhAyb1CmaX1reI2tFz96GY+qbvepUHcmS2EscfQ=; b=I
	3iFUFgEtl7H7O4uaIh/Nznqpv3+zbTlVSWj94o72m6UidPPB7eoPjK3in3XFrn6+
	AtBaMJZvfhfkNz18Dhc8NlGBF6DnD08FDzVc9dSMjuJd1jdu63AvsLWiWLz9yxDR
	gTcwa5hPt/UzMBTJ7vagG4eaAub9k3t3rNncui8rSYnNQ4wrPC4DdLwRxEbeqMaz
	NUaJIMbr+NKwIZpxy949tJZAW/X9dHgY7nEY52mDxoiYlm002UnHlx+aEIabALk3
	xq+Z2HyCgRFGGNpwyNiHBbrxg0jaNVTk8RUshLqH/xd8F+/n+OuA8IL8q/gfSjwT
	PyFB+pgxjMzuy+eNN324g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797585137; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWdwaW9Admdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:gm4g+mYAL/EZMzeQZbd+FkRQgldkupPOyza6SKu5s48bnNl
	SAXeh52fu7XX5GTfL8ySsAlrbdk8cOBcYlTwggsq6Rix4Hpbk21ohpcsK6OMYLe2
	VeQejdcImNC04ec0tGqqePzBdvABWzn1A8/FPxpit7IshUaIxitS3nSo41956v06
	zx7omtPbSCHJPaD15dI833+bQ872yYUvOP9VhrYWRh235enVJiTMw5QwyHKHRdl5
	li+oLHtPHdrk9zv1TzLB1daTivUh69HRNilRuNN2AvGyxs7gNSu34QtkjWm3deCS
	x8qF7xCAz2jLJLjB17nB7PG5V+KbjFf1fmeAxdw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Uxy5k3UIgpQtM4YCE9Rixqq44qhSxgNNP1DdtR650qU=:6wZwq4KEDQ2vVzF58dfsl4/zWpYycqIIVveVU6VAZsM=;
X-ME-Sender: <xms:7vgka5d4FWp7lDW3gy9xS9s7MrK4Jd_DbJiliVk7yB1q8Pq7ebDgng>
    <xme:7vgkayDWPm4Vd94c16U2yFCm0UySh8f2QN3zWcNplL9E1RaMw80ZvaR7btMxmW_re
    8IMOeNLS3S9Aw9KWnAvYEQnvop_fRGZompki9df7A2wj-YMXmjxbB7nHw>
X-ME-Proxy-Cause: dmFkZTEqcr3HvWrewv2PVa6k1N9hyJ/JopdeIGarSdrZWQ2mMm0/JEUPPyEijXdwHfDHFF
    wi+Z462Cv749p22UspzOkURyAw1aPNAEqoq2yJ8H7K5FrHgJNL8HT67sHfo7M79ksFBIMS
    ohAUmxvhfxHZNtlU5LQ8aaLOPCH0e0D0IIPrKL1peuyxBGroaC4ECBamKhaUIAX8WHp8n/
    8uXzXvkyNeRVvhrsoVfbU0CNd8Qw3AzUsqI6zi6ganfcR6LmBJq+H9kN5dKOQPkZwF2Ws9
    5XTYWIG8Rf5pZ4/AxVzb7U8EZWOd47lLIFa5ogkOUPczcbEU0BwUfdZ8726iX77mfYqfi1
    4hWrobpwCpJUrwNHrm5FTRrVU1b5MaPbQ6x/UNDXbAMv8mj2LRfRcl2i2ydpx0DR3jjue5
    qhel7ZfMAkx+TopEUrvFlV6TQZMIurvr7LzaUtngRNK0dFfiAomOHgg6J9vs3kz3zYl3+W
    9kLJKB6acKM38Xkzt0Vd+CHL6KE17mdZPS6azJidmVfh0Wrr1P7DjNci/UMbk+W9dZ9BKF
    s5yXQHABbtrhWEFSomSIVhjTU3M8gyT/qW69gmGHSWZIUujfZjgThMcZwWhNzG0Zgtl8Fb
    pRtkZnArEJNueR2/ahhQPFta/bOamx0aHBNovvOMYufHoivKmWM/re1uckyg
X-ME-Proxy: <xmx:8Pgka3xJf_Pr_DuaES0GnHL-MME9PFxj4ok4XvHL7_N5M2p2ZXE4Lw>
    <xmx:8PgkazGGPJfA7BDo4UnoMTzp7FjG5JtePY4egiWnQyW79PsYL6i5EA>
    <xmx:8Pgka6aIzkqKHff5os5_6mmKYDRKA4QVjuQXOakrzclB-LqIkmI_Hg>
    <xmx:8Pgka1Cul8mzATQSosAY5wRQd1DmyHkwRmjMq0nU-Z9n5_0yUWI7pQ>
    <xmx:8fgka0qCQKx9ISbHKORZH93C_G3_yeb35waTxJHpkUb7fy8y51Cgz6YN>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id BDD69F8009C; Fri, 18 Dec 2026 04:12:14 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AMCgp8ttXXCJ
Date: Fri, 18 Dec 2026 10:11:48 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-gpio@vger.kernel.org,
 "Biju Das" <biju.das.jz@bp.renesas.com>, tomm.merciai@gmail.com,
 "Linus Walleij" <linusw@kernel.org>
Message-Id: <3853f9be-0fc9-4c64-950d-c172e58fdcbb@app.fastmail.com>
In-Reply-To: <axbpkJVlDKU0bUmb@tom-desktop>
References: <20261126-tm-oscbyps-v1-1-c9eb905c83a7@bp.renesas.com>
 <d0a2e244-1eb5-4d7a-8b7d-fc5ea4ccad5f@app.fastmail.com>
 <axbpkJVlDKU0bUmb@tom-desktop>
Subject: Re: [PATCH] pinctrl: renesas: rzg2l: Add suspend/resume support for OSCBYPS
 registers
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Tommaso,

On Mon, Dec 7, 2026, at 18:14, Tommaso Merciai wrote:
> On Thu, Dec 03, 2026 at 11:50:12AM +0100, Geert Uytterhoeven wrote:
>> On Thu, Nov 26, 2026, at 17:10, Tommaso Merciai wrote:
>> > Renesas RZ/G3E supports a power-saving mode where power to most of the
>> > SoC components is lost, including the PIN controller. Save and restore
>> > the OSC Bypass Mode Switching Register contents to ensure the
>> > functionality is preserved after a suspend/resume cycle.
>> >
>> > Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
>> 
>> Thanks for your patch!

>> > --- a/drivers/pinctrl/renesas/pinctrl-rzg2l.c
>> > +++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c

>> > @@ -4009,6 +4017,7 @@ static const struct rzg2l_hwcfg rzg3s_hwcfg = {
>> > 
>> >  static const struct rzg2l_hwcfg rzv2h_hwcfg = {
>> >  	.regs = {
>> > +		.oscbyps = 0x3c00,
>> >  		.pwpr = 0x3c04,
>> >  		.oen = 0x3c40,
>> >  	},
>> 
>> I have mixed feelings about this: Linux never wrote to this register
>> before. Hence if the value differs between boot-time and resume-time,
>> that means the firmware treats it different for boot and resume?
>> Shouldn't the firmware be fixed instead?
>
> bit 9        OSCPW1    1h		Controls the power down mode of the Audio OSC.

You dropped an important sentence:

    When using AUDIO_EXTAL pin, set this bit to 0b.

> 					0b: Power down mode OFF (either the crystal oscillator
> 					    mode or the external clock receive mode
> 					    is selected depending on the OSCBYPS1 bit).
> 					1b: Power down mode ON (the power down mode is selected
> 					    regardless of the OSCBYPS1 bit)

And of course there are a few other bits.

> It is currently configured by U-boot. Different board designs have choice
> of either Bypass mode or crystal. So can you please recommend where this
> needs to be handled Linux or TF-A?

The AUDIO_EXTAL pin is a fixed-function pin, so it cannot be specified
using pincfg in DT.  The Linux CPG driver could check if the audio_extal
clock has a non-zero clock rate, but that still leaves out the other
bits (e.g. OSCBYPS1, to select between crystal oscillator or external
clock, and the same handling for RTXIN) that must be set by the boot
loader/firmware anyway.

So handling it in firmware for both booting and resuming looks like
the best solution to me.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
