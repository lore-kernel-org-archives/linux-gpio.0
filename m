Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422739;
	b=2bdyUsX8AEec+rm7PzCXfWsDQWI+/Tw1pOCk1vsa0L/iCM2icWdscshIgopXMSmuCW4x
	 0W03NIp5VHJhngCfg5LS1jIR9esN2iz0cfvtiyRHymjA7sdHKJLyT+07TV9zHt9PQI+y5
	 3Hv315GXzeZaN6rFpfUD1dXDsAWax4qai9vZWzw8fhr5vQSppsTosbtpce9KyLORID9V8
	 SEE2tQF8UkKjWCHIpx/iDeb2Lyd6Oy2a7nchlrxmbtZGxYWl84BlpsbCZXcQ0V7TZVr4x
	 EPlwSOIqjViecLC7uReXIymkoi+zrwq47wgrpk/KIHVS+VTUTTv+R0jyDDIA4Bg9tyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422739;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=24xttA7p0wiQHl6U5BwPTmqms38dKbGMy5bA/Ecivg4=;
	b=L+SPJoJhyb8WGPQiG2UbqGclBb6KsU5FI9iUJ4+LrDBjabLJiiH1tHn5O3rW/D2+C60b
	 P2fyhZMvYuJVayQ3h+DIIKpm9oWvV9L/lEDR7zvWciMAIfBQEqllZbHsWTvkmE0EKIEIN
	 TNVnqzqd3ivznju4G7ZZkgF1QwsUu7n4dv2wrCYLg1NHnW6e8PubD5R49Dx4iU6OiBUmN
	 KN2cLmwWDPbdjaVnNpXETGZEYa6yYvKeSsBTAn8cxKyk+sUIiqQ0RQ/JspCm7k05cnd2/
	 u2lpbChNy990/5PSLBfuulXroTOLSE7se4l5+TcuEd7j4iOSbM+ex9YPhZRZZjHAcbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KezwGnep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAA3606A32F
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 22:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KezwGnep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B83831F00A10
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 22:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422738;
	bh=24xttA7p0wiQHl6U5BwPTmqms38dKbGMy5bA/Ecivg4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KezwGnepL3OyScoR1DNCfUCmt4Q2kIjr1K5roBv4yftuRCjy2DtGdTUyHzTLcjrFR
	 QKszJNcyjn1Il4Xou0H4G/S+bCkEo/FMxuhx1yQVWxdPgznaqlmXb/GJWPwzI23KyD
	 RG6OfFGepgGEmj+5EG54Ru4+caHKONyeni+EkCt/OZ+oKgj9YeU6QulapjENAaAi96
	 gWyAZ1RM6LTtIl51bfI+pSTvYCiGAovR3+SaSwN3rTURQAORqcNlZNHqGW7mCBAgQT
	 rL0UwaDfnH787OguIQPaqLayzM49vcVA2B8LBaSxzLRrgp+Ulrch8bdkQf//BvDCo9
	 5ObwWFIhFou1g==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so11831621fa.3
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 14:18:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFhqOuPGyKimF4WTW5+5nJXoD38dRXdwRYNQvCw+Vs8oovdDAcwj0FzQaGDGFPk/FYRJ3ZxEz0cZrtA@vger.kernel.org
X-Gm-Message-State: APuU4Z+HzhhF5NBLTrzj1pEhWQkMRjfxiOXdIuTUGEUVXXAc1tUlc7TF
	ckxVukhdgcmdq36aALdXz5j1RzcIfpYw5fWqub2kkVxxpFbBTLnMArT/ixTNL4wSusUEQ7DCSf7
	TRBQHBjIPWzsInSjJ4hdK+IrqEAZvuDk=
X-Received: by 2002:a05:6512:12c3:b0:5bf:d60a:5c60 with SMTP id
 2adb3069b0e04-5c3861aa496mr977613e87.55.1796422737538; Fri, 04 Dec 2026
 14:18:57 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127132550.1677771-1-mstrozek@opensource.cirrus.com>
In-Reply-To: <20261127132550.1677771-1-mstrozek@opensource.cirrus.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 23:18:44 +0100
X-Gmail-Original-Message-ID: <CAD++jL=EYazNWus8aRL7uCBdt4Kumh9H1FA_rhX+jQG95zBr8g@mail.gmail.com>
X-Gm-Features: Aa3M54psMdqfw0i6lMYK5-5DLtp_cISHHE-KfR4rVTrDOz-AVznbzaR0B7ro4aM
Message-ID: <CAD++jL=EYazNWus8aRL7uCBdt4Kumh9H1FA_rhX+jQG95zBr8g@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: cs42l43: Add GPIO controlled mic/spk mute LEDs
To: Maciej Strozek <mstrozek@opensource.cirrus.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Mika Westerberg <mika.westerberg@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, patches@opensource.cirrus.com, 
	linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Charles Keepax <ckeepax@opensource.cirrus.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 2:26=E2=80=AFPM Maciej Strozek
<mstrozek@opensource.cirrus.com> wrote:

> Add ability to use cs42l43's GPIOs to drive speaker and microphone mute
> LEDs. The LEDs must be described using
> 01fa-global-mute-led-(spk|mic)-mute-gpio ACPI property, which tells
> which of the 3 available cs42l43's GPIOs to use for the respective
> function.
>
> Signed-off-by: Maciej Strozek <mstrozek@opensource.cirrus.com>
> Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Patch applied!

Yours,
Linus Walleij
