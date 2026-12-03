Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305132;
	b=Y1Qf6elfDdnR4gOGxirw/mkyufiPdOXy1Di8RN86houy//mI46BDY4rPGMYi5zcsO/6H
	 9vf9cOWkZ965HzgtWp1fuXO+rBSMRB3Qo6ZQpBFpgHk/q0S70YjZmADISXUzfvSvQZpkD
	 5Vj3TkXriuj3RAXFD3SF1Deh3ue/tkWapmqaiv2paiWBap1/wEsKqgLuHSww9FipC3SwS
	 5kBceP0XuobZKNjRqsedDt94yaHBTB+7Nh+U8GdlFTISTVDBW29jKWOTwbPPNdGpRkhLD
	 ZoaPHc6AmunCG/kBq2hU29Ss+w+Jb7ThcHx4sRKkX+RI/qaaNSOXY0IyCQ8nX/B4+0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305132;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=KUfmHxYUe+qMcWZYnSOw7hopajrum7NQw0I1W5Kovl0=;
	b=MSyeGqHvBOiKeSs5z8f1DBKCW8ejtea91MhCne8hpRRLbHEf0e4BSpZAEfeD2icpV1Nl
	 Cct1g+zwHENozeePSGJqVYM9N6PjsYlzcyyXx7+V9dhhNKegk0fOodCXQcaUAFlrQ1MvH
	 lyZQz3hv87rNwsxA/ltNmjZA4UizkiSpD5K84HvO2UtRS26HAgCJ1IFL2A18rHZwxSM+6
	 FLkdPdRb7+mUQIfqyhOgzT76kUrz2tSmjTCpWOcwaA/IShyVB9F4015yN37FWVrUA7BaT
	 wq2/CKkE/miw1JIoOT7mSZHsPHVU6JkNOsbYJ4hqssWE5l18rlqFMHwq+rTB59hl89Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juj+f2mZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B2A606A322;
	Thu,  3 Dec 2026 13:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juj+f2mZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC2801F000C1;
	Thu,  3 Dec 2026 13:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305131;
	bh=KUfmHxYUe+qMcWZYnSOw7hopajrum7NQw0I1W5Kovl0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=juj+f2mZ7D6R+JihzuoRVEUK93z8f6XU3tbcnib+x77TKB15nkDePbk2R08m2B38d
	 +x+q5cz59xpeC5gB2vLvJGJQwUTZ2gVIJgwx/XL7E7Dazkma4bSKlJfJt2Puq3jYIU
	 r+QomYB6qwC6yK20Gblvxvfu3Pvrtf5HwfycSYUez9YbTn98s9r3jJ/6TmM6VhJ3ak
	 yCUD2F5Dqhr15biQL4fG1PNV3ylPMV2/KGPYvxlnX6MX3xt257do4dno/RdFBrsAfT
	 1dpenPhGARjDT+Qy3HuW7OK4b89kU1vRmjxUH6eCrAIE5xED+jnCp2ywbTBRC3VSB8
	 d291OHY0N5ddg==
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: qcom: Add Seca TLMM
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <c4cf2f1fa386fb5ad4d58ecd87882579b336ecff.1796221003.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
 <c4cf2f1fa386fb5ad4d58ecd87882579b336ecff.1796221003.git.yadu.mg@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:38:48 +0100
Message-Id: <179630512823.127483.10079849929146939787.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 19:46 +0530, Yadu M G wrote:
> Add device tree bindings for TLMM pin controller found in Qualcomm
> Seca SoC.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
>  .../bindings/pinctrl/qcom,seca-tlmm.yaml      | 135 ++++++++++++++++++
>  1 file changed, 135 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
> 
> diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
> new file mode 100644
> index 000000000000..be683e31332b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
> @@ -0,0 +1,135 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/pinctrl/qcom,seca-tlmm.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm Technologies, Inc. Seca TLMM block
> +
> +maintainers:
> +  - Yadu M G <yadu.mg@oss.qualcomm.com>
> +
> +description:
> +  Top Level Mode Multiplexer pin controller in Qualcomm Seca SoC.
> +
> +allOf:
> +  - $ref: /schemas/pinctrl/qcom,tlmm-common.yaml#
> +
> +properties:
> +  compatible:
> +    const: qcom,seca-tlmm

I am even more confused now... I understood that other teams are working
on seca while you are working on secaau, but this above is seca.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
