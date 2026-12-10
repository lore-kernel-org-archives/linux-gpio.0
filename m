Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938307;
	b=2ulvZpRS4/cTH4GbPgQHlDucQe5/5GYInfZRuoM6k9XwnW4qg0jqTIZnZ/aeMrsKBEzj
	 /K2bfeja5FkvVVTzreNssSZds/160qvY7BkTqzTqOL9lQ8q8qQu9VlbHKDRI5Kth43wEM
	 N33s5mxfWynaL8KkXVFi/iZD2BIlof1iDLlnfU3vTY5WbzLMEXFFSMAoJJPI+nvmLqpe/
	 3fet/ZLdr6XEn283Nn3zfFxEkje9YLJznf2F/B/I8BVlIkdnbfgV6D+2GomkX5vXMzk0+
	 pY9q2p+kL5OMC6U4PrO1rcfUZHf1djP2B/3+NAPV0RLMSoqdbJdh+dnwj6OJF6cDbsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938307;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cjWRh5O+Itv0AptSlalVrORmKnD6vTnup14CID7sDLY=;
	b=YRoju3JB/ABSKUFw+Ge+AWNXEzRg7B3T6hTNUyMsM9q+ToH0EXufIkT9YYANjX+f2gbM
	 KMoinWsmnlCW5ZfRWBqMSX3vLMAu9q5VgLEJ+9gvLLI9HZEluwACdvtEm/GPP5y0ghUnD
	 z6J3mbtJbMi5ed4QDDv9njQhncrv3zGm7BCHMwMn0i+muL74HpH2GboDq4jw2Wd2NHLnD
	 mcWoJGdY3EBur+RkaabEiyOJlPP3sQSMmWR4BBQ+thUkAtBs7V/2TNjPYhxsttHoXPnsB
	 S0Qvf+gLsP6jqpw5XJ+jjnuepQ5o8X4kIcXtiSRo9HVAA30V4NTMtyuAFlbYmV+jsjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8wV7XKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8F9606A32E
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 21:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8wV7XKp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29DEC1F00A17
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 21:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938307;
	bh=cjWRh5O+Itv0AptSlalVrORmKnD6vTnup14CID7sDLY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=b8wV7XKpQWVK7ye3Hg1APMclkefjgxt/OJB9eABxSzDM1yxQZ5wCBw/IaqMVPcNZs
	 6UiSNl48IrIZ80JDfbML2e2zlr9DYVzaJvFLbMbIWSetCZWtbQwqPHlt5qOvKwXlO0
	 pV6WvqFmqNDDAaKHeAi4z+pEJ0Y9FABGky/4tosDtAdZC+GrIQ+P40p937bQTzRzH7
	 jLUgIKICpbQ0xlaaHMJ/OgcNWbBCssnio87Ih+YxZaNTwHYF10zywdEIZJ/4VdNIKg
	 TRFR0C0lVeU6yYd7dVl670Ar6kACWwaiYkAIFN8jxS69oBmEAj5z8YdN7In9W8p5U+
	 YOy1PnpWjn+ow==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so2868791fa.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:31:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEXrGJTlO4PR/pMzrtHH0VoSH/hymDRv0eh6AQGp+bADen910cHd+5Mi1GwB7Y89SIrqVNxWJ1jvwlL@vger.kernel.org
X-Gm-Message-State: AB4q+uHrNI4uMWO6y+ajB3NeiCWIZNYIE5wH6vHsKMr8WfM0Zwlm9c5i
	oBmGhyLvNTa4qX5h+DpKSpXoc5FGvYhaiUs1g9OQVCUYZlS5JvCk1jS2hN/6l3Li9MdpJo8E4RE
	6D5fRNUWwEbUNQXce+yNcnj/tRLtoYDQ=
X-Received: by 2002:a05:6512:6d3:b0:5c1:5995:2bf9 with SMTP id
 2adb3069b0e04-5c505534012mr116617e87.25.1796938305974; Thu, 10 Dec 2026
 13:31:45 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208143729.732005-1-lee@kernel.org> <20261208143729.732005-7-lee@kernel.org>
In-Reply-To: <20261208143729.732005-7-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:31:33 +0100
X-Gmail-Original-Message-ID: <CAD++jLkpatsYRE=CSf1Hz6LOiQb6WStC98b1nQmUMtWu-+Z0sg@mail.gmail.com>
X-Gm-Features: Aa3M54rtVnh22oxGtnFQHnSO3nTIAYE0vrIUSN371sBnLnQqn9nGKldJpFQLsPk
Message-ID: <CAD++jLkpatsYRE=CSf1Hz6LOiQb6WStC98b1nQmUMtWu-+Z0sg@mail.gmail.com>
Subject: Re: [PATCH v2 6/9] gpio: mlxbf2: Embed context save registers to
 prevent suspend NULL dereference
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Asmaa Mnebhi <asmaa@nvidia.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:38=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> struct mlxbf2_gpio_context declares csave_regs as a pointer that is
> never allocated during probe.  Both mlxbf2_gpio_suspend() and
> mlxbf2_gpio_resume() unconditionally dereference gs->csave_regs,
> causing a NULL pointer dereference on system suspend.
>
> Embed struct mlxbf2_gpio_context_save_regs directly inside struct
> mlxbf2_gpio_context.
>
> Fixes: bc0ae0e737f5 ("gpio: add driver for Mellanox BlueField 2 GPIO cont=
roller")
> Closes: https://sashiko.dev/#/bug/linux-a27fa304-ac63-43b1-94b8-0b30e7a2e=
1bc
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
