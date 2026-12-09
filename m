Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796807070;
	b=d1Cj80QBueAnRLVFrdRD9svKZfrRN1V8eKgflXue2HiYfmuA1hSIURA2bMj9Ov96h1Zh
	 Z1MVjwUCqjE5T7ZVCch4OMblqeQEDUihz3D7xXBekPcCw/NGhBN9Z3TfLfcYVp+WvhJMU
	 2mTDBiUwobrqFOPx34UzjbCcd4uBsHNMackVRCtMlHOxudswBMGc6SMmZpxAxuKzG7qgp
	 dlrtKiUUULctJP2Wd9irMPMbWc/Ca9wfhx/5atXrfNFdDcal0ru87tCwEMi7KsxwThgyq
	 vrbE55tJPifoyfcRAZ2uk/XymwchMaMYPIo6EjagRRPM+zcl53vOUWzBd8U0gJ0Y25Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BOC1Xx2dbNc84/Kbk06hjpEWIznrKNHFYtiNM3jMs0Q=;
	b=nNlrBs5uDj62ZHfnRNiMvldkjU9N6bddW3HfoYQfXfYRP2DXpG7vQu/2kqQdraLHhiAs
	 RY5qIkAEZa0AvCYBcTFJGG73icQ1VdbfUT9gaEFHzW4Ab+H30iiFvnFVyglwguWZJD2f0
	 EGMS5HlVHXBYdq70ur86br7Ajpyk/Gh2PXOyC5NubETMi3Jo24DWoJnJ0CwA5+npkXmxA
	 a0U5h6oG8GXKZOFJO37lWdeNjW180YFLZdLBn7SDuPGD+iJdVeBNrkiADoxFhf7Pf1lxx
	 zCdkV56Yz5samyYiPmI6PnllsFMcTxgVyo//2Gf4WzkVK7Ag1VG03TIKignB2dADdkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wo85AU2N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB678606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 09:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB678606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wo85AU2N
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67990a45e02so717991d50.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 01:04:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796807069; cv=none;
        d=google.com; s=arc-20260327;
        b=Xd3iupSfx/oYa4FxypxvpLR9oIpxQtTxew0dI/lz/IyY4SQI7X2sddlduhYbAZVzUO
         ZGOc4UkjQfxksfBRrGKSFoxC8jSrgRcjBg9qgIB6Zv1vyTsTj1Xj8oB9LDZdcMb8K9bs
         NvhvOTc3GCP/a7o4uwBQjipTH6pBg8QRmkrjZLW00Oihfgp4ekXuSDURguMXJKg+6yBj
         HreO0KkWs2mYcuYSVanGA89t3BznaV/8rkJaJyksU97dCxqPQyyx38Vjho+OJaUpmcBw
         YrgxWvTvmFmmCzpuhe6qzznzqkzYyUkmq0wRVG9eg2QzWv6YQ9yHBp7IHX2qZF6B+xsd
         hgCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BOC1Xx2dbNc84/Kbk06hjpEWIznrKNHFYtiNM3jMs0Q=;
        fh=9sdeA2S9CwimbCO7VIJe2vSwCD6r6ndfjrgNUTee5ls=;
        b=bepL9hyJket5KjI1RXcxslreNCNHHy2Arcs7nUnKTupirGkGhQblO5YeBTYV69gIrJ
         EPw8dGdQ+zVXYw1cUYfdMBdP8v9GUPcfUOtcwJW/VevffYTlaGH5jFQxKG8NnBBLomSG
         BgB8vJzEHtCKJPG4Fvy7TK6aaBFifxRca97M94o5G/vymvji0U1npW8MZPP/xGSF9lBF
         sYqXLALF5q3CIqh8zzHH73dE0xpTT8AQjOjTy1bB/FEqp0GyZQIVNJ4lCviWiEft9kex
         epuQFQXYw5n2F+BLyfC/MO+FQXC7ZywAsBMsTJ54Vop94T7uBbIl5dAJ/dk6Evd++c7u
         HWEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807069; x=1797411869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BOC1Xx2dbNc84/Kbk06hjpEWIznrKNHFYtiNM3jMs0Q=;
        b=Wo85AU2NzVMvOAKYdpzUfU4bc837hxm1NUODiYwGBSKcqcBeQ0zFHJhQkLGLbUm45v
         isXFQL7M8LnhvsxcerzYu29nDqZmgU2LqNyHprJY8Xh7aXdI9QOdkSCVDrPZoE4gOdOc
         8+sbOHaiv3WORB4ADphiz+gYDHBmP6jbLIo0KmDjXovLyeDYKV0ULqOyEhuVkZZ3l7ox
         kk5xBz20nqXP52OF4/eMERNHUstVxxUYKL8SNpYg4/sks/9ZJ8tCR0VnIDbNnVI79C6g
         /VX2/m+hG2z9SUL0KeCOgRRBz97JZxMyOK9QjErk2yHpCnBeapePkNSzKYk6ykqpCp5A
         k3Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807069; x=1797411869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BOC1Xx2dbNc84/Kbk06hjpEWIznrKNHFYtiNM3jMs0Q=;
        b=mmneohera+X6B2Kz3tqGaRR2l27wCVY9K847rk1tU1BwXbe9G0Or36L3qVudC7mg0m
         4QvvVVrjTz4u5SNQsgqImU/CD9tgn2j5y3/CUfqN0InzflqviJ9/yB0yStNtbVMPblCd
         4V/bPVBimPT5HucQGw9i+yPSCpb6jW0T8OU2zye1oKW6X5bs1NWIKr5pfVDys2jSRrir
         +PDoc+n5wgcaLbKKRjmXFzjyzUMhGIL1MGqsTdClY+VkL0iAYjaJZhxnQOLD/mmvurUp
         FA3VGamABHXoflh/mi3Q0B9V5RW8TnWYDrhaFxPVL3KOPp8AKIpCgjLV5K4J1yj661Wa
         5BSA==
X-Forwarded-Encrypted: i=1; AL+hErEAu0uGgKWFBy+eK5kTrvsW5vzDUiDTwM0jb3BrLeEkRyL5yEd6TKzVm8r9wBN9nlJTmeDIcdsIAk3N@vger.kernel.org
X-Gm-Message-State: APuU4Z87vKviicz1Fp59lv8idga56o0LAqiln1PaoqvXgHrdS9meDIuT
	wFN2LVhEJOlyAqwKpxewFuCLf5Cxpl80JfLWE7HD/HvQKgZEkSjwE66NRDKBuYiGbB87Djr6Ygk
	sUwWP4YcVpiMP3EMc8+Va0ptO4g/DvZc=
X-Gm-Gg: AZFdTZd/eBATPLFGRisBRH3ips7qF9LqA0ReRvI7R1BpoPvdOAX0vmkPghbbxFOe1A0
	SGfEggraqx21gLx6T8DHLxMs+cvRCn0e6goh6eAPfyyLfVnph87dBWVr52PmhfQFu5esiTiOzdI
	Df3D2J/BgclU/SOTgwduvUBzVZmMgsc7eW8//j8Ra6UQpMd5k2ljHl0ed5kT3CXOzkONaHHmguT
	wa1vWfI72eSUt0TaWbqaaCBpqhA4tpL4xz4ywhRVStDTCzLwI0fmwqsOIi1b7P2JojqOcQ/hxXh
	JrgUuYKtGnpiIgqtT//TNWbdT7V//hmSun0GedS88w7JTgnP8RdRiHnatd96a5QAAsiCIDcEjp8
	qV0Vbmow1WLYdiOPmJpVAdG5M+SeJiiw0r4re2/q3XIgeiKc4iPLy+JfarZbV6YoUj+wot99yg8
	Kz7ZxjFc5MrCn/+x9sISb/v56Of7XCAHqOW0VizynTAE36T6jpay06fyuDdUB4wHFfqKeoUCDh8
	LeMjETGdmpjTlnUzphMEGaa7ap8IeFlGWXI3BwpxTLDieObEIKOHkid/ilM392AodS9QhsOJtc7
	8i3q4e8=
X-Received: by 2002:a05:690e:13c9:b0:679:bad8:7dd0 with SMTP id
 956f58d0204a3-6802db06e45mr889525d50.27.1796807068743; Wed, 09 Dec 2026
 01:04:28 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <202304232146.7M89pwCz-lkp@intel.com> <KL1PR01MB5448327326B6EDA8001AF714E6669@KL1PR01MB5448.apcprd01.prod.exchangelabs.com>
 <ZEk4YNQeYohEwnSg@surfacebook> <KL1PR01MB544880BE86B3890E33609C5AE66D9@KL1PR01MB5448.apcprd01.prod.exchangelabs.com>
 <CAHp75VdFqL4e=awSg0pxnzEYLvWRenTYohRfZ5p-ZOc2B5Lzgg@mail.gmail.com>
 <TY0PR01MB5444D77F48A2BF19F3A44087E66D9@TY0PR01MB5444.apcprd01.prod.exchangelabs.com>
 <KL1PR01MB54484CA1950D9468D0228C08E6759@KL1PR01MB5448.apcprd01.prod.exchangelabs.com>
In-Reply-To: <KL1PR01MB54484CA1950D9468D0228C08E6759@KL1PR01MB5448.apcprd01.prod.exchangelabs.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Wed, 9 Dec 2026 11:03:51 +0200
X-Gm-Features: Aa3M54pEt35MtEpCKMQzgWyrRGejvv5t4TQYwSQEqMJ5OgyBvHSJh6JoZPJSHy0
Message-ID: <CAHp75Vd4zDugF_2MtEUN6pCp6WQxSPgysWxSOYhyr95XD_4Xjg@mail.gmail.com>
Subject: Re: [PATCH v2] gpio: gpiolib: clear the array_info's memory space
To: Yan Wang <rk.code@outlook.com>, Dmitry Torokhov <dtor@google.com>
Cc: linus.walleij@linaro.org, brgl@bgdev.pl, 
	"open list:GPIO SUBSYSTEM" <linux-gpio@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, May 12, 2023 at 10:37=E2=80=AFAM Yan Wang <rk.code@outlook.com> wro=
te:
>
> Polite ping

Recently Dmitry Torohov has rewritten this part, so it should be in
GPIO for-next now. Hopefully it works as expected.

> On 5/4/2023 10:15 PM, Yan Wang wrote:
> >> On May 4, 2023, at 19:36, Andy Shevchenko <andy.shevchenko@gmail.com> =
wrote:
> >>
> >> On Thu, May 4, 2023 at 12:38=E2=80=AFPM Yan Wang <rk.code@outlook.com>=
 wrote:
> >>> On 4/26/2023 10:42 PM, andy.shevchenko@gmail.com wrote:
> >>>> Sun, Apr 23, 2023 at 09:59:43PM +0800, Yan Wang kirjoitti:
> >>>>> if hardware number different to array index,it needs to clear to po=
ints
> >>>>> memory space if the array_info have been assigned a value.
> >>>> Can you explain a bit more what's going on there?
> >> ...
> >>
> >>> I use gpiod_get_array() to get a gpio array form the node of DTS.
> >>>
> >>> the node is as follows:
> >>> ...
> >>> gpios =3D <&gpio1 0 0>, <&gpio1 10 0>;
> >>> ...
> >>>
> >>> First scan pin-0 of gpio1,its index and hardware number are 0,
> >>>
> >>> if (descs->ndescs =3D=3D 0 && gpio_chip_hwgpio(desc) =3D=3D 0) {
> >>> ...
> >>> descs->info =3D array_info.
> >>> }
> >>>
> >>> Then scan pin-10 , its index is 1 ,but hardware number is 10 .
> >>>
> >>> if (gpio_chip_hwgpio(desc) !=3D descs->ndescs) {
> >>> array_info =3D NULL;
> >>> }
> >>> just set array_info =3D NULL, Should the array_info point to memory b=
e
> >>> cleared ?
> >> This is a good question. The entire algorithm is a bit difficult to
> >> understand from the first glance. I need some time to check it myself.
> > Looking forward to your test results.
> >>> if not cleared ,I use the gpiod_set_array_value_cansleep() to pull up=
 or
> >>> down pin-10 is invalid.
> >> I'm not sure I follow. The array operations are against the given
> >> array of the descriptors. If you ask to have that operation done, the
> >> all descriptors in the array should be considered.
> >>
> >>> I found that the set_mask and get_mask vlaues of descs->info are sete=
d
> >>> 0x03 in gpiod_get_array(),
> >> Yes, this mask is for the argument. The 0x03 is the correct one.
> >>
> >>> I think 0x401 is their correct value.
> >> No. You have an array of two elements, and not 11.
> > Due to hardware number are 10 and 0 , so this mask is 0x401=EF=BC=88bit=
10 and bit0 are 1=EF=BC=89.
> >
> >>>>> if (bitmap_full(array_info->get_mask, descs->ndescs)) {
> >>>>> + /*clear descs->info*/
> >>>>> + memset(array_info, 0, sizeof(struct gpio_array));
> >>>>> array_info =3D NULL;
> >>>>> }

--=20
With Best Regards,
Andy Shevchenko
