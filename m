Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033701;
	b=K9EZSLvndOetqfdmwDJkHF7KyZhNPcYbuAcsUB3TH7uIIGBm3/ZUUNqPfHJXu0REvaiI
	 MEP/iOJbm6stmx+IK5xMOPYEdcuTIafV/pkZymmajX7BB4oYppKbBtmcMHmmYVei/K67r
	 W7v8KpfI/wnb9bL7cU7rZf7CxX9cKIjzi1Z24JxKlmBnYFLfIMVG04bG7pATVQ09Va667
	 35bYJDzKcBq9VCdSgAiosbQKmyRWPKt18Xe39uwTOzoAO0dOLdcZrWuHGc+/iJ/Gj4Rk2
	 uQI63xWXaRohF1QKk6Bj5wswHcN3HCRDp82M09bTb4SLnXFhMuTimyBvok9BQMTwFBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LQbhm1anoFL3JCwzHJNSxgS3GYArnXKWY4nJShK6vbE=;
	b=1UpeKvkLtjMJkgo9/Ud8RMPGMsELEBep9J8sIRqTCSQcC/LPhacXWIfkofrnGzEIVGjF
	 3IXk8ytP4Le9CODS4H7lVyKWmVctnGhk8u7K7TRjBwqBF7BInOvtUoscASzfjaSkhS3eY
	 hB8yXh9SyCYy8+ZL6E3wIN+1IzCSfWmMkpRXBC3cO1RKB6vRgl4E+UoD7F0z46QxetO3t
	 iKzQQITA4sM1dCBQVZGlSxHekdLRWGPIiIZFqJPe2a2AdfBLFoXfOkt5ljVoarDlqy9L0
	 rrNwof57tKhPEWoGZ+0v6hK0smS37GZ4yblGGCKGMwKztmtQhbpX8C54qoIXip2q9QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoMMbugF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE86606A329
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 10:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE86606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoMMbugF
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa5103so6079604f8f.2
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 02:15:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796033699; cv=none;
        d=google.com; s=arc-20260327;
        b=Tb0oLfHhNPGjI9qRvif4Nf2QdDIKVXfd79S/Kg/x7uEyEVlLmxYI66YHhUDh42kPK+
         mkmLcPoCnRk8lBBS2M5VttLt6MZOWHpHN2buWcFKqM6nn/emDog2CpcYEkN2feJom0KJ
         Mv1PzpyPbLxSwgMOcZSJicPCCFQYaBneowdCrX4uNoP1GYgoQPPS5jAaVHNHvYsqBXPP
         Ah5zP5Pr0zLeW1ujuBHye0MY/6hnLPS17KuFGN6nKbMtqVaeVqWj5MyyEpl5ZnEWmlay
         D5nxBiJkZ2RlGX3TcUhne4f8MTKzOnNwFeyryaQyBfzFD9azAreJ3aviPSsBy/MjO6T9
         CVuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LQbhm1anoFL3JCwzHJNSxgS3GYArnXKWY4nJShK6vbE=;
        fh=HpWMpXkSE00ZS/LiqMbJmXGL5Z/hvlZwv0ziEZzkkC8=;
        b=j+RjatFtE5yS35uDULGutbF6n+zKY4kFf6Igq3eVfPfezqNFdz4l9WFziERqfYJgcn
         bRe07hDEctx8dgbcqteLTKGPpcFaoHZUQPl9xQ48JUson71V6pC6xbyIane58CSSU76x
         NLYbrp6VC/iGeScCkAv6/k1DZfdGww60wDbrodqP4iINyJRZBHFhIBNLFMasbI4Ghbqx
         /0fCu3fKbqpkXWHpX6b0973MRSg490ZhqGE5KmD2PUoA4kSfjhXOpk6Ogg1fROFEHDuv
         BrRtu9F1DvyEimx3I1cMyThuf6IAhsOUAt2kUBVDh5s8EkFJUTa8fCjH0qWVZajh3C1Z
         oKiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796033699; x=1796638499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LQbhm1anoFL3JCwzHJNSxgS3GYArnXKWY4nJShK6vbE=;
        b=qoMMbugFwcM/Y+K5J52BXYXKkRdYtkILJ/tSJlafeB7VdVf+e7sG6nAn52rHe2RDY2
         2Mp5zdRuRtc/xElZ+Y9nesQ8grx1ikIJV/aE5/9WxUyKhxLAWJ9CfyLRqFigy7Z9Z0np
         FLW1pBZ5a6PfUIi1mNe2JNU7reiRc6bcGEyWhFXY81/9WchYxfR9EnUw0aVhHc9MGpV5
         aFHXj6oOGYjjnx6GO5k+vUXzPUE7VmHKkLUKtzOzV+0LbGCICIEI2GuSGDqEmmHCdHMr
         2DkgZIvGj2WENR9jJN/qDtS0Vb00bMGTQ5TtryF145yONz0vMWS3saWP2dbMxl7B0SS+
         qZTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033699; x=1796638499;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LQbhm1anoFL3JCwzHJNSxgS3GYArnXKWY4nJShK6vbE=;
        b=KKXWBl9UIynJe1WMY9dxjjQ9vPxOCDxFRmlLd4EFa42/5AJE27ikEQ7eWEg49+B5La
         8houVhUlLTjE6y9wJK5gwMVJSFQ9V+9KalBxhBYtn/U+aiwo1czOQyeaBAciu1l3Us00
         2Nt4bvrsb7/fnPQujvz1mB696UPGVCljwIutOcc6PwjokP40ZsUKE7/7oTyuvvn5z/nM
         8TYFNHKyzfTXzeccRE6PBrpVUVL3GjGYwmSUhQdFBXz23lQro7Rcqrst1gjDACbBsFov
         bsnAi42WdCVqU9wI+G2+X6SURxqBakDpikO5tklG5Oo1hXwMu+RWfhI+HT3TukX8M/zi
         j9Tw==
X-Forwarded-Encrypted: i=1; AL+hErE8IlauQ0Vl2y3w+UOjTHPymO+t0HS858FR5t20E4NKHkqz+A5WDgL3/3tU92HgSScd5rhruuA7womm@vger.kernel.org
X-Gm-Message-State: APuU4Z+P4FO4EDMAbvp0kYc14mQbZCbHWnKrZGPQ8gK3GHjOv3gCCdIq
	lEefYWJaNYjCEHa78Kbtbcn1b/85LVNsfvUO7ckp6R5CumYUL+TW06bcyYHnqFTcXnw4U3ZVcw2
	7Uoq5wSCERgCceHl40DFsZ1bV8nNvSwY=
X-Gm-Gg: AZFdTZfShg8oaOxv8Yw6Y2Fbbr53amyfPFlQ4whQWgyA3WZkscF4jirZZEXDNxfeYYu
	DlL+I0Dw4uaKwswTwozmG5YNXvQstIQB7KDxhaK850EHj+H3vQaOaOOCHUoHnBDfDwocDCx34rP
	AX1dwe4HgVkpnyeT8Gta+bOozpajSM6mZDcalvqAPzpCorTXd3Y5/KuK8lxwJ7dgfQ27rhsJbbA
	/3G/vUgPKrEBnHWrcD8iIL9qO2S13HQO7R+nPJyDFHKQs+zVfJsQQ0cORVLu1dLOlZ8OhD/c6MF
	YJ7ZPYbaJgpKBuDHv+EoYEOrzSpKbxbPv6jnOQAmdYb2Xdmu01JWpNVvvpwttoEzoAd+v/xHJ6N
	p8EGuJLeVCdxwg7zHlEeri3RetnXMD1osb3Ha0+roxKHkCNELEnqe4WQyt5eL
X-Received: by 2002:a05:6000:26c1:b0:48e:5e20:1371 with SMTP id
 ffacd0b85a97d-4abacfea2c9mr68086921f8f.4.1796033698970; Mon, 30 Nov 2026
 02:14:58 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-upboard-pinctrl-add-intc1057-intc105e-support-v4-0-029071f417d5@gmail.com>
 <20261128-upboard-pinctrl-add-intc1057-intc105e-support-v4-4-029071f417d5@gmail.com>
 <179603185159.2236070.38743708349831159.b4-review@b4>
In-Reply-To: <179603185159.2236070.38743708349831159.b4-review@b4>
From: GaryWang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 18:14:47 +0800
X-Gm-Features: Aa3M54o7cX1aYJB-7EqTW-6hw4ALjnT-hm4tXgsNqwvD1b8PZ_Hs7iBlZ9w5V_U
Message-ID: <CANYHO6r1VNVbiu-oRgr78CB5UgBkyiWOFzKeK6PzfkwsGCbC-A@mail.gmail.com>
Subject: Re: [PATCH v4 4/5] pinctrl: upboard: fix I2C pinmux-select set CPLD
 GPIO OUT not function mode
To: Thomas Richard <thomas.richard@bootlin.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:44=E2=80=AFPM Thomas Richard
<thomas.richard@bootlin.com> wrote:
>
> > The CPLD I2C pin mode setting through pinmux-select is not correct.
> > Should be set UPBOARD_PIN_MODE_FUNCTION on AANT0F04 devices.
> >
> > Change UPBOARD_PIN_MODE_GPIO_OUT to UPBOARD_PIN_MODE_FUNCTION for both
> > i2c0_grp and i2c1_grp. Additionally, replace the check variable `mode`
> > with `modes` to prevent the value of `mode` from being 0.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: dca2f73cf19f ("pinctrl: Add pin controller driver for AAEON UP b=
oards")
> > Signed-off-by: Gary Wang <is0124@gmail.com>
> >
> > diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctr=
l-upboard.c
> > index b9af6dd93c34..bcd2dae9969f 100644
> > --- a/drivers/pinctrl/pinctrl-upboard.c
> > +++ b/drivers/pinctrl/pinctrl-upboard.c
> > @@ -289,8 +289,8 @@ static const unsigned int upboard_up_adc0_pins[] =
=3D {
> >
> >  static const struct upboard_pingroup upboard_up_pin_groups[] =3D {
> >       UPBOARD_PINGROUP("uart1_grp", upboard_up_uart1_pins, &upboard_up_=
uart1_modes[0]),
> > -     UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MO=
DE_GPIO_OUT),
> > -     UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MO=
DE_GPIO_OUT),
> > +     UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MO=
DE_FUNCTION),
> > +     UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MO=
DE_FUNCTION),
> >       UPBOARD_PINGROUP("spi2_grp", upboard_up_spi2_pins, &upboard_up_sp=
i2_modes[0]),
> >       UPBOARD_PINGROUP("i2s0_grp", upboard_up_i2s0_pins, &upboard_up_i2=
s0_modes[0]),
> >       UPBOARD_PINGROUP("pwm0_grp", upboard_up_pwm0_pins, UPBOARD_PIN_MO=
DE_GPIO_OUT),
> > @@ -710,7 +710,8 @@ static int upboard_pinctrl_set_mux(struct pinctrl_d=
ev *pctldev, unsigned int fun
> >               return -EINVAL;
> >
> >       for (i =3D 0; i < grp->grp.npins; i++) {
> > -             mode =3D upgroups[group_selector].mode ?: upgroups[group_=
selector].modes[i];
> > +             mode =3D upgroups[group_selector].modes ? upgroups[group_=
selector].modes[i] :
> > +             upgroups[group_selector].mode;
>
> Not readable, can you use a if statement instead please.
Ok, use if statement for readable.
>
> --
> Best Regards,
> Thomas Richard
>
