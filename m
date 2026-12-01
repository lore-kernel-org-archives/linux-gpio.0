Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157893;
	b=Te3ZXbE4BNOZ9vvTQXQJv3PaJFLMQfgighfMcBTyK0qwvsoC1BIErEgkdrLoGRePXnv9
	 Nl+iytMOOG0ATbn00qQQYP+/RDiUBzMJVh8RHKuK78Cg1Sn5m0zb55BpoRdiSNwOUnaI8
	 Aubq+yIKgG3GZMqrG2phXvjiWML8Etn3vJyIBfUQmAWPLRLQ1epPF2/mTb5YdC+82SdGs
	 RZISxy0dSAaUsuaA5F2keXhcVZshXhL+S06VTJnPxoICoQTOeh5ShZ7pOR3aLVVR0Eqiq
	 tUwe9c7bAiWYt0oFWOECEXLf1hGIn37Xjk+Fw52l8DvkFHJc3X2T84El4ioiatAEPZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157893;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZzPRz1XGoxI+pXDkcmLCBbXroW47/KJNxQA5WYvzEco=;
	b=ymEfiem3eI7TIzRCzcYVh5QTs0HF9qhwLFGkwVr0OQCDTgqvjtJwdh3HW6aH29qR57ID
	 SFi/I6sSq2/h9ozRicaqkNDWp1TFD85LSItEn/vaIT4FirnpRnris32jsgfuM9qo6y+PT
	 mUuPqX8bSr93rkFITWE7nRyUWH+NC6y9YK2DN3mvYbYFQlOw6AGEKbMtFJw94m9jXmb7R
	 tvmayikyBE4ByYltA5JFQhb/RbK4xg4R2lPyhjPaQZYAY0lprUUJd2TRjybr1Sq23hx9i
	 vQ4xc14trHfqa2DYLAZuWt/BwKgdPuZDnYGWfds6LN1D8qnqJAm6EkINvoYxsVTmWqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICdDDSaI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471BB606A322
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 20:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICdDDSaI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAB141F000C1
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 20:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157893;
	bh=ZzPRz1XGoxI+pXDkcmLCBbXroW47/KJNxQA5WYvzEco=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ICdDDSaIv7fe6h/6JAzhDGJHzLgwtkg9VCSMJ2SQboU/ol/w/J+1m3gSZu+M6FP3X
	 dyCKXN0nloHnrycevjBLl4qUzQqCFCkRcfDTh0DwvHLrtCxUxNPoHriMI9CZjSqwm1
	 QYEbxfUgmwmKSZUVtC7UxjA8BwlXSEAHpD/AzKEGT4SRSeqllazsr09E/uB5IfI1T+
	 Do17sIPW5KFg3XVoRDpNU5WBBdSF6g7VnxvTOtPbVU62C2U1lPkwLjjFLsclo9d7QA
	 uyy8hdE5GmHTdUfDQPKEWvOcGRMSsuwipCIqzPYOI47CKCiEFjUc9iFeJFyWRIytjP
	 CFzR6CJc+uA0A==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c17ef1e18cso8002626e87.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 12:44:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFu8xXGxwIMqrLJGrxpViJTL2zM5kVAzLSb+IfbuQGLRidZsbNNg3NEbN2n2Aijg77aWE0/OI72uwbv@vger.kernel.org
X-Gm-Message-State: APuU4Z8IBw0yiHA7bFEws0KMEe/b4yxjHFChrw9x1FrOyU4OmPZVuT9w
	RHqoMcTH06R3+5PmaczkrgCAgLzw0uqLAN2+dAqzqEa8gMOCzQMRiC8vduc6vC4eeeW3V45HvN/
	b+9lLCEohDvYAFrkFAI+PY5zPIhzgBP8=
X-Received: by 2002:a05:6512:33cb:b0:5bf:d60a:5c60 with SMTP id
 2adb3069b0e04-5c1bc872b01mr12745088e87.55.1796157891787; Tue, 01 Dec 2026
 12:44:51 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179599846717.10686.17869004160600605139.c258-v2@gmail.com>
In-Reply-To: <179599846717.10686.17869004160600605139.c258-v2@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:44:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLnqDs0fbFji3Oekx8gAovFQfNZZEkX00GZkLK4BMByhvQ@mail.gmail.com>
X-Gm-Features: Aa3M54q6ZDVtMaPtdF0QYUEBccmuGvib5eyB8mQ681JWKJS_JW3rweOeBxv5x-8
Message-ID: <CAD++jLnqDs0fbFji3Oekx8gAovFQfNZZEkX00GZkLK4BMByhvQ@mail.gmail.com>
Subject: Re: [PATCH v2] gpio: avoid undersized array bitmap in get fastpath
To: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 1:28=E2=80=AFAM Baek Kyu, Kim <pocj8ur4in@gmail.com=
> wrote:

> The array get fast path passes the caller's value bitmap directly to
> get_multiple(). The bitmap is sized for the requested array, but
> providers such as gpio-sim process it for the entire chip. With a
> 128-line chip and a one-line array on a 64-bit kernel, gpio-sim's
> bitmap_replace() reads and writes two words when the caller has
> allocated only one. The second word is accessed even though its mask
> is zero.
>
> Use the existing per-chip path when the chip needs more bitmap words
> than the caller provides. That path uses a chip-sized temporary bitmap
> and copies only the requested values back.
>
> Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set =
array")
> Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>

All right then!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
