Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796129634;
	b=nb/GSdGtse5lTkWUosb6vDiTowcUGdyNOtkTKAtoshcvJZke72/hz3gVKXYRZUnsERDD
	 ByCvkIdltyjMTkDjUp/cRoWst9E6YVHnGrWAnKKJbmdPJ5ay9QgY0y4WWckqKzoBnsbhM
	 UbPjRFzmPvU70G2/oL6V+f/vHIRbQUWfqciz16Zs1sE6TqixQYosEuKEe4TKaxk8Sqbs1
	 +Cz3Zdzxs6cO5eHUDGclZrReLtRbxvuZVwTqXnEIqWH5L/GaIANQZeQ+tD8i3jLz9fh4a
	 +gdergrNZcb7cZY22aKt6ZZlJ8UdYiDN5fkf+kBefkcqRZ1NO2aKn+mFYFqgLlvVEgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xcp/vXIqkcgZJ6ZEulgF7x7HCu2xD0kGu7bjpn+lzaU=;
	b=HHGVL9mHD9eEn8t7YBjbMsRCa80WRv/aHdWxiadJD51BhJswl3tN7R0Qaanw8xo1DYQa
	 zk0v67Ed73yHU8lEhQ1GN89fJrqPErKQB3thLGF5f1eQHFNC4atkN1SozDCHAxFYVLVd5
	 tc3l56FNxK+UJ6mO1Czks9jW9Yq9QmYjW6FaBAe3I358S5xjkXsFe3cj69XObx667LJ5K
	 bFru6InDlsWWS7QalEECvJ0nROpUqMdmxLkajAbQZ/G4GZtQsC4vj47y1UDSYREahfu68
	 CQeOIfEDi7V5mLA1OmKPDnddkjnbgF2E3WqdFtmxe3X2BqLLQnrUA90HdQf5rsXOzvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8n8YhMt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A669A606A32D
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 12:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A669A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8n8YhMt
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so110147455e9.2
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 04:53:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796129632; cv=none;
        d=google.com; s=arc-20260327;
        b=k94gQYf5IDayzwrSCGrSmS0DOXYEZZLvkXZLFBI20lRcAo5BANbnawlV70skq3abo/
         jGfkdKGL+sbQjo9sIiQhWvSX7WiajScTtvTqjIwJ0RX8e0ek1phiv5//dYLIAWzK30nT
         pXG8T3uRFk3dG/MtXzFg+X9xB6AZKQwR8qgs5Jcsq6uhk/3JovZR17t/1QGINyn4cqCM
         SAplMJq4Ldwsl1UBA+7IXrrA7L/QlNKVuzuPhJFAFT4YusST1Ia+C32YxxTw8nFz+NeX
         B6jq/qIqnVsX6jLPbnsjzUnh6VRytUi7xGjHPwa4S6I4wdaUNMWwsLWjM5eANq+P8LDb
         o55w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xcp/vXIqkcgZJ6ZEulgF7x7HCu2xD0kGu7bjpn+lzaU=;
        fh=prAuFPlrugkYLS3V2jCw/PDzOGxcEBjnRmduIaUNaWM=;
        b=QaOr7kQc8rhbrLU4lpNhhtPlXGxjl2+ruIPElMYWgFhpWufmjwgrdmhK6BL7ITtxkq
         KtqeF+nkFDnXsi3REcy8N0nYh3w+N1BxjGgvZM0ZPCi5wghyFb6Gfj1k0sbU/3zTi4zN
         9KOFviC6eFcIII24hP5bpPb4tcy3zfCQJz4e2dLhh2rxNLU81dBpaxEjb89ujkdkDbR2
         Ksbh23MWyvT2jT8hnU6tErNzagoYJyofk+qVnON+ldj7/OacPQwaVPIIw44v2IXh8RIl
         rsPacRyV/Z6VXnmmS5rFeEmFTM/fmgyncoeCRth0Ztbp7+xyQpJUstyBeUXJCZU1reWi
         lf8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129632; x=1796734432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xcp/vXIqkcgZJ6ZEulgF7x7HCu2xD0kGu7bjpn+lzaU=;
        b=V8n8YhMt2fblSigHXXAZDH3PxUY7BQ57o6jU458uYyJiH9+kvU1PKXVf+DlP/HVQ57
         dAguiZFrsq3kk1EmHbGVkFBGN+G/h+wuEhTJ6w3/V63AVMgDKT+2MK9ozOxOBJClB6Uk
         iyxbhXF8qmlF1As1kv5YfBBEsLmhmfHyfckDYG0O/DK9kqH/+twW/ZDDE67TwZdKPqpd
         TuvOMce2M7sStw3sTDa/UhCFZdm3/32euW4IK2GeLLLFVmqGZ3Lug+8uQU1L9e+S7mWs
         EgHQgBsu6+HrFsp9cxVCxY/+lYuBWvENkF4YWq9Ikd3KoT5lCfm+RUJcmtvb6sTGes+d
         3p1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129632; x=1796734432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcp/vXIqkcgZJ6ZEulgF7x7HCu2xD0kGu7bjpn+lzaU=;
        b=aoC8Os/lh3hJN8yJrKtOvlPqg0KvKregnOVSwS4DGnLr6z4ECOF9AL/4RmsKHtWsZ8
         6ph5tHHEIAzGril/JgyXmN6UbwbG1o6mwAXMfe5KelggGv9mh2aKimGHsWgFaRPcamUY
         sRKmX5VQKdQXd8DT/KJWDE1sDxE7ZESd061jwS7LG8FSIySHVX07n9E8RseNSNGAerBE
         3TRIM+FzXx2JGIn4A8cPiQPstP4+AX+8JY3OgAI26KwlNUIsF2stw/0TsLSBZVJlTETP
         4R2MoHyXcBXHHAAd2b5UBwvOKYAfF7EZ6hM2ELqN1fljIhlJmbLOoG0qOOwFRbvjgo2F
         bMww==
X-Forwarded-Encrypted: i=1; AL+hErH8BKtBzygLoDr/+rS4f8+SxkZY6JZ1XC9fhaPNCtlLI689MakKE3lNXBHntH/bnmdQsih++JqUU5ro@vger.kernel.org
X-Gm-Message-State: APuU4Z84DaMNNMHGrL22ZSYHnu4JIUJITRBtaL3gQa6KdVVcwiCyN9Fl
	pCa19KmzFxYBQ59tpxnPddCUxFKZ2e1oybKQX7kP8aoRRMmr2XNXPKG0CXpd1mxmPS81LL80QFk
	+jPyLnkyoeyw+mO7ZXX7+tdcFE5etm+g=
X-Gm-Gg: AZFdTZe9cwuY1OFhRxok0WIORP89K6Wr8Ft8kwDhxhqFmw9s+QMm05JPZ6RJKiPw/ki
	1079X6qDSy1s7c3fD3/A2y0a9RaKxBtOVUh1qcf6TsmWF3FtLHHpGqKLBTkxgtealn71YVP4ErS
	qYifjWMJhLqHlwPelmsMrBLbfjArEplgd9jG+44+s2WyiVa2XwhoXJyYwKFaERegHN8nAK3pRvE
	TLg8LyTeiLI2I0T+6q+lc7QxeuZH7WVI54ssrCd6YmgWYoT1X/FkMKoClQlzHiLK16ZqEGrERgU
	V7EWhyyPhylqkx3H0ZYAgy3TmWtNfivEqyofa9CZHMjcckZiRFXMXDtQ1jdoc1tuEWZxErbLUPb
	HfGP6fOBGTBuOIpUz65NJtxNS4V5B9FIc9u/Neho=
X-Received: by 2002:a05:600c:5307:b0:4a7:9025:5c3b with SMTP id
 5b1f17b1804b1-4bb88921468mr711404365e9.19.1796129631887; Tue, 01 Dec 2026
 04:53:51 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
 <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-2-2ca1440b4e5c@gmail.com>
 <aw2w-bvtadKtZfnO@ashevche-desk.local> <CANYHO6qbocc3Os4_vXc1xEo2fjV_6yf-yX0osVD9o7F3NK+MRA@mail.gmail.com>
 <aw6f1_BioMPdn30Q@ashevche-desk.local>
In-Reply-To: <aw6f1_BioMPdn30Q@ashevche-desk.local>
From: GaryWang <is0124@gmail.com>
Date: Tue, 1 Dec 2026 20:53:39 +0800
X-Gm-Features: Aa3M54rPsTCGdTTrURGj9QG3jaiK8OR5Ukk7oNkWJnhPT7BZdCOHRjCeRt4EjGI
Message-ID: <CANYHO6pq3UuyQJYBAwmACH0nUUYySU+i3QgdDrEtBsvuBocALw@mail.gmail.com>
Subject: Re: [PATCH v5 2/5] pinctrl: alderlake: add some groups and functions
 for INTC1057
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Thomas Richard <thomas.richard@bootlin.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:22=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Tue, Dec 01, 2026 at 03:04:16AM +0800, GaryWang wrote:
> > On Tue, Dec 1, 2026 at 1:23=E2=80=AFAM Andy Shevchenko
> > <andriy.shevchenko@linux.intel.com> wrote:
> > >
> > > On Mon, Nov 30, 2026 at 07:25:35PM +0800, Gary Wang wrote:
> > > > Add ish_i2c0,ish_i2c1,i2c0,i2c1,pwm0,uart0,ish_spi pin groups & fun=
ctions
> > >
> > > Does ISH have a single SPI interface?
> > >
> > ISH only a single SPI interface.
>
> Ok. So, does it mean I can take this patch as is?
>
yes, you can.

> > > > in adln_soc_data for device id INTC1057. The pinctrl-upboard driver=
 set
> > > > the correct pin function corresponding to these data.
> > >
> > > Note, I'm going to apply the rest two patches, this needs a clarifica=
tion.
> > Ok, I've checked with Intel EDS document.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
