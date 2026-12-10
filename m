Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910518;
	b=elRVvsM6RDRdHd0iuu3xKQ3Ut3btMpPz/wmxSJx0qLOBcdl5tP+3YJWuPWqMwx2vl5O9
	 B36UDcLe4nUFCKQmu1IX/UUi6OXWBvoJ2Sf0aeD5wAK1cNA9IdBIvUW5BPFJ+/UiEStQy
	 iW86AGARtU6iAn4tsHkKAwk4JlZBng2JeDYbZgNJA4hQqyOcJTdezNcDU+hEPQz3n2fGp
	 2RcTNhgJmahnjdcztE7z4mYiu9MeE3X7U3f56XypiOaCXIEHc4tjWYQyZO7t4l+JQOFP2
	 k5g4yHvbL9yHbSp6lPZI8yszdKDB+SyPaeVgh9AXVsvybV0QQA3K1uwGlMm+xNF9vvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910518;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8AyYUb4yqX/I6w76+pTeKhBB7wSSDUadbEEL1eIQqtk=;
	b=fF1FkKLyDaJu7ScJhbJIlOm/LKbpxElm1iyfxpAuFHli0EHR45I2wuChraZRH7si92xG
	 NDNoDpMHwfwXATYtDDn9IjKU+GWCpyz9emIBqW7FeCDGupetTi2t5UqTx7C/SoQLS1JfG
	 cNilRkDL+Q1FoD1zwPgyJ+dB+OGorcvUqpPW2I3XSyFejO4NZYtZKCyOWwHyS1yZkNVCF
	 B60iAr3FdtEGBlflUTwHth6YiE8CP12afE0zuMufxZxM87netiZrIivFMKv6o6VshkeJP
	 LOTwEkcFtTC9ZaXoA7bQ8doY90eAt3RrJKK1Tjqs+GeaA8+Ij417lHf4kTsL/skT7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6NZ4ye6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA43606A32D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6NZ4ye6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 532531F00A04
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910518;
	bh=8AyYUb4yqX/I6w76+pTeKhBB7wSSDUadbEEL1eIQqtk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D6NZ4ye6k9Sy/VlvjVsq6P0uXVs1b/P5OT8TSYBU+QrtLRGfUQWc1WeaPqaELyr3j
	 tC+8H+s/YTw4nTcsniH5eyQ/CnWInZC9sCqIGPPBIlakBFCkMsQ4x6bz/H6sBzpyni
	 brJn5lLCzIQa6+eJPI3XBaEnlWaZz3KeXnILl4ivXzAS0A5K6a9PL2fattmbmyimaP
	 BvL1/jJ9LOtgaCuGqfaGbCd7tklndYlxnH32///7pzOwGM1GWtbXH6l0+cxn4oKpV3
	 ABayR8szSctj53XoZnUdeY7zW+Ir66DVDgiGhnovpDWHGNqQVJum0rNmnSRFAayoCg
	 saUI5ckfN2/8w==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso541114e87.2
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:48:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFrbUjKDGfdjEIYWHnAGpcLQI5ok9/TpDmhlNwiUc29NDy1qScxJZldscpKcpvqk0CSAu82V+yRZocU@vger.kernel.org
X-Gm-Message-State: AB4q+uGTI1SJUpVKZVdxsWqx75ruv1R+CVxJKGHVS2pL0p3MUzto9Xwj
	v98vxIi3j9ca5N7K8Wu4tGrleHnvcnp8T41dZ/araXlL3XQ2ITHxIvK73HssSAx+bC0wnXHJb/n
	RQffa4kgCJOTXn9P5nz3I98nc2axbzIY=
X-Received: by 2002:a05:6512:3054:b0:5c1:488e:a069 with SMTP id
 2adb3069b0e04-5c3b4b31822mr1803274e87.13.1796910517148; Thu, 10 Dec 2026
 05:48:37 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796203691.git.lee@kernel.org> <f9d705abea198f76ecff99e40577e7de5a984f1f.1796203691.git.lee@kernel.org>
 <c2218c6b4470ef6933bf674f66d72eaa370f7cf3.camel@foss.st.com>
In-Reply-To: <c2218c6b4470ef6933bf674f66d72eaa370f7cf3.camel@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:48:24 +0100
X-Gmail-Original-Message-ID: <CAD++jL=X-CoY8YRSTFios76mA6uWq6CjKT6ngptgoCGhzhpfMQ@mail.gmail.com>
X-Gm-Features: Aa3M54rZyGSGOnddimarLUkv481mtT67jtAsTc2_WBRXqXWXcR6ZyJqrDF-EjlE
Message-ID: <CAD++jL=X-CoY8YRSTFios76mA6uWq6CjKT6ngptgoCGhzhpfMQ@mail.gmail.com>
Subject: Re: [PATCH 01/12] pinctrl: stm32: Validate npins against STM32_GPIO_PINS_PER_BANK
To: Antonio Borneo <antonio.borneo@foss.st.com>
Cc: Lee Jones <lee@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Ju Nan <junan76@163.com>, 
	Fabien Dessenne <fabien.dessenne@foss.st.com>, linux-gpio@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:14=E2=80=AFPM Antonio Borneo
<antonio.borneo@foss.st.com> wrote:

> I agree, this change fixes the case of incorrect values for the DT proper=
ty
> "gpio-ranges", values not checked by 'make dtbs_check'.
>
> I thought we should trust the DT as correct, avoiding too many checks in =
the drivers.
> Is there any news I have missed?
> Or is this a special case, as it involves a potential out-of-bounds array=
 access?

Exactly, we mostly trust the schema checks, but we check
out-of-bounds in code as well because otherwise malformed
device trees can be used as an attack vector.

Yours,
Linus Walleij
