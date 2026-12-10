Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908079;
	b=tO48dUDg3IEnCN798udPhQjqhHOx/rvsaqEKNeHRsiNjKT3n6fanXsX6eA5WGdCeJj2j
	 wuxilB+QM0H3fxhW6giInQBGhSmq1z/isvGmTdYrsaJj9W0OWebaQam7veAVX5y/1ZmnZ
	 hj63f081/XhA1I5DE3HzqTmsLZefZuU2ZqQf3wC5B+A7aQo6OvIzXvrHtvzxCti1+PpW5
	 D9V8uHLH2pV5Q+CfFWmDd2A33h8GLy/U7zUbiWfZHmS98m4cDANFakagprB4LhzPNCoF8
	 if/uxZj10yytZeIoDv0j/PQICcn51uUhcJi6HuYhmcLvuvjW5C0cI91Z5gIGqLra6GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908079;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xeguEnXyRcEidHyYSxYcqUbTVg3J3hoyoQLYF/LEi2c=;
	b=EIIN9roDM/Y43zZeSYTydVLT9e3PXt2lCGL9XziJDVyifevwg4Mk5Aa25RWBWfF4yUrP
	 VLOBVQS39xLHro90Ivu4WTC2Zy0RHkL0YAvZNhECNUs94DkHllT6usyE5uGLgXvItHrGV
	 S3dI0Ph2Gjm2oeY5VIOaR7HH27f1xS+mGyzAPE/BFl0laBkMQvk4n1tvCcy33UOLoH0X5
	 HJT34sRbInU0KX5Gux/7qOu2XpyBgXfqu5YuPyePbD8c3m1Zl2UPdMaAuEYE8/pOKVl+p
	 cZc3LFTHucpQ+90KdGYS+AmS06/ml/yXsYMkrFPFAHOLXBXlJWPmibeXIUE4j4rDClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fkm6ibcE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFA4606A327
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fkm6ibcE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65E71F00A13
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908078;
	bh=xeguEnXyRcEidHyYSxYcqUbTVg3J3hoyoQLYF/LEi2c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Fkm6ibcEvuamxZ3xIhiOn89A8q1RUrauc4leWO6g3HjIx018Mkq0AU3ANYDnD7TBV
	 9NP7PGZQYGmFQnMMI/A3BhBdSaBixA6IJAcUhbLJpJM/riiz+O5xcRd48kOmTK/YxT
	 0EBKpw0k43LPAV3XJ35HTx8xtcwqcTW1qjxhvS6iQ48+DJFjYXgf7kWdcNlKxO+Gyy
	 O34Amc7hur1U67HHIvvqO/9/06FfPs6ZDY0u1+3DCAT/OOQmYJwvz4u/CmqpNZ8b9/
	 DFtnpHjijW+Z5Q2pHEqxLGksocYkAXkDd0YwU6BlIYOxIm+EJ/r5imR9rRgg3szvd2
	 1gOF7gdkkn0Dw==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso503483e87.2
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:07:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF2woc1gUGWTXd2xupb2CaMRhHqIWRDuWx3P8nMASTqBjxpc3MNIN0RBP9UWneZ6GSPOPRmG+QCqUsC@vger.kernel.org
X-Gm-Message-State: AB4q+uHmWSB6v0cfWAbE+pzB6MjBUXTZ+hLnK44GhoFULZMuIJsvrpkB
	RbkMwV777FcTOMXNFZuYRTe3yJgFEd06ZPXuZ46yQA1hyJcWrUvwkuMaSAibZDOZTJJHVZ9G6XQ
	bpQvFjV0gbGDekibaEQO6jioIUqyVQmI=
X-Received: by 2002:a05:6512:3054:b0:5c1:488e:a069 with SMTP id
 2adb3069b0e04-5c3b4b31822mr1762136e87.13.1796908077677; Thu, 10 Dec 2026
 05:07:57 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106-egpio_fix-v1-0-569d220a4748@oss.qualcomm.com>
 <20261106-egpio_fix-v1-1-569d220a4748@oss.qualcomm.com> <20261110-modest-significant-ostrich-8dd408@quoll>
 <CAD++jLkpFWWSV55LkhAa4YfckDvzB6PrHWugX0Mth=cQRYkMDg@mail.gmail.com> <6493f02a-5880-4245-86f4-1e1bf00da017@oss.qualcomm.com>
In-Reply-To: <6493f02a-5880-4245-86f4-1e1bf00da017@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:07:44 +0100
X-Gmail-Original-Message-ID: <CAD++jL=MEFqXBXiCUuuoJypjaqWbLoNAZfv=cdJr=XsWncuOcg@mail.gmail.com>
X-Gm-Features: Aa3M54rwlnA2B33KzWC9xPS24xhzYG04R-xK9TdBMTrFEptS5y6jDhhZdQXUom8
Message-ID: <CAD++jL=MEFqXBXiCUuuoJypjaqWbLoNAZfv=cdJr=XsWncuOcg@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: qcom: Add qcom,remote-owned for
 ownership update
To: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Prasad Sodagudi <quic_psodagud@quicinc.com>, Rajendra Nayak <quic_rjendra@quicinc.com>, 
	linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Pankaj,

sorry I have a hard time understanding the patch set but I count
on Bartosz to give the authoritative advice on this TLMM
problem.

On Wed, Nov 25, 2026 at 12:24=E2=80=AFPM Pankaj Patil
<pankaj.patil@oss.qualcomm.com> wrote:

> > We have instances of device trees which are maintained in Linux
> > being used by e.g. secure world, U-Boot...
> > So something else is using it perhaps?
> >
> > But I don't think the device tree should decide system partitioning
> > like that. I think the boot loader should set gpio-reserved-ranges =3D =
...
> > before passing the devicetree to Linux instead, then pass
> > other reserved ranges to other operating systems in the
> > same physical system etc.
> >
> > Yours,
> > Linus Walleij
>
> It's being used by a downstream driver

We do not care about downstream drivers, all we tell downstream
drivers is to stop being downstream drivers and work upstream.

> which cannot update the pin
> muxing in any way and starts accessing the gpio's assuming the
> configuration to be as expected and the property is set in the dt node
> in overlay. More dt nodes will start using this property as the
> upstreaming of those drivers begins.

The this should be discussed together with these upstream
patches and not in isolation.

> TLMM is a reconfigurable block and the bootloader is common across
> multiple soc's hence it can't be responsible for platform dependent
> peripherals enabled in kernel device tree.

So maybe the idea of using a common bootloader across multiple
SoCs is a really bad idea?

I don't get it really. In U-Boot for example FIT (firmware image tree)
makes it possible to bake all device trees into a boot loader and
have it select the relevant one at runtime. Surely you could do this?

Yours,
Linus Walleij
