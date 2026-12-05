Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509491;
	b=PmrpA42pKUn5Nqke3CRcDZW55/hPxAsDFUOp5aLNSgWbyYV7Kg+bNeImhsFRaIbZTg6c
	 4aauVKhdoVj3V0c8r/aH9Kg55ArlM1yF2x/WgGZpQY9RuFjGB2grqiAbRpHvSY5ndcyfF
	 BEWjpVvemJdEUj2BEA51CzPq7d8IX5EJozeIbh+9nru3tHFLCM+8opUcocVg4Mb/YxNN9
	 MeVichnn1nApnPMySLj5x3U59QoPOvQpI86P/c2dHpsPeXEbRCdgotQ1517ZZtyCcPCiL
	 Kc/yMp2cfm0599cpuGcSh87lyoOWtvWX2OdqHraMgTFh2hTrf70ArTf2ihEcrk35ITQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509491;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=04sXqCRbGR7cX9++Jhjrw39uGstyPYTZCMm+kGARgT8=;
	b=HqAGmceNSgWXjANVKTgB8XJklKDXq7/fAUQYH6YTMPNNJ//45obBG/HuvvLWkMYxDpAA
	 QqhPpDZP1YyDnxgaH9On2z0ZeAfH9OGCnu1tZweKkSEoNHNIvynVOcKQg6y4Nr3ZDfgXF
	 OSjYk31nnXisKjHqKbfuQr8KSDZV0U83LsceDtGFfzJm1oMIGtl/N+VDqO4r8POJ8eDrv
	 po3pwU74kADuRLmZmuzke5t4jXQ46VRxlOfe0Q+tDIihvY8HbJnWV2Cc/i4LNCtU3ZHJk
	 6f0JBloLebUuAkQl+Cw+cg6h8NnTj7jrPLUQhp8vtSj3DUJxkYkmeKIj/+DSQNTNmdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDvPvCSG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF97606A32F
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDvPvCSG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7A71F0092B
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796509491;
	bh=04sXqCRbGR7cX9++Jhjrw39uGstyPYTZCMm+kGARgT8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HDvPvCSGvpgAYjPG0McHq6BRT3+waDTQM8kktlgWHGoosfIxlsFkClLQiXCMisVVz
	 rc6hjuLq9BQIAmtyNWGHFO/iSZt9eWfLbJavgNJ4q+hetOPr3U2RbCcK8EF0wWSEp+
	 KEU+dX40dONrnFQlzcNN2CRsksZMuGmU/tX9JwqvDcjXU+rSaEGMRWJZ8L7wio6o3q
	 x0zR+4C+Eluvywnvlr5N9KxdC5HMi0kPIqPDYIrWihtDg7lYuOMvRgZoM+YNvvazgP
	 HBemHr1BvxKG/xheObulpj0xIg6Wfagp+z7j/uEO60ThkANw7oA7WSUJO0aMAE6RAg
	 +3Jrh03HIh6Qw==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso1701252e87.3
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 14:24:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEi81/cKTDU0DkWK2tgoMJVagLB+jqyi1XYP6Y9zwTE/DfAetO+cNbvDNgP9gaLdRG8yVv97UEjhVM0@vger.kernel.org
X-Gm-Message-State: AB4q+uGAF2TnMQFDRCkJ0pJmoXpN7ZLtJ6dKhOkBmhP+b39m27tq8o4U
	jQM0XTXMmChDg3M7AyYfefX/NxYiz9HKGLZ/NAIE6z0kJe+rtHG7NioOmWolcoikFZqN/QVSvZx
	ewh/ZCLwAUWDLWFqaaEd/zetucGfajQQ=
X-Received: by 2002:a05:6512:3d8a:b0:5c0:a57:1d3b with SMTP id
 2adb3069b0e04-5c386189d05mr1368383e87.43.1796509490115; Sat, 05 Dec 2026
 14:24:50 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130063013.830741-1-rongh7426@gmail.com>
In-Reply-To: <20261130063013.830741-1-rongh7426@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:24:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLn2TCi7P0pYryhemdj-=C70p6y05G8nGZU=v6Tekf6xvQ@mail.gmail.com>
X-Gm-Features: Aa3M54o3oYzfMYwCB-KhV7mjBXIua99c26Vz8q8N_Vetvb4apdOfCNEjv_hONsY
Message-ID: <CAD++jLn2TCi7P0pYryhemdj-=C70p6y05G8nGZU=v6Tekf6xvQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rp1: Return -EINVAL for pin settings that are
 not enabled
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: Andrea della Porta <andrea.porta@suse.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:30=E2=80=AFAM Lin Tzu Yang <rongh7426@gmail.com> =
wrote:

> struct pinconf_ops says that pin_config_get() should return -EINVAL for
> a setting that is supported but not enabled. rp1_pinconf_get() returns
> 0 with an argument of 0 instead, so callers can't tell an enabled
> setting from a disabled one.
>
> This shows up in debugfs, where the generic pinconf dump lists every
> bias setting for every pin. With a pull-up set on GPIO17 of a Raspberry
> Pi 5, pinconf-pins shows:
>
>   pin 17 (gpio17): input bias disabled, input bias pull down (0 ohms),
>   input bias pull up (1 ohms), output drive strength (4 mA), input
>   enabled, input schmitt enabled, output enabled, slew rate (0x0)
>
> Return -EINVAL when a boolean setting is not enabled. The slew rate is
> reported as a value, and 0 (slow) is a valid one, so leave it as is.
>
> Tested on a Raspberry Pi 5 with the Raspberry Pi OS 6.18.39 kernel,
> whose rp1_pinconf_get() has the same structure, by setting each bias on
> GPIO17 through gpiolib and reading pinconf-pins:
> - before: all 54 pins list all three bias settings, and all list both
>   input and output enabled
> - after: GPIO17 lists only the bias that was set, no pin lists more
>   than one bias, and the 26 pins that list both input and output
>   enabled really have both enabled
> The mainline change is build tested.
>
> The bug was found and the patch written with the help of an AI coding
> assistant (Claude). I tested it on hardware and reviewed the change.
>
> Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinmux/pinc=
onf support")
> Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>

Patch applied as nonurgent fix.
Thanks!

Yours,
Linus Walleij
