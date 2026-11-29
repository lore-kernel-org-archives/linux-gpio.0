Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795994864;
	b=CORisK6X2Q38SVnwRiSPe5nJjwhgfYOxBYjHun+KfIkS95f3p/mWJrTYupeOiscP/eSQ
	 RQNOKRP1OInacriQs4eZ811i4de+z5j5DNWBXRbXDwvtBAa9VI0aP/zo3lM1HpKmT8DEI
	 QFjxkrhPkEw+RZ31ggpuu4xeKgYkpsBXavSR44S3NGlWNPIHiogIcJiyYcoLp3wSzAjYJ
	 mpwXVXQ+vdDOF86jCQYxtQ4wIIiKRwAee2fSUpuQiCQSsA3XtvnZ/C5xMbbqmhUv32MhI
	 dYPbU439+zcKC9buLg6hFvz77WTLq7gRluFwLY5LEp2exWkzAcRNBFJGR8IZSzohozg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
	b=zmEzhmx6ri+nk9wGKbUjDEip0CXcPQSl2XYp9CYxHD1qbVNo8gXkhM5rZoKlbRPKyAM9
	 h77boTb05Miq3OAmVBe9WdnUvE1pH3hvlORNhnLT0tGBRswk/F9UpXBzCsgDFDDMd3ieu
	 M2gwTyKcr6/5lJIXSajAwgenBUCvgfaVL7Y6UfJBJJgcwKh3neZ10Fr2n7jgOROzTJqwh
	 K9IIkJBwNL9e089RB+IAtfnNRWFamI8Izc8BTd6+nCXn/kiKGfi6zNabCRNJ9O6kitQH7
	 e3dy0ouFnu5lFZBn+/UWpXyV65sHIYAWY1/XWJZaxLpQfCH3YAu+r6+12TYpqZul0mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyeHCRuv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05475606A327
	for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 23:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05475606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyeHCRuv
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8a070755c8cso4592098b3a.0
        for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 15:27:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795994863; cv=none;
        d=google.com; s=arc-20260327;
        b=nBKiXvaSO8qCT8xcI0gM7EOFM3IkAhjZwrg36Su6TaxXwAVzMwu74+tin82IwZ4hwD
         ycYH/ZvmXeVp4b8ZHE1dUeDtv6dIz4wgsNAzuXjb2FFVp/qvrxErXt2jSsCNqH+xBJob
         vVYtuX3q37XQ8ILjzvj2H6uKx9ad3CBfo0JZ6GrYPJ/MZ6N2Hk9xF8yhNxN5vLorTNUp
         s3jSPcwFy+4hfcr5VQGbQOiVBWPkxC/zsQRo7pqDoGBpulD0+iWiizs12EGEhpOLDb9D
         6pFuE30KJPna3cxhh1PZpoIvMIaMl6OOcrY42GAeGgIWWr/S/bGvtpEwZ06ssnSJMdLT
         GnSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        fh=957issOXYNfuSYMYjBnwXLdz8lnAjEehw+rPDYfoxKc=;
        b=O7ZW2Vmi1Y97Sp/J1roO8Zk2JxgfeXQ9HHdEdwDR3wXGLpntV/Dq/ytbR3kp5uo8Z1
         6QKF5PLSnb0QrjaHHZ0wUhOj1//bKoOCkA5P0modI3vYyq/6P+VkCf+DX1f28lI+28Rz
         JwqyVNN9OBywH54LsAhFJgaQ9qijAL76K+MBt9FvsHZCBnKERxY5ij7lC/PnfDyKJxcf
         qzgEAfD02P/cIOWINdmF4QX1cQb4EZAKSZk9akqu3punpI8OLlvBuzx4stgoPn27MaEq
         ceEhhLoevzQnykv6oKFDDXAi+vYofGUDoM2wqPT0w6SpRFYpoUlsLyawF0jTW8ry3M7n
         uI2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994863; x=1796599663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        b=lyeHCRuv43oy/QOPMT2MOAtQ/LRe5wYoPy0mxDCMtod/X172QvVjaRpQ6ecQe8szB/
         1KfK7eywbS42IZcJn77zNZC/wC8DBad4rupHqelKrqwSfqJRfQB1rLQwQvlZNYG6H6Ec
         aNfur/sEj0y3gnfSK1Cjxsr5k1c513kjZFhNjmZNIROtiuJRWTmeVVnBrcPQaWv59Hw/
         dk/bSfHRgDEnVV442gdnh3n7LXpLAThzzKJJHjmqyVJ6aXnc5jUEP2KtMzC1/z0gbVeS
         bsoHb5VSGZaG60uId8dJ2r0aYcaYjbVgdJXApB+0tosa2Na+mJNizmvX7yjnE9PXjp/0
         /WEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994863; x=1796599663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        b=W7pnS+yQhZO2eGDReEvrPVVL+/1QgIqEDslwIOOK+Bf2+Ja1+SivCm0+NlqvmGP4cd
         ef6NnOb1eanQ/UjYZ7G9J7d7k258p/0CJsRDePb4y+8af7/16Z4SNCF8OFmw6ykutkL+
         Kn4zv8mQ9C1Rb5nhFS02HVLp3ZTHjXNCY+yuR7ZaWt4S8drwFyJtt0aSEEO4Xl81zr++
         qTWXt0EJCqyrmOHKwaSz/HdIumbtGUmw0bcwcvqhtfXITXz/x/SuqkE/cKKCGZcDGzlu
         aW1s6XM0e7K5XWtuoGVw3uXdil0hMwpbQ7korijT/Wr/6jYM1f9TaFl0b9YSb2ejPI+S
         nuVw==
X-Forwarded-Encrypted: i=1; AL+hErGA01I5GeWoa/73zl4edBqK5uLaXSHDbb8MKRO+VQcyZ/cNle9obB4lUrUQIDHkYkZu2p/pGeMMvcxp@vger.kernel.org
X-Gm-Message-State: APuU4Z+yWuVZvikVdab5Ty67UyiM2fWEStVAigmSXBPe23cNAx4ive5+
	H48xqJEfmYSVy6+9QGt6TUeJe0dJKVDkskfOCKffDwi49EeDF3rPRS/pyJ6RKGI8BJmXEYwhGrg
	98ZFKoVha0+C6moOD2Gj6wsFsWMHDsW8=
X-Gm-Gg: AZFdTZdUJIEgS19h4rW2sYH4Y/dBgU9kvxPNVWST55soZGPFXgy7pHiPGqgFWjj1edj
	EddXsp75qfxFxKn9iK8v5cMVcMsU1B84/gQvyPGhIrkBfKspbmZBpC8ilmw24riGV8cz3/XEO7J
	n6hukfX1p9aiWZYYriVeJS+P0O0cUNL8NnUdPAbjHZy0f/WaidrcI4rkL5cYKR/n7/kW9MSu0J9
	GuhZsql7Zvwsr/vPDEwFqpS8e/kr12FWk5cdsUoFvXAWlEPHFqNfcbMN5uTwIJIuu6vUW7/GIMs
	UC+Upq5J7KMrVieLoqVCrVp+ZD0CumGweyh/pMRwyrHzFYsntjn4mKwE6Raz26uVnF2YvXX9iYy
	XDUdLNE2hPLlxhuEGENY/UOKMQUTMis82JSSLFDW99K3tsRNVMR75
X-Received: by 2002:a05:6a20:6a05:b0:3fa:adeb:3986 with SMTP id
 adf61e73a8af0-401493a669amr37314891637.7.1795994863099; Sun, 29 Nov 2026
 15:27:43 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <20261124215048.42074-3-pmazzini@gmail.com>
 <49872d49-ddcb-4cd9-b4a5-ae6ab95e115f@arm.com>
In-Reply-To: <49872d49-ddcb-4cd9-b4a5-ae6ab95e115f@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sun, 29 Nov 2026 23:26:47 +0000
X-Gm-Features: Aa3M54qu5Xac36jYYrXFRy3v0DQ91EGXTvDrN4_dHr_Yt7Y3vfSpkLqbpvqcht4
Message-ID: <CAAxh=jvgZ78nFb7AQ7TsrXFus1BNuahnrQAK5f5KezDk17SpPg@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 2/3] dt-bindings: pinctrl: sun55i-a523: one
 interrupt per implemented bank
To: Andre Przywara <andre.przywara@arm.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 11/27/26 15:01, Andre Przywara wrote:
> I wonder if we should have a Fixes: tag here? Pointing to the revert?

Yes:

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ
banks number")

Thanks,
Pablo

On Fri, Nov 27, 2026 at 3:01=E2=80=AFPM Andre Przywara <andre.przywara@arm.=
com> wrote:
>
> Hi,
>
> On 11/24/26 22:50, Pablo Mazzini wrote:
> > The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
> > implemented, and the driver no longer counts it. Go back to one
>
>                     ^^^^^^^^^^
>
> Just for the records: some Linux driver implementation is not relevant
> for a binding. This (or rather the changed, but undocumented semantic on
> how to count the IRQs) is a breaking change, unfortunately (and it's me
> to blame), but I think it's the more sustainable solution than the
> existing one. And since this is a revert, it's somewhat confined, and we
> can backport the Linux changes to mitigate the problems. The A523 IRQs
> were broken from the beginning, and my original change just somewhat
> papered over the problem.
>
> > interrupt, and one debounce period, per implemented bank: 10 for both.
> >
> > This reverts commit 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523:
> > increase IRQ banks number").
> >
>
> I wonder if we should have a Fixes: tag here? Pointing to the revert?
> It's somewhat debatable if that makes sense for a binding patch, though.
>
>
> The actual change is fine:
>
> > Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> > Acked-by: Rob Herring (Arm) <robh@kernel.org>
>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>
> Cheers,
> Andre
>
> > ---
> >   .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++---=
-
> >   1 file changed, 4 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i=
-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,su=
n55i-a523-pinctrl.yaml
> > index d7d0ba32ced4..c04b04acf6e4 100644
> > --- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-p=
inctrl.yaml
> > +++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-p=
inctrl.yaml
> > @@ -36,7 +36,7 @@ properties:
> >
> >     interrupts:
> >       minItems: 2
> > -    maxItems: 11
> > +    maxItems: 10
> >       description:
> >         One interrupt per external interrupt bank supported on the
> >         controller, sorted by bank number ascending order.
> > @@ -63,7 +63,7 @@ properties:
> >         bank found in the controller
> >       $ref: /schemas/types.yaml#/definitions/uint32-array
> >       minItems: 2
> > -    maxItems: 11
> > +    maxItems: 10
> >
> >   patternProperties:
> >     # It's pretty scary, but the basic idea is that:
> > @@ -133,8 +133,8 @@ allOf:
> >       then:
> >         properties:
> >           interrupts:
> > -          minItems: 11
> > -          maxItems: 11
> > +          minItems: 10
> > +          maxItems: 10
> >
> >     - if:
> >         properties:
>
