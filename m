Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159710;
	b=Ce14A9pJexplUvo+oXTUxZiY0RslQ6RwqGzRjAhYnD3faC4Dh/hpFj71TBLslCc2tgDy
	 bnIDml8DPMx8PlmfpW2mkgUtGx40CF4wM5yt6uPFtgCm461LSQ0cqUkhvV42U+qoXHkED
	 ZaKME5/BSRRQ/kSivfXVaAzGRjx+zskXhPniD4vsTnbk/0Op1FSw/LBW5nv3G8yqce4JS
	 ZOBfRzMB1bIJbucTTPoL0yDMNluUvaTTwM3tyljc/olq8A2+kAKQc7QuO5Rh2YGEfP8WC
	 VmISqTOlh0VLQJZQ2ue827kwNkxZjL9irbWmXFWL2ZBaGteE5wF5KDqHL1YWLBC6UJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159710;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bN94sr3lIYCQ4lOYDcJqKAGdcpM0bkaKB5qgoRbSL0U=;
	b=BqHIRj/ZMxL7sHwkUiLGVZs12F1HdLtCNK592e/jXHGWOWJApkYFxa3edZ39O+12m7Ud
	 K3tJuvaDlzH7mCK8/L3nryfo04sgFpjw6TnCnZVQcMx7hzFrmPPE27/lsuIqoBFyvC3vA
	 pWEyIw5ZBTWJ0hM9zmXjMGA04xgpE7b7A2mKh5KW6EYHzgW1k5HjiWhtdyp6oAgLfs2r0
	 glWorap2pSD7mPQKmsCSSswz9ibRBXuJ8yOwbXt9r2Z/Y5W9RfjQcgiCYg1dlc1Jye+lg
	 D7ZDBTwQNVV7xfcmzEFT2RuxaRya+pSvswDFQsxEF8UFel7fCjfCO7H/Ngmp0OTckqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F1B606A325
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 21:15:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76EE1F00898
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 21:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796159704;
	bh=bN94sr3lIYCQ4lOYDcJqKAGdcpM0bkaKB5qgoRbSL0U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hxwyp5oYqy8WP+paJi98RkYHrzxBGCTQIGgQHlJgs6+HY5BzUUTyTmfkcU9Xp0cTb
	 m0p6nGs1gLU9VGFrDW+wGRaA94zmtAxDVAnD9/VmvuSHG6ePgG89WDvocr3jfWms8J
	 +nebFsmsu/wIirapvozx6urqYSlF6RYjNVIJm7wsHBDk9nH6RnLLcjEKCTh0wfhVKQ
	 An3cHG/Gph/d/FHEZIpqXt8uSailhdN9PmzMHwvD5rgLdZMKR8zXY7TxIUNbIK+fok
	 SOmtV447w1GZJQw1mtswq931HEWFw+sE+CMTssKMuJRgoqwu8mORhiC4Cvmh8iQjvT
	 8rpGSyLtdT9pg==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso11258010e87.3
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 13:15:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEho+9nIqaxuE/l/wHqy8dBmMiufrATn3AQ3YOG+gWg6eyQuh1OTxoFEWTkcXKdr7HSBN/zYFZTpQX2@vger.kernel.org
X-Gm-Message-State: APuU4Z9sKGIY5jY5Ghh5248vE31FwxnPnVS1y3zz/YC0xwEQu0xPfGmO
	BXmCLAvtOgI/unlaPzrJmBybnjCsT8VLn3mmM99eBMyXb/wnXdB7ntVc0LJ58j2GtTsf7Dg270J
	c3fA2kVFObWXeucCBT7jeWjaZPAeGmls=
X-Received: by 2002:a05:6512:3d1f:b0:5c3:17b2:e3a2 with SMTP id
 2adb3069b0e04-5c3411b3286mr4329795e87.29.1796159703575; Tue, 01 Dec 2026
 13:15:03 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201024151.872725-1-rongh7426@gmail.com>
In-Reply-To: <20261201024151.872725-1-rongh7426@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 22:14:51 +0100
X-Gmail-Original-Message-ID: <CAD++jLnVDDdvEYbV_Uh3RJ33VZzZrik35viTA42+in93b3NAxw@mail.gmail.com>
X-Gm-Features: Aa3M54rb9pxkZv92R_IYnBcW3Qe1susMhLAR08sqCrVXW66wF9UmRhzal6SPkh4
Message-ID: <CAD++jLnVDDdvEYbV_Uh3RJ33VZzZrik35viTA42+in93b3NAxw@mail.gmail.com>
Subject: Re: [PATCH] gpio: virtuser: fix one-byte overflow in lookup entry key show
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lin Tzu,

On Tue, Dec 1, 2026 at 3:42=E2=80=AFAM Lin Tzu Yang <rongh7426@gmail.com> w=
rote:

> The key attribute of a lookup entry is a configfs simple attribute, so
> its store callback accepts up to 4095 bytes and keeps them in
> entry->key. The show callback then prints it with
>
>         sprintf(page, "%s\n", entry->key ?: "");
>
> With a 4095-byte key this writes 4095 characters, the newline and the
> terminating NUL, 4097 bytes in total, into the 4096-byte page buffer.
> KASAN reports it as a slab-out-of-bounds write in vsnprintf() when the
> attribute is read back.
>
> Use sysfs_emit(), which is bounded by PAGE_SIZE. A key of that length
> is truncated in the output instead of overflowing the buffer.
>
> Tested in an arm64 QEMU/KVM guest with KASAN: before this change,
> writing a 4095-byte key and reading it back triggers the KASAN report;
> with it, the read returns 4095 bytes and there is no report. Normal
> keys and the other entry attributes read back unchanged.
>
> Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the =
GPIO API")
> Cc: stable@vger.kernel.org

Oh come on, a small bug in testing code does not need to
go into stable!

> Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
