Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796556308;
	b=uo8n0haeq/iYv3vUhmJ3U3Cfvvyp0VxMbM7WgwPsA3rvbPSNQpz9nvNWR+Mt0FCVmouH
	 OOEdtGviUr7JMUobKBf/39v38plq+Ev6eUIQLKHIoERDnST8DOLHwYrH4R9cnH9UXeLyO
	 tqwRlUefEcVcNq5mcz8nYlkVo4yLDPjLcdTWq9i4gML+4aU4BXSpv3OSiRJOdAgdCqUQl
	 GglV/xYzVFxrB/piZ/e/fNCA3lhxvFfqTPtjRHhq9yHjY2rPHhQ7vR0XWkhXX7fb0vewT
	 kVv5MZx6gwB73EMdJ65e+gCoVy24wXvoh5RgA/k9ivmVc3IEZtKa3D0zsnvq7MekXZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g40esMWgbjsboaSj/Ql8n1PYF9XgOtdulPqROkwPV6Q=;
	b=SHyq6yygAyV/CQUkPrDy2iSyd/DpPH6Gr5HienmTYRzi8haSe1KldKkvGfuslIaEI7je
	 d9nyqpqvYq8BMUBG8Sn8mwSqZUFDeXyfLyPKUXbX2RoOTVHOIqSde60zKbDn4u+Vvdiwm
	 ICS5aQbJQ0ukKUyzDa+GH0Zgo9sMoIcFXxGtOh456Pu9nVdmXEED8hHvDbKMHVp8AZf6f
	 B6oa2efUewo6YxXyZ3hsZcFXgJ0VBzQ7OyDQkbic8qv+WHgTwbqaoPHhi52hVpY34qEGS
	 MoyDGOUm23LVS2/xEpI1vRRnPSw+vxMeU6nuS9Yhp7GQvR8CHP7y724Kh8b773w9CnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K+rzS/Ay";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD56606A31F
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 11:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFD56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+rzS/Ay
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67990a45e02so2281013d50.3
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 03:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796556307; cv=none;
        d=google.com; s=arc-20260327;
        b=Y8PSit4SvguLN1q/tfb1vADj3oyPQ7d6ph2Zowzal67QsEcn4GmN3EMEsVNu5NzvMj
         Y+XH76jJp7fekEOQhpxotCohTXJn3DV1u6xoukR0+hf227C+H07kZ9d1ZcOxDEacTfCz
         5fRlBuYe/lRw0P8GxzoPa681xxDVfNQhd1Tu76AxuBi9WVcULbiWhgps93KtaIjvlqQd
         e5wSTXolWIAjhcMiAZiSgKKJq5h+q4ig47/PawGQHXNhZOeSNsFJmZtH4ugGcBIDwpQe
         /eJXmBHEScATmY+IRoof+mLIM0YpyAMUlGE+qyM5hRvVePSyZFvgM/82sP0dHQC1qnfb
         L8NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g40esMWgbjsboaSj/Ql8n1PYF9XgOtdulPqROkwPV6Q=;
        fh=lPMjJPSlNiIMDUOBd0bLCYXrZGFJU5Zs+aExyShL0C4=;
        b=AH9DmSN1zjg4A1KyWqBIGvisTq3kvLyswi1aU36gZ7WnIs+3Rq3AzhScI8gkXUeHFc
         VfM8yQq38SO2JzJsZsHGoh01mGG88N5flfGA4SEzIAiqHwPAjwox+4fdQdGo7lJhFmTa
         VeQUU/WF9WNnWmSziHJx/v6El7i0f0S+H7HNBQF38FjGzxBuS0vlAG726lrgB3Tzao7t
         g5wqTyobdKbXKrzx4m9FK5Dzu15x7pqwiXlbCJwesXdbcWtpbPgcX95yfUVR4Hd+7fMu
         r9tCCGZu3a6BKC/1P7612ZAYF54Cz0/bARj3U0/+mwqd0RgK990LUuuU8zHkudRgzrXQ
         pMkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556307; x=1797161107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g40esMWgbjsboaSj/Ql8n1PYF9XgOtdulPqROkwPV6Q=;
        b=K+rzS/Ay8wOJ9ZaAKN83cVu6Ku01fZKdA9d+QAfp/r6D4IBSQ5xg/xjJo5XLGFiw4P
         Y3aLyqKFvoAeNQMXoF5aPhXwyF8/8JPccxGHk5rW2lbwIAy2GQj9bhYBGTgxw1JTDAbk
         QOofojUyYAcHHLkZze2JSBGvbQeOTtdb8Iz4N88DhpepUG6GozUc4GRtr41u62VjQsWR
         OJwjXbEPOR6lraB79ymHHOYARMHraOhW67qjn5U+j8AzNZ76VPEZa4A1fgXO/nhQF96W
         29x1aKH6bunvS5y2Z8sgYZXqu1xYmnFmbhz2cfMiknf0WtSGhu3aFKsJHOQndjwNxlc9
         +pnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556307; x=1797161107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g40esMWgbjsboaSj/Ql8n1PYF9XgOtdulPqROkwPV6Q=;
        b=hOyJMbB1xlw2xNdaxQ+wjbiCG/N4tSOMKVIcIB0xLF3drCSeENe6B3TMM9EMOvlhSh
         Qt3pcZz8dpkdMX0k3ols/1aW6QBB1LaiChlHlhchOcOJRjHt22dgukJUuJ1VmPBIfNrF
         BeC1Jq7oYmQJHEUn9+YGXIIqsr2f28HwNaYIlo/MKtPv2BxROQte4AvKq7TY1INne6Wg
         lF68S8oM9bXfMEDYAGIkY/T8xeYOjKbJydD3thnw4dMLdKthCbQ9NFyQaCHPf+lUhjfK
         wLkCyOzHt0m8nU5yF6MHx2sAjQQpsfial6zje2y4ZGtg5UI1bjU1fI46sUWUvDYh7zQ2
         re2w==
X-Forwarded-Encrypted: i=1; AL+hErEJYh4gVKRoB7MGkqcOk1sx0ssWy7fL+Wrud2gd49vMxXr+HXugJ8ihu4hzXgEs/ejMGN19PGDTPMyv@vger.kernel.org
X-Gm-Message-State: AB4q+uGfP51mdsSNkV1LScaaqcH9sqeOCuao7lYPKx963rS47cD9EryF
	uV/JQ6vx1DoNCJgViwBU0XRwpT/H+U3n0Ab3elxn4IGVzPXeL5AaMkvGr8NBzuVgppUd459MPcp
	JSV2J2Wy5pgkma7tW2oAK2pId127kHbA=
X-Gm-Gg: AZFdTZcr6jaKGAp/SwqlBLd9Nex4h7DqKUKKoZ9zod5vO4IP7KWY7olk5bHbdwJPzhv
	cs3tb+4qT8esPBEJYm9lDXA1GUZhu4boHnmKsJErAFEJ/QlZ7eUG5Rq83J1siquYCCxkxukXwki
	2e6d20/gu98ZlEXrlvCkGd2nRwuHIwJtGYXJ4J9a0C/HVtccQ2Fk5WDMhsPOfhUpUCb0bYOe77j
	VwoFsa9c9VNeY+V2wix2JrXxJicnDasGy/WzERYkmal04AVrls97ufOKX31upNI9QNHD7B93/2n
	hFM3Q+qHw6JWsi6h7xGGQBTQHLqW+T4li31m7sFCX9kQheVfIEa7PkgIAAG0NyGSZRinNVe564Z
	tBcu4iazaqfkMQ+MgPY32H2YNN9eQkGB8iD4Z/G0SvI/5aMk9yaIyC+brE7sCGGPHRMo169AX6Q
	LxrKayVo21oJ/atHDNXHHsKyvu0izWPUYPd9WfObHRJRxg6wAgg8vlf3nQOhX6V0vGiExDyx0en
	xxL4j/4lIHRnJEt7RqIbPehLTU7GT9wfCmUp9UM2SvDdiiPliccs8wAnTAmzaEtyXV6nNTCKhzn
	HLVQNqI=
X-Received: by 2002:a05:690e:12c5:b0:677:d023:49e3 with SMTP id
 956f58d0204a3-67f72430aa3mr4506375d50.65.1796556307083; Sun, 06 Dec 2026
 03:25:07 -0800 (PST)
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
In-Reply-To: <CAD++jL=C7qZhWJRsdDiPWGKJms=x4jr-D2P4boNUdyuu75J7Ng@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Sun, 6 Dec 2026 13:24:29 +0200
X-Gm-Features: Aa3M54oY_5o16k_L6Li_4BdoDnketVKz8lSSaF59CKQ1Ge_NltokqhoV52ykpHg
Message-ID: <CAHp75VdRjBwW69nQToTXA-8BKGFnqNN5nTYKMisRO44AbCQA1g@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] pinctrl: upboard: add device id INTC1055 &
 INTC1057 & INTC105E based UP boards support
To: Linus Walleij <linusw@kernel.org>
Cc: Gary Wang <is0124@gmail.com>, Andy Shevchenko <andy@kernel.org>, 
	Thomas Richard <thomas.richard@bootlin.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 12:12=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Thu, Nov 26, 2026 at 4:10=E2=80=AFPM Gary Wang <is0124@gmail.com> wrot=
e:
>
> > Add support "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> > "UP Squared i12","UP 7000" and I2C/PWM/UART/SPI pins mapping data.
> >
> > Signed-off-by: Gary Wang <is0124@gmail.com>
>
> This is in series with Intel patches so I hope Andy can pick this one
> too.

I can do it, but they are not under Intel realm, it's related to
specific CPLD on the UP boards which are not made by Intel. TBH, I
prefer not to mix it, I picked up Intel stuff already, though.

--=20
With Best Regards,
Andy Shevchenko
