Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408537;
	b=dvpURhwFQNZUsc37ceHZwg667wsAXifQH+hWpLUFYPDoqdZaMjotQh2dLTohPU8LWgwy
	 mpKfplh39I6JhQx8cZedaiJAOiFd+ivfjZ+AhMD+oUegzo4u3XfoGCkj7LHf776CN08m/
	 J2QqDWQkIKF/OjPhe1tGGy6yqZrlBUIOwdyysXcrsEbL3R4VEth38/V/heEsv6p/0iJL7
	 kcCWo5I4QSgIagLGx1EmX3K02neOrmhfDabbuS6Gupfclstfml/77GJbmAHlL2hAMZ1qT
	 3HYPhR2mHMAJNS4nq95NjKXBG4wi7XUMV3t8/DGOlBmWSmtTgX8M3riMgBQKbHmqTWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408537;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=UJTxzeEUgRurrMCMJOXBS8BfBfp1erz796HpklDpO3k=;
	b=fLpLQIkBi2wtngrSAsJ+KTOIHqeGsw1Tj7AzYKejL0ud//mBxe9gM96ynYXm0mlPk+38
	 n9mUIRpuPuJNBaYSzCnIasJgvTpq5AYeSlUaox//XUC4Mp91Mk45csH+2QeYu0ZcKVvTC
	 bpnqPQanJGiu6HAJ7mI7KxTMtXM2s3NMrQETvRwl/lL5GPxkITMccm3NR/mdYMyH7/kVR
	 zWt1FmDVrPFHvd6H1kXCSBByq8W0apSqCorWeCP8105lDb42l21ars5SvE92C73AsnDJZ
	 RdOYB008z8PkCMWFZSZ+5vOcZtBpZFYBQiE1i/uxNcm8pUEQandnplVLaNIsbCSi/Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UERR13Eg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69281606A320
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UERR13Eg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A62B1F01562
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408537;
	bh=UJTxzeEUgRurrMCMJOXBS8BfBfp1erz796HpklDpO3k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UERR13Eg36dq9T1zBN/4EtF+ESmKj+yWedw6geoc9zpSgXpfaNbFn8qztFiAxLliV
	 rfUGw9maZ1DQiT0MgA6/wZiWVdHN3ISb/JQzZ+rSL47uE/ErlzabWUigOuQPINCYXl
	 iWxCbelHiAL/89bR7b+WUUBwd5JzJZGEsdqvgYiOPBh0B6NuxcD8BxQf6bJgknxUXF
	 w8QNU91Z0x845PcCFfKO4J0KKc9F/zGP+GFPeTR/hAJnkI0UjkjireXa2BD05sNjzw
	 jyi1mKxZbxpzEpFKz4LjiCbBP2ErZ505i1fMb/qJlfn9U+03N5AO3nMfJpQw3Fe6Sd
	 DdAof6YWdUHkQ==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b035644debso16810161fa.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 00:08:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGarKMGW01Nif7Se7Z36/SyQBXyYNM5hE/2j4D0sWzhcpkdnEH9wfobBJx8Hc96/szOqD+RnH8/CWuj@vger.kernel.org
X-Gm-Message-State: AB4q+uGmPU5WAo+0NHkCfa1tHw5H4n1BDFqQwKRyJFn7g4SyuuYYA1Bo
	R49unJ2EQko2clftL3F/a6F7RjVaJGQbwiPPlHppwZJa/6o3Yt9e1MtSNiKKv/In04+1IwO1xjP
	8ESwWUjB/6U8YxJWvLyVm+BsJVg6X5dk=
X-Received: by 2002:a05:651c:a202:10b0:3b0:3eee:1f41 with SMTP id
 38308e7fff4ca-3b9ca2c9ec9mr3982591fa.28.1797408535843; Wed, 16 Dec 2026
 00:08:55 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:08:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLmMaEXhRKSC9qkSE6OptBDFAyjmT7xos-dRz4cuDYwpZQ@mail.gmail.com>
X-Gm-Features: Aa3M54pL6eaJCYmDtoL3ogBY34MLS25pLj00WAprzhkWqFgf2gBkhvi_zWsx0Z4
Message-ID: <CAD++jLmMaEXhRKSC9qkSE6OptBDFAyjmT7xos-dRz4cuDYwpZQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/9] pinctrl: Fix firmware node reference count underflows
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Support Opensource <support.opensource@diasemi.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Laxman Dewangan <ldewangan@nvidia.com>, 
	Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
	Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
	Herve Codina <herve.codina@bootlin.com>, Christophe Leroy <chleroy@kernel.org>, 
	David Rhodes <david.rhodes@cirrus.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
	Nikita Shubin <nikita.shubin@maquefel.me>, Bartosz Golaszewski <brgl@kernel.org>, 
	Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org, 
	patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

oh there is a v3.

I ditched v2 and applied v3 instead.

Yours,
Linus Walleij
