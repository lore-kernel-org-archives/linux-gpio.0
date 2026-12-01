Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158698;
	b=fSuEON2NQMrUdgoIrqoNO+fE71guP8+EYP9WdC/KrvaR2K3QttvyFThUSZGYQFpj9g6i
	 L7B/rIL4O/zwdrKAYLzmrbDkDgx0vYavmyvy6wqeb0bb9B45kYJG/vGObnhOLX9WJo30j
	 0Ql1reYLnCUiSpUCiry9EYZnhPneEOkxH7jwvtS18HLTgAjcA9jh2y8grUS1WdXUotIp4
	 YfLz4+8YtSJXiSTUZtbA72hBsI4kPkM+2wg6N3RHmStGePCpSc1HzvGXc5z3R6njNXOZ5
	 BA1TuVlLVPAPEsu62hBRz3RjonfxnRjpBRcsuP6Fz/wn7UHk3X9ZBGbnAHuaAkAu8Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158698;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=t48RFkhFeFuTs8/JYeLIeOsnYFQA+DO+KlMuWiHCTCY=;
	b=VN8SzIoTYyr/CeWm9+9xvFFO+OSiwofEF2T6kDubpSVypZRSfF3LowZP3n7D9ZSf8AYc
	 kSr+b6mN8+nlOrylNGXElAU+7QIWd/SJoKAr6cnvIgQSjN1UkFoOacKNyc0zH1ugsbItp
	 NZRNphU9ZYn2/VjTtq2SjET4Ywcha7/+x1rP1BaAXnj1GQIdEJaualBZCNmPjzRe3kyTM
	 ZlrEYo2Wb7Y6POSytzhrY+/IqhR/q/GRSZ3m83fBKe9iLz90qkHb/QFfCRBza/dkpv9gg
	 YYjcUPIxyGCAp69MuysHrEqPW+M3uBkkG/rZaCuXGTo2vW+ZXGJDCbKkKfH5KDwO7BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqzGg+ry;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E72606A332
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 20:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqzGg+ry
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045921F0089A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 20:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158698;
	bh=t48RFkhFeFuTs8/JYeLIeOsnYFQA+DO+KlMuWiHCTCY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CqzGg+rySLQvTXNQOW997pDHah+Qk2Ze90V/LjNshs4oi+BBygY3JDrk+pOi0FJTk
	 8eNz3E3df3gM9NbrxGr7QULC/ZiicSTrbkoND0N16yd9gHLauv1FjabbCldIVgCgSm
	 +GomJhX3qQbGc6gZChQDGNA6wBlSkKRy/mymJTJ4QaJWKO5Wvw6uRlB4Aba5YU/y7W
	 8FYmyq+0BeADPQEFAj5EPNUxRq1BhxsPacEfjD8Ft9OyU+1fUwOLsRM7ukVnoJ6POd
	 lCjbWvdrIFGAtleDzffVG2PXofoMMbFiXbkLmYXlzj2b0y6ORH3YkEs/LYKi3XfZhb
	 quan+OHy2fTdA==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso1827531e87.3
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 12:58:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF08Zy4HTTO0cC7mQxHYAQYWDp2hNnmkXwxfyAxhw+eyzBSW9V2r4WtwGgf1CIloikfJLGS6U/LdsAI@vger.kernel.org
X-Gm-Message-State: APuU4Z/10cBDu5+r9kpjN0jXlaXhEnreYvdKO3PLL0i+4pFCayVWqNzR
	RTRf59L+dk5tApwyv6zskPNrADttWPv+Lv/85DZMP/cdlOpF5wGsae5broYAzjM8PKGV03EBJZo
	WP/QZHJKs+dZadB3dvcKvoEw0P+1/Sw8=
X-Received: by 2002:a05:6512:1042:b0:5c1:4c4a:f026 with SMTP id
 2adb3069b0e04-5c1bc6f633dmr11845562e87.4.1796158696796; Tue, 01 Dec 2026
 12:58:16 -0800 (PST)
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
 <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com> <aad705560d3d562f7ad7703092433a88@gmail.com>
In-Reply-To: <aad705560d3d562f7ad7703092433a88@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:58:04 +0100
X-Gmail-Original-Message-ID: <CAD++jL=EWxORKsgdEmjYoXOosYxTieLOofUnNN=ssDTNm60JkA@mail.gmail.com>
X-Gm-Features: Aa3M54o5wlOoOQvsCuZKTKgleEE4lsnnPQeAQS-bTbudjXkp--wbEXjPpYw9MLQ
Message-ID: <CAD++jL=EWxORKsgdEmjYoXOosYxTieLOofUnNN=ssDTNm60JkA@mail.gmail.com>
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, 
	Michael Zaidman <michael.zaidman@gmail.com>, linux-input@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

On Mon, Nov 30, 2026 at 5:35=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:

> Yes, kernel/subsystem/gpio.md in review-prompts would be the place for
> it. It already triggers on gpio_chip usage anywhere in the tree, whereas
> a separate pinctrl guide would not load when a driver avoids pinctrl
> altogether.

I don't know, it could be a mux between i2c and spi on the same
pins and a GPIO driver wouldn't trigger it.

They could appear in MFD but I think Lee would immediately
see it so that would be safe.

> That said, this rule is not really documented in the kernel tree either,
> so neither humans nor LLMs have much to go on. If the diff below matches
> what you have in mind, I am happy to send it as a proper patch.

This certainly makes the kernel a better place!
Send it to Bartosz.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
