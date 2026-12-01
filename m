Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164034;
	b=UCi1cS6CAP0M49g5tOw2PpdEIer6N/LnRfYo2DY/fnxuZJK0rbN0HJ9Qodro+htyn1oa
	 cDltGU/2Zi1c39Inevupq3NjZTFdm/rn1AXhBO6hcZtYR6YhBhjGkmksV0j0etPUBMMCm
	 skB++63axEcH5METmvXb+OiW7y7Qq6ySvYYSEERkYYq4txUr2onFGjc9ZpeK0osAUF3Sy
	 AU0ijZi20qG2nZI08keEth0FvMK2gf9X/dVYGhDp1Tp0kyNSUpPKpK+ve9nq71nA64BYk
	 vMSrZrCKZrrlm2S57l9Zdk3ZfcU1FgVqyUyhfXBhhrYUxonh4+OnDxuc2khA/yYSSpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164034;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=G8VnDS9cFPQi191o7ROZuhT6yS918zw8zceDDgZY7MQ=;
	b=GpHqTaWQ4eoWt+Jjd07uM5Hw9lHmKlNiWHVozGZvqM5nUfQbdj5nA4UNIXH3r+nHsl8Q
	 Azp5sI+NMiopbQYgP5Cugg0W17Tf64XGIgi6H6LNcjD5/n46cx1aUhNXOXbtT2MxhC+mc
	 yizsdcySTag9Gds8UMqj14qDg27HHRVhsSh8yd5OaE2eMVavSOvqAGCPCJwkLVihsol5X
	 dGFZ7F4mcuH9xTF+QlxqujF5Eep8ZUz+lH/syKFZ17ISayl04zUIIlzLQ5UAy+Pced9t0
	 QpWPeOLWpbGUAFdUbqKzElY3CYbuni7OYf0oOyDhpSjinMHD9+ain4d5DS/8+/ATL4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YHwNVy/Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA4B606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 22:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHwNVy/Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8811F0089B
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 22:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796164033;
	bh=G8VnDS9cFPQi191o7ROZuhT6yS918zw8zceDDgZY7MQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YHwNVy/Qq0DLV4d3dvICRfFNFx4agwSK/Z+/3isXxRvySPcKliIo49PXvFrx0wJnC
	 +Zs0Z0H/8V35++he+Rct04lBAMy80FQaXeJg9EhxpXRseKEkbl5MiCiYzEZqnApUoi
	 Mt7Qrra/0TqRT7tgiXI1Wsk1MPKEXsr7CBnwCVboaiST/GeuXkwjvGhfaFQByl2yMJ
	 oAVB8oALTiD64JxHb/ctFx59eB6G3GyoXeWCyY9tZGBEchNsVF9Qi1ksVFSb87FQfN
	 eH52yqQmQDFqFtxrwtCEk4ylVVV9U67ldh2LS6UAjiwIOGS4poBgtKH+X92Ck2VD/8
	 72OqtnjX2oINA==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3adf9b1f5aeso113477471fa.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 14:27:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHpV/AhSMTjoRTWMejBkgGWrb38Xb1B3/LaBLZP1X1p00RnrL+gfPcuNgS3IRFtRm9emz3S/Cs6xbaX@vger.kernel.org
X-Gm-Message-State: APuU4Z+nSx6vVT2S31wynUjsPYoa9wxjpHn5/Z24pM32DSET5NTjTVc4
	aFs0ddWsO+qdIKtQV+f0Nc+sukjX6tzWw/VFVu2UX3sdODlqkcvjKAwgUUuF9cIzaMsCXUGK8oq
	ogf3oCcLVmplsZeGtaARYRBpzboRPasw=
X-Received: by 2002:a05:6512:239c:b0:5c0:6a:3fd5 with SMTP id
 2adb3069b0e04-5c1bc8a6694mr10242929e87.22.1796164032615; Tue, 01 Dec 2026
 14:27:12 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201145624.30092-1-vikrantyadav4802@gmail.com>
In-Reply-To: <20261201145624.30092-1-vikrantyadav4802@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:26:59 +0100
X-Gmail-Original-Message-ID: <CAD++jLmnj7Wbc8ABpBVKm=H+a6cUDm+gsDcqfs=VfVkgsBMcBQ@mail.gmail.com>
X-Gm-Features: Aa3M54rkyO685QApb1clhwCBJ47SXMDkJnGvE5IiDrmk6uOql2BfLKgt0ogKpIw
Message-ID: <CAD++jLmnj7Wbc8ABpBVKm=H+a6cUDm+gsDcqfs=VfVkgsBMcBQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: airoha: fix parent IRQ vs gpiochip registration order
To: Vikrant Yadav <vikrantyadav4802@gmail.com>, John Crispin <john@phrozen.org>
Cc: lorenzo@kernel.org, angelogioacchino.delregno@collabora.com, 
	benjamin.larsson@genexis.eu, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:56=E2=80=AFPM Vikrant Yadav <vikrantyadav4802@gmai=
l.com> wrote:

> The parent IRQ was requested before devm_gpiochip_add_data(). devm
> releases resources in reverse order, so on unbind gpiochip_remove()
> tore down the IRQ domain while the (shared) parent IRQ handler was
> still registered. A late interrupt could then call
> generic_handle_domain_irq() with a NULL domain.
>
> Register the gpiochip first and request the parent IRQ afterwards, so
> the IRQ is freed before the domain is removed.
>
> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>

Looping in John on this one too.

Yours,
Linus Walleij
