Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907652;
	b=MDApEd3RI7QZYohc80lshgPU8PcPM+p5DgjoqRjIlossOtnvba91ZzLcPD7APXuhZsjF
	 zHeUkVLax5VULm1PrafSPHKBPAzZFkJiR9tCdNVO9/FWLhtl/4LpfBB+gJri3zHArDmrT
	 N3GqKUpsXGoU1qIx0koC+I2ZwzDrtB1xYdTU0E3NblWDqsn97S9Ikg5fhGuQcZprQ7/Xf
	 zybgWIFoePfUEVRPl/dagOyykikw4Vfnnu5r55+PRBY4OxvKf+V+mPXkJuxX6ynlnmkWH
	 JU+ZeWElDg3zQ1V5BVE/seAlV5eBrUMFzr+Mp+zJ4a2R+6qt4y55FMldw9Ric5rzzdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907652;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vtNSMhUq38aYrLOhcEwyBwhb7iRNoIotGAqQDWhMR+M=;
	b=G+prPRxMS2lXAJuplMAQ6qR3kalmUvEv3GpWmzzAZt1+doAvoWjIDnXO1g8I4MvVUZag
	 19+67FV3f+TRa1CBfPj0+zXhhKiYt5pkJoe8jAxvLtlyISVMsb8fQT6YCQ7mAXrkgR6I5
	 azbRdzYvP7zPPdA3KgC6u573/gyv0GSB2LzLg7mfDaTGXxLYOamjN03aHf2IzJsJLuNpo
	 MTk7VQslWbPV26k6uoaoVqj50dpOPDqS+GHTA9x7hlk0Nit5CXkmhQ/CVV5h93V6a5100
	 snXuQeWY7S9i1QEgk8sxzqZIio8dqVfbq0IySPBjpWKsqnQM+X5LvWnoPTdsfrUuXDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCoucLs0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0A4606A33B
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCoucLs0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F53A1F00A1F
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907652;
	bh=vtNSMhUq38aYrLOhcEwyBwhb7iRNoIotGAqQDWhMR+M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KCoucLs0FxCgMcoWWyQkaaJZsdQ6l0PK20PKfPUo3MRaqpngRJpuG5trXiXTxzhis
	 Uk0N6epPDki8QTAfkvnCBZn5lQ0qDn+UbhR8OTSxfJ7ow/KD9FpwpXRpJck1PQJSfQ
	 Sw5mmLpE8M+H/I0wlw4MS2ksBAz7IFcQcH8wDPe3h6ihx8RAnBQo1nMAM6r5fb5s62
	 +6eBlTEn1gKXxKZs/tSsHusRtaxaXqEuaJN4ifnC+4dJBs8WUG5ZmYYz4zG/aGmpFJ
	 +BqOgcsXOTHex6ar6786a9qN3V0zJkPpp7QRWQQoin16ONJ785HJ4lPzV8YzrRyvAO
	 Kih0otMse6Mkw==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so5258811fa.2
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:00:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFvxbWijvbDn1NuT1eOox+4Yu/Wd6C1B0TzMHzLKZVz4+55uLN3gjQYgvaEjR8rs5WeMaakYgtXJPyc@vger.kernel.org
X-Gm-Message-State: AB4q+uHzvZOOlAkKTWrQN4RZN3/irLAEvkmo6qR4k1SXBemc8Oqq9V4d
	vUaZxTpiUjpqZE/6zyDvWPgowqldC2+4Bp/OEqWZnLN/RybLL24555xxQ5cdZ8S/bk2rYau5FQu
	CC5sObEz4TW4LpObWmcHhXf82pJ8fxkU=
X-Received: by 2002:a05:6512:2207:b0:5c3:a01a:ef7 with SMTP id
 2adb3069b0e04-5c3b4bc61b1mr1484089e87.49.1796907650840; Thu, 10 Dec 2026
 05:00:50 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201113351.342509-1-a.s.protopopov@gmail.com>
In-Reply-To: <20261201113351.342509-1-a.s.protopopov@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:00:38 +0100
X-Gmail-Original-Message-ID: <CAD++jLmdWeE3WG1tVWQPp5xLg9p9CYsktT4LTdbyr6YkPD-xrw@mail.gmail.com>
X-Gm-Features: Aa3M54phuIBYz3Xhrwm9_hfdSWig_U0dJgk7ZpHgbVavikvUrz0AqJe6KfNsTv4
Message-ID: <CAD++jLmdWeE3WG1tVWQPp5xLg9p9CYsktT4LTdbyr6YkPD-xrw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rockchip: Check the error of the pmu syscon lookup
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Ye Zhang <ye.zhang@rock-chips.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:22=E2=80=AFPM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:

> The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> only when the property is missing (-ENODEV). On other errors it
> returns an error pointer. Before commit dbd2317d7b9f ("pinctrl:
> rockchip: Add rk3506 pinctrl support") the probe returned the error
> of the "rockchip,pmu" lookup. Now it stores the error pointer in
> info->regmap_pmu. The pin configuration code then uses an error
> pointer as a regmap, which leads to an oops.
>
> The lookup may fail with a correct device tree too: it returns
> -EPROBE_DEFER when the hwspinlock of the syscon or the driver which
> registers its regmap is not probed yet. Return the error from the
> probe, so that it is retried.
>
> Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> Suggested-by: Bjorn Helgaas <bhelgaas@google.com>
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>

Patch applied with some fuzzing.

Yours,
Linus Walleij
