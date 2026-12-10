Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913262;
	b=ys3hJupI8hzNdt2zLaaqXzlSPtYOMhTRZJJ0YfBqcJ6+hU/yLEc9pjyCDEm5WdPPSAcC
	 0hqMMe0/disPHP+5/8Mme26Nx7p1mktICEeXPnOvBLyMn9WpagY+fqJzWmVnelj7lSdOl
	 8TrR/AR5GeUGVZvPOiO+jte5Lo4O2zXSZ4GyCbO93H5bu6Sd3f5YqT6xghpLV6AJJRNrS
	 N2MIF0OF4HXg56L1gRtrFKd2SMhVTDZDlazAtazD39RP2EE8i1RtgmqUVRwBfTvBrRQm9
	 fG4fP8M6tkQDgNj64VDruyDNjgLWeqMP/p8FTkqMdcPNmDLlfwzDQgAp/y/nMGYFoWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913262;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nIIxWid//xouNM+/0w8Udt+x8p7EWH0YZofejguhnPY=;
	b=2sWtGJ7AnHwNElIBjXfda1SXkEju/6E4U+5oZmhQ3az9JldcgfvQd4AabQxH6hNNFXTO
	 b2kSYWb85mHvlM8kjMGghOBTj0l/FMohZuZ7EQkbkjSnFzpuHp1WAObzgYN1tok99whjx
	 CQT3KHFMxe1xQoRdGfmYa5oCTWMXxeG7g8tyyod568VgNoXtdbGvPikb66NCP3RuVSyjY
	 FQvmRKoz4mZLQ9/ssA3/dzVgq3mBJHoqeNho8iCzxNys2B+tSs1BoTpVK/xkpcLt+eWEB
	 Mw10o9y4D5Ij3xlQxH4JT8/vKR2jECzVz1mR1nZnSzn3qjApfs8lY4+h2nZCHu4OYlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/wCAcN/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161E5606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/wCAcN/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7E981F00A04
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913261;
	bh=nIIxWid//xouNM+/0w8Udt+x8p7EWH0YZofejguhnPY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=X/wCAcN/odkOfCrpB7Lkm8kYCNCEVWelATZIXXhkWjJD4YW/cPZvVeyiUW9faZ014
	 WBX0LMv9jGedGjR0ZN7hvv8cAEthqDGKeNUdxKvqzbwT/9QSQeYbudL87K+Phi8UQX
	 u7apMbcoFffV7i0cBF3R3ZOMlokeWlliO99yfyqQeOKdNbw3GLQmJRKTp3MNY+Dhe5
	 c+3dtFSFXcrJL23kvvczYG7Z2ZfPyBy5ihHAgESYVtqGYZlEsHKZNxBrU5B95Zadcb
	 zvunoIkderPIea/C1+f0b8V88s0v+IO0VEeNfco929Qf2Gck3T59YOAQ4dh4Ko6Ulx
	 b19jpPycokNRw==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso658751e87.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 06:34:21 -0800 (PST)
X-Gm-Message-State: AB4q+uGQrT/nAo2lNjh/ERpMEWoE14svNtEhFJQceBmvOqQO8bgohgfl
	7AydNyOW11B2wSH7fW1lVc+eZqu8yI998jWOYahh6P5l7Z2eWe2mzAZUGj/u2gd9lxsw6ZxnA2J
	5UJcqmXx30AeDIGCboB4D4zG+BXTs2SM=
X-Received: by 2002:ac2:57cc:0:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c4fead6019mr407714e87.57.1796913260742; Thu, 10 Dec 2026
 06:34:20 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206214510.210859-1-enelsonmoore@gmail.com>
In-Reply-To: <20261206214510.210859-1-enelsonmoore@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:34:08 +0100
X-Gmail-Original-Message-ID: <CAD++jLn-kbMddYzPr7wnhhG74QPtDth2tOW6nuLiL+N6moRi9A@mail.gmail.com>
X-Gm-Features: Aa3M54qK0_byadrDm7gznQctwxPqwjeffRZjV77u7bK8n6TtOpDmv7LrQnySw50
Message-ID: <CAD++jLn-kbMddYzPr7wnhhG74QPtDth2tOW6nuLiL+N6moRi9A@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: replace GPLv2 license headers with SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 10:45=E2=80=AFPM Ethan Nelson-Moore
<enelsonmoore@gmail.com> wrote:

> Many files in drivers/pinctrl/sunxi contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
>
> These changes were largely scripted.
>
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Patch applied.

Yours,
Linus Wallleij
