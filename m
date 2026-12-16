Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410374;
	b=Wzti2LGA8Ux9+GTIzALrLx7U8Xp98k9qWNqDOFtWQmdMQN0sMRtngmiSgq0xQ+AGInKj
	 CYiiCkMdK7rueZvdgIx6OmD+Jzv2/9ujy+osAdz8qbcPViDK9aSSwcTfIBr0wdTlIcnf0
	 JYTf/o6g8h7W94rHsiHjK6xlPv6r5R6SjMzuK+LDMCzAIVllM0bHQRk/6TG4d9rsA6j5a
	 qGhmqXz+i3lYG4UhAnn2rptIgUySa+LxV2+eDVTTkY/LtKnCgSHed3Dct4pQng3k5VfHU
	 6GmwvauNbALDSdW+3bMUE9gPgECmaVna6z7eZ6ShG8VqmpKY7OzpCFEjCBSz+a+fsSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410374;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K3X1GJ96WFDV6R22tasxFv2ROIzykijDOEtBeAg0ksg=;
	b=oAPIqim6ivNB3nLz+rkRg7ntS5NMS3Aj8uxNFPFsJrknr9IRA4VSXqBzo1P/EJ+HfbGh
	 PgBN7T4b4mi5LsFYwU5KV2t/04c44LKKrTDGGe4d3pYqmgQ3OivbyUSiW+kg1t/YXCF4E
	 h0FEY6pYggMwcqdkZDCibFJZtXnJdMoWoqrHH74/y4CeDoFKXhhIzpNuEHObf6AZGCnk4
	 UTsksk8G8qryFZbCmPNMwiH8ECuO8gLdlJunqC9B30lBnLhGfvOZQ5zVUimz3lnuPkkLS
	 fMQnalMYVEc1Zs8JHgLQs1rIKEW7XnI1HfLFQwWFTbk0kPnUM6t5ULIhcWQ0DIT/hPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANs17sI0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F00606A32F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANs17sI0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6712D1F01562
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410374;
	bh=K3X1GJ96WFDV6R22tasxFv2ROIzykijDOEtBeAg0ksg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ANs17sI0hkkau+huwfCAku3Mgmx2W8mTcNnl+59UJTeQw2//UuyAOc/KdosWpJpNQ
	 bItAeSCKICpbwrEDmNiYGJzxpwhsPMZu7BqLF5YvBSehIbt14XXzaGJvfmL6EoQV/6
	 ySi9q4pE1mmQT5F1Lj4qP+GcOkEVzNNkleZoIpPwnZliXsvd11TQm0tfarTUfI6ppz
	 qirglJ0dyUqBVwIQMNeNKAJ5TmfEh8ewu9e6lmiJLGOLQqjVx5hApOPcPTsBI8vzKa
	 usSFDWo9TZPgw2asf/Tub8InXKwo3MT3ska0R0hHHvdki7+K8zhQ44324QRPL0+rXn
	 HfDJyt6ToBUJw==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso1156400e87.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 00:39:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFasXzsZCqkpEhZaq9mpCq1Lu2aHDrcnvUKuHcOrIBIIqD6GtshiL4+3IaHr9yRMxtZppxzis8bvS5p@vger.kernel.org
X-Gm-Message-State: AB4q+uGtvyVoNDNNfUXleQfJzoxZ3+9Xb632IKlLJDftC37ffLEJWHv1
	IH+FSm7NLqAozTQjwf6dbafqGAZRIVkdQJ5W4WMJoCHn6v2ZN/hsmRaYayUstEFUGPtZlj9863k
	W9bIbUInfWEzYrVdpH7rTf2cGF7ocHhg=
X-Received: by 2002:a05:6512:b92:b0:5c3:a4f0:a71f with SMTP id
 2adb3069b0e04-5c54dbc58b1mr387007e87.9.1797410373234; Wed, 16 Dec 2026
 00:39:33 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214093925.367529-1-mwalle@kernel.org> <20261214093925.367529-4-mwalle@kernel.org>
 <sashiko-outbox-268232@kernel.org>
In-Reply-To: <sashiko-outbox-268232@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:39:20 +0100
X-Gmail-Original-Message-ID: <CAD++jLkUN34ObJ=DhF1gbpaG3xt3qOZtx8PtyJrG1u08p3R=Og@mail.gmail.com>
X-Gm-Features: Aa3M54oxKARIk5F67hj0CKbhkaOU9ZP4MMNFRswkQ9lprmlhKnr_QTtJEC0aZ0k
Message-ID: <CAD++jLkUN34ObJ=DhF1gbpaG3xt3qOZtx8PtyJrG1u08p3R=Og@mail.gmail.com>
Subject: Re: [PATCH v4 03/14] gpio: regmap: add callbacks to handle IRQ domains
To: sashiko-reviews@lists.linux.dev
Cc: Michael Walle <mwalle@kernel.org>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Michael,

On Mon, Dec 14, 2026 at 10:54=E2=80=AFAM <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] gpio: regmap: UAF of gpio_device in remove_irq_domain()
>   teardown order
(...)
> CPU0                            CPU1
> gpio_regmap_unregister()
>   gpiochip_remove()
>     gpiochip_irqchip_remove()
>       (external domain kept)
>     gpio_device_put(gdev)
>       gpiodev_release()
>         kfree(gdev)
>                                 request_irq()
>                                   gpio_regmap_reqres_irq()
>                                     gpiochip_reqres_irq()
>                                       gc->gpiodev->owner  <-- use-after-f=
ree
>   gpio->remove_irq_domain()

I suppose this is how Sashiko tell us about all data races so we no
longer need to rewrite the kernel in Rust, we have Sashiko as
borrow checker instead.

I guess look into it...

Yours,
Linus Walleij
