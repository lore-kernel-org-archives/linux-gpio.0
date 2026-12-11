Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999499;
	b=aB/y8aBc/GwpcPI3BTclqeLQTgIEDFeYfUWROGrrrTL8X2AQc67IeiONlj1FCsXMv2kv
	 70irSMk3vjiRqldRTIWvp2U8xoEL+grF0AvGKJDQbMztxNeD8VIapoOPTMegn3ZfdvMBk
	 hr7arZZFiA6uAvFDl9I2c4Biednes4+jzF3ISUnDWWQVNijBeYbpP4qFagL36QRU0yql/
	 6k5tx4SAw7PvUq8wSttsJP8RD6lhvkWhh7sptPUjnDjwqFk4hS9SYMxnSOk3Y/3jV82NP
	 zWwWENZzzfE+VAxBrcSwV45FD0iOaCDDHEL5ZueDRMsVorHmi3fMclKFQYVAMLTIWfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BD9C+d1toiHwVHFWNk3EQpQ1zwZ06ZgA2g4gMbflP7c=;
	b=T9TvxVoojUDL85JdP02kQj72QAbPrjdPd75hcHtZrXwXBR3d2TBrVP0RBOUTc0A05UHj
	 u2S20CkboZ/42FAHKrSRQxUFf2KYq7PQkEKLfvkWFKZxna6u/CAegKQK03vLoqePDjNA0
	 EXuLdpbkglIXnBUa2raMBWIhbJcFhs6+z7eMkf1vily3pnffYkH0c3Uis+EJZscmA3gNg
	 JuYAC+qeqQor2g6EBJze+i8A6f6b52KIqfBUz+eyBPQhrKYDQRDd0agh50318desbwa4I
	 RiDoBc7mhGSEOVUXb6ORWbGNt2PYG/M9d+a7q7kqzhkg6mhJ0k3sJOiBIu86fIR6jjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2Dyrkib;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAA2606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2Dyrkib
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db35e7953so901101d50.0
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:31:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999498; cv=none;
        d=google.com; s=arc-20260327;
        b=aSwoQ6sbTSak2E8HVfCXOj/r49VW2D7qBeD94U/v+InZuIKJwl+q3upGBF6OKgJl/S
         fMvp78NN1ilFYN+oNG5GVvd7L5w7iaio4Bupc5O/vpBBDzXW4SyH6VYtyb0pKKBxQeul
         QuOaZRqVxQVzqwyU24sxYt8LKEg4AR5IaxiQ3GRLYchdYt8zh5rqUi3r/023oDbJMbdB
         fXVYExbNCIfR9Gff+TwsZwYOL2JdYsI8wAeqh+xRkhXtz9QyNnvkOghT+50slrxDcyJE
         rMMLxGiTJffMmU9DgbBzlWyACTTIQstzKTKKiOFHM3vTuiZ2EA5EslwwK/IdaDn6iCZy
         CTlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BD9C+d1toiHwVHFWNk3EQpQ1zwZ06ZgA2g4gMbflP7c=;
        fh=VMEUIPTYucHTUV0unB960yunrPS4kLE0Y5CocsrI75M=;
        b=aIo/D25WMScv6C1A1OwyFYpQQOHqI1O/CruyTZzuHNc+nypRIv9rmSK4GA1h65nPxl
         LXBXvFeBt8xepddqv9nQ3HtxjQE/Of/gnV3WmsG50mtGEuQrXg3Wg/cFyJAqIBGZuzec
         WFYbuYxfKuyrCtmYrkjtGrql8eWqn8tRRBypLW2w8H+kNbgwSBzXy1COLukqDsTJ8vg5
         ds2SAeSb7vgsSBMtXwVaGlVgoh0Cx1msiLZZjahN4YecqzocLheBZR+BE1sD1lDtP06e
         MLqnfm0hooSDGOTLH5gxWIo8P2vShiKjoNr3reNm8tX4hhvkfN4URUUNhdwdwwJVI+Jw
         X7Pg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999498; x=1797604298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BD9C+d1toiHwVHFWNk3EQpQ1zwZ06ZgA2g4gMbflP7c=;
        b=Y2DyrkiboXPgCX+f7jMFP26blo6M5kqUTepaG10KZQ8hjqiw6aofGYlAjZ3TYR2Oln
         ZuFU85lL4YVpeZZ7oYJJj5Ir/U/86LUE33CcVZeo6NWxz7iYcLgaX+Iodve6NA6Hf8sH
         1qmT+qrzcnd6pdYgvYrMeXpBZ09iHxtrOu7CuVtijpSAt9iKwV281pi0+rXreU/pjC+3
         A+3W+SWcoNST/bMBEg1hzY7qGCGNpdmVVVLD1yIqWmNmCvpEtJpFQn8qc7XuAYgwojpG
         iFdqUu7Htd11vxNs3QSnGMQD/TwjrWqNCJHrIfgI4JRNIx7Weysuu872yn+9MmHXRHQ2
         dEng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999498; x=1797604298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BD9C+d1toiHwVHFWNk3EQpQ1zwZ06ZgA2g4gMbflP7c=;
        b=Jxd+L0xOqTlQr6m3esUobvL7BbvHdZm4yLKTE8WREJm3a9tOLmUKdpypvK/CikGLXD
         SCQ9rEVbwB/E5fqTHFMrt/rMUmdA1bE6WVpckZMiY68RdPOKzaYwiSb82oQGdOoNi7Wp
         GssNFiwRW+4tHauDJ9VBYCPOMZoTuB4qXkGlDvgD3zTzIBWQtFAVSY2z32yh2DNQ3ODP
         SpjOncrYxgBedRrHbwdP//sieyl5iu1kHsBLaEu5h9Pjn8EBW163JHEJDhUru4jg2HJU
         aML3Jh1Pyld1JmEUyWhak9yZqBgPxDCwEs9MTOnrN1A6DRhmQdOqlm3TfjfPLQDeclpw
         PnsA==
X-Forwarded-Encrypted: i=1; AL+hErGCeDpebcR/eP0dyPZzMfCzmNY+LZrQbTSEAtxF4qNaFi2iglKmHRfGJT3zqHRhETtGH4jgD7gvUMmN@vger.kernel.org
X-Gm-Message-State: AB4q+uFo8kqoHR75tkk0Gbn71Q15XZBnzynuzdjqL11hTg0tte74ZMwz
	juduwFWjeW8+kdiLbtKFjV5iZ0b8mC4Pw7v4UKMK1XI0dy6DA+xsHDF1HTY5GTqhBRs1XV7zKJu
	x+OchHakyrPwsy+uek0lqGMzFSHO9z7g=
X-Gm-Gg: AZFdTZd159k62GzKwPG66ITjWUcWqC1UjUgzwXhq/hMNde1THuoXNZOxY0qEPrDx/C1
	FgavpaXIa/iQgFJfhQD7ei91BbFvjaFllm6iWAF50qhwZdysN8nVAQvgS8rD+3uyBopRBCYngwl
	qvddmKwdIXx2qXv7UcmddrdecNK3Ea1yrP5Ga9+FCYfdDV8GBSM4xLBZIiZWwtgvM5bviqm1MF7
	+oGyGccsj8XtGxdZOnSqusq0QOuJinw3o2Xw3pfp6jt3S/FrXCpyteTj3nFCGB/JWB9i3EmS3JA
	QCItKNYza1miwgzCoJEEfizb1uWp/eR7De8l/rYW+mTm3FOZX3/R9gL3cILfCveiiZDVkd0xpR3
	8/Sn/3CIYzh4Z8s3GqsuqzR80C7VbxVZH5qC3O+SCpq3CsoFhcUaLs6UHmyWHR3VnXJCpsGto5k
	io7KFbUJ1oP1ZrugCt9+4Sv6jSWmj1nhpUoDi2LRrFJs5siWX6k0DlvsUsp7bMfftwbaDY5g+bY
	PzrhfhtsGDC8ncNfAZl7PMDYmylUzDvSzwoHSg9zBoQbQk/xF1zvTam9+XM8w==
X-Received: by 2002:a05:690e:14c4:b0:679:c29f:5989 with SMTP id
 956f58d0204a3-6805009f744mr1616586d50.35.1796999498019; Fri, 11 Dec 2026
 06:31:38 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Fri, 11 Dec 2026 16:31:01 +0200
X-Gm-Features: Aa3M54q1vRrE0JjLE0RNv09a6fQMcVmzUlaRjSViJ2UvUqdrS0H75py_025_wxU
Message-ID: <CAHp75Ve6qnEaXewR4ax8s=6dwZXYoo4zASmwXbcAEhsfCwxL4A@mail.gmail.com>
Subject: Re: [PATCH v6 0/3] upboard pinctrl support for device id INTC1055 &
 INTC1057 & INTC105E
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Thomas Richard <thomas.richard@bootlin.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:55=E2=80=AFPM Gary Wang <is0124@gmail.com> wrote:
>
> Add support for "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> "UP Squared i12","UP 7000" and missing groups and functions data for
> INTC1055 & INTC1057 & INTC105E.
>
> Fix pinmux-select set CPLD GPIO OUT not function mode for I2C pins
> on the AANT0F04.
>
> There are no compile-time dependencies for each file, all pin groups
> functions data will forward to set default when pinctrl upboard probe.
> It shows an error when run-time dependencies are not mapping to right
> groups and functions.
>
> The pinctrl-upboard is provide additional driving power and pin mux
> function through native SOC pins->FPGA/CPLD->hat pins for flexible board
> level applications. it's probe from ACPI device id AANT0F01 & AANT0F04.

Now all three look perfect to me,
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
