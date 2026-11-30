Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076200;
	b=diKqzQ5pyDhCyBEucfw/xCcK7FJerUuBmb4v3Dqjwldh3XBbeJ5PS7y8N8xuoXH9aux6
	 4c3vyY2jbacu+/AoS2gT9/04n0p/HQEFh0T421Cn/WB7y8WxEsu7AgK8UqCeH9VbChWo5
	 JU8XZbKusxm7aDZnfsGy63f2MBX3LN4TlxK3TanedGPnOvaVgVqn3BDnu3FDXPbDOlzWE
	 WxvMssolDF5KH8t8egXdeJzl52IWeKkMhqcMKwZmJQ8ajL6LnXx3ZMGdOZy9d8beOp3yR
	 nGMQ0Gv0ibdH6aQVY492fVymPeNKQkf/M+ywDpQwbp9VlAlz0iCaoll0ItMsMS8Kpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076200;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=z+7Vy8ETYn9TAx79GFZxfypyRT7xuuib7y5iGyMJ5d0=;
	b=fr/QNqf5eT06bvqgbXtTvqlTMiFk/KZTsrVOofgaSbsFXTIAlauUGXOFTDsXLmUZjw9k
	 tPfscRIfS+0tUc5CORFmSsmsCqE/bCwSXFV8xJtOvdMFE5taWNJ2cw9vL5kqvlnSAhxuU
	 D08eb4BT6b5+NCJjibJOuEUNQ845cEqK/URbEF9p3EI9B5UQf9EHThcg0sjqxzbv0I9gM
	 dTPV6brNALhl3jCQPZHoAJFiytNmCiVbOVsaPbYXgm5SziNWSYV2NhAjoYaiEVu34Iykg
	 C6hTOctx2g2Rg+XdewuyhzAGSzQokXzgDObimP8mpVkDTw23BqjNH1JX7VV8/ATbakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B49606A32F
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 22:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B49606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd69954c755so7900232a12.3
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:03:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076200; x=1796681000;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z+7Vy8ETYn9TAx79GFZxfypyRT7xuuib7y5iGyMJ5d0=;
        b=hZEEmRnwCRsS9jSOmSUQou5LHK1xfzzjz0f0pmXj7Q4VuE4suC6vEmaHy8x3bs/9o4
         /FZOOCbn++m/i4zRhkLVGV5zmrV9rJXtA3YGayN4U8JSn6W/A7m9QlnpkgZgYvHY07b+
         +m8/ezImt7Frzp/ZFt+kbRuy45LNJmXOokDmrdblthRu7N7GaAbR6nTzBygToB236jrz
         6wtd5EOAjGCWHLppqEI4ZyfymUBY/7uXEaGnJXYPcpakIbPmnoEoR+T9i38SUbgxxtRv
         9z02gd4PXQXFc4h/kU7MJqfTd9raAR7li3eiAy79JbpOO2lwMGL/kjDmN2M0EZvQdHdu
         5ZrQ==
X-Forwarded-Encrypted: i=1; AL+hErGI+lK6MvIjgwKqvL/TR495StrXtk08sS/RBkVnoSGUvIZR0VikzMKMO6GJGtgs+eRm/xV0CLCQF0iw@vger.kernel.org
X-Gm-Message-State: APuU4Z8N27QxU5mKxxQyxFtkxD0pBZ6rRkHsKnmDDITLG11XmjM9Mbqo
	Kya/t4TkbSuIAbIY2XxtT0Z3vvd+9uuoE/DCjQKaEF4Yk99ZW7skAjZ+utBn6VwB
X-Gm-Gg: AZFdTZdTPuzMpLQrfNVttFcAqiJfz5bjhSjdT6YMf4B5MqARuI8B+VM5/+UGEZcgdS1
	dgBL7AsaZtSVWp9SXe8vdvEgITMGvDp4sCbOgJW2QPmq9MZ/P44/Nx09jqzLiJSdg07x1+ZjITo
	ffF2H5zxX1iiMAV4ZXr3ILUAKKgaG+NESN8Sm/aiwZwPfYSLEovuo13IkFqhcYJm5wejm8UwZR2
	sizDTKwQ6lJy7jGesbos7AFDbN1nwYpFUr9Zmk/UgQvKjmgeAYh8KuYo3cW3ycJbTaa3mmuVN8a
	XlhIdTG2TeeNvCS3ABZhZsqa6JF5FCWQNVuUcxw2H0yyGQL3c0vXiDaeSMbfCt+RFXbzxh0RKbh
	P8TQq9J7g5iTnhuehHN49AQr0HZZ0N0MhIConbvMD59PhanUBBcsDekyQuuny683FBwWWZsWBsa
	MftjsnvTbdH5jctuLQKR3ZC++WKMDVuATWyZrgIegIPmgUCzkachBI8ZdCCuk0oLEDpPhhx+wEZ
	vesDeWW2rBL/hVQiPJNNhpxkdjYao8SITyJkQAGlH09rJ13dhqiQTbAyfUr67QYkZ7pLOWV7hir
	IdPtaWRzvl4gXnvrpeuIzTvTDmenjxq7PpJR+J8t7HfdSZ8MeFmyRxP7VWaL8LRWPj4e4FwvL3s
	WED+eMEbl2+Bsug6uUjXy/ULn09Dgno0xCdAnmOOC+ZFaI7nosXwTcuBVDxS27iX44Q==
X-Received: by 2002:a17:90b:3b52:b0:3ab:9c73:130 with SMTP id 98e67ed59e1d1-3b41c9e4b34mr33923729a91.33.1796076199574;
        Mon, 30 Nov 2026 14:03:19 -0800 (PST)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com. [74.125.82.182])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdec1168866sm8868644a12.25.2026.11.30.14.03.18
        for <linux-gpio@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:03:19 -0800 (PST)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38644aedba1so18602518eec.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:03:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGgB+Q7jMQ6OR4YQ2sgLRw28AvZ47GGYphLtau0zZHIuJqodQpxhWCwaZSscmcSyx4ggmVKL8iB//p7@vger.kernel.org
X-Received: by 2002:a05:7300:ce93:b0:36c:a44c:1763 with SMTP id
 5a478bee46e88-386bbfa6402mr20853803eec.32.1796076197595; Mon, 30 Nov 2026
 14:03:17 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <sashiko-outbox-228534@kernel.org> <20261123040142.48880-1-joseph@telaak.dev>
 <CAD++jLn0uqJvQPb0ZTZsuaVANe8GqO+jADj0fSFK2g=jf8cG8Q@mail.gmail.com>
In-Reply-To: <CAD++jLn0uqJvQPb0ZTZsuaVANe8GqO+jADj0fSFK2g=jf8cG8Q@mail.gmail.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 30 Nov 2026 17:03:06 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ7ycP8GzvC9CWtnCkro_6eHavk3fUsEmMy5qE9nrkyNjg@mail.gmail.com>
X-Gm-Features: Aa3M54q-IKdHGfsDYKG3ouSKAkOC4_pZoW-333bMIkmgAV1kOsh0N1cp-93dMEg
Message-ID: <CAPY4CJ7ycP8GzvC9CWtnCkro_6eHavk3fUsEmMy5qE9nrkyNjg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] gpio: Add Siflower GPIO controller driver
To: Linus Walleij <linusw@kernel.org>
Cc: sashiko-bot@kernel.org, Bartosz Golaszewski <brgl@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 30, 2026 at 10:49 PM Linus Walleij <linusw@kernel.org> wrote:
> Does this ever happen i practice or is this Sashiko complaining
> about hardware glitches?

Not in practice and it's not a hardware glitch. It's a probe-order
window between the IRQ domain's creation and gpio_regmap_register()
returning, which a consumer would have to hit by requesting one of
these IRQs in that window.

> If you really want to fix it I would say approach (2) persued in
> a separate patch.

Michael's IRQ domain cleanups series adds that as create_irq_domain()
[1], so v4 will create the domain from that callback and depend on
the series.

[1] https://lore.kernel.org/all/20261126153600.299724-3-mwalle@kernel.org/
