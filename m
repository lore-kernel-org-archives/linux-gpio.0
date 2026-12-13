Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797172547;
	b=TrKXlOynZdyTfOrfB07XkimTEoaWX/gWWrKozmSGaK2R0K/Mo1h8DaxXufoDTW4UzjlZ
	 7wFfPrlfB41Hpl50+yXSFvTW3HFiWcqHM/YBgnyA+vrcU10RbncvCgfFQ+hVGwNlGy64+
	 oGYW9nqTlgAr3Nbiub/FblVtMRu7gOGDyT1nIt/uKX2RRQ9/NkXIuUIbujdIwoNgrszX/
	 /c9/NZkoxdR/BgTVfkvFEp3Ud71Ce9JVOWT+serNN9OlMjLxpU5Ik+B9gsX2C8bIMJxiF
	 PrE0CsnnHlVV5OBAjvbZKBZ8rFRlYArUsKq3+QHPbVZh2NBCDAwSwbRFsS6oiAu9fxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oUndrAW4Q6q5iHjkJQ8H1Ct8p5Lf5mHYwDoWRHIwCVc=;
	b=EJnKAmswpWD7+0CpyKOJEIqecfw8fAqnKLKy1bxjH1eMyxgoCgJ2kv+uaGC85/0cGQiA
	 UGORed6xDepbRikoAwisUOMFKsKNpUIQvx+8sFAPpd58v1cANh/PTmjeMasCaN/R/J+TK
	 mMBN0K19WyQsR+VnZfGlixOW++LU2Ujzx5V8lfgyUoVaZKFiHPCoBSVM/AI8+QCc7DZQh
	 K0CQ62KHZBdIMia0ZYgxpx4/Z1BdxvOsCTYztXwuG/GWUXHIAmRJ4LDqeQM3T2+bv4s2R
	 gMzILC04s7PCUy2E0GqqNqHA1zyKfw8a7746HpGZhKwS8MPOqAw/hiqXjamr615Mtug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUhqHqqe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A7D606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 14:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUhqHqqe
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67c24619b19so1856925d50.2
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:35:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797172546; cv=none;
        d=google.com; s=arc-20260327;
        b=i3Ym5qmn6u/LOxHVIqQ6SN4gxHDuj1emfA09LG/TPB5WVtoFv60wOj9YeaLwq4V6L2
         Wx3zCCTyvwj1kf9OrGzdDXma1Jt5r+ebgUaB4+xiCg33xISWBEGFmKTAp1zm/4UqY2jr
         bPGVHF3ADuGziFId1JkCn7COYdNUpm8dgKSxENG3ZCknZ12TpSsbgt6hbcXFH17rb99x
         nHNqicXo7eJXUa93rFuQufamEoTqbELu0w585pNE0drjebEBN+RcPuCq+gpUUfUaDFFZ
         WNNvUY3SO5DkgKftUlUx7yGMDEBkoRs7vbsRSM7E0/xfymzSzWll8GIHnH/wGPo9oMeB
         SpNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oUndrAW4Q6q5iHjkJQ8H1Ct8p5Lf5mHYwDoWRHIwCVc=;
        fh=xCW5NWY6UHQKf3hyyJk6wr3GRSMIqBQUJNsvvc/GRSA=;
        b=aBGwRUr/ZB9eyRTG0l5/L+3Q6J7Jr2KuDpF6M1AzMc2yoHYKkouXVGlC7nAFzvxZsk
         Sl66Gmm/BmMSiyMyPZVwO0fap+Bm9/E5J3JuFplXi5dsZr/OVkJkSCdy1PgjsDxttxKX
         quJ9oL2znRllTXBLqVH2t8F/8c1TCrpHYXlhgiYHDpedIIhFtd3y/i0L+gvm5fuMfM0G
         UL2Dw9RAG8yMS63IOkvXTUqEmL/q5bqiTeut/AT3LYAW5Rg6QEyS6S078XAaxv/PKFzG
         2/yc6wseIGX+YEZTy7g8gO026CRjb0NhE8y4m3p0q2ooJ79qqSBKvY46nFxXl2o7gwco
         gCdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797172546; x=1797777346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oUndrAW4Q6q5iHjkJQ8H1Ct8p5Lf5mHYwDoWRHIwCVc=;
        b=yUhqHqqevgvnwfX1YFPCXVnE/e0ibJJNVcvD/auMaprKBsmjsMhL2WDAAnJb18I7Rt
         y0oQtDZdeGugjonMc34lILHiP7ANUHvfm00ASLB5otlwVW8u5Keb5B3Kv3hgKCjNkYyH
         pbHNqAlVqWSBdHOimrpltRluSHJuqg+UeTQCN7eM8XdWFkzRCV85YOno9vY7ia8Dz56W
         XlgCBDS7LbG49GcZTjtBZlfXYKATceMKGbHuKJG3vFWUl+8fsOHan9u8zHz5TycvcX3v
         eDiM+NCATW5Sw+AnlvDNwM2uLeOxGWFYROxdtrHAiKIYl9CDGn+PHjc99NZsPEjFZm8I
         wzqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172546; x=1797777346;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oUndrAW4Q6q5iHjkJQ8H1Ct8p5Lf5mHYwDoWRHIwCVc=;
        b=FQsKGa0ABiAZsCrqcZilI/f0HbD0GqRLM/Pr5P2Sh5fDlCaIDgDmwn0tjYJCHEz+cR
         Jqmv92Txd8Vep2zgbiwxvt2k0342Jvfh1DKHTfL8WI0WIKzUyrf0hNsarhvdyWYCmMb0
         /s9TB1iIXUXc+7UqC5FiyYHSk3tRdcNBMGPvvG5Z5VJaD9U9fhMsVvsJDDbIU8EFbZUI
         hxN0wNabNaZ8K8xppWtCw8YhP3a/yr+e1t7l2lD3FpHX9nuQaJUlxOj2H1rPbtbBbXuj
         n6FAaw5nr8MILKju0xxRgJLHTO1J1fzAdOT65D7vsWiYO52hyu04YjrdCuJviDCZ9LtU
         FCtw==
X-Forwarded-Encrypted: i=1; AL+hErHlLcouBxjAB2XqxqVvXniDaAeG5TNK93MO4QWdq4joZvOwWmDtPdaUxTmJnc7eKbc4wXESj35jGrtM@vger.kernel.org
X-Gm-Message-State: AB4q+uElYDkXxHSOomi3v3/qGTV30/YFZ9HzH7KFvlbj0Vc47qg8gren
	iuNgSDeTQUi78mBIFnVQrkEG4uYYJbzFMDIRdmRAqokGNHl/bsY+w1jgOZyV33iWM1h5tchTLe4
	LGEQTeTUr1HL1EBFpKoR1ZPNJ0BucIt4=
X-Gm-Gg: AZFdTZcir1cce+8p+VX7G+Qg6bZaPZFfio+3O3ERJzzs1YwZWOYQUbAylDehso6WRxx
	Lew8ZRZ8BTAi4WoYfgRkG//CN4KYa9NzESL6s1R+QePFvPD7VGE8zEJBxv4Jv4jVKdcASmvMfUi
	xoe5/v6yvbxWzL3cNZ33lqGPPrP1M1Kq/XtgzwNJUURj0XydKiY0gaJ5LvCAjO98HvagN+nltgC
	+vRRucnJiwbRXedNq0rJA8B3F9O6fhhkZsmHRuUOnX9VJw9w4LCLKtN+OLz6tz5prz3CbtstjOO
	h6Kf/fOdudICyB/+UgKdpBM1+J4Ry2XUPGKZd1C4u7WTlywwdHhf779Wp5X59tZ07Q5qZDo407C
	2F75Hlf4ErjWfo0Jjh1Z13u48KudwUNjAWZ8GK/KrDKNuWaBG4M4R1ZnqfuTwpe04ATAGU/SOCH
	GRv0ZfLsNYhCsF8vkfUCKQfVOgfkdH/5a6J7zR8CPbGi959Lu4j8xuCL3q0JudjNW03o+MItlsK
	qj8dlo1GyDXuHAewp/BNLSRttqg9rHxZeYltPdwhlQwZT3YFE0uCw9g1J3G0w==
X-Received: by 2002:a05:690e:4788:20b0:67b:ea15:ece8 with SMTP id
 956f58d0204a3-68064619834mr896509d50.101.1797172546434; Sun, 13 Dec 2026
 06:35:46 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <BY5PR12MB5511DCDA81590EB57E7F9F40F9512@BY5PR12MB5511.namprd12.prod.outlook.com>
 <ax6sDfTWg6xmFj29@ashevche-desk.local>
In-Reply-To: <ax6sDfTWg6xmFj29@ashevche-desk.local>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Sun, 13 Dec 2026 16:35:09 +0200
X-Gm-Features: Aa3M54rKiqO0lDiJVHQwugIboqGoTSvrDRmhZJ8qK-Rt515gR4LwyE8cP0Y1w5I
Message-ID: <CAHp75VdUwPzTNmL7_+7JxZzuMi1WS+0RcPti0Yjm9eg75aHr7Q@mail.gmail.com>
Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506MJ
 (Meteor Lake), two pending GPIO SCI sources
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Theodore Winterbottom <TheodoreWinterbottom20661@outlook.com>, 
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>, 
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>, "rafael@kernel.org" <rafael@kernel.org>, 
	"lenb@kernel.org" <lenb@kernel.org>, 
	"mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>, "andy@kernel.org" <andy@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 4:30=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> On Sun, Dec 13, 2026 at 09:07:35AM +0000, Theodore Winterbottom wrote:
>
> > I am investigating a persistent ACPI GPE 0x6F interrupt storm on an ASU=
S
> > Vivobook Pro 15 N6506MJ. I have narrowed the issue down to two pending =
and
> > enabled GPIO events that the firmware's routing logic maps to GPE 0x6F.
> > I would appreciate assistance from the ACPI and Intel pinctrl maintaine=
rs in
> > determining the underlying cause and whether a safe kernel-level workar=
ound
> > is feasible.
>
> Isn't this the same that was reported earlier
> https://lore.kernel.org/linux-gpio/CANRTNrMwu27kejOB=3DG3XoTKHuD5wbwvjymy=
EmThWB_zFkBH6Sg@mail.gmail.com/
> ?
>
> The patch is available in my tree
> 8e5ea87931e7 ("pinctrl: intel: Mask and clear interrupts before requestin=
g the IRQ")
> (in the browser you can get it here https://git.kernel.org/torvalds/c/8e5=
ea87931e7)

Sorry, wrong tree, the correct URL is this
https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/intel.git/commit/?i=
d=3D8e5ea87931e7d98626186d6ab6fed3bfa650d825

> and will be passed to v7.5-rc1.


--=20
With Best Regards,
Andy Shevchenko
