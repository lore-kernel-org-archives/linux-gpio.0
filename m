Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073773;
	b=yTloCUXNv0Lvf/MOQ1QaCvI4YFCg61rbx6XKuKAU463MKQYN+WO48kORpCO9qTaPbQDn
	 nV49jQNvmtmWPR7907V1kdN5P3cHUjjHbT1AiySuN0nEhwCRlaVWgPO0pLOu+o8m/rvna
	 ZPlc/K24yM9AwSgVu53ggvBPMDtc9JHywjuJrhUIeQH/v9B74TS1jgIIlNz5XBuY0olRh
	 bS7ghKZR7Z4RRj4IUoXM5vt5YklKobtg6ihwe5k/0POOFji+IeuEslzZCiLdQIOwnM1HX
	 2jf9FeUBFAzdkKgc2Bqs0oV0em62hU5HEe7kTm8sZ5FwqWa7bdFKRUB0A+IbAFMasGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073773;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZmCb7Upyr7UH7m+3CbWv5DXp8JhEgiHxwgAmtcP/AQI=;
	b=sz36DUsOGn78qI3IdLpIEpjEjHtWSGrd8yoNp6BFkZg58NHqRtEBQ+E5L/D5t/I4foc6
	 BMrJb2zD+3yBUQUR30s+Li2tNbOUQj6EfrmGkmVlwvCq/++VkCKv/VvAs9R0LhUi2Jw7q
	 O5VhPoWcFoKqoqck0P7sm5tdOKGylUpFtTAqc1xTLwqZAuiuh0JoT4Mxrsw4W6bFBmyML
	 Tl7T7XTOrzaPQGP+BIK6KiLdor/O2r7SzD2kYT1ko2f8FbARpYDbruWtIi+WNodGc7sVd
	 0nCSMKIOYt1roGHCGcRXc87PG3uJ1IskspjcDwDucGLgGItxeQnhpHB0DDG4FrMh2Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfQOxwfc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7519606A327
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfQOxwfc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 717F71F0092B
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073772;
	bh=ZmCb7Upyr7UH7m+3CbWv5DXp8JhEgiHxwgAmtcP/AQI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MfQOxwfcZo3Wm5bVB/lYVOyF09dN9LQWw5kLh+vmmH1yms0SlTJBXlU/6/zKaeQ6b
	 nqtdaU01q8J0HLT7rPt0jUW/q7H97bHlbpD12OnZy4CX2B82toIpSezG58yzCsneEk
	 Qizo2ZD9EfTQo09zlw509gB3jckfZ65rMGvotb6Gj7msVGcrvuA/sK6n0JzsUZ/ECe
	 z5+uAaiNuuWix3WJmSGAsg0r0b07DZX0/vRIZXu7K7H3Fxr2PeVa1C5H2T/LKKR40O
	 jcl9mZqGguF1kFc1t8LDlcHhHEwnT+63tSRolkFZtJlEsoO/6SMr3YmGtzVcbSSSFw
	 wMLDERZIlOJog==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ad0102edd4so98545331fa.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:22:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEC/aGHN/sPpbTXcqXEy3VvIwXX1aYmW149ILLBtFEJvqrYkG05YJLVR8Kg7farUNYC+VXN39q9tBGt@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q3ItgKMJ11tJFddRpN44PKQvEQraclX8rY7SULjfTSiI51WEb
	BqaF4tyZtFylJeYEig0dgwXismTqkv8mXNxi4iOHQDVXSqZtqsiUFIrbO3ITld57JzrwQccuHMo
	3A4jVO3nOo0My+BP/lL5EbPK74aJJzsI=
X-Received: by 2002:a05:6512:2312:b0:5c1:4fda:a97a with SMTP id
 2adb3069b0e04-5c1bc7cf9d7mr9614344e87.24.1796073771217; Mon, 30 Nov 2026
 13:22:51 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124094059.3882014-1-john@phrozen.org>
In-Reply-To: <20261124094059.3882014-1-john@phrozen.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:22:38 +0100
X-Gmail-Original-Message-ID: <CAD++jLksbB4Qh1ONcAEMfZHYSqfiWcMgwxgDU2smLQ07Ga5Aow@mail.gmail.com>
X-Gm-Features: Aa3M54rkeTUIpZHrEGEGnq_bZnmUZn6QxHVUVvcNKU3ezWqLNMlxg7C7stGRPe0
Message-ID: <CAD++jLksbB4Qh1ONcAEMfZHYSqfiWcMgwxgDU2smLQ07Ga5Aow@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] pinctrl: airoha: add AN7589 support
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Ahmed Naseef <naseefkm@gmail.com>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	devicetree@vger.kernel.org, lei.dong@airoha.com, Linqi.zhang@airoha.com, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, Rajeev.kumar@airoha.com, 
	upstream@airoha.com, Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi John,

On Tue, Nov 24, 2026 at 10:41=E2=80=AFAM John Crispin <john@phrozen.org> wr=
ote:

> The Airoha AN7589 has a GPIO controller like the EN7581 one, with a
> third bank for 74 GPIOs in total. Its pin functions are selected
> differently: a separate IOMUX block holds a 4 bit mode field per pin,
> eight pins per register, and mode 0 makes any pin a GPIO.
>
> The first four patches prepare the shared driver and change nothing
> for the SoCs it serves today:
>
>  1. The GPIO register layout moves into the match data, so a SoC can
>     describe more than 64 pins.
>  2. A function group can carry one IOMUX mode per pin. A SoC
>     describes its IOMUX in the match data: the width of the mode
>     field and, from patch 4, the mode that makes a pin a GPIO.
>  3. The chip SCU becomes optional, as the AN7589 needs none.
>  4. A pin requested by gpiolib is put into GPIO mode through the
>     IOMUX, so no per pin gpio function is needed.
>
> Patch 5 adds the IOMUX to the syscon compatibles. Patch 6 adds the
> binding for the pin controller. Patch 7 adds the binding for the GPIO
> system controller it sits under, which also holds the PWM controller.
> Patch 8 moves the GPIO register offsets to the common header, so the
> AN7589 data can describe its own register table, with no functional
> change. Patch 9 adds the AN7589 pin data.
>
> The series applies to next-20261123 and has no dependencies.

Lee applied patch 5 so I just applied the rest to the pinctrl tree
now.

Thanks!
Linus Walleij
