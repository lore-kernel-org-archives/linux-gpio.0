Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908656;
	b=r6i2TbqA/GDX80bL1+HTXUlVWzOAEoNjV8lJvFs5HKu3gTuMSR6oOsuOeTRJ4EQKIh3P
	 RQv1DrMeUUsqgR9Tu085Xr/VZALO+Ku0nNWoz97IUwTntnV6Gr8xtU1P6mM7hMml12swV
	 jgBPHwOegPlnaAOwnJ0Fpiziu8+iZAukDkUYP5BZByoB8RXwonBSCr90RYdFwBrVppfHn
	 2BznrdEjzuv2S8h8y+05AjiAFTExYZThr/AJsERbtSNxHRTs2EEVAG4UgHuKoWW049E3B
	 bH0c3wbkyc74JMc+asoKaC1ep/ul/AEhxMCg1EueYjiMdlv2sBReurkuu5q1CQ2/77Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908656;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=j8oEjyN1Biz0AE5gqk77ubUOdVdagJ2ZREtEliSo1ms=;
	b=LfxZeiN+tmqW/MdyAKu2jLS2uQobKKiQ3NDOO3GGXJPGC+oUcBpWZMSAzO2YDFPI3Gg7
	 +EOLIaZVLhSt9OfWnaw/3xhArX5KOJKhKNuuraHO1ESK9dI+O0kjzmXwDxnBVycnfLSFn
	 enQJp/4ota1mOIiICFpdMZXhITXN1FtfSXk66T7Zr4q6VQ3UcXJmHALWt7pnCbD/9Q08g
	 wkGtue76LWZ+1pvCfabDM3AgJSrYHdmW1DFVD1PvyMP6BULzqP2RCUR1fwAEFEbAx/6X7
	 3hUgcL7HKxDIIzm75iMp54Hn+h09nzVEk2SyXHLEJK/FpQ7XeLvOIbXA0oLbL9SZwJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpPMH03Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866DA606A325
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpPMH03Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639301F00A18
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908656;
	bh=j8oEjyN1Biz0AE5gqk77ubUOdVdagJ2ZREtEliSo1ms=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OpPMH03ZArjmlJp1E0/F8sERpxDna6XFnRYRLPGeuk/TaBuTS4R5kx5meX4cim8Zu
	 bEY7bkVKv0ikC2CAg7YDGndJcL5VCR9PmRBr+lk7DDrstDP6nFj1WV2S2iyqrq4+bm
	 zyM+yRcRlqLccVc+plEt5nAOUQ06mX9xLqmS4lB0wyShSMStNa304pZv1nL+C9K/Kb
	 woRgnWu9fVTthQOWFQlLClxE1V9p/+7mcOPrn4bSRm9AvPOFClGetoRHx9dFRDLmCa
	 x+G88hs5kPpc0t36KCzl5K3GA0nnki30mAnq77OxijbGC2DSPs/4bVodrKuB2MEzZt
	 9vUGFwk9TvQTQ==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b03e9a2e78so16992511fa.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:17:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHUVjHT1fJL4nwJ7CqAeK/MgUe7tyJTi3arHBPFxbX9wgxIZ1yoh6SFjEVecDoDTS5q3y6tBBBJL6yo@vger.kernel.org
X-Gm-Message-State: AB4q+uH9ik7tggHDWGvLeSEHv6ja8vAY7WndJ/a73LwYwklxnhsxFNOf
	nghCZ0h9nrDfrvGDH0cnWaI4hbV53pEKNxPtrFnu7FJ8xlaBCLIPZllR5m2uPO0hVaFNzwk8aiQ
	jhNc+RGcdbdSsfk5OOjuRY0RzwpWCHM0=
X-Received: by 2002:a05:6512:1103:b0:5c3:9bae:198e with SMTP id
 2adb3069b0e04-5c3b4c1a817mr1477627e87.29.1796908655178; Thu, 10 Dec 2026
 05:17:35 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065249.2425224-1-praagarwal@nvidia.com>
In-Reply-To: <20261119065249.2425224-1-praagarwal@nvidia.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:17:22 +0100
X-Gmail-Original-Message-ID: <CAD++jLn4xM0C3FdkRzXHWWGk8eKU5XR9npwb0eBgAG0Kx4mvhQ@mail.gmail.com>
X-Gm-Features: Aa3M54pgZUIf3eQxd_EnuKD64-RjlsD1ldGP9pWyukK7psewj2DktWgvGf0wYyQ
Message-ID: <CAD++jLn4xM0C3FdkRzXHWWGk8eKU5XR9npwb0eBgAG0Kx4mvhQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] Add Tegra268 pinmux support
To: Prateek Agarwal <praagarwal@nvidia.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thierry Reding <thierry.reding@kernel.org>, 
	Jon Hunter <jonathanh@nvidia.com>, Prathamesh Shete <pshete@nvidia.com>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Prateek,

On Thu, Nov 19, 2026 at 7:53=E2=80=AFAM Prateek Agarwal <praagarwal@nvidia.=
com> wrote:

> This series adds pinctrl support for the three pin controllers (MAIN, UPH=
Y
> and AON) found on Tegra268. The pin, function and pin group data is
> self-contained in the new driver.
>
> Patch 1 adds the ARCH_TEGRA_268_SOC Kconfig symbol. This symbol gates the
> Tegra268 specific support code, and PINCTRL_TEGRA268 in patch 3 uses it a=
s
> its default. It is kept as a separate patch because drivers/soc/tegra is
> merged through the Tegra tree rather than the pinctrl tree.
>
> Patch 2 documents the three compatible strings and describes the pins and
> functions they provide. Patch 3 adds the driver and the PINCTRL_TEGRA268
> Kconfig symbol.
>
> Patches 2 and 3 build without patch 1. PINCTRL_TEGRA268 only references
> ARCH_TEGRA_268_SOC in a "default m if" expression, and Kconfig treats an
> unknown symbol in that position as false, so the driver simply defaults t=
o
> off if patch 1 is not present. Patches 2 and 3 can therefore be applied t=
o
> the pinctrl tree independently of patch 1, and no temporary build break
> occurs if the trees are merged in either order.
>
> There is no Tegra268 device tree in the tree yet. The device tree nodes f=
or
> these controllers will be posted together with the Tegra268 device tree
> once that work is ready. If it is preferred that the bindings land
> alongside their first consumer instead, patch 2 can be held back and
> reposted with the device tree.
>
> Changes in v3:

The v3 patch set applied!

Sashiko have some moanings on the last patch. Look into this
and if there is something to it, follow-up with additional patches.

Yours,
Linus Walleij
