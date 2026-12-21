Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847256;
	b=Wr4MpBX3ct4JxYIzSZ/vYIlzWInWsGTeoNWqSNFvU5eZDFTZKQD66EwGQG60KFWr4A97
	 1d1YJ6I4Tlnqfz/ZJEMITEMyFb1E5buyq1g6CmFvXSi7knx8hwGyE3qOKdLmUo3V2QoGF
	 PdIiqH6H1L0jl2fiM9olFWHJfj6yYBw5cW+nOo9uQYF9xWl5vnKTGquzBXTZZ8sIuoFez
	 GfPn6ZLUhy0XjEKei6Pvs8gW0bmZ74L3Ij5a8zoe9s7w58poX3TVXNrRbpo0A3nlongu5
	 Fc0/fuiwnVsBtWSYUvFa9/xvHmIyt8vcu/x8c8eJU67UZTq/c1Pky56jjR4jldxItBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vOK9JMhai1CtUcCf/DSN7QpM4nWs+/t8WjSpWBOH57A=;
	b=ce9s7iRdXL6f4N6OhJ1TMYCAilDR8FHL9vx5bt8u/VbwKDSjmx0g2lHoqMOO4UR+fNBO
	 s0+xdPugGZMNFEPviFqElQeczXb3VySSTZPe47zfO0Hiwhv4wpo1ljseuSh4WbqeuugTd
	 NMZOcrtyYcLA5KhxRkDMJF570h1gDObfsy3reliuZGBiQDUA0PDghOyoJtHhHKAOQY59a
	 Ydd1opKDps2ilJW67Nf92ekhQsdCqA6XtTBeVrqE6ves0ht7alg4qfpsiztQENGSxVPOA
	 nrbLI7ZCzie+SztRAUc+2x2C1ohK2prTN1tUKktrOogrmi5b4H8Q8I4N79Poc3VsvlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EffwJoXY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC2D606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 10:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EffwJoXY
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-680b930cf8aso3811075d50.1
        for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 02:00:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797847255; cv=none;
        d=google.com; s=arc-20260327;
        b=Sj/RQkcbmhU7faiew0uMH4+SgFPiNKZK6D75vqHHmo5kZaNonTXXJcWCokNigr+NmM
         8oUN5LLOdxhj6sx50EuNM5oGcrdolhrsmeT2fGjIqX5lsmxvGyqSOEOHSofo3GZWb+U9
         VE9Bp8tlNV+UvDmR9z6vcPgF1O6N3Vkux/g5V4mWjHaoGr7GUyLF+TqMBZ4PBMAjeqMu
         eArFYYuqopH9tj9BLN5ncSs7QvAdSpSqmvODDcOWaapAGAhmkzJHsjAvBOsw0yUeKzKq
         si7lxqFgB8A/iQtcIoKO9/Nz5zLy0jxjFbHQzh3tidUChS+t560OqewG1xUjRJQIR3UU
         mfcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vOK9JMhai1CtUcCf/DSN7QpM4nWs+/t8WjSpWBOH57A=;
        fh=kLgSxYfMxij59/U/9Avp9IrbVmIwpVwl4p0LJUCq8Cs=;
        b=ZvIrzP7C8EwEnB0sNzPZdagsxNMTcSKVDQ+j0tH2ep/kI7E10xTFhTkq9P2krCzwPv
         x26XPgwOl9UcwOk+SShbupDKKoLd8fZwhhyKn3E3hMNrERKYuSvv8rxsXD9rmHTV1rfX
         QQBgq88QYxHzXZIH2KxCLjFjz45Bcq4S1h4Q1NEDVTgh4dCaicoRNGweBcs3IvJzxlcW
         r+qWOwV+8BY/gxS77lKRJ/scRg3olaBbjiD7OVtUnmZvS5R6qhuzUkM0d/z7iC2XqLGr
         aUbm6PpwmhomKrqlRCw42xEawJAhXqo1N/PsudFt6N5uj+NoNF2XavvqhbZ3oWHD44VL
         L6oA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797847255; x=1798452055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vOK9JMhai1CtUcCf/DSN7QpM4nWs+/t8WjSpWBOH57A=;
        b=EffwJoXYVPW9czUyAJYUGTecOsjbcmya/Nkp8ItyB7bd94DQqc62MB5b12EZx5d3ek
         Q1gWxts3yZ4OcM2L+jOzPOwn+gl9ioFMERy/rl4MxccQ27JB65wULcPrzYdfVNO47XR7
         DZDMsMRP/1Eq4/QIhzPg0mEQAFI7OL7xXKv8yC36EK6OeaC3SZKkIxK1+s7SUUboo5XI
         ppm0Z4pp51uGNsRNGTpOtbEvT+3P3bwICnA1S+FgngfPtYBI0NZmmI9RzOZCP9H+6z4T
         lOt7tC4Ruo+UhYXfsa9ufGHB5ZpPijM2gEXTDb8+7F/LL2GVTVtmzl9TUdmtH4m24faz
         vRjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847255; x=1798452055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vOK9JMhai1CtUcCf/DSN7QpM4nWs+/t8WjSpWBOH57A=;
        b=eKuxyBGJsSYsx7r25xpjA7yCfnDZgOvtW5SebYIF++IRz6ptFdMq8PRzTWCrtWeNyj
         AIiDr/q+l7nN4mpT7AnUyuE5iFPkHYhbv3g9hBYaGpwyuEC5euKngTXqBv2pqM27PrIj
         2wtLlB4NCMumKI9KKSG+o0t7timtBTiQI3xKHH2A2O+ZLmYROz6TkOOEqTo3e8QRUuNI
         ZbNI24rWsiqA/KijpZIdGJu8rP63DSnWf/vokZ5VCzOdwuSMJv0qk0mJCHAEgdbWe9qJ
         ULoLwJyfUEb047B226q6oE5fSZJFGC+BYivKIhHSaWdlstrIJbfqvfpMNDsRrmOT7Ahj
         D2kg==
X-Forwarded-Encrypted: i=1; AL+hErE+a8lnd4R0/3T/J/Lvnl8oyQ2y5YEhgMwos85lclLRF227tfrhLjbHGqSmEAO+tB5v9HhLV8UyDCux@vger.kernel.org
X-Gm-Message-State: AB4q+uFabgA7olTedq7qMPZQTzShgz36+kjfX3BpfZyI3i7R4ptZImZF
	/lqIFQLls9pPmNm+FiPHRjjfvP/BGBbU8FPuXUf3C6cpFo2fHHYtl15IRhqTQugjShyuTIP1RHb
	ec9j2+yKXOBgSypFZ9TaGwLgrPH2GQHqzp3GnGhA=
X-Gm-Gg: AZFdTZewat/horJsudYtZe2HxBzrL5VIwqs/+x/+AiUCnSn64kUtMnNeF9DDD+SMpI8
	jugDqigRrKR+V3c0MXEkykv5Qd0s/MhglSVGVODzgajYON+NJ7sIvch+74Itd1rlU+y3WlMtlwj
	fxW3fyh4IcOlEnm9T46a+PNi+wng2lCWWnYK6fKL7chSiU538ojQ9AyL+kxl6aUq1FVI2z59X72
	6CNT3fx45JtIonQ9SuC8K5GucchT7MSSFI9Qb8rQrWVlKepbauo6SaErWXpRUnyffrTR/5fhXjE
	YgTYiaH9ujwjB/VWOURMxtwolYefvgR0nk9d23f0iB0VG2p/sBsxjcJSCBUeilz2leE+24Diktn
	5y5cyFs/UaUqp6KGFIlAjYc1cC+dzyZH4cq+xFD5auqX6vFck6zU5W+6vL9msvRAKSH50wWFt2j
	90KX0JYWwBSbyNPTW4hy8yTQvhrNHQCKHFhMKN+FCDXdvczYrdBtxnDE0d14p2YBdon6P6rOBsU
	ljq1k/C6jM6q1PjWb8L6599gIbf7EE5Cgwtf6zgZDamNScHoerrdgRxeXinYisZrbE6gZW8mu9t
	yU7PRgAf
X-Received: by 2002:a05:690e:13c9:b0:681:ec90:3574 with SMTP id
 956f58d0204a3-681ec903cfemr1377175d50.104.1797847255364; Mon, 21 Dec 2026
 02:00:55 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220223921.262587-1-rosenp@gmail.com> <20261220223921.262587-3-rosenp@gmail.com>
In-Reply-To: <20261220223921.262587-3-rosenp@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 21 Dec 2026 12:00:19 +0200
X-Gm-Features: Aa3M54rN99Riy7X_kCt_B8_HKBDtsgB8XIvKACbf31NENEdDMJd53F_k42waPJk
Message-ID: <CAHp75Ve6Zzf41p0aqpP0HG=yUBpVsXvcQZz6VzA4m1SGa_zSvA@mail.gmail.com>
Subject: Re: [PATCH 2/3] gpio: mvebu: dispose of the irq mappings before
 removing the domain
To: Rosen Penev <rosenp@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jason Cooper <jason@lakedaemon.net>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@pengutronix.de>, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:41=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wro=
te:
>
> The devm action added by commit 644ee70267a9 ("gpio: mvebu: fix irq
> domain leak") removes the generic chips and the irq domain on unbind,
> but leaves every interrupt mapped through mvebu_gpio_to_irq() or a DT
> consumer in place. irq_remove_generic_chip() only resets their chip and
> handler, so the descriptors leak and their irq_data still points to the
> freed domain.
>
> Dispose of the mappings before the generic chips and the domain are
> removed, as gpiolib does for its own irqchips.

...

> +       for (i =3D 0; i < mvchip->chip.ngpio; i++)
> +               irq_dispose_mapping(irq_find_mapping(mvchip->domain, i));

Ah, okay, you can also use a local variable here (and it also may be unsign=
ed).

>         irq_domain_remove_generic_chips(mvchip->domain);
>         irq_domain_remove(mvchip->domain);

--=20
With Best Regards,
Andy Shevchenko
