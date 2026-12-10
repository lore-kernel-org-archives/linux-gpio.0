Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796917374;
	b=bK2NZOE2WggXlS9sC3Xen7VW2S+8x7NQwBfBZn1njEoPh9JYQ6E1dRWhunjBmhziA5ok
	 4HmxWn9rvcl4g0tV9BVvnnN/Do5ohM3I0tx+ZIpU7KwvyYQl+ZIOiKAQJ/qN768jSFm4l
	 oBwA9wxXVon2QFDBVaqJf2fURgJf9uz8bfiuUnsKl1EcT+YeQa5gnYiYsXlv6KDFfxOAg
	 ZRF9F6VBDdjWDm2NgDhqZV6r1OWnJUwBEE97rCxcIWPleoN9GoEgt+cBJN7Fy3wtSwGvt
	 9CeFb1cxhhT5qNf8zTEe1BED7WTDu5Okh+tsRwX0pklGrC04fTn/RI4i3lSAjRnANng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/xMChtiRbv+j5wkXfvxDOksWjcOKmIqy+eH9rnxm6sc=;
	b=uanQzx0x0ZQTwSPdFGTMb0ssDaLHOwkL1ty7vH8Vz2IRKUMZyaWb6KUcqWNbbiVoZrHJ
	 If+F1hYg59rcKTfE/q28z/KQ2j9yJXxATL/Z2jmb7XJ5b+2PEu2MmFbO93i9R7/kp7MMt
	 klHVuOFrN9Q9Yqg0KzhFR+Ptm7QGzCjYBFTxLzgYtA2Sevyky9GfdG4uaTX8pZNiYPTN8
	 1E6K6JFI2SXuBRjAIx/gjvaQjOUYXBU69RuiMSv4gMb0z+pLYeLwI4h9U3owrgXYYIw8H
	 D9NxGqxFr8mpvKFx3RAGUbsgp2SvGQBJDE89gki+4PiUDVmxaLz360r6r3i9I4MVRxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEDzm6hX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180BA606A330
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 15:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 180BA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEDzm6hX
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso825821f8f.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 07:42:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796917372; cv=none;
        d=google.com; s=arc-20260327;
        b=k4JCZBO219Jvv240dng5kNbX1SvyR9uPLXu71NYhF3rPd8J2hA1R19/koNublCSSN5
         f/uPogfSVoIubfhoPRRRs9RcJXmPg7lXiH9aJEvHWBCBtyHT2Ij+opT+sNyg3AnaHr54
         caKDcJxKDiyoynTvdQlLoL5KlAyrTqF/Nk1Trau1+L2t5L/ti0basxve9SUMBmSnYEwr
         Q9jWR0Unifhj/njpAdEzDk8yp93xrQsSlenWjym0120b0nJJtaYnwfi3vgYJ2i/vSZvZ
         PUG/OOxx13wtQKGll71uCUjE0RRNizQLTuf+wtvGocLZ1ChXtJc7QmdO8GeCBGY4wmuA
         h17g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/xMChtiRbv+j5wkXfvxDOksWjcOKmIqy+eH9rnxm6sc=;
        fh=AaRdYFpqKcAeupf2zfWMNouhOd/46dyCpDwKGvthXTU=;
        b=P3//PIx+SYXKFGuxOtCOBscMYN5ek9u3q4hd9igMevbuceprQGN+3hsUHoi1RRjNMr
         PPmCG+2NRSvR9fwPMppY0b7dC4WZ3B3IRd+ulvYDgH7nBrvi/oaky/fm/dSo++Z8R7hc
         m0Yv0uLWgPN4LTyLgFP3bXXYzEUwCLirqyczVNRvWby3/M0o9AN/t3A3ynto5DCojuH+
         UN3t7hbRjCkNQbXZ+MwDy9KTht+wAFwMGDibHrjHTB03jhGh2lfR/M/gfiEyTK0YpnyX
         3zMFQHoQ75EaiEvxF/JYa7pjvG9pc17N9uYsoIOibulhKYnkyNKzJocEkCQlho1WWcDp
         /pgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917372; x=1797522172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/xMChtiRbv+j5wkXfvxDOksWjcOKmIqy+eH9rnxm6sc=;
        b=cEDzm6hXEZruVy303Lm3i/wVz03L/w9at2BgNrXtiCCLktjJ6LXRAcL15DLgeqCLjm
         sQpKw18XL+x/zpHQidtkVdOkEPJB3C2q3cfC9yn4tgbf9Ele4Unqo03pv8JfwrbUAa2g
         xuXRNsfnC6g2Gn8XFfXpmy0XKUjjTX9ronvqGkyde1mgJXIAaAmA6/odjSe7MkmdMZtI
         zgCWdBDkEBDzoNxphrEcsuHp2RaiqY5mx2MzBPTMX88oqaXW2Yry8XJVBzVyCcuxQpIt
         O8CQCw7o8o1EZbbVzPqyFexLFAeT04dkGOgh9goKl1cqmnZEYmQT+8U1M+yU0yv11pJz
         ApWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917372; x=1797522172;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/xMChtiRbv+j5wkXfvxDOksWjcOKmIqy+eH9rnxm6sc=;
        b=B90wZBZzCrYC7+OCUs3YJIcCZtLieJaYOj2Nn9LSnEzLg/6InPymGYPcVEHmdHdFTS
         XLEEKRsLvExxO/Wz44bWLcerDAPa0ItoCIqhjzvu3LjekIi9vvAQusylhpk4VZf0fPAQ
         HUnEJyP/kkkd4N+UDQklIveJQ1iDAckGedpA+6M6/u8TFhUPVcF1Dpt3dyjX+Asjzx7J
         +cDzYvLh4TfniWs4B8SoCFiq4JABigMT8RtIHvBuV8tnJtz5cF0B33cMqWtplzgD5SWy
         2u3+6bxlS9oWfmGNK0v6H9gfvitLGHvCYfJpXI952H5D9PFw5m+ZHdaAt10mqu0fSttM
         Estw==
X-Forwarded-Encrypted: i=1; AL+hErEwDcHUBDW0mGPORDejFJK1CI3MUibdKRzXoZSaAkAIAuYU5LfeFH7ii8yXXeeiLtFBdu8Q5zVOtAcX@vger.kernel.org
X-Gm-Message-State: AB4q+uEOqP5VEjlanQ8Gtl8DagaK8MPtMLzEsc5R1pev+pzhEbAcYD3/
	dyCDmo0ljFAh6q9u/zW4Z9tKJZJ3R2XznL5JhMpmEZP4RUP5nK6vl9Q81h4iNqxt7A4FBk2xRDt
	0livzaurULbsaYmnRAH+6mH1/yyC4yyQ=
X-Gm-Gg: AZFdTZfNBkIpA0Q2wir8y1ghzYHMk4ZFGCewLHr7A2cxx4TdC/TbEccJsa1p3r7ndgY
	1F1QI2ioGDazkKrtl3R6QITFVfsPcmcc4ef78KDUhpa/KI9bHf/iSSORdyTR0/m30aCZi2LqXEa
	d3Rs64iv5eKPV+0pjA4LMNtAYZz768Uk+jRy7Tlpziwhu9ezvkoFn54lhyK8ClR87boeN4gFmkK
	/dNg4irB8oCWuTGEfYpur2i+D32F9hbva40tnYVXO3hlJPh0nMo37L/9jVp7Cuv0tJN0/4+Yfe+
	xp6UMuwKnDk9hTgJWo8RpVuAyUTKpbpPe8boyzrdNg4EPuy2YQZ9zG2xXuiRhF/mF2EHuohol7N
	yDKWZbfnGJrJM1PJG24+8k27iNiwCeJgUM7dvSkw=
X-Received: by 2002:a05:6000:4513:b0:48d:facb:5937 with SMTP id
 ffacd0b85a97d-4e03fc97b8amr8464917f8f.7.1796917372313; Thu, 10 Dec 2026
 07:42:52 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-0-81d35c9ba246@gmail.com>
 <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-5-81d35c9ba246@gmail.com>
 <CAD++jL=C7qZhWJRsdDiPWGKJms=x4jr-D2P4boNUdyuu75J7Ng@mail.gmail.com>
 <CAHp75VdRjBwW69nQToTXA-8BKGFnqNN5nTYKMisRO44AbCQA1g@mail.gmail.com>
 <CAD++jLmdqDyXgVRHNRrdLdJ8jSeUiif=6R=AcV0caUL6DpyGmw@mail.gmail.com> <axq36MSgIlkTG1En@ashevche-desk.local>
In-Reply-To: <axq36MSgIlkTG1En@ashevche-desk.local>
From: GaryWang <is0124@gmail.com>
Date: Thu, 10 Dec 2026 23:42:40 +0800
X-Gm-Features: Aa3M54pdiXdUWLTcZCDTZveFaTZ0CqAZmRpj2DVaPBy_CclmNJRdcFcqMD-fMoY
Message-ID: <CANYHO6o2A_pRDFJref3fdnDH8=4J5fi6dzwG5g17GGs7T_xoCw@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] pinctrl: upboard: add device id INTC1055 &
 INTC1057 & INTC105E based UP boards support
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Andy Shevchenko <andy.shevchenko@gmail.com>, 
	Andy Shevchenko <andy@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>, 
	Daniele Cleri <danielecleri@aaeon.eu>, JunYingLai <junyinglai@aaeon.com.tw>, 
	Louis Chen <louischen@aaeon.com.tw>, BillyChou <BillyChou@aaeon.com.tw>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:32=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Thu, Dec 10, 2026 at 03:29:01PM +0100, Linus Walleij wrote:
> > On Sun, Dec 6, 2026 at 12:25=E2=80=AFPM Andy Shevchenko
> > <andy.shevchenko@gmail.com> wrote:
> > > On Sun, Dec 6, 2026 at 12:12=E2=80=AFAM Linus Walleij <linusw@kernel.=
org> wrote:
> > > > On Thu, Nov 26, 2026 at 4:10=E2=80=AFPM Gary Wang <is0124@gmail.com=
> wrote:
> > > >
> > > > > Add support "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000"=
,
> > > > > "UP Squared i12","UP 7000" and I2C/PWM/UART/SPI pins mapping data=
.
> > > > >
> > > > > Signed-off-by: Gary Wang <is0124@gmail.com>
> > > >
> > > > This is in series with Intel patches so I hope Andy can pick this o=
ne
> > > > too.
> > >
> > > I can do it, but they are not under Intel realm, it's related to
> > > specific CPLD on the UP boards which are not made by Intel. TBH, I
> > > prefer not to mix it, I picked up Intel stuff already, though.
>
> > OK I applied this patch 5/5 separately.
>
> But there were two patches and I asked for a split, so we are waiting for=
 v4
> with three patches against pinctrl-upboard as far as I understand.
>
Yeah, I'll do it to send a pinctrl upboard patch to match each logical chan=
ge
into a separate patch.
1. the I2C pinmux-select fix
2. the struct renaming
3. add boards suppport for INTC1055 & INTC1057 & INTC105E

> --
> With Best Regards,
> Andy Shevchenko
>
>
