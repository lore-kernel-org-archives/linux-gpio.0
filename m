Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408133;
	b=1fpcAMAfjmehWM3IaytDLlFU0Fitmw3I+F82ezC2PX6+f160gTS4rBOoIqba9Nm670+8
	 hzCKAUwKtGgCAzf0yWUzBcOpBs3F3VdC0fpT5sKy3hhfJQ+0nIyp617d4GE74d5B20V/z
	 1yeoOVTOVVmd9fRvWpYtD2DufiF7NCS5KBU1XMPHESkjcrDfowjsLiN8zvXiu0IU/bR4f
	 xpCOJ5lHuw5VoZcOS0Kw4E2/ZysS/mn/N0KFb2V/NOGX5VvQyNcEBPUlnVYLFREVdZsAi
	 lskRJvLiBX9QcnHZ+dMTqvS7AWmizuHA873AqQCdfgmmVCIf0od0pGZZmiGVdZfJbxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408133;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QOhdPZCTP57haJpLBpiAXQwSppjEgy4zzMLzeOGT7wo=;
	b=x3n00apSRTbjaHfVyBwmk9BP2Rsz/a3140ZkkxKgd9TpQCY6xOVa2TF+Lf4gD01njcIz
	 uaPrinFEB4GT8HdXBNf3bfU1mBn/y6tcGpRx5EbHGi4IcuuhSbhRjz8ZMtSO3QK5PcrzI
	 tQdo5wl0S1hpg3yTFOvmwm28wGT7ZfdlQcYyqwF8uLFJNWqXWTtIRyxEBEKmBcjyNz0x1
	 dtjylWgz9lYPIcSUV4qWer1clNnCPKgS2RQ9AI2BTD2jhCq9hxIpzAwSwHXEUt/AKNA4M
	 eJXqyCc/arVgz5eUy4lmrdyby9nET5TUj1ecsvfUBfNnRLV3VEgMHZMXI/uIWIAt2NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E09lAsYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC74606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E09lAsYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8691F00936
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408133;
	bh=QOhdPZCTP57haJpLBpiAXQwSppjEgy4zzMLzeOGT7wo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=E09lAsYQDdRBykdP6+h3PBo4beFxu7jnBu9l4wZCVsepSOPI5A3ZIeWAAhU3UGQ7f
	 VdQ9K408dbUIs0mGXPbUDkD88RqazZncxR0i6IGKy60eV+qbPYWQRM0iDio7G5z9xY
	 aZruihWV69GkwlBvpwbgIV7wT4v9nWHck547FJJAhwPX5Nzro5sPJZ3GoR+WTIJ03Y
	 N/Oz/0NcUSIZyfkoKZuTncgjtfKjl39TqOYvkWDhHDGWcBdCFCEFiQL1HxC1EANoVq
	 noSDP1pmtKCdqNFDv1Gjd+Tr9lPBlvVKvsogOkcDRWhHNzyjEoERUSzedHtpaxVqMU
	 A+eNRfe5F+uew==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso16201671fa.2
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 00:02:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHHxGXT1Bn+tEaHobufzDp2AsUpyIoGScCYBe1Vd9zEDHHpSnqWP74OukrkGo8l44O/uRSeXXlSrFoQ@vger.kernel.org
X-Gm-Message-State: AB4q+uG9cwbeVZRwrg4DP8bEhEkrX+idrnqWyjdubQdnqw+/XJo2wnam
	bVuz2dQiq9W0qxj4RDIF2b5e4nL2qljjS55dRuRElvmYnDhEZTi8cTHJYlLTo1Gk15tmSprrwBs
	Cvzoi7P40RQFyHevKRvYkpvPnasugkK0=
X-Received: by 2002:a2e:bc05:0:b0:3ae:854f:d042 with SMTP id
 38308e7fff4ca-3ba076e9b64mr3921631fa.12.1797408129848; Wed, 16 Dec 2026
 00:02:09 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212054622.22107-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261212054622.22107-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:01:56 +0100
X-Gmail-Original-Message-ID: <CAD++jLk2juHnq3SziqwrPVQ7VNsHnDw-VmTMQq0PZ9KGmdoAig@mail.gmail.com>
X-Gm-Features: Aa3M54qMBZopRXboqdTzm9_GZK-7yeReFRBCudSDQoDSMcJvPhMztbkuS6jQXGk
Message-ID: <CAD++jLk2juHnq3SziqwrPVQ7VNsHnDw-VmTMQq0PZ9KGmdoAig@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: microchip-sgpio: Use raw locking for IRQ context
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Steen Hegelund <Steen.Hegelund@microchip.com>, 
	Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev, 
	Colin Foster <colin.foster@in-advantage.com>, Michael Walle <michael@walle.cc>, baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 6:46=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The SGPIO IRQ chip callbacks run in genirq atomic context, and the
> chained parent handler runs in hardirq context.  sgpio_readl(),
> sgpio_writel() and sgpio_clrsetbits() access the MMIO regmap from those
> paths.
>
> On PREEMPT_RT the default regmap spinlock_t is sleeping, so set
> .use_raw_spinlock to use a raw spinlock instead.  The MMIO bus uses
> fast I/O and the protected sections only perform short register
> accesses.
>
> Also convert priv->lock to a raw spinlock; microchip_sgpio_irq_settype()
> holds it across the IRQ register updates in atomic context.
>
> Fixes: 2afbbab45c26 ("pinctrl: microchip-sgpio: update to support regmap"=
)
> Fixes: 7996c5f5ec7a ("pinctrl: microchip-sgpio: lock RMW access")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Makes sense, patch applied.

Yours,
Linus Walleij
