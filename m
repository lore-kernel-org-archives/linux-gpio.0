Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664809;
	b=Qvxz7J+7n2JhOn4ln+odEqO0klDPQ14OTgZTad4cTTKF9Du7rkxiJR4o9bRPRVLwU5UL
	 n3EwaNGoUtlw3XGwr3TTrc9c670q8M2AF67U4HlfWNX+n3ODShMHqgtex2YDHFgFMfgvQ
	 lSNTJyuQKLht/1DtsdAagZuB66jxUIEpADMuRKRZG+ScihQA9EAHC7MSMjSrrjcJCPBz3
	 J9CqLbsWA9a+Z3zdGUb2VPWsraAM/NwOA0f8MhNkJj8GWCQ5nYNGDm0WmtxGCSS5h4KwV
	 Ys0CAP/GTS6PO2tzK16SxpWvWUWA+5B/5MPwzCC1qEZIZFjJWIExBiP3k+/M1Fx1vfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664809;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q/egPE0K1boUwSTVweCfON2Q7A6Elsr2jcu2y4EBu7Y=;
	b=V4qsACqhoOzfd6tgzdp5OE376X6E8goZlH7HGG75xyYUE1Po+T7YhorP02oOypieHthY
	 ITi5Sv3aXfzbNTwFshVE7qLNDtTHzO0jz/pu/hR3OpPdQpPSCgwuPofYxIzyEoLuEOBUh
	 Pu7O1e0nC9WZFvVW0+MQekfA2lAsiHo7bEU4EUmi1DtzZVJEXmzdNyGOqb2YVJFKtiChe
	 LQx9vA/EwsOOKsiQvhXI1zqBKAoD9DGmbOILNe0mhGI+LrAeFGgpfTxJoH11saMwK3JU9
	 TgQwbHnQdAWClIhdxuttfZJhno+ODkRmhMFPzBxe3SRWxhNDc2nP6HuWPuGU/7u1thw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPInLlhp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D1B606A324;
	Mon,  7 Dec 2026 17:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPInLlhp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66601F0093B;
	Mon,  7 Dec 2026 17:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664809;
	bh=q/egPE0K1boUwSTVweCfON2Q7A6Elsr2jcu2y4EBu7Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NPInLlhpeB910stWmUcomjzJR/ET4Mp4iKL30iOF1c4m2WUXNilTGUQsa1YmoDCVx
	 p75yh+VxlVZzsInqvl+fYII4AS7uBtVqQYpTdf+kaH9wu7M0mqtyi2dowjSW44BJvt
	 a0+B9teCv5xnIwVjyWJ/EFMLrlj3CysTAZuHDXu+U5wRzmvU9NRzlU1Y+/QMJwB9dD
	 nakvcTT9cqByv/xZRmiQTf3ihe23KT/le+ToOMLzh9BrcGqlse8C1L416A5Dj7i3Fi
	 Mgqs1+oCoyhyMGLLM0zrN1B6N2e0MF99NCQNofwdZt/y+90WB7Pl4ywVqeQzJJPSld
	 jedI4T5NpMHhw==
Date: Mon, 7 Dec 2026 11:33:26 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sean Parker <sean.parker@viasat.com>,
	Stanislav Zaikin <zstaseg@gmail.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Iskren Chernev <me@iskren.info>, linux-arm-msm@vger.kernel.org,
	Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2 08/11] dt-bindings: pinctrl: qcom,sm8250: add the
 egpio function
Message-ID: <179666480589.1390306.10156774767716013137.robh@kernel.org>
References: <20261126-qcom-pinctrl-egpio-v2-0-521fb057d3bd@oss.qualcomm.com>
 <20261126-qcom-pinctrl-egpio-v2-8-521fb057d3bd@oss.qualcomm.com>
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
In-Reply-To: <20261126-qcom-pinctrl-egpio-v2-8-521fb057d3bd@oss.qualcomm.com>


On Thu, 26 Nov 2026 11:21:12 +0100, Bartosz Golaszewski wrote:
> The sm8250 TLMM controller supports the egpio function but it's missing
> from the binding. Add it.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/qcom,sm8250-pinctrl.yaml | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

