Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219681;
	b=D1yqUfkp6Hh7THCmvtXalJIdyJEiAYjXqsxMHXd9DTPUspz8f69byzLXxd9E7lcGKEfz
	 XQ2Gc16P98AFoeAE7jKVYPRdvwPJofmZ44GuuoYoKI/ThgxMe4PAqWEayIEZqRBKAplm/
	 5WN+I29l9ugjMhmd+DgRX4HvH3Nij/jDrViPoXRBppEbibRH+Ma9d0Q/kjJWZAY5T9IZh
	 g8/r9wJitlCpl730QN7rMWSgbmUuzBRRgMIKvjaJb5PqpCXNZG7k6XLSelxxbmT8lHPSu
	 0t2d13zsb2SViHohTSmbrQYyzgWB/+GjA3JtOQCLHGSNStefN577m5sC3SjRcR+gjZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219681;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Eyo0yw3K1mcSoEpW+gxJK8YAIfJls702b4PhtIZ9mIc=;
	b=LzvpauFlcyoJgHsxfe+tHm4Do5/BRt8R5nbSH0WDCFMYZy3oFJBLMJsJ6/4kRXQ322gt
	 s/2d/sBs4ddDcj/pXIxT74QOxLsdVHDw/kRc3vFnsFmnVLdOGPTqKQtBfVqoZJTFEAzml
	 TphXyUp8wjMgdv3khvUK6b3GkR92QuddqODsQD9sQMenLSPCj4r/cLOjuggLn1KsfhN4e
	 QENrGsV7FCwygfQvQ9VqCksxbo0kh0IsBCEZ/AmxIh4rdjzuwg2nwUwHuigzpB9a3DbtT
	 k1I+HycYQRiV+f08Y4SRD+r1wv2ko4hwsgWPx0VekbgWrXQehpDSaldaxTnCZc0nl0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Swa0Pv32;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0C5606A322
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 13:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Swa0Pv32
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF7BD1F0089F
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 13:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219680;
	bh=Eyo0yw3K1mcSoEpW+gxJK8YAIfJls702b4PhtIZ9mIc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Swa0Pv329kQznOCNhW7woC6Gw8vjCRkat9uKhQ+AkWGcveysqq7+0XA9ooThmaDJi
	 rlcBrBhKeUOghM3rCK9nADQ05gltoIqnNvQjmsD7sshu3qKxM1sDQdbAS/Y3cxPcbV
	 p1ZTYjCHMGO1G1aGRR8C5/jYPeLaD3u+LTgDLbLVXcPjZISUJjagAmH5OWVWB6yNQ+
	 GkRRfZPOSmGwmPRq7a31E4l8OguyaOq2rFngBpyObkm7uz9TB3h4ls+p3mKzOV76JG
	 wySUqsQzUQdeDnW8Pa/BBxxcBC/s7FhALrCTrtUaIX91/NBwzgFtFuK7Al4yLq8PR9
	 6EcupLZx5gqLw==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae2ab35d82so108547371fa.0
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 05:54:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE6sKUBCWkgnXly/wfpEa7JMaqRhsCYlJcBEJUVzwBGjAJn7YgtY/3O6WnoY6VySMsZyM/EVStgYXdj@vger.kernel.org
X-Gm-Message-State: APuU4Z/fj27G5RpQNNHwiebIx/w80L3Wf1MxL7qPLRYKpi3m+V8ccGg0
	cgC3nY4J4v9wypQFe263/c+CXDx/R+cmFNDBbkhjN682sUcT64hI7RLUapfSp45hFB3zOEUFCJQ
	kBjgJ4gORqzMD2J61dk2HGcBs6r+63D4=
X-Received: by 2002:a05:6512:1093:b0:5c0:46a:af07 with SMTP id
 2adb3069b0e04-5c1bc7dece9mr12181397e87.24.1796219679528; Wed, 02 Dec 2026
 05:54:39 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-clegoffic-pinctrl-scmi-gpio-v3-0-d61f039be008@baylibre.com>
In-Reply-To: <20261123-clegoffic-pinctrl-scmi-gpio-v3-0-d61f039be008@baylibre.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 2 Dec 2026 14:54:26 +0100
X-Gmail-Original-Message-ID: <CAD++jL=aUNbdTPhMsTAfnQDro6DFD0p+L1VNnEAe05UNM_p+pw@mail.gmail.com>
X-Gm-Features: Aa3M54q3QJCPj0HxgFb75L-ljTuTudwxeKIyTfgD9odIqCachdjRw7e0PfM9YQo
Message-ID: <CAD++jL=aUNbdTPhMsTAfnQDro6DFD0p+L1VNnEAe05UNM_p+pw@mail.gmail.com>
Subject: Re: [PATCH v3 00/10] pinctrl: scmi: fixes and GPIO function support
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, Cristian Marussi <cristian.marussi@arm.com>, 
	Peng Fan <peng.fan@nxp.com>, Oleksii Moisieiev <oleksii_moisieiev@epam.com>, 
	Andy Shevchenko <andy@kernel.org>, Dhruva Gole <d-gole@ti.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Geert Uytterhoeven <geert@linux-m68k.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

On Mon, Nov 23, 2026 at 4:21=E2=80=AFPM Cl=C3=A9ment Le Goffic
<clegoffic@baylibre.com> wrote:

> Cl=C3=A9ment Le Goffic (10):
>       pinctrl: scmi: report an off setting as not set
>       pinctrl: scmi: refuse an inexact drive strength in milliamperes

Those already applied.

>       firmware: arm_scmi: stop reading past PINCTRL_LIST_ASSOCIATIONS rep=
lies
>       firmware: arm_scmi: report the pin-only and GPIO flags of functions
(...)
>       firmware: arm_scmi: add an operation to set the function of a singl=
e pin

I pulled in these from Sudeep's branch.

>       pinctrl: scmi: give no groups to pin-only functions
(...)
>       pinctrl: scmi: mark the GPIO functions
>       pinctrl: scmi: report whether a function is GPIO
>       pinctrl: scmi: select the GPIO function on GPIO requests

Applied on top of Sudeep's branch.

>       pinctrl: scmi: convert the drive strength with MICRO / MILLI

I applied this for fixes, because otherwise conflicts ensue,
also it is small.

Yours,
Linus Walleij
