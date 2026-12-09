Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800365;
	b=yx7eDY0D6Fe+jp9mlUDJQ9P7+a6oGbmX7jr+NsVMFNqRuKlMHbQEnd/hJIxQ2eiDIKQp
	 z5oZwhP/q0MDb2Mm34OqvWcxXuzit/laoDJmlkrfXDz2IXcR2JzSKlTN+H311jqeWIUPt
	 9wP6zlfnE4/4GEUVKK6gh/ympWjCRAELA2EsyXmh1V8/ckXM+SCDv5AqggGMOMjFUVweZ
	 vl//0pKSHU9xeBKJDyDBa5+HOjtzZKjfph3zKl2/sX98HZxHVp3jS/3gAKQ8PQvoUtjA+
	 RGS9qLNYaOwskWvHKpe2RQvGv0bDd6ILS56vaoZdSfUE8xxXEKe5oQppnTCOosPNUeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800365;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eGOzyQ4gExHFy4Jed4jLOA1OQLdqI0XVzWATGyeTEOE=;
	b=BO8xGDcuovvEmShiUSc5s+FXOU0pX2TsvtuSARJfkUDYhuwiwKdgNNt/6mAwite+1TTa
	 VOqPP9WtEFJfKm1m5+6QBTu9YNO8ELmE2VCFHPDTrZWuUJvaDokNJCbGVbY8elutd4V6y
	 25cWI+fQea6tHFTwcNg++VbWpXkkjrAufI8FbIkoSG3XdcRpRmxk/2bk9QwkTS8XZESsQ
	 hEq/FMcbX1giJFjwY87xuP+sdydTqTnuMWInHblBnvRjVmNXuB0qqWP+No0DljHIpwK2G
	 mA7CafKK8OaD4wTT6HLNa6wIAO3S1xijdW82mf+kV1c4oziyXoYOyYLLUVRc/X/P1kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUPOx2MT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1733A606A680;
	Wed,  9 Dec 2026 07:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUPOx2MT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04DC91F00A12;
	Wed,  9 Dec 2026 07:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800364;
	bh=eGOzyQ4gExHFy4Jed4jLOA1OQLdqI0XVzWATGyeTEOE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EUPOx2MT5Z2jlEsfBCXm29cLrS6DtjbFPdqE7kEY/fiTLqpaXOZ+pKChmHc9QynIg
	 iD8AVnmKS0qsOzgSTBRi4ocuxtBKgH1ZODVLE9tLp1gOGiNP123l+s/GOzExePTl3Z
	 a3/eB7cxWJdJ24GEvsgvrq7YV4ESMaROVbDBJHrlQkHUyg560jrW6K7LSuBMMcCPfo
	 SOxYycUiJe5x9vnDY7Dt3xEn7J0PCpFkPk4vZG2OPY1xOZhk2AnlOReyulM4Ibl0bx
	 TYz/qm5V1HeyrCPyJ3+Y2YhkTKhJNUUJTJRK2XuYBuO9PJCYfb8iXZp+TjRz8miTPC
	 qub7/8ZYInSzA==
Date: Wed, 9 Dec 2026 08:12:40 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: pinctrl:
 qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domaines when ADSP
 is not used
Message-ID: <20261209-tireless-pompous-saiga-017cae@quoll>
References: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
 <20261208-topic-sm8650-el2-pinctrl-v3-1-e48a2a7ac84a@linaro.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208-topic-sm8650-el2-pinctrl-v3-1-e48a2a7ac84a@linaro.org>

On Tue, Dec 08, 2026 at 03:24:04PM +0100, Neil Armstrong wrote:
> On platforms where the ADSP is not used and the LPASS TLMM
> is entirely handled by the OS, the LPASS TLMM block requires
> a different set of clocks and power-domains to replace the
> clocks exposed by the ADSP firmware interface.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     | 42 +++++++++++++++++++++-
>  1 file changed, 41 insertions(+), 1 deletion(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

