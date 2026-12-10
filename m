Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908279;
	b=qmdg2t/qDYPddGLmew3u4c84B3GfM3ktUQFmxkfpUem5HlqM0PWeurPn2MDnWX4GVKci
	 NjpWtHcp6psN6D84m1cpp7GldYmHeMtrBw5zmfgRUaxi1j2M0muJF9AojJUqaSfut2xBB
	 hwiXsCv7rTtgnP6RijH9T5unYIyHoiaaH0CR9e+q7Voss0ZFnzKMA6srx4zw3Hdpp3cqB
	 dmjt/RTPPZttsuwKa+DBviiKzvhRuaKiMfJU/yWMXvwhR0vXp3lUqmzfzTpxJMr/wzu0x
	 Nm6wVFjNpNZli9AKYU25lbqvo9trqB8fwPQSkHTAWMxHy+1nSI45MxkCfXaOK5UYa1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908279;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wI+KDn80Xc9ZeJvO3hAAFLm1WyoBIF8PZw8vspO3t+w=;
	b=T1EvdlwWA3VHkK3SH/cIkxSgaMzayxsDeifbZZPKznpeFxH7KH/Hfx+txfCSelNfmCsq
	 7sYfkvqTMBDrxg2w2ZPA9oWxTtcpFXI1P2Z0N1g/aSTTtUWh5JOoHUmrTouRhDwVhAByT
	 JOyUPLT66zLOMimqnWmKf87nV4v2++dS4bQSuIDCtguFL2A5ay5sQQfLvVq6TU0XCjYU+
	 KTVXtwC8OrLje/L41LFy7gd7oZDEG83BotZypRYfFmK6mZUCeIK4HMwBk09j1fwq8aw5C
	 Ra+0mNWIuTxVLPS6kXa8d3o9psRDtey6c9yVfBsfU5Muu1+6Qj5kZmfng59UtWSU+0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzYqLqWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B424606A33E
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzYqLqWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE7DD1F00936
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908279;
	bh=wI+KDn80Xc9ZeJvO3hAAFLm1WyoBIF8PZw8vspO3t+w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FzYqLqWWXSJ9zW01f4UGJTXCQzOZGB/hpKaNUHcxuFrjD7Ld5z7cCJEPoNFFlRqta
	 6skFlrjaXKMlrxyHGQ6zjE3nUx/pO2pbLb0obUGiY/Co82IWpC40t8yHXKT77excx9
	 UNU/nOHDXoc6e6QVf79QzNpUF21Sbq+sR+si+qqlHIQ8hb90rEKDikMrSW0PpoiNQN
	 6SN3y/hOb/XFizvMAToFDWTEK2a6+VNLKCQIaMhCg79IfWp4a4uYYOQnXMcJqlznbi
	 wW8+S4e2z6YDiurSqRt/nmNyA4kB+pk+qD0CoWPw9I29fQW7a6q6po+GkI/y3PwqCT
	 X0A6dSp32SWlA==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a4128725so1635914e87.3
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:11:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEzSZLwI+44FyL3kHWFxvAzgITkjhKNc/geuuIVgHzbwdVg9V5OrK/eZZvYFmA/iVdBubglujT/Soai@vger.kernel.org
X-Gm-Message-State: AB4q+uE3UY1fygk9Uow8rALwHM659jF/uA5QW+aP3XZiydzIT7yNnI45
	knQwtWaadOfRHh7cKZoDapIV+Ib/LZfLhNibkp3athDNLoWYC8ZybH4ySN0TKShz0C3BplQePOO
	aTOTpMl/knzzrjRSq/12MfTfYl4Pg7UM=
X-Received: by 2002:a05:6512:308e:b0:5c3:3b2f:dc6c with SMTP id
 2adb3069b0e04-5c3b4b33d69mr1721221e87.16.1796908277776; Thu, 10 Dec 2026
 05:11:17 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:11:06 +0100
X-Gmail-Original-Message-ID: <CAD++jLnrzzQrZ-7gNKwnWk8ZxG99Bw8u7+1MzN4miCc_j21qVA@mail.gmail.com>
X-Gm-Features: Aa3M54rKylDFKWp7pR8my9LGaXqycB0-8QD-L7E199g-2EOyYqd_q844mCyzsW8
Message-ID: <CAD++jLnrzzQrZ-7gNKwnWk8ZxG99Bw8u7+1MzN4miCc_j21qVA@mail.gmail.com>
Subject: Re: [PATCH 0/4] pinctrl: mediatek: Add pin configuration and EINT
 support for MT6797
To: bengris32@protonmail.ch
Cc: Sean Wang <sean.wang@kernel.org>, Yassine Oudjana <y.oudjana@protonmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Andy Teng <andy.teng@mediatek.com>, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:47=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:

> This patch series completes the original MT6797 pinctrl driver submitted
> back in 2018 from Linaro [1] by adding full support for pin configuration=
:
> pull, drive strength, input enable, Schmitt trigger and slew rate, along
> with External Interrupt (EINT) support.
>
> Existing DTs that do not provide the "eint" register base and interrupts
> are handled by Lee Jones' recently applied Paris fixes [2] [3].
>
> The associated device tree updates (adding EINT registers and interrupt)
> will be submitted in a later series that includes many fixups for the
> existing MT6797 device tree.
>
> This series has been tested on a 96boards Helio X20 development board.
>
> Link: https://lore.kernel.org/linux-mediatek/20181107174844.5381-1-maniva=
nnan.sadhasivam@linaro.org [1]
> Link: https://lore.kernel.org/linux-mediatek/20261119204748.2558209-6-lee=
@kernel.org [2]
> Link: https://lore.kernel.org/linux-mediatek/20261119204748.2558209-5-lee=
@kernel.org [3]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

Proper ACKs and Tested-by arrived so patches applied.

Thanks Ben!

Yours,
Linus Walleij
