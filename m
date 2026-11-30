Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071738;
	b=fRB1pUW7LNWQWxATPWO39O6cWA40nvXICMx3DSfM3p74qMzVjhyPD0H8WaDgH/4wKXFT
	 R/RkU/dH4wqf5LOBntnAMGrR0nAtSatyEkl2Bir9OLae2YaHdJRVqf/sGSbBLwuPU+6yT
	 veiFHyit69cFdU+7sR+oNsoPC4n/Q3ywI3LwCtoCePyA5YvkJ0gRCGSZi3KHjm8yYkTA2
	 C4oRa0/L6fbxsYO756apujc2JVl4d+f9XvqrtDG1IxPQiDwI+1jHqfkiWRp0YS8NqzomY
	 cuWufk0X5aN4NwWYEOecGm1vkMB2TlHKOtT7lVRVHpCrInmb634aTcwkbTd8WTmytjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071738;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZYX1Z0TBslXVkPNohN43ZsO7RJBHNprSVIFfidKoTP4=;
	b=ff/+p3TeHNiE4SWlI+rVJ8MQ+W2VCpc+WSIHpcbANfaUKrDO3dvKCwt2MhcH1wW6+s1v
	 CgFqmTckjnI9vb33fgcSwfUB7pQStZ6kaiAw+4CdaxWMdfHnRMC+VNjhfw/WfUEVe/wRs
	 irdlIhJ0O/OTdxsrorDcqL6U5i6BoVMyjEUWtMervXHOzofL0dQUe2/3OmegXNtg5FvAD
	 gQTi3qzcv4vbHjth3ITAKx5Zwozj9NoBYcGabEhCigDsSnGNzmzDErx/dkVcLWTpKr4QD
	 yG7I9YTsuquRyI7vo1yYcjZ3MWzIOeD5q3Sq11bjQPPZEnGrHdwH76YMvV9qvDEvCVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRG4elLc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9165606A325
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 20:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRG4elLc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C04F1F0089C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 20:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796071738;
	bh=ZYX1Z0TBslXVkPNohN43ZsO7RJBHNprSVIFfidKoTP4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dRG4elLcF/M4vl2eSry4qeN8nZU3EQWFyOAw5+6SIsW1+f2vgASEl4/us/ZOKAuwl
	 rBOFKe5qBM4V/om1kcBJKLJZCRK29kEq9SqzZ+bU+RG4R/aIOTP/JqLiSzXA9gD9O7
	 XNtDd/CzJaVhC0FTYsBY3CHqVt1vtZpBauK6mjg2ceIefz0f/X768muZsBcGQqi9hK
	 SCV98E3u31p/tNNnv8s/MVXrH211xUU+5BQzeONt1lPrkvBT0GtyQRDGDpk4VtOTTM
	 6Ie4jOE4oV8LGvU2WXwPS2zqMuj+FvUxFwcZXkGMBKLfYC/R0oBxv1B41IUbenIbzs
	 CiXOeKbaw018A==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so105526651fa.3
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 12:48:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWdfjDiUtLkEqTZAfesFffDKl9uSmTl+LnmNP9wtVIj3zK4QkYnjurqXlQKIVoGbNXiJn7Gk/6IumU@vger.kernel.org
X-Gm-Message-State: APuU4Z/PnzZk6KUlTILri9iEJ8KrdGtmAiZ33T77ehqUbN4CjDcCGAg8
	/vzowwzhnXwUXLyLoWTDk7RShUs5YyGRcePqbUn8RCrVWR0MF/t9zDQr1yi4V6lggMKegMN7fM2
	ENIUbmu/yVX/qas4ywdwkYsnPsDshmyA=
X-Received: by 2002:a05:6512:1045:b0:5bf:a89f:d46a with SMTP id
 2adb3069b0e04-5c1bc6812afmr10563270e87.7.1796071737105; Mon, 30 Nov 2026
 12:48:57 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118111816.2483052-1-sai.krishna.potthuri@amd.com>
In-Reply-To: <20261118111816.2483052-1-sai.krishna.potthuri@amd.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 21:48:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLkq5t4Ro+v0-2aNFG-vtguEaKRAArb_ZGeOAz3tGs0vRA@mail.gmail.com>
X-Gm-Features: Aa3M54r1r5WBVGA97ivik68TeAiFbafvtgypFbojxGYRYa3jfncGhbxNmEKg3C8
Message-ID: <CAD++jLkq5t4Ro+v0-2aNFG-vtguEaKRAArb_ZGeOAz3tGs0vRA@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: zynqmp: Ensure function names are NUL terminated
To: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Cc: Michal Simek <michal.simek@amd.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	saikrishna12468@gmail.com, git@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 12:18=E2=80=AFPM Sai Krishna Potthuri
<sai.krishna.potthuri@amd.com> wrote:

> PM_QID_PINCTRL_GET_FUNCTION_NAME returns the function name in a fixed
> 16-byte field and does not guarantee NUL termination. A 16-character
> name fills the entire field.
> The driver copies this field into a 16-byte buffer and subsequently
> uses it as a C string. For a non-NUL-terminated name, string operations
> can read past the end of the buffer into the adjacent groups pointer.
>
> Reserve an extra byte for the NUL terminator and explicitly terminate
> the copied function name.
>
> Signed-off-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>

Patch applied!

Yours,
Linus Walleij
