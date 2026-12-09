Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825557;
	b=YpwPr6HdozLMnF4hM7D4NYJAu3qma7DVWqQosYyz5S9cAOvxSa/Ie3HHO+rqyfATCTx7
	 zKPTrzh4huownK9qdwtXUWj5TFt96PIb6CCSxXzGQFLslUz5Js5fCrwzn/9lGwEBJB92+
	 jXeIp7LQr0/jtLHuYsb7Bo4UoUy/4v10VgIM7jocRB6R1Vxhdvzb5KmSs8pbWkplXIQ31
	 P9Qqe56fhNrvGqom0X3sVMcsC7dphRKXDHkfPn6qy/X5jBPg70fim7uaTratN9twHFSg2
	 AOO2TsI7Ac1YgmgNc4pZaz5o7DxeleMtpdOeQKyIoxfnV12fV+UYcPCzpfU1fUav5NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825557;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sdLYeixzQdsktJbBI54M+T4A4Nu9HsiBpHDWqMQbPDw=;
	b=NDUc145rEW3yb48D0+UkSh1XuWnYzTC80I8pLcy57ZcUFQDJysWJvKI8AdOdOsCpBEQO
	 AHki2iX3t5lBdv6h83UAslQoWvy5nFCxl+JHbZJRWAsstYUDKT80AKE79ow2EnWzrjbRi
	 IKdN/PoStm+qRnALi+tuG22u7DrxpwJpy3ylNHHm/YB09e2fh5uk4VaRATNVNixQj+LlS
	 EQoUNqhDnOhRGamxF7UIG0juRVbQKhQAmLbFQm72VioOs5Fpm5wLfBvBEyWX+mQwC4DoL
	 MIugdQWEdinLho4JlQPAYfNzmvO5sbxI4LnigSCLXmBSCjLxMfkefQokkDSPSUOaaTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRq1tOoV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A5917606A31D;
	Wed,  9 Dec 2026 14:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRq1tOoV
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B8EC41F0092B;
	Wed,  9 Dec 2026 14:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825557;
	bh=sdLYeixzQdsktJbBI54M+T4A4Nu9HsiBpHDWqMQbPDw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fRq1tOoVjtXxiogXylhHzv2ZG7YrglgK4dr0SPmltb7qBVfKGMRgN0BNt89m5iiM8
	 5N58GpxGaLwwVdJhw/nf0dWJWIOMtxzD8LtcdwnJtwNaqofNsQXJljN2xvIp3Rlc3f
	 Rc2rtG2eqtppQR77AEUK3s1Is+yL2/BsTn+NZWZhv2+6DbpBlzWbdMoLwd0WAA7JJl
	 s3R4R/KjXHrNPjxKc2z+AMbL1hQ4IYVqFT4FdFId4MTI7p8WLU/8H0aaBIuNDQoanA
	 3iOVLossStfbtEW57XWVWZ7z2OltkcnjkFMA47xNRHCany/LmFQ8ZYOFWsQY4oFbn9
	 RKUnaBhp4oAzg==
Date: Wed, 9 Dec 2026 15:12:33 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 2/2] pinctrl: qcom: lpass-lpi: attach all the power
 domains
Message-ID: <focvhz3rfu3p57o6vfqt42lzd3xnkeuwtaf5qapbrzxfkwoddm@kiiouvpsi6a7>
References: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
 <20261208-topic-sm8650-el2-pinctrl-v3-2-e48a2a7ac84a@linaro.org>
 <42bg4ahyukisjrtjxoi2qifuy3ux5hvzcg64v6cb5twzizfswf@pfgkbfoiko6t>
 <8c2c2fee-18c9-4ad0-b0f6-1277cafb1dd6@linaro.org>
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
In-Reply-To: <8c2c2fee-18c9-4ad0-b0f6-1277cafb1dd6@linaro.org>

On Wed, Dec 09, 2026 at 10:28:16AM +0100, Neil Armstrong wrote:
> On 12/9/26 10:08, Bartosz Golaszewski wrote:
> > On Tue, Dec 08, 2026 at 03:24:05PM +0100, Neil Armstrong wrote:
> > > When the LPASS is not handled by the ADSP firmware, the LPASS TLMM
> > > block lies in the LPASS core and audio power domains, but the
> > > driver core won't attach a device to multiple power domains.
> > > 
> > > Attach all the power domains with devm_pm_domain_attach_list() so
> > > they get powered on when the TLMM registers are accessed.
> > > 
> > > Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> > > ---
> > >   drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 9 +++++++++
> > >   1 file changed, 9 insertions(+)
> > > 
> > > diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
> > > index 02f678fa75b1..1b1d0f4bddb5 100644
> > > --- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
> > > +++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
> > > @@ -17,6 +17,7 @@
> > >   #include <linux/pinctrl/pinconf.h>
> > >   #include <linux/pinctrl/pinmux.h>
> > >   #include <linux/pm_clock.h>
> > > +#include <linux/pm_domain.h>
> > >   #include <linux/pm_runtime.h>
> > >   #include "../pinctrl-utils.h"
> > > @@ -37,6 +38,7 @@ struct lpi_pinctrl {
> > >   	struct mutex lock;
> > >   	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
> > >   	const struct lpi_pinctrl_variant_data *data;
> > > +	struct dev_pm_domain_list *pd_list;
> > 
> > This is never read, do we really need it in this struct?
> 
> I guess it can be removed.
> 

While at it: patch 1 has a typo in the subject: s/domaines/domains/

Bartosz
