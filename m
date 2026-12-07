Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664864;
	b=vja4sHdG4IEzqKygvD1ClTafnMuChmUr3fFWp6wTmd0K/cjbQCQ/s5MKYIgI4Uvrhsh+
	 FFUx9nY6N692U6jF6qBCm05XXG9Hj5VTiOtXKxEV675DjSudme1xgvRt9OyU0gByPATCM
	 bJVEzkHE74TV1YtS/LppI7Sl5FusOxTd6p7PMuMbT0v8tKf15+yuf6MQNZkqPk7FsW42B
	 EUcd4Wncp5C5ynYNePfmOziSVtS/s+c2cN4xh88AHolylU0S5Oiq3Vbk3lZX+2zlhnEBe
	 3QHP/+L2WcJbBqzc/y+0EUVc35qzWQm+km3Z52gFx9W77eXfb962TKl+r9pJDBSjU5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664864;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/hw5vplJWcagtFkAevD4ZdaVgh7acB3zIGJ3aQLawlU=;
	b=0GHSJySkYNjuzd6R50/fwx+m4mFIc6I4ot/kR5RGdr5FCfTvwfpj2d8smJ3R7uO07tSH
	 ww/XiMPW56BB++lnu7x/z2OyfZcq5bLAiTUn7D4DzimiujtQ/QnpehHrATcIOh5An6JWX
	 yG0FmLWQGyTxaS2ujG/VykNvRr+9Hrj0oU6mudx2hzkgFeCEM3HrdQoWlNgzep6dscLU/
	 q7wa9jZqAQ3WcS5APpleC/QVMcarlc5vke0203NlshW7VnUrhbsV6c8rEEFKyodoKqY6N
	 6DY6HmReU4zvx7lwQtTYvpRe4+QAWqU/SaDaqTS8MXi/ZiQM2MoBsrCXl7Dw+YcPZxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iG5DAbZg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B15606A321;
	Mon,  7 Dec 2026 17:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iG5DAbZg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 754E31F0093B;
	Mon,  7 Dec 2026 17:34:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664863;
	bh=/hw5vplJWcagtFkAevD4ZdaVgh7acB3zIGJ3aQLawlU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iG5DAbZgdDg3y8EjDJDWp0StUifiMrUWkahSPCDS6kyPIxyUW3U6gvoL3p9qhrK4d
	 HBPHXaxDNFVjcoYBPldboMbWmQLz7nTtIFh+EXmlwlPqQ42uue3nnYwJdEHzr74kbI
	 EuYdNpTV9BfY+Ep24eFlUrI/Xssoi75pAbcGNnGwffClGIt2rqu20+3p8J0tK4YY4C
	 3pJwmS7LtcRmpANjwR30zvFZBqjrzDavOWmI/7Ba3OuGis1RcBmIN64R/sA/9nOjV4
	 oMSDUJXDBktJ2NSEBE5v1xNwClZGh91b24auvjGNaMghLI6YVyjmnsBPUCDOPiTasj
	 Im+xuxA4kK7pQ==
Date: Mon, 7 Dec 2026 11:34:21 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>, Iskren Chernev <me@iskren.info>,
	Sean Parker <sean.parker@viasat.com>, devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Stanislav Zaikin <zstaseg@gmail.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: Re: [PATCH v2 09/11] dt-bindings: pinctrl: qcom,sm6115-tlmm: add the
 egpio function
Message-ID: <179666486128.1391927.9782526896328650153.robh@kernel.org>
References: <20261126-qcom-pinctrl-egpio-v2-0-521fb057d3bd@oss.qualcomm.com>
 <20261126-qcom-pinctrl-egpio-v2-9-521fb057d3bd@oss.qualcomm.com>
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
In-Reply-To: <20261126-qcom-pinctrl-egpio-v2-9-521fb057d3bd@oss.qualcomm.com>


On Thu, 26 Nov 2026 11:21:13 +0100, Bartosz Golaszewski wrote:
> The sm6115 TLMM controller supports the egpio function but it's missing
> from the binding. Add it.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/qcom,sm6115-tlmm.yaml | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

