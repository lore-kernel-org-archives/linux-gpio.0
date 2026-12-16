Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410885;
	b=oIbmwWoHMDf1F0cjKFdW+YgTdzWqWaDG0HLuxN5tH/CpOikKMzz0+WLoRFKskAq/MYJy
	 uCE1XcWscMnuZ22zjNrpwFN/iA5fSsSbKXtHGLn4/F1TfQSweH8A/lAI+50Ax9PmQS8Jw
	 3TQi4G4YgKf/z/s6fA8/yfUhLJrsAbaxQSsk6iceJDw+L8Y2GgmToLSjuA7knsQCc60ds
	 86XxA4XuLTd7xgutjOnjXtYnLAOyK0qPDjAbmVD/y7+twEg630fhNxO61OWE+c8W2Vmu7
	 5kMxSFbLIpsYu5GBsLcZJz/4f4U49QEYx1ofoWJjQ7Voxbipp4fc45pmbzfUPTvqt2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410885;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gM+BFyEmzX8vBgZNV2J/KJzRdKa6LQ8skV74SpuQucs=;
	b=phpp53TkGftN7jNEWnVTG5jp9xVkZgHOeNyMw5SvMp0u3jcuLrNlGFxbFKPgIx8Nq2fe
	 UT7IyjZvDWvXWAkOyU1xlIEw3Uiqs6U8ihOb0X6vHLPqJm9LRl3yEAiMTlwbb58SbDKgx
	 iwU1xJxe0GS5dWWdMh4oGxl7eZ/r9Cxqtw1ax0VRISEHQJEV0Nrpc++d2INndiNyKklZN
	 qUcMpPrcGFTPCTQ7gd519P5A38feuJuR9vkP31scL48jwhe4gBpKBg6t2WnB9w+5d6jhn
	 D1FH+Pjl1Vpd70yLpymaNzMu3eTYFGWOe9qOSlbUl8imfKLjPhVnvyigsvS5KQVf1uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IY5/ZC7z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CC4606A320
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IY5/ZC7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A23B1F01562
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410885;
	bh=gM+BFyEmzX8vBgZNV2J/KJzRdKa6LQ8skV74SpuQucs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IY5/ZC7zB1yxmAcHOqqUW+yHS29+85m5xERUluTFx0OJRHGND5GrLkjboSvvM6TqO
	 uPu6u4xqAtuoZlUSwEVtoCPDdZamtreUXNr7Vmm1wT/BJt+jAxZpD0TOgGtUvakleg
	 pIiyD5O2cATlw4qF6FEUgZF6NWoVdCm/l/lTgrUigVPKKtqi7gd3Jzy0A91dXk9snT
	 D7vIHqx40bHKiP6vlRFF29J85KsIlgfsv05nycsjOes/y1cFvv42562VSG9kY8PbEJ
	 PCFS7yPcIUQJcvpWW6iCl2sat79sttyXvB3X0sfnIvawm7d/uWvHTwQB9X5x+/rdn8
	 SFIi83pRrKIMg==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso1528015e87.2
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 00:48:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHb0seGbkq4m3h9DF+8UdQ1qzrkEriuv+PfsCAvhGKkASMHtxK8xFyOi4zselz4ZFDkLEvzalG9u0Cm@vger.kernel.org
X-Gm-Message-State: AB4q+uEc/bcPHns9ACteZUGc+cnu2B1UIq8jcmTJQ68YUiV3cYsfV9AY
	FXSjL8rsAHLtBXqvIy/w8JgFfrl+t9kUY39ZdxQqoZTvZxeaAxBfNS3eRWL8PDZCz2t7h0EIdck
	em4Jj7rs4PzmFWbaWYi3Dw7vXqsIR/Yc=
X-Received: by 2002:a05:6512:1108:b0:5c3:97e6:b9e0 with SMTP id
 2adb3069b0e04-5c54bedf9b2mr589714e87.27.1797410883850; Wed, 16 Dec 2026
 00:48:03 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-3-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-3-gianfranco.mariotti94@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:47:51 +0100
X-Gmail-Original-Message-ID: <CAD++jLkyJ7m-B397vD85OgpHkUWHTMQDVu2hDxaTTETyJKaC2Q@mail.gmail.com>
X-Gm-Features: Aa3M54qY5HSLqtbjMTxCFJfn7-Xy1Ig3v5Q-ZajXyVZmLfhlZdfAXpavSxiqLQ0
Message-ID: <CAD++jLkyJ7m-B397vD85OgpHkUWHTMQDVu2hDxaTTETyJKaC2Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] dt-bindings: gpio: Split fcs,fxl6408 from
 trivial-gpio and add diodes,pi4ioe5v6408
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:

> The Fairchild FXL6408 and its pin- and register-compatible second source
> Diodes Incorporated PI4IOE5V6408 provide an active-low hardware reset
> input, dual power rails (I2C bus and GPIO port bank), and an open-drain
> interrupt output.
>
> Move fcs,fxl6408 out of trivial-gpio.yaml back into a dedicated schema
> to document reset-gpios, power supplies, and interrupt controller
> properties, and add the diodes,pi4ioe5v6408 compatible with fallback to
> fcs,fxl6408.
>
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

This makes me feel trivial-gpio is a bit harmful if it classifies complex
things as trivial without a blink.
Anyway:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
