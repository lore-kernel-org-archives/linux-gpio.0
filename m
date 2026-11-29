Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994283;
	b=tFvoSa4jnX3n3b3xg7zMdNsCuYgQHVrxDUkjUdx6kDoKUrSRjI19q2BXX3i5PtXKFwOb
	 ufUQ4VAwx+iAY3qxOd0ydabGqeDsravwYpOm3f8ERRPr9Uc8AfXaLgDVTzwRxe+iWygQF
	 /5s9RKFR4usX1R/oprqFJB30a7y6MfjjiLHSRjIqJ2JbdZrdw7XYLHpbcVCXdD0GyV3H5
	 AiNaJ5N5sONFDKdnk8rqbL30yKx3T5d09HlYtmVEiEXyuruyWnV2cBdhj1iM6mqtme9Cw
	 ZzTKWTH0DFM7JiScSEmFlUR0ZU0zy6JpOnNqlhhYeczORknB7+GPlPiTc4qYb+qZNBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994283;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dlHotJUD1BuxkviXU0GXOQHb9fMG0fGOrEPzZa0uVxw=;
	b=GRup48+tDu9WAaeHZILbhIFjqLgZ0WTrgRTfcWChRO+plnmNjj80V02JaISxSnatZxAy
	 NYit+Q0aZNGdtS4sU2Rvy5X8eT5Im7S+PoSvbrxZjDbdsd96pPs4WIvLp4/ccJYT0uAzs
	 TzqbfIJLQ76l4QE5uJbJH+YmyEc6CqwwHSyh1N+VMNFLKpDOISsvl4yG/NP0mw7N3emlt
	 loWgPkcgNRi+MVyIs3ArgSwqDWD5jTCCh+fRMo6v+7TiQZvFKwBmyMin2oGF+12N/zIgN
	 BcYgtz7if062DFxPlvm4bgcfAad6IsdpuggqTNaEX1xMnfdMJcbhsL4qNIHPaGevrBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPSAz3RT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE77606A327
	for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 23:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPSAz3RT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29E7B1F0089A
	for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 23:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795994283;
	bh=dlHotJUD1BuxkviXU0GXOQHb9fMG0fGOrEPzZa0uVxw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fPSAz3RTSaqXbUy1rRJSrey2Gj5+CMRzsUnIrmXuj7xfrBorICXBG4qydO91GZpLn
	 mi75NSHa9h5+qK7Ncw0MtvsTNeVSLxeQVRlry/W9G0mealEmcqOoPHW1L1fCcMYluz
	 8XECSloF2F3euCMEvzzI7VgTnfdA4B+Iyytd479Gen9DK81uGkmAPvCtDGrXn3LI0N
	 X+XgYGsxda318QVRNDtXJNhibOkzK41AwuPOxsunBbZS+NgESrCDY0B6iEGwtlGDlf
	 DlNJ15ieWF8GUcFemMMmjpv29G4EH8Kp1V2AVoNeFaXZHwQPbmOcxro65xSsPLECZK
	 A13yTWeMHKWTg==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c26207ee6eso4921275e87.0
        for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 15:18:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGzxIEFadwSeDvbQNMr0VgJW6jiZN3M9rdHMQAsZJM+tmKFUjNe3ZU116u7wTmhM7pAZZeKE4SK0sCu@vger.kernel.org
X-Gm-Message-State: APuU4Z9o9UDqLo5DEwNpNKBD356OmMqX3R1tXLRHaB/tXUED1qXGb+rZ
	7gluUfFgu9K674apjHBWxVuBJGxYfTth146Q5c07VS6wfIDmJ31tf4LWvWlMcJt+3zAaVo0yn8g
	3xkFKmK7BEUjLvjJ59Jz6WIsn/5RXHiE=
X-Received: by 2002:a05:6512:b07:b0:5bf:b6e9:7d58 with SMTP id
 2adb3069b0e04-5c1bc8661e7mr9686081e87.46.1795994281944; Sun, 29 Nov 2026
 15:18:01 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117200423.19561-1-michael.zaidman@gmail.com>
 <20261117200423.19561-4-michael.zaidman@gmail.com> <sashiko-outbox-219595@kernel.org>
In-Reply-To: <sashiko-outbox-219595@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 00:17:47 +0100
X-Gmail-Original-Message-ID: <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com>
X-Gm-Features: Aa3M54qz1mngra0uNcc-mQYyYBW3kUOMJO6nQG3CwyflppUJI3j8eudRe7F7WDs
Message-ID: <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com>
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
To: sashiko-reviews@lists.linux.dev
Cc: Michael Zaidman <michael.zaidman@gmail.com>, linux-input@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, 
	dmitry.torokhov@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sashiko,

On Tue, Nov 17, 2026 at 9:24=E2=80=AFPM <sashiko-bot@kernel.org> wrote:

> This commit adds gpiochip support for the FT260 multifunctional pins,
> exposes pin function selection via sysfs, and tracks enabled GPIOs across
> UART modes.

And yet your LLM inference fails to see what kind of architectural
violation this is. And this should be [Severity: Critical]

> [Severity: Low]

Instead point out a nitpick!

I wonder if I can add something to review-prompts to make it
detect things like this better?

Yours,
Linus Walleij
