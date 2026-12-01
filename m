Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132053;
	b=rysn1OLTFlfZZfiaJnINvClAFzqXe4E1ZzmTqVs67sjK9Ro1XXDXKJSw6BO7TN7VyC+M
	 4z5XsUinDdLhp8B7EHvqVH1qhd/PIVRquEWxP4IPt9Ckpgn5EecbS61SpYSDPlWP1WgaS
	 +rd/HJZUk6k4TtXleB5epkuBofahn4PzfRCnHFv5tLDadMjlR+i7IHynOxsUW5GIRD3O2
	 HVHAiB548TnoRm6m6yUyQZq1LW1DpcMsnrl6oZU/hvUfyLeQoVVVu48D0GXZZZHSnMjKm
	 O/5ybM30zAblCeGDqg2z7eBr2KDqpehUXGfOvFQe7yei5mOGOr3dexE4rIZkWlaeeUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132053;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+DbCLtEoW+A7j3M21hwTqXypN4NJMF/mh+QGwipJK6g=;
	b=lZoxkabO1GdUaW8FhCcGMO7u+4Tn9o0xfZ7p0Krowxtk8TOboJf9eQRNFpy98/Bf4rc6
	 dstXj89ayu9oIFDjIZGGBT76gwymB1wQ8E9JVoKp5MfnnAeaW4yssUdsL9AJXfcQLPaEZ
	 LwrWWVKPLfGjoS0/okmq4rOU4Tmq8QxE7B4S/rPyKVI83LoRqRAtjwVfgMC3J97NVyWaJ
	 D+w5bqeAbc7eaQaRYJFdqiFdsfAL7v8PUjnTM8H/z/QLXZSeiYj0QxkPmmEOjaIJfXqij
	 HAO4egdpXuaY3XDwsDiA6Ztg812xgcqeN/uSlml+8ctkWEpqIB/8LxRCThVYaZfkSZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEfThlpY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C22C606A337
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 13:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEfThlpY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA3F01F00919
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 13:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132052;
	bh=+DbCLtEoW+A7j3M21hwTqXypN4NJMF/mh+QGwipJK6g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lEfThlpYD6hz/QKIoTqQTzyxF1r0mfqN+i8PqlETvRfq7Y3Aw0GD+f8FY6Cn/0GJ0
	 ulBsXuhlMOwoJhywSN309b0Kg+vdpoRHQFDj54k/n57RBEO0EMpURS7RLozZuUh9mA
	 72Qur7sEGEKqhrkAReO7SVlskf3pn6RC8ghMIg5QwJ7TZqasjNL9pmlmgFwjJ6iIbA
	 NerxuAeAdybAyRirLzlZhswIAuYJ3RlM1ghXvNclN/Q3Qk8g1sjPgX0/TWetiiQ6zM
	 JQrD8L2MZzQWYUxCPL0egLPPAE1X68PiAsz8ZwaN7XbsTBCE6CVCofmPemgD8htcJ7
	 N8WKAb6xt483w==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso9813530e87.3
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 05:34:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGtLCvglGKtIT8FxRos44zq4cb3GRfTG2oV+uq+RZU0jSQZXOeg/fKObpOT/T5yK1OY9WLeRvNihkwj@vger.kernel.org
X-Gm-Message-State: APuU4Z907j6meq55tFidJdMUc9ZxWizh2v87r3ZZFN4tEtRJY3T6o03d
	0M+dUcRNIJcGyTtJBU6iQjQkAwLXfCwiEUDB2w0cVONEq4qBrC22EwXafOQ8fVyiWyuk6h2pmZf
	s+dfRCipydTgP6HezqW6CJ4ZcDUd3sYo=
X-Received: by 2002:a05:6512:1042:b0:5c1:4bd4:9913 with SMTP id
 2adb3069b0e04-5c1bc662a16mr12949274e87.5.1796132051618; Tue, 01 Dec 2026
 05:34:11 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-cs7542-syscon-v4-0-3337bb0d3b48@gmail.com> <20261125-cs7542-syscon-v4-5-3337bb0d3b48@gmail.com>
In-Reply-To: <20261125-cs7542-syscon-v4-5-3337bb0d3b48@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 14:33:59 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Eb2dVZHJSSZmmzFnA1wZN5j2pC28AjgAff9gVmMJ=9A@mail.gmail.com>
X-Gm-Features: Aa3M54qSNaO0Tw65i8fEKiKC3wlWZmwtBldDWPHBeQJ_3bdPtdGK94FCzVxeIhY
Message-ID: <CAD++jL=Eb2dVZHJSSZmmzFnA1wZN5j2pC28AjgAff9gVmMJ=9A@mail.gmail.com>
Subject: Re: [PATCH v4 5/6] pinctrl: Add Cortina Systems CS7542 pin multiplexer
To: filipp.dunsky@gmail.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fil,

On Wed, Nov 25, 2026 at 11:34=E2=80=AFAM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

> From: Fil Dunsky <filipp.dunsky@gmail.com>
>
> Use the global syscon regmap for the five GPIO mux registers. Each
> bit selects GPIO when set and a peripheral signal when clear. Support
> GPIO on all 160 lines and the six UART pins exercised by the OpenWrt
> port. Do not guess mux settings for the other peripherals.
>
> Use masked regmap updates so independent pins and users of the shared
> block retain their settings. No register changes are made merely by
> probing; only a selected state or a GPIO request changes a pin.
> Register and initialize the controller before enabling its own hogs.
>
> AI assistance: Codex prepared this change from the existing OpenWrt port
> and GPL vendor sources.
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

This looks good. I'm just waiting for DT bindings review
before queuing the two pinctrl patches.

If nothing happens for a week or two, poke me about
it and I might apply it as-is.

Yours,
Linus Walleij
