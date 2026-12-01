Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107298;
	b=IvL8Wwsao+tdcr4HymKCTrhXKcRhZm4fjONK0fYt7e26IqsKI2hsMwaA0KxdVvx3Bju0
	 +X3nsxOG5lG4qI4Gcm25odSQ8TOhDDzphP5x1vGCRnESdBBetc4KmQ9ym7GbmtzA+tqR/
	 tjKCxzm6Q4UHcjQYAm/p405fZHEa1xljLC6s3JVQm8h8irVsXWQhIgyMhk8uXcBCnX965
	 EZyvXi54SElJvOQRGQw/iHxNIDfxM5tX2uMVIl3OpMUBnHaBBi50YUAKZ5UELc4q2ahQD
	 a+eqUGp3LlKlvvNQl4ZZXKHW3FFL5S5b15y3KKnpir5l4vmwQrFd6mPK+DtavMIQOcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107298;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=wpKPml2R4v1/b0fFlX3gezvmTR4i6AO3k0z2bJ5RIws=;
	b=v2wFssZ0r0sQ/6WE4KDTh5NPVtH/M82e3yKT1cqEcAmqcgIzWFUc2fpPvDvI3CWeWMSX
	 A4zvUTUt/prJGlLv47mKhhWB7cd1aFPpiFu6jrbe2FOOjL/Z1CHdooqAXuRiohrBBeOad
	 8tEFS/JokkI25WvfDnns27SdLsF9evUm4dFuzOkdjAPlTs/vquV0ZFr2trk5QD080sMW1
	 oCTymcdv9gJvTkvOSKrtDeHjWF8smH5zqgkPyjOBsHZk8ETJ1X8pK0l4moVKyIrE1xhwY
	 6zzHCPbyYQzNRVXGOff9IqyIzGjghW6TdtAa+NOmSSsEV14jbk/RyTrnaZhy4kXfcDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94183606A31A;
	Tue,  1 Dec 2026 06:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94183606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from yuno-loong.localnet (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id 136E181E;
	Tue, 01 Dec 2026 12:11:28 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/2] Add Qualcomm Netrani TLMM support
Date: Tue, 01 Dec 2026 14:40:41 +0800
Message-ID: <XCLnP1w9THaVXgFnzBkrmw@krgm.moe>
In-Reply-To: <20261201-mighty-inventive-crab-d13a23@quoll>
References:
 <20261127-netrani-tlmm-v5-v5-0-f60f7b45c3dd@krgm.moe>
 <20261201-mighty-inventive-crab-d13a23@quoll>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On 2026=E5=B9=B412=E6=9C=881=E6=97=A5=E6=98=9F=E6=9C=9F=E4=BA=8C =E4=B8=AD=
=E5=9B=BD=E6=A0=87=E5=87=86=E6=97=B6=E9=97=B4 13:35:51=EF=BC=8CKrzysztof Ko=
zlowski wrote=EF=BC=9A
> On Fri, Nov 27, 2026 at 08:51:55PM +0800, SignKirigami wrote:
> > Add the devicetree binding and pinctrl driver for the Qualcomm Netrani
> > (SM7435) TLMM controller. The controller provides 142 GPIOs, pin
> > configuration, eGPIO, dedicated SDC/UFS pins and a PDC wakeup mapping.
> >=20
> > Changes in v5:
> > - Move GP_MN on GPIO18 from selector 2 to selector 4.
> > - Add GP_PDM_MIRA on GPIO14 (selector 4) and GPIO15/17 (selector 3).
> > - Add GP_PDM_MIRB on GPIO59/60 (selector 2) and GPIO61 (selector 1).
> > - Add RFFE0_CLK/DATA through RFFE4_CLK/DATA on GPIO76-85 at selector 1.
> > - Add GRFC0-GRFC9 on GPIO76-85 at selector 2, plus GRFC12 on GPIO86,
> >   GRFC0_MIRA on GPIO87 and GRFC10/11 on GPIO90/91 at selector 1.
> > - Rebase onto the latest brgl/pinctrl-qcom/for-next branch.
> >=20
> > Link to v4:
> > https://lore.kernel.org/all/20261127-netrani-tlmm-v4-20261127-v4-0-a774=
15255784@krgm.moe/
> >=20
>=20
> Please keep complete changelog here.
>=20
> > Signed-off-by: SignKirigami <prcups@krgm.moe>
> > ---
> > SignKirigami (2):
> >       dt-bindings: pinctrl: Add Qualcomm Netrani TLMM
> >       pinctrl: qcom: Add Netrani TLMM support
> >=20
> >  .../bindings/pinctrl/qcom,netrani-tlmm.yaml        |  144 ++
> >  drivers/pinctrl/qcom/Kconfig.msm                   |   10 +
> >  drivers/pinctrl/qcom/Makefile                      |    1 +
> >  drivers/pinctrl/qcom/pinctrl-netrani.c             | 1489 ++++++++++++=
++++++++
> >  4 files changed, 1644 insertions(+)
> > ---
> > base-commit: 55d571be69fa9b1ecf8b417fdf768c4eb8b28d23
> > change-id: 20261127-netrani-tlmm-v5-b798d86c3837
>=20
> Heh? What happened here? How are we suppose to track this changeset if
> it is changing EVERY time?
>=20
> b4 diff '20261127-netrani-tlmm-v5-v5-0-f60f7b45c3dd@krgm.moe'
> Looking up 20261127-netrani-tlmm-v5-v5-0-f60f7b45c3dd@krgm.moe
> Checking for older revisions
> Grabbing search results from lore.kernel.org
> ---
> Analyzing 4 messages in the thread
> Could not find lower series to compare against.
I am sorry for always creating a new branch for a new revision, which breaks
old change-id of b4...If needed, I will resend v5 patch based on v4 branch =
to
keep change-id same, and with full changelog.

Best regards,
SignKirigami
> Best regards,
> Krzysztof
>=20
>=20




