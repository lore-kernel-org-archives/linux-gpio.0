Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453865;
	b=EDd4jPmIDJpGudaE+XdRXmBHQJLSdb6GhfEkOGNdbnZhphtpQVJd0V3tSIe76zBI8/dw
	 ZyqmgUJeDQRlx260UQHRYgbLHiyh/WJLmtrEVZ/2J+6XZGkJ1XCcC7a6CmgR7iD2xNUJs
	 K5KPxizof8dyHZatUBxhUtkO1daIAkKLdrwNsUqhOpFE9btzaAv6fXcV6Vz2+r3rAR/TA
	 rm0HWElx4XMM7xP/VG3YBrW0g5Flu3rxihivtGZdU7npGAJzkxh2I73SapVZMkYA6JQd4
	 g7dA9+q9yV41wNK9e7Uu7HIR5S+szLxIxWgGXhIHUbhoPUoyioq7MfvWdfgs32bDHmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hFff5eTvgD6pkYrn1OyhAV1ijydUCBROON7lySssWUU=;
	b=hj0UyLgEEFTKi4atAopdxEXPTV/8KkHtv0Yzjop7oloFQN8TLxnELFtHJ6RWF0DaPclV
	 UvyBkGrpOrNSROtlJEcdU1JAFENJhP069fBbJ09OE0cfs7rv6rQPkKRwyj4mxfEsMS3h9
	 tusmtcVFGpMGqqTG+LQDuwTx7Uivq8G5sABVvcTSB3y96F/79WXztpbOVvCjr+OBKf0UW
	 xM564W/1jrMzQHbYcjaekzkmquRmwjtX84Cm8DQcFfiB28QDpjRKI/ZgR4qYRZvLcrtZw
	 mPReN7xDvPH2DyAPQG7LVQevf5tBXGJ2G3nefMvmeh6Uf07NYZ0URbP7QOEsj3dqt8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcEaE71I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15B8606A322;
	Sat,  5 Dec 2026 06:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcEaE71I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D9D81F0092B;
	Sat,  5 Dec 2026 06:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796453864;
	bh=hFff5eTvgD6pkYrn1OyhAV1ijydUCBROON7lySssWUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LcEaE71I1ynr7SUjdDzOJaiupoAL3Fp33NHgG/AFWs2v3NogoVhubp3yAOWQD2bGq
	 100JETRRBZ9U3E57qlU56sjUdgamZlm1B9C2XANLGquLwzXcPrKCmEY6agB/yzxYxR
	 QrOLifNutYGIQO0Lz0ne+EG/TyzsAunZude2IqPJ1aiAJyP/Eu0GuGj1EnwlwM4vwr
	 XsP4c8gNvkh7StiCMqhVplkaNDTt0Qwj/OfrjAUzTGNymWn2jxdLB8vMXKS8Tqf1Vc
	 4aAeIUFPlG5vN35kWWpizW9sdfkUCF8MLq/b+JItsS7rCs1AoWRRQ8uTADAOBgRhYP
	 XN0a4VyL3X+dg==
Message-ID: <sashiko-outbox-251167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/12] pinctrl: max7360: Pass parent fwnode via
 pinctrl_desc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-11-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
 <20261204-pinctrl-fwnode-fix-v1-11-8589cbd35fb2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 06:57:43 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: max7360: missing Fixes trailer for
  max7360_pinctrl_probe() bug fix
--

commit 84ac91dd7a7b09628ca273e7cd8b6c558e59a762
Author: Dmitry Torokhov <dmitry.torokhov@gmail.com>

> pinctrl: max7360: Pass parent fwnode via pinctrl_desc
>
> max7360_pinctrl_probe() calls device_set_of_node_from_dev() to copy the
> parent MFD device's OF node onto the child platform device. That
> mutates a live registered platform device during probe and leaves
> dev->of_node and dev->fwnode out of sync, which leaked the OF node
> reference on kernels between commit 7b5b51b2b05c ("driver core:
> platform: count references to all kinds of firmware nodes") and
> commit ff4e64e69415 ("software node: ignore primary nodes in
> device_remove_software_node()"), and underflows any secondary software
> node attached to the parent OF node during platform_device_release().
>
> Drop device_set_of_node_from_dev() and pass the parent device's firmware
> node directly via pinctrl_desc.fwnode.
>
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[Severity: Low]
This looks like a bug fix for the device_set_of_node_from_dev() call in
max7360_pinctrl_probe().  Should this include:

  Fixes: b4b993c0e394 ("pinctrl: Add MAX7360 pinctrl driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-pinctrl-fw=
node-fix-v1-0-8589cbd35fb2@gmail.com?part=3D11
