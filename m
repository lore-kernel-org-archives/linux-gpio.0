Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505337;
	b=tI/P24z1IO+V9qmbHX7u5hm/TJ3e+wIOksqyvqWC3SNgE/VWSWoZ//afJ7yuZCnFYpV9
	 wa5eYrnXWe5gHnIJSkCCi4FF3uS0jew5OV4nugxGjqAN8Ea9ndmUtkCN5b0xcabrNfTIw
	 fLVw8ODaVCnenC1D9i3kWdT9jLBZgI+Eat2odxmm+VpB1PHa+XEA+7S6h37jstxPbKBX4
	 57/PTlJpJCklIOg7LySCGOSBE3mpKylKXRpWWZSkIeDjOk8AKMbKOUltMCrJEc3D17ofQ
	 cH8wlLtfFpJ3F73DyPF6W2FGPJDgADYi3oyrsi+Jp4+FgJmhx7ZL3dbHAk+RNFj/LeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505337;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bYZIRF7hs9GUcp6neTdo1kcCx2hAOVo1yqWsdBMidVc=;
	b=M6T3s2iaaGKCPZCT8lOLF3XWPsXEe1FyrMFNsS0vldmCEvnsu1rMbmUgkXvUn0Hz3b+h
	 yNFXILIytJC/ldAJx7BuGdStcD/WMIecgADX7Srqmhou/h3EpW5vlE8pXSQhv9nI/SX+t
	 02QL6eUHe8kvQGqL8fN3tKAUiNgpjICp44Tpy6LMOKBxUF35ZZpZx1h3VojZ1d5A0U38/
	 BzDdMIMI8FBebiJn5lQdomuHeY2diFG6pu1N7gMRtIXEcZISgv3MN6WHlPDxsLRVROzo3
	 run5XMwpn4mqQW6gwHZ7L285wbnzMGn/3z7D9EJocAIvdFZ/yqcCHJ4I4zp9BB/NopA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OCIzXgoG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAE2606A31F
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 21:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OCIzXgoG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099021F00936
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 21:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505337;
	bh=bYZIRF7hs9GUcp6neTdo1kcCx2hAOVo1yqWsdBMidVc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OCIzXgoGzt6ZiBXu+7iPZjqvWBWjcra1o0w9U99sCcH0ljR1litfFmHyGCU+2RQbP
	 wsPDT+6d1YNJgIZCZfWZeg1vb9YUV1rWWf5yQJ+UO9d20kTrN7VFLu8Uh5SYAoBSYx
	 z0B3U62NwoM6cnDPUPgBLcqvuwJtEM9iTyIjm4kuivcZSx2BvFXBECQHcw3nsgGwjC
	 ODtiQGl3n+gxrNolp8fC7iSIQYIVcyzkbT8IZfj0tyUbbMA03bfGy+Rjefe7sm13ZM
	 uyZ7ZlmAXFNUvVt9BDy5ATyDoqOIeGE31XNFxH2ulh1njXygmtMxKrEaDoid6LBklv
	 DrBInKPRA6mHg==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso15387381fa.3
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 13:15:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHj2y3ZZwEICvv46FmdL8nyMQN6q7dEhgDIWe+tfuMuGOT+Mm17NyJVI/wu+WZe1i6fDa/rCusLyt3l@vger.kernel.org
X-Gm-Message-State: AB4q+uG03nrWZDM6iNrNSMl4zphV5C7mCLrhKxol1B8b+O8vOp3YnOjM
	kll74B84eCR1LbA1ALLnhV3+mxHFln48VijJl8WmPlJ04tOjavyy2kXjgBR22W8spfpQGkz8Wr1
	WBcqKkZqrlSC5MrLY6a3IYQi8nSFaUM0=
X-Received: by 2002:a05:6512:b9c:b0:5c3:23d0:6651 with SMTP id
 2adb3069b0e04-5c38616de49mr1395324e87.19.1796505335844; Sat, 05 Dec 2026
 13:15:35 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205031111.12306-1-rosenp@gmail.com> <20261205031111.12306-4-rosenp@gmail.com>
In-Reply-To: <20261205031111.12306-4-rosenp@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:15:23 +0100
X-Gmail-Original-Message-ID: <CAD++jLnTLepdxiikrLpZ3+a3Vvz6Xdug0+r8doVFsyXYkHFweg@mail.gmail.com>
X-Gm-Features: Aa3M54oePYeYu5a4KdPvjNc1WOjgJb5rPe8IF1DebiTdGPT7NtZXtupqHH6GLOc
Message-ID: <CAD++jLnTLepdxiikrLpZ3+a3Vvz6Xdug0+r8doVFsyXYkHFweg@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] gpio: mvebu: don't re-mask irqs unmasked during
 early resume
To: Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, Rob Herring <robh@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Ralph Sennhauser <ralph.sennhauser@gmail.com>, 
	Andrew Lunn <andrew@lunn.ch>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:11=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wrote=
:

> mvebu_gpio_resume() writes back the mask registers saved at suspend
> time, ANDed with the irqchip mask cache.  A line that was masked at
> suspend time and unmasked before mvebu_gpio_resume() runs, for example
> by enable_irq() in another driver's resume_noirq callback, is set in
> both the cache and the hardware, but not in the saved value.  The
> restore then masks it again behind genirq's back and its interrupts
> are lost.
>
> Include the current register value when restoring: keep a line
> unmasked if it was unmasked at suspend time or is unmasked now, and
> only while the cache still has it unmasked.  After a power loss the
> mask registers come back as zero, so this changes nothing there.
>
> Fixes: 02af7eac17bc ("gpio: mvebu: keep resume masks within the irqchip c=
ache")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
