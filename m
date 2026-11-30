Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065471;
	b=NnTVVfEo4jvXHLbgrreVKwythZaOnq4uGMvwFHq5UKZJc9NQyR6cKW3TUGIV2770UotU
	 Q9lf2fJPf+dwDsa2NH9vhwKE+g5JAo2tOaCcg2zVkHD/SMeDzL+5zTiLhnji/clQ/7GCc
	 iiIP8sK3DEfENPKAt6PjB2o9VUrDaw5G74Ect3M5pWI+yjk28E0F6MVfyY4BI2j/vbQdI
	 YsqDZmNaqRqK+qtNEg4tyaDbHBPU6KKvvT/yXbzm+B7GfktjSlNqYaBXAWWUWGu1TeIlN
	 exR8cHfED3cU/flYNyCIFoVXehhLoihmbMre0OyU1Yxn89QmFueV6Ltp71ciL5/H7Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rS6AQcluJWbPWd0PxHncOe8VqvwXJ5uIm3SjwX1AC58=;
	b=vs10IrrR0OGHlGD4yYjQ+a15/SytyhcV/Vd4mYFEOgeIMPsXFaQyI4z1hzaQZbaVJyxW
	 TaLYJgiK8cOkmUMlBxFQRbG8H+vUK36yjCjpXWAzrSHgfUBRLt39suXSe3VGsxgMcmcHF
	 WNpH1cpNCxBYBxOApzbRXE2kUa5Ato4ODkf6n2ZlqxcUkH+b6bMlZMTcV6tqwUN1LPx3O
	 AQiXPFFjkcLa3WDmQc8UBGY0kkPsh3N8f3EbDhQBnM9IcdB21ek36EHS47+sy+9tpZMbN
	 1R5ymG1DcuDc9iqaixI4VUr2z8AmV2h2abIBw7B7GInDBRuJxD92vHZA8fNXxWQvL3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xF+IJa+s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E04606A320
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 19:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E04606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xF+IJa+s
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso83819405e9.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 11:04:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065470; cv=none;
        d=google.com; s=arc-20260327;
        b=IZ4UiSQ+To/06RU/WoRUCN11AJbwqY5zjPJFneKX6xGK55taOGdrkpOWBHWoGI0WqV
         CDCup69jb6ti5jVqsBx5foV5mcg/Zqx4CqC3fa2WTjHojVjXkFKSGsn4vF4iAFzyGaLc
         gs5+DOVL5sNkMn/swNcJvCyKXPzL1+oOfJ4C//PwjP5SV4H0vvtWpliA5EWwOdJ6BXZC
         JGx0FucyVi5PexhuOjfJ4QsPmle2Qoq2VW4V1d5JTchnw9iFyp9pOfg/oCRqzgAFkL7B
         vfTDrNlr9QlQf57LgydyZvjkBGrqQvi1rMdsikHKccgyz91E3QZjgYVBUYqvuOKknSqa
         O66w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rS6AQcluJWbPWd0PxHncOe8VqvwXJ5uIm3SjwX1AC58=;
        fh=AUFijZwbn10c12RlAio0zqzLBmZ19F3eCOrKJH2es9c=;
        b=LEgdH+h6EYFH/7zyuuo3vrXyAerxfg4WmvAtfCGlKM1MI4OtPtutYz5RArej4O5LIa
         u6WbiOchlakNhzOtl5et1ITdEi9SUKYHXeRV/3e7Qx1VhKdrAL2Vc5Ys3doGOKvzFMfe
         1KsG7bqSQC2WOYXY/cHkyApXpjIyBdq6X/Ts+9OV0xYqq1xUGYD3I/a1dr30upuuP1fJ
         WkopKS7Szwnt7XkFn583W4Q1I8TJOAPdvtMfW+8KujcVWsTc4p/tqEPS9ZqVrEZudf6w
         3XgOnakVAINfPvhzPM79kNMldTfdr+Ko2qUGmgSwYz/KShd0gJJJGevE0lG+zphL25dv
         fC6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796065470; x=1796670270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rS6AQcluJWbPWd0PxHncOe8VqvwXJ5uIm3SjwX1AC58=;
        b=xF+IJa+stzWBQQSYMkRthck1hkdB5uQ8G5XHqvLiIeKxV9NeoHFXBK7zm9buZqXsea
         h+FLCD+kHWR0/FXR9Xf9Yj0vllSTW6yaF3OX7RDJCQ7QurElLh1ui86MGTIRXRvgVAaw
         u+SytGhPEOFNa/ij72Add0tP7vIXEuJxhsmxHDQgmpQzuJHICXLsw49oK/FzQDPNp4FC
         W69qVWbZFkk1ICajaP/WoSm4n+/jgvJU1bho5OlZmIBx7HYqCPqDKcY0NsqOq1ZhQRSQ
         w5X7kivQYU2nxBSPN9FKSMFEn/+wWgRQoYUBFQkITP1RpXMGfznj8Ic1X6k48xrsgd9K
         xakw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065470; x=1796670270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rS6AQcluJWbPWd0PxHncOe8VqvwXJ5uIm3SjwX1AC58=;
        b=ymQjJuu3hnfvGyjiHZ2KKlRmGAh05ygQp/a+22uaQvM0Ygbi5oSxR0udS+iXaoSqJp
         S204WOREj8N9nYdnE5jBeI5xjk72uv7uwIHhskPH7i54uyzgSSLb6hpSybBxuxEjdtpB
         7x+lcMbB9TH0gpZ6Vs+zudz4hlwprQfMJcpIVOWmTxmKSJFf6NMbD9aC1QmTRhB+k02j
         w682zYyRNAuIZUnJzzpI2g0PdCw2fLtIIFrTcl4dlAR7cX/h4FtEFBpeEf/QWHaMiHOB
         661JdQHST/Mraz1TeIlJ9TtS8PQnyUR/EaOWXeb1QUEsd/k0cBpsZ8l3u9mrt35U6Y5s
         Raow==
X-Forwarded-Encrypted: i=1; AL+hErGtxoKePHxM3Wvoedo2eT8fr5gyOeV4sywPHuym03r057AFvUUZY+30ocHqBTV/oobb0vyoRazj+fJb@vger.kernel.org
X-Gm-Message-State: APuU4Z8WE4iriNEsq766Cj1szYXXlmrkG1eIugSGE+umTLyEvIygAlZy
	CmIGDLhRoGgr55rlhj/Swx5MSa87gQovsHGogqBA5n5i07V5HTjIivMOrXoVPkicuM27Cwe1Uro
	h4V8BAdEO9cdPvzJFfdGEoSiH8teHr2E=
X-Gm-Gg: AZFdTZf8knPWngCcV3rp00qQM9VuSU3kjj81QqiRYAxm/oqtQtBTJQddsrGKIMPcI7T
	E2W5DMzkwAILdpnQoDGb9DYqYnUPdHFsRpUfRXUDNW9yPLF+6+WmzTaAeZn+WSwGa3+1JYht1Pk
	NrPhIrBH4KrIS7/tP9FY8HrWl4UNYIHGCzmnwrxX2jLW7sXZCx381BAqpzusTvmzu4biZwYKdSB
	zF48cW80nflqY75ZlYmh/3h3DGRb4ojVZrUcz6z4ySiOidu74jXKD+YNnuu/Ut2jXyt/c/iswYf
	Bwb9KgBrXrKUfjdI0KJa9KVfeKgcSeiSB1vP/Iihyrq6rJh6ZPlFJolPwO5TrAXEtU341OfdkDN
	5F0WjUgRZ+BZdFWSNQ4QPvlQut7diObm7OkyO/FtA
X-Received: by 2002:a05:600c:4514:b0:4bb:6823:3d3c with SMTP id
 5b1f17b1804b1-4bb888169d0mr750256925e9.20.1796065469632; Mon, 30 Nov 2026
 11:04:29 -0800 (PST)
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
 <aw2w-bvtadKtZfnO@ashevche-desk.local>
In-Reply-To: <aw2w-bvtadKtZfnO@ashevche-desk.local>
From: GaryWang <is0124@gmail.com>
Date: Tue, 1 Dec 2026 03:04:16 +0800
X-Gm-Features: Aa3M54p-iLSC7MI42GbKR2IaAfu6amYLHmGqRwr8Oyo_ZrL69LSIyHwtfc-a0nI
Message-ID: <CANYHO6qbocc3Os4_vXc1xEo2fjV_6yf-yX0osVD9o7F3NK+MRA@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 1:23=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Mon, Nov 30, 2026 at 07:25:35PM +0800, Gary Wang wrote:
> > Add ish_i2c0,ish_i2c1,i2c0,i2c1,pwm0,uart0,ish_spi pin groups & functio=
ns
>
> Does ISH have a single SPI interface?
>
ISH only a single SPI interface.
> > in adln_soc_data for device id INTC1057. The pinctrl-upboard driver set
> > the correct pin function corresponding to these data.
>
> Note, I'm going to apply the rest two patches, this needs a clarification=
.
Ok, I've checked with Intel EDS document.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
