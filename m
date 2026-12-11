Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001237;
	b=qv40z3CaXdqCUKSJUjnxWIihkXIgKnVvWou/LDs+9JFoKY6BblBp2iDeZDjNOidqsWE7
	 bCprO79IRG7UiJPJ//eiCuVYoMoVoz9ywgi6HNRc8ST0SQaq2XWIl5cb7FS6D0AexL918
	 b8yaAsXjgQWoNfAD9PacF6cORcTu5OKS1rMe29pNX2SCCLgG4gOAE0qWRk9+ZQDGMdyz2
	 s9HVKf8jsuQD90VNtnboU4YThxT2db4nYXe+1mkmcP5WSX/b2c3gwJeICllewFyDRak+H
	 IGUpujQQBO4GFXXpOppMvu/mwqI+eWYU1UXZvmtmZ3mj2R02iDsJm1trmvNvPGT9xQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
	b=gG6VWMAE5Ymj+aufr+I0rZ5t4uSfD1r3rYJbn32cH30ybhE2Ltj/4VqdNU04mF8GDikO
	 mllEzN4Ovx4Yji4aN9NpMIjB6K6PgGq0Vo9bpopO5SaxMdQkM9BBlGR672GKneY/qSRtN
	 xmAxYxa5n+Wwo2lIO6bVuHr7bB4zSD7Wf0mFAgD+Mv79/OUB+E00Tn3dSx8abiorzg3zS
	 0ZN7/s+igufmoyH5FkOgVxBh/zqKQ5S44CSPUtkgijIyge1ZKdeHYUWyRqYB97TeG/hWu
	 /UT2H3zxdqDFIui0ub9DxwsZ4XfgrPGUS2mQm7BQClB9HOTPoPLY2Qx+5CZvYWI1c1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RphYzLny;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4095D606A684
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 15:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4095D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RphYzLny
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f11330e550so5785945ad.0
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 07:00:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001237; cv=none;
        d=google.com; s=arc-20260327;
        b=JDwgf35Opnof7DsRsy/FO+ae2OB54msq6eU6qIsAT5sfHmm1K8icbRjMwCp8UWlxwZ
         lx0uYsiFWEbAMkpij8+DwIqSTWjTphn3QvE8+UD65MqwXvH2vITqvjNlHFDvSEn0RJ1e
         8kcVM9F5iVa3Nzbf2wpb4I37LiUkYifuozFYOjrXEFy1BJhAfKBNGBtvA3UwTPVseDDb
         uMIJDAiiglt0GEAPY7zB+4MNcuOkLsyok61WzZyyWC2RxCzXZymcmxWLLFm0One5RVlc
         b5dGPP7vtbcYCfCWEoqO4vzXzcSZd40qkgjdiSbb/xDyzkm+pK2VbLJoj18CO/qOaULY
         9FDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        fh=uUYppxjArt672k6TpKBRT2i2samRISucztP1UbcWCTk=;
        b=SB0GnmNJ2EJiD1J8CWJ7ZkVdcA4GTUHetrQ9kdFENEU0RPXSgzYqZswgvyuCC8/ttz
         6EaQWAeIsRfPn02UI3mVcUjp69n+N8k+cc2IPj6pvRTthPM/ja9R2so0FkBlZhA3qbpx
         kZ12sRXYNAYrbjjSoYPV15u+mVXtnP7s/pxXaUgJh+IuupDHN3VAgg3Giewbw1wat6lF
         608PtimcBbjEAmnTNjhJrUUX+4Kn69+dSBAGKpedTCNw40IPNzproc6T8CRAt3Rm/4tr
         8VKsrqkx9LDFEJCr81NIIw2sY0DNOBlRyL76gNHqIyfFnRzkAi2FsVK91958F/yBGMdN
         MD8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001237; x=1797606037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        b=RphYzLnyPnH9gN1oHnxcpFDuhYm4mqqg1+WAkid+LA/7ANNG+TSGopqU96MqIjg9HB
         2cYS5245tJ0VZ1u2TkT/r0mkhReOSEpE5MPZQ1gULYlQ6k082EN7gAGXaFMJe6jlkxuJ
         GwEp4+mrQ3l8SUCRlJG657iRtbgxGefWVmgcwnFB9k7SpqIfdkt0blwLGyQQz5JxNEtp
         MYbiV/Cpnf1WiaMfCe3LOEC4NuqYoIIg/yQvo/eloviqHR6+AwDS5TWRGBDDYDb0VNP1
         ROotaA+pIXJ96wQFAWVz/lps4YiJCcElnwjssvPbhNJ9ziAxhCkDxIMm05td/Jzo2lAn
         Z2Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001237; x=1797606037;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        b=McSKiqLGFf+wMeVHiWDN2QcAOfUkyB8kc6cauyN+FPvreiqV7BL65wvHMtF011jlqa
         VpoL1FNGpv60H4jPnWgwqdZ6b/XJOPB5FIlZTwltdv4T2iONI0S7xtlNPYKaKmwS9oNJ
         WNOVcYDJUa5oc7D8nDCxmIlekR0ZxqixfwqqtIKYk30tAo69INSdnd8vdknL3DdaE/uF
         xNxBjvi6BQCBwcEmrBiaj0LWqboqA3FbD+ccAuV5zGxq1aM3N6g5z4Zy8xYmiFvsV6+8
         iavdMwOU2uGKNSty9vXkIpKADbLzJfvDJckQJCZVV73W4H3y3vf1J2hshYtcdEx0i2wv
         iUag==
X-Forwarded-Encrypted: i=1; AL+hErHe8B8FOMI2pbtc1xESeuffiimWmmN33jYK9VYRtDXETPtEGJ2fLEIzToQy27EHEw3GrFh+0W1e1DWR@vger.kernel.org
X-Gm-Message-State: AB4q+uEbs1ivLmU5EszCb8S5t6L7cnGP59eH1GBO/Uzi8omJtSy1FGrO
	V9sMSDNcXsci1praAoOakpLOxnUaIPEihsRrtIFN+ZP2gOYRr/w96H6W5cPAN8dHLVz6UDtCnZX
	QZz1d47fpY6ACO11TIxuBgAYyn/uKtIk=
X-Gm-Gg: AZFdTZcaxrA5eVQ0WHz4R3kaowytZ/R43p0H7MHyhokJ/ga6keBYn2rRnujqaA1zqvK
	Myu2CcIy+p6Zoe6C8GQgR0NqmxzKuRKCsg7p15bjD3y2wlftGsChHKIBoBn1Oc/IJA8FzNkLRoX
	8QNvI+OgfcvMpAvnbt95XlW4d14zkXizUuVX/6n6feQxh21z0nRnQxamSJYTY2tc4okvOLV9XvT
	PjiBsD45CUkBLn2ZxeaoR3UYSudOs5PrpXhkuAy1ntmv5cwZhL3oG3eZgxZgagqX89e1ypTT+X8
	c2PgzeltGuaDHRR7e09qff3GTecPQ+DZdJ61qajb2dh02Ej1rrx9XLc1UNsJeFQRyS5FyJ3wol5
	DZomh+aR0mc6n0M7dw+d/RBJBcOz1RnJ4k+7dMlZigS0khgnO/kYDH1+buFLiVGw7wGtjX8nylo
	vy80h1/V0ChMja
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr33430595ad.4.1797001236353; Fri, 11 Dec 2026
 07:00:36 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
 <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
In-Reply-To: <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Fri, 11 Dec 2026 15:00:26 +0000
X-Gm-Features: Aa3M54qDVwpvd2aI_FGf3sqMFvgVwRFqIFo64t6d5RKl9c2VUfEniEPkBsndBtY
Message-ID: <CAAxh=ju7vNgcDOCcNF6fr0bOUyy8TFfuEcH8-qKm3MBzJVerEg@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:05 PM Linus Walleij <linusw@kernel.org> wrote:
> BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
> you want

Yes, thanks.

Pablo

On Fri, Dec 11, 2026 at 1:05=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 2:03=E2=80=AFPM Linus Walleij <linusw@kernel.org>=
 wrote:
> > On Thu, Dec 10, 2026 at 7:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.c=
om> wrote:
> >
> > > The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> > > PortA. The A523 got a DT interrupt for its unimplemented PA bank to w=
ork
> > > around that, the A733 would need the same, and on both PK is written
> > > past the end of irq_array.
> > >
> > > Number the IRQ banks from the first one that has IRQs, map them to th=
e
> > > hardware with irq_bank_map on the A523 and A733, and drop the PA
> > > interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB=
,
> > > PD, PF and PG) then needs no made-up interrupt.
> > >
> > > v5 RESEND:
> > > - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no long=
er
> > >   carry the V861 context
> > > - add Chen-Yu's ack on 3/3
> >
> > This v5 version applied for fixes!
>
> BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
> you want and means less trouble for anyone as well as long as there
> are no conflicts.
>
> Yours,
> Linus Walleij
