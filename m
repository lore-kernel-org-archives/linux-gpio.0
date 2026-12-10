Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936616;
	b=IyWu0cCqGGHn5N4ptulAmlMzmMevzcKiERh0Zd4nx6Jzro/qdgetuy9AuVTld++gQ+oM
	 CdakEaHB927TWAwOL55bCQIzfNeXfDmv4FHDzsIhBunJfn/7qAnq+da+eujow1kLs9pQo
	 RXxKHiNtum8TK2659dDUCbMeak5+TKrk/oWnKKzhjH9iofLuqjXj89yVqj1A71fyM1/Ee
	 gAlvlJgxNfqrtYskBmJuhQlJlIgXtqpP1qiKsqJLTJHgmYfyp8yYBU49rHlzOXAQp/vRV
	 K7Nmu3J4VZftPNXAQPqtuHBcNzT8M/KPimUy1ZziGCp1Bd6UpfuKdafVNPkXddSttGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936616;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ms2+jnXbCldGzHYdTeqEcYfjFthMNz6qzd4FXdlzDS8=;
	b=dPs+WQC2Sv27GM6hKl4NtRFW1QUKcsI7ZpoqMx0w0V2x1lR7aEq1r3lv1q3O15tihaGM
	 d+yZ4JhpchATxMkClz4o3JdT+PbfMM2yEMrSppt3nM5wm0a2JDNeKsmAGqjV0+9VDrJAF
	 2nL+bMftVLwWOs9+TBuQA20bEgYYsRaoOSUQvyMXHf1Je+lp8WOJfiRReoHjWAZhywWhX
	 VkG27PtCzGqNDE3M9heEiqCDqKDI0fcJmn9OBss3SQUFExrKnJkFOgNBujUnpd7c9mf8H
	 Yh99pN8S19chfpM8ZgrQVEZ1lR5/5AOaVKDR+l1r7CKEEtZ4i5Osz2ymW4LiU/ja7hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ha7ZUl6z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4992606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 21:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ha7ZUl6z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C24591F00A13
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 21:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936615;
	bh=ms2+jnXbCldGzHYdTeqEcYfjFthMNz6qzd4FXdlzDS8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ha7ZUl6zIrbypYgIWKb9BOSM4IeU459X6iHBs3XhEF2z72Ihz6fZ2Qd4bJMze9nzC
	 idsxuZjEBs3LPEZ5SDZHHgzthE3RFfhApesJDQ3XQJUqIfyzzK5xfEn0mnnjiTn4UT
	 7yXjfK5DmcXQq3s6b7Au9Zi4IpBWnafL6qnZ+pJEf4FlHL6tw+YeyBKHjm/QdeF1UV
	 DKUJapIzV7s2bRVWx4HhHoKs31Q2Vy62GN0aE2FpiYAOq4YtlU+GtFCuBTxsmVj0Vy
	 ejotc8UubNSwXusWBwjM8cIiIbmjaSHMAiA2GEScAtp/IL1OlohuuNZeeYJaucERX1
	 fv26lg8B/e7Ug==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so3002671fa.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:03:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEHw1RQhmGBKo8HS6PulOZhvxU9mHLkvVs1BcnR/HK5S4gm5Pmlz2svDuhgF0APHRhq2k0hXNJuaMnu@vger.kernel.org
X-Gm-Message-State: AB4q+uHOmdR0eYUMjPjt/tw/8u782b6YohciNsx9ydBCSW9yRQ8a4a4G
	YD8qIU4FiRy5J8OL3/unrTlFp2/sFPrQq1V+34s1hIHkRanFvILqAO4THCGnh4LxMD/AwmpoMTM
	3ctE9ETk1cetY0U3BStgMmvPhTOURyLs=
X-Received: by 2002:a05:6512:10c4:b0:5c3:7f98:6db8 with SMTP id
 2adb3069b0e04-5c50558ef1bmr95055e87.66.1796936614578; Thu, 10 Dec 2026
 13:03:34 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com> <20261207-gpio-versal2-v1-3-6339011e1fc5@amd.com>
In-Reply-To: <20261207-gpio-versal2-v1-3-6339011e1fc5@amd.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:03:21 +0100
X-Gmail-Original-Message-ID: <CAD++jL=XBHoN1Po5N3N4En8T=RH3VbF6BUcXjUqsn8AjqgmjNA@mail.gmail.com>
X-Gm-Features: Aa3M54rP2hNQJHkz8bv2sr7Yud3RIVHAH711v9N3GIqFXGezaq5gzyeKAsFaqe0
Message-ID: <CAD++jL=XBHoN1Po5N3N4En8T=RH3VbF6BUcXjUqsn8AjqgmjNA@mail.gmail.com>
Subject: Re: [PATCH 3/3] gpio: zynq: Add Versal Gen 2 support for GPIO
To: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Srinivas Neeli <srinivas.neeli@amd.com>, 
	Michal Simek <michal.simek@amd.com>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, git@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:16=E2=80=AFAM Vasantha Likitha T
<vasanthalikitha.tandra@amd.com> wrote:

> The LPD GPIO controller of Versal Gen 2 implements the hardware banks 0
> (MIO), 3 and 4 (both EMIO), giving 90 GPIOs. Banks 1 and 2 are not
> implemented, so use GPIO_QUIRK_SPARSE_BANKS to skip them. Add the
> amd,versal2-gpio-1.0 compatible string for it.
>
> Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
