Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308223;
	b=zbrX8l1XQQZTB/JwecFlHTeI/+H8BNoSeF1DaoRaG75hKjm2jLzSSnCEPK1uCtj438sl
	 wHKQ0NQKGfpM74Db8qhgRQBTuGBYossud87U0HOIrYacW0f0Q7UgaDYqgbHzvDIX6++3s
	 LryGHAdWhf4aNrNN9w3/8X9BTo6/PlgaeXg7gE10HkrBkHeBCTAoDnK7ROznB7QtyEKSg
	 OAzm2WrIUNL2AMNK+ZL/X4aiG4I7jclZd21JoBBP9aCJomZ2MAnO507QDlarewptkvuvt
	 JgflW/NqJCND6z6oLReOhWMOAKmv6JVXAh5JERn303wDdtBCXTVDHMJtV9z/zI6orXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308223;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UEiIB/peTTO7/Do4ZWE4RcjxsNZlT/4KtfteB3blR3s=;
	b=pGVNgIhZxYJbTV58ERENJX4NX2FcKcJJoUExFBoCBP5uZBq+4aqfratKUd8o5319DzW/
	 YQy7Lms2niTna+0AWjM+3XPLhzWNYFy+t4crm6jvcUjhuPtsxIgtfbxZJFRaXY9BY7Ilw
	 VLeB6AC+NeSKSohOKdrDc6QkOWcpEpz2bcFE8p34PFYWCxxhD52eqyUUoFmb1mqyuQ2eK
	 FdbbPLPfv596idVPArQlbMePw6+fJmE4sypwFiDhSWWVrtxZrvwv/PXdbz9gdImWlIU3f
	 IiXb0BcNIallZ+MPuOcLPPdweFjGfr7V+C3bTIFaYfAqD9t2SvMgxQqKBqcxnAxzmhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nMneKxS/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 10752606A322;
	Thu,  3 Dec 2026 14:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMneKxS/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 147501F00899;
	Thu,  3 Dec 2026 14:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308222;
	bh=UEiIB/peTTO7/Do4ZWE4RcjxsNZlT/4KtfteB3blR3s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nMneKxS/NHITT1ZQ444QzXZZbHMrgRNmlwlYjoZlv00T8wLJc0z826HFQ5y68cTXs
	 t3GNPYZncicgomqiPbGRUuIvma3jx9dBTsDR3PmmePt22JpBFjAsibCwR4RlHUR45l
	 gdJSbog9dMshwVHA+z2lc4mA9iGSEmBYUV8bVdcM+R9GRDGckChNktooG2LnotEJZ0
	 VRUC0LefyMG1mSBSXa84T9sWBnpPl/3LIh/w3smKlSMbqwdpr4NWgDXaE0wUXoyNoS
	 gDx/Hs3KvD2elY4VX9ebeizCLrxDgXFMYvwfwv8d5GtYa/p8275zCd75pjPQjExCd9
	 LZTgpIMXnw/tA==
Date: Thu, 3 Dec 2026 15:30:19 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Yadu M G <yadu.mg@oss.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: qcom: Add Seca TLMM
Message-ID: <4cmn6d5bm7wvt3nbscglhg43rcrxtnruvi5vijr6rgjyxj66we@y3t4y3sau2aa>
References: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
 <c4cf2f1fa386fb5ad4d58ecd87882579b336ecff.1796221003.git.yadu.mg@oss.qualcomm.com>
 <179630512823.127483.10079849929146939787.b4-reply@b4>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179630512823.127483.10079849929146939787.b4-reply@b4>

On Thu, Dec 03, 2026 at 02:38:48PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-02 19:46 +0530, Yadu M G wrote:
> > Add device tree bindings for TLMM pin controller found in Qualcomm
> > Seca SoC.
> > 
> > Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> > ---
> >  .../bindings/pinctrl/qcom,seca-tlmm.yaml      | 135 ++++++++++++++++++
> >  1 file changed, 135 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
> > 
> > diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
> > new file mode 100644
> > index 000000000000..be683e31332b
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
> > @@ -0,0 +1,135 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/pinctrl/qcom,seca-tlmm.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: Qualcomm Technologies, Inc. Seca TLMM block
> > +
> > +maintainers:
> > +  - Yadu M G <yadu.mg@oss.qualcomm.com>
> > +
> > +description:
> > +  Top Level Mode Multiplexer pin controller in Qualcomm Seca SoC.
> > +
> > +allOf:
> > +  - $ref: /schemas/pinctrl/qcom,tlmm-common.yaml#
> > +
> > +properties:
> > +  compatible:
> > +    const: qcom,seca-tlmm
> 
> I am even more confused now... I understood that other teams are working
> on seca while you are working on secaau, but this above is seca.
>

Hi Krzysztof,

I'm in touch with Yadu, we'll drop the secaau name and switch to using
'seca' exclusively.

Sorry for the noise.

Thanks,
Bartosz
