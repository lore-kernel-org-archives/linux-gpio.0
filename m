Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994518;
	b=Wn7IIytsXKeG5aBOsD3E/gScQUcASliA06DMxwujhPPHrHjizLgd4nmzMEjM9B3MVL4j
	 ZotXX2U8mBsYtqy5b/bRFBApU6EBHS76+6IbT16BiLmre1kHn1igLggVu1iExkBBCGZts
	 95COY30QMaYfmheaEYsTUCJPZD/CUBXpU5D+CbSjjfURYW1e4oO8ZG3BGVsDrzO00X6m3
	 7OfZ0tOtYH7QvocSHRdvIezK9FHU++BLd7OR9akrAppgk2Ua0COQq+YY0aYm9DG5jo/Om
	 AJ0WNkR9z3AuAzYMIZrtwnCmKMFTA8pjYmZzLt4iSGCVWpAd9QOgtrO3iz3LBYRtJAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994518;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O+4El239IsJv9Sstfb1jBiBJ95s/FRc26qaOlf8TOpk=;
	b=Sd3dMvKAdTPC+8ChNEnbsRoLE2+7R2FyPrJyDI6wJQUr6x/fkIkuwWwoeTLpjt8v3LAn
	 C4Vbl4jyby6O0wB21oodiqWfi94jtmmpF39fHNVPLwKFh8VqekVNeDl3mpiJs3YkV9Mxe
	 3ndSjp/vPePj38YJqlmna30Zfw4+nWnEMI/s5OBVor3RB4A063qI1Ri9rtOq46laX7l27
	 pHvP5q4Lhy6z0XVcQW5558CTNlx1VmdDdMgYYIs3+Qi3GoXCA/w0eeaTlYeY8cESdoEdH
	 Pgxk64Z3V2nyp9HbV4bXWFrNiopc0s4gUZeAVICYpco794ODBwzD+W0P2e8d41TJIkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrUlcB3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3777606A327
	for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 23:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrUlcB3t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA0041F0089B
	for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 23:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795994517;
	bh=O+4El239IsJv9Sstfb1jBiBJ95s/FRc26qaOlf8TOpk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mrUlcB3t24t2to4WpLCYb0htCJ/q9rllr2hF9aW/7aB1LhP2ENad2tAWYG5UmJG+9
	 TVTo/SxOsHT2nC0RABuXWnO0NLdiGdRqvK2gEm2DASTUDpYtkJnzT38RMVSu95IYDY
	 IG+4J5iUNCBqNeQCjgQtwKhl/PUM+fsK2fT7sSOb72D/krrw6TM+IGvjCKx9QUxwbq
	 wzxxtPMfPWkbdQkZH8/G+zGpbDrjptFZOpT4Eb9e9usvP6hEfCpppt9GGbUNFmpw+C
	 1quzxnpt08R+hTuwfCBskVzrT88cWLvmjJO4WZRLsRtX9FAiI3TdyPIHRPIhrd3Fn1
	 OPxRgjMurBlqQ==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so8033938e87.1
        for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 15:21:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFp6oOttS9jvUaAFMM8ouPEtB8kljK0lnD+M8J6X3So7EWC9buzy1m12ILQqV1UaxI7MRLqxArZ3A07@vger.kernel.org
X-Gm-Message-State: APuU4Z8gbqowgW+YJH4336OVHtX32R6SMGGh+xrnM6hir85jyOuzOhOO
	GL1yQjnNiZUARRqVIcH8uk+nB/xbPf29E9nz8H3GoXmM0Lqfwu/625W6VfvSYJbG4xobNgVAD/p
	odBgprx8ixOCRcKfzgR2JPElkRPgWGgI=
X-Received: by 2002:ac2:4c54:0:b0:5c1:4e18:39ca with SMTP id
 2adb3069b0e04-5c1bc7cf9a4mr8893066e87.21.1795994516748; Sun, 29 Nov 2026
 15:21:56 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-mt8163-pinctrl-v1-0-2cfd12206b17@protonmail.ch>
In-Reply-To: <20261117-mt8163-pinctrl-v1-0-2cfd12206b17@protonmail.ch>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 00:21:42 +0100
X-Gmail-Original-Message-ID: <CAD++jL=zMrxi9GKPxvxOKjOgEO=bMLn6qUdABXnG5jNowiu56A@mail.gmail.com>
X-Gm-Features: Aa3M54rKipmwODXkG2eqJnb7PR3sgsBeen-4viaBsOyOw8DDeasb-NJh03P_c5s
Message-ID: <CAD++jL=zMrxi9GKPxvxOKjOgEO=bMLn6qUdABXnG5jNowiu56A@mail.gmail.com>
Subject: Re: [PATCH 0/2] pinctrl: mediatek: Add MT8163 support
To: bengris32@protonmail.ch
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 10:12=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:

> This series adds device tree bindings and a pinctrl driver for the
> MediaTek MT8163 SoC.
>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

No review for almost two weeks, and while I know people
are overloaded this needs time to sift in -next so patches
are applied because LGTM.

If people are unhappy the patches can be backed
out, and incremental fixes can be done in-tree.

Yours,
Linus Walleij
