Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151087;
	b=Hzisc7xFIrvM+05I9/i9rtv5qepWL+3ASr7NHNJpRb1+57xZVRJFCg+0ciCdK8DS0mJG
	 3vkY/p2ybgHBB7v4d7njUax1PSaYfOejW+jg6GSjjJT8TkqmlGbpdSjZRxkpjM5psDJkG
	 Wy+QdQuqOt9Wjo8oS/P4+hCk+JIfanhhubtcROGkAoRxAcxG+uri/34qUGox1f2CNxku9
	 6rb/L+SYDPm66h82+oys0g0nMOY9bvASgZxEr5R8Y9fhNEU3NmpNqQaJwFSzkboOXZAc6
	 Cebc3llPM73SFO2hGw92LYWQ4wSN/34lwwZsT8k0afDYUIwRCLzzCRK9MQ0nKp6JfwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151087;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SMKYK2t3Rv61jhbjahwnOnB1ksnq5UfveSWr2jx18+A=;
	b=K+Y3SJ+maBQ8Gx1bBAaw6gJVC+qPsrwzfmOAUrjrOfeIphdo1JzpwQleDuayTh21HhFA
	 1fXnJDaEQfl4N5HRe7YHnoJykG3KAYJGtm/qy2W9mG6G2WlOmDeTVAxjYwBDyu+ufHZF2
	 81C48hDjSH6ETxQku1xKd4GX0p2WwVpK/bU6bwXAHcBEVS0WU20nlbGgeSCipHT+tERqi
	 6f92fdI6bxj/0NKdqSlYwkp5DAvjr4pvhQqqU9p4KYmWsiSFV+Wz4jWIB2GPDL3IFmgnF
	 aZ9+XVh88VvSsu8Ff7Wj+Rbn91cPS+fkRgW2182DnS8Y+C1Pq5m/8N4JIM1F1myPB9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHaIKTpv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE08606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 18:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHaIKTpv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D05EF1F0089B
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 18:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151086;
	bh=SMKYK2t3Rv61jhbjahwnOnB1ksnq5UfveSWr2jx18+A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CHaIKTpvG1Zzn90xxjOR1Z904L4r5DBDDXgEg15XOgfTSSNyR17i9DDvNJxWXZaFU
	 X4JLJSG3AhRipJ30jIeSNEHTaw5zLpPBFSCrPkPb9Kpi7Gh/LMbHkhQK8ZXA3vCAYN
	 Ml9KlU5b9J0mORNJ7Z5B2jH3U7n8Y4a5i+KalV8cU3fyVw0JkhwFwV6vf3ib1zLMz4
	 oB47orzxIEuSbANmGeM4hdmXaz49rM9z8FhduJl5FWu6F7+7XOFeUkelonpLz4F0J/
	 cUJSHhAa/EkfR3uqnQMlZ6PRHLzh0Rn8pE8grWCKJSK96OzMipmCzDvnpAeZLuymfa
	 uokTsNlPjOyYA==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so7185104e87.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 10:51:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGLsKS6uGH6esVvVuxJ3Nx7yBKtmOaPkqtnMv2HmdZtOK+1v5PRzyg2rJsG3FqSXAR/CI7bOxB4Z1c7@vger.kernel.org
X-Gm-Message-State: APuU4Z97JSnMvbEkDUQzVY0AcvX3nL2dHwI2nOSXjjQa4zujbmcvj77t
	knwY7uE4R0WhNkOsd8F38dfckI5PSo+ez3fEjHw4UJnNzs6CSB+6gHLuDJs/pQCWVtA34xBkotd
	XXGr4BEDxmIfrKSee2nVY2FIfD7g3o9w=
X-Received: by 2002:a05:6512:3ca9:b0:5c1:4f88:9af6 with SMTP id
 2adb3069b0e04-5c1bc8198fcmr12340937e87.54.1796151085578; Tue, 01 Dec 2026
 10:51:25 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128110229.875394-1-202300460064@mail.sdu.edu.cn> <20261128110229.875394-3-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261128110229.875394-3-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:51:13 +0100
X-Gmail-Original-Message-ID: <CAD++jLkgSbpp3csO=D0dkxngmLQrXqWJii=en+VMfJS8ZrrtSw@mail.gmail.com>
X-Gm-Features: Aa3M54ow0Grq_7rZCPIg2KRg9RNguqbt4R7rekhYzSPYexeZysFJkwTdLLCFD60
Message-ID: <CAD++jLkgSbpp3csO=D0dkxngmLQrXqWJii=en+VMfJS8ZrrtSw@mail.gmail.com>
Subject: Re: [PATCH 2/2] gpio: xlp: Unregister the GPIO chip on unbind
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: brgl@kernel.org, pjw@kernel.org, samuel.holland@sifive.com, maz@kernel.org, 
	atish.patra@linux.dev, wesley@sifive.com, yash.shah@sifive.com, 
	kamlakant.patel@broadcom.com, linux-gpio@vger.kernel.org, 
	linux-riscv@lists.infradead.org, liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 12:02=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> The XLP driver registers its GPIO chip without removing it on unbind.
> The GPIO chip and its IRQ parent array are both managed allocations.
>
> Use managed GPIO registration so the chip is removed before its
> backing storage is freed.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: ff7188000679 ("gpio: xlp: GPIO controller for Netlogic XLP SoCs")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

OK that works.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
