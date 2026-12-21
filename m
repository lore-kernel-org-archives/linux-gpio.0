Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841128;
	b=RGt5vly/CVT3bvIoJe2+b7ATnDd+kJMNCaWo+7p602HAsLsBtqyIQ08uhIjCmRl9mKWw
	 vyhK4TRjpC2+2F4Nsp5ADdaftdDrBTvpKP98CXTTgpxXoyPjuDp4A+mrLhYMCP0UP9j0J
	 3gbmCLkV8iVJGf0ZgtrO7hM7IqOTV5pby2dpNr3KOQyIGNU2OhmrAjmEVA7PSUFgSEyY5
	 aeV6L6pPbKQPGG1icT/PtWUI/aSmtTda3qq8zTq5bkvwzdswwZf7qRHR/PCcBuoSbyYwa
	 K1jvrP2/vkVON0AXv67ALYX9yjQmUPdRJ/UPxasQ5dvnOj3D8w0nYskSopCdz+xs6OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gpsmt7Gv0o4tS+MdO6cGEvWabetx+zGgo03OVYB7XQA=;
	b=X1RR2ruO4HdFToLF6rUIH9S9diYlNUgEqK62a3QNU4odBiopmYWYlPe/NHDIpR3Qgare
	 Rx1KC14qxUhJEVVA+7UR1SsUw/OSY+NsIfLjE7PNXR3SStyEDqFCjLD6uHv+PNa+f/P6N
	 XYWNDU89z+Ztq30e4NSpb0W/EEsUA/cUn7xim4dt6No0xddizpLubXbz86uXWlyeGWWSU
	 j/UjvuGk/LSaN7QimfqsGs6kd4VeYMrB2P3mIG6s43fZxdpb+gKA/iXNLOe4es6vRhn3U
	 HW25AVAlwgUswJ+SbQGj2ovEVfF75DUKoB0R85MQ8Z5Nl1AdeA+dof6otmcQrmuvkxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfQdwYqJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA88606A68D
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 08:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfQdwYqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CFE51F000DE;
	Mon, 21 Dec 2026 08:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841127;
	bh=gpsmt7Gv0o4tS+MdO6cGEvWabetx+zGgo03OVYB7XQA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UfQdwYqJ0X4v+mO/IrmODQ8losyR05x+1k13Qi09o0F3O7itf+0khqDFQErXFsVrP
	 qdlswTJXDRKPvhVXCQsYd0to+MW3YeAaVERYnMJvBUz09JJC5Xi6q2MBoHd/yJplUN
	 bCa++44n/d+UPONDy3T21Y0UvLKyiBo2Ao/AK2g6WUUDafOKyNMiJtHpTySPZJmIU1
	 x+qHLhxh3WXCNTS12dEvOejsd2Ld72LVAyjgtZf2E/6+Nnj4mSPh5dh5kmgGCo75fD
	 iFJ2fVG5zjOFjYxQ1egDQaLVlRDEpeQ1FKaWxIi5TwlZzPRy03qiZWSCJbzQIJ6Fp3
	 pJysd4WvAHr7A==
Message-ID: <sashiko-outbox-281196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] pinctrl: mediatek: common: fix MT8135 input-enable
 and schmitt bits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261221-b4-mt8135-pinctrl-fixes-v1-1-054e384f8299@enser.io>
References: <20261221-b4-mt8135-pinctrl-fixes-v1-0-054e384f8299@enser.io>
 <20261221-b4-mt8135-pinctrl-fixes-v1-1-054e384f8299@enser.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:18:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: mediatek: Fixes trailer cites reverted commit
  9f940d8ecf92
--

commit f42ed19c78e283e787835902ef944b6d241d70cd
Author: Erik Peterson <emcp@enser.io>

> pinctrl: mediatek: common: fix MT8135 input-enable and schmitt bits
>
> mtk_pconf_set_ies_smt() has two bugs on its generic path. Only MT8135
> uses that path: the other SoCs set spec_ies_smt_set or do not support
> these settings.
>
> 1. The bit is derived from the register offset instead of the pin, so
>    every request changes bit 0 of the port register.
>
> 2. The bit is written to the "set" or "clear" alias of the register. For
>    IES and SMT on MT8135 the "set" alias stores the value instead of
>    ORing it in, so each write clears the bits of the other pins.
>
> Derive the bit from the pin, and read-modify-write the register.
>
> On an Amazon Fire HD 7 (2014), the eMMC pins request input-enable.
> Without this patch the inputs stay off and the card fails with "Card
> stuck being busy". With it, the eMMC works.
>
> Prepared with help from an AI coding assistant.
>
> Fixes: 9f940d8ecf92 ("pinctrl: mediatek: don't hardcode mode encoding in =
common code")
> Fixes: a6df410d420a ("pinctrl: mediatek: Add Pinctrl/GPIO driver for mt81=
35.")
> Signed-off-by: Erik Peterson <emcp@enser.io>

[Severity: Low]
Should the first Fixes tag cite 21c423a6511f ("pinctrl: mediatek: fix mode
encoding") instead of 9f940d8ecf92 ("pinctrl: mediatek: don't hardcode mode
encoding in common code")?

Commit 696beef77521 ("pinctrl: mediatek: move bit assignment") reverted that
change to mtk_pconf_set_ies_smt(), and the offset-based bit calculation was
reintroduced by 21c423a6511f ("pinctrl: mediatek: fix mode encoding"):

  Fixes: 21c423a6511f ("pinctrl: mediatek: fix mode encoding")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-mt8135-=
pinctrl-fixes-v1-0-054e384f8299@enser.io?part=3D1
