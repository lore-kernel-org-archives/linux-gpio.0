Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508254;
	b=5a+5sMkDinlaqZ9kMbFxB6E5dx3Tor+Ls/poJQXlJLnaC+SG/Q01zVAx3GE81veDbWsr
	 WRwCDZKAYCqkXG1spJH9WBta1h/I9oHOet6vSS4at1PPfnu4Iy/H/prFEu8oEUOHQ66IH
	 WWJOUBrJk1MnjKa+OQm+Wbyo75lrGqw0gAhWpLXU1HSBlpwh+gYRon4huu2k9X7j6RG5P
	 LqbX5dS0vkJbf+Pq9i8w61smIkYfARnmUEAkuhTUIbj7w3g1lVq7ZtYXYPzDs0RBrq1hY
	 BiFl9UmLt8WmbOGJ18G8n3LdEk/dPsHT1zTN/OXnzx/Z80JdmCuuRAvGRhqe/A7LSEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508254;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NvIzIy3zO01C89ApXQe/Xz4tCZRdGegdB+XzsyPcVUs=;
	b=sbYMPsn+PBIbcHSJU7Vd9giziFPh0g1TTKyAXk8bq858vdR5Gnx2nuNKag46TsWsIDYe
	 jAPWa2QA9tq37E0n2EMIypFUc0iGcEkkG+6Uu47ZG88/bA4anmuyxS3LY0y6WZR83IvwX
	 7MFpztrGqFZlj2uhiFk+k7UxNa6B0BvIJMgtaBW4KdXTdnaQVxBF80oFhNNOHZ5e28qqf
	 ylErKixzqegQlqSv/o+hDb3Y8zUQ+x+OnrUsDseeLKPqawK3R+Mig2+MnhjcE1GHi0Xag
	 fm2oVOGSuUCndoAa2ZyNZRld7S/AfGk82NMlUwAuUnwkbp06jhcHmleA5PnIHJpB6YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnRRLsCU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE8A606A33B
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnRRLsCU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA0271F00A22
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508254;
	bh=NvIzIy3zO01C89ApXQe/Xz4tCZRdGegdB+XzsyPcVUs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jnRRLsCUMQV3p+cUHIBKqvBb32nqe304FPb5Y0ApIOjB5obcm2wJGfr9FH83dRLIR
	 uGVexAaxLlX84bsWbI5EI7UTMoSwQlsvKkNERyjwtbTLHLJQZ8mEnyj/W2VGLziQsL
	 xaoA4hboDmE7ijZi4Vmc3SwHhETp/QjvKw+RBqSblLqvVO+F8q5dzX/fVAFYuUiMNJ
	 x0/ZcsgXVW8v6qXW2sPrajBa33sVLnfButwB2Se4kbovQRAx2YxJyVQvuE+2KqDVva
	 5cdPQN6ZBivxXlugNxy+esWQ0LYw7xcgOX2jDyQLhmOFErljlm2hkmCbvESOzlUHpV
	 y1geEm9O1g40A==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ad0102edd4so19671411fa.1
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 14:04:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFABo33+VzooXmmvo+IokgyrRkQXVdMdf80FKoPRemP/mEjT6gtxbNzKMj8YvlninihCVMox1/x1kdK@vger.kernel.org
X-Gm-Message-State: AB4q+uGz0VxXHSKt4l3VALMRwX5cythAzetpVSG5uaVEGKwEAfTcGQ6P
	TP5jHP15cCSSR6ISXdM5RvwPuKMbJ8wE2c5VAkomxc2sebnhmpSopxqVdvVktY/fIAdCOLu1zA5
	83B0eSKx4PsennKw2hPNYNdPyChYo/jA=
X-Received: by 2002:a05:6512:2352:b0:5c1:4fda:a97a with SMTP id
 2adb3069b0e04-5c3861768bbmr1568038e87.24.1796508253488; Sat, 05 Dec 2026
 14:04:13 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126132800.4091071-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261126132800.4091071-1-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:04:00 +0100
X-Gmail-Original-Message-ID: <CAD++jLnfsup0gLzXDrmz7xTjV6n_u2gmkRx-hj5tm=pZUvgTzw@mail.gmail.com>
X-Gm-Features: Aa3M54rNdrAOARRVJAbjO0NU-ukcvmwP7hGYVJFu5PlZlWaCpy082sR2KkeiGMg
Message-ID: <CAD++jLnfsup0gLzXDrmz7xTjV6n_u2gmkRx-hj5tm=pZUvgTzw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: amlogic-a4: Fix potential use-after-free on cleanup
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: xianwei.zhao@amlogic.com, neil.armstrong@linaro.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, martin.blumenstingl@googlemail.com, 
	linux-amlogic@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 2:28=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> A later bank registration failure leaves the earlier GPIO chips
> registered while devres releases their backing storage. Successful
> unbind also leaves the chips registered.
>
> Use managed registration to remove the chips before releasing their
> banks on both paths.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 6e9be3abb78c ("pinctrl: Add driver support for Amlogic SoCs")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Thanks Tian! Patch applied as nonurgent fix.

Yours,
Linus Walleij
