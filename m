Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145347;
	b=ZyjAkcUkPCcJ8aZvEDkn4tzlXNjFFJ6nIpVz1xzSQxYwsBb7GDWfWujrnLefd0LGcmff
	 76cvX9VGM9Sz30atHqkhYaPyiaDdqrPcoxOW11RCm+63C/fYbEaLRpJZfgdjyDFxBCLiz
	 QlUyYuwMfMyr4c8ai8fAEblUKizNil8imXOqSz/eKuqDQKEhS6dnLB0bNu9QPytXw4K5/
	 KOSj1EQVouxLOjS5+QiTbNp0vMRzedC7GvFgPFwWeLLBmxGe7fYqtKgLhGNZwclber/jM
	 Lzgx6O1J8MwscRFPYs47jtqbwnBIlm1WdK0LIAZ7d/E9WC/srNs72FGC6DlW0CTj1HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145347;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=jMQl8H5ug1U3s66c6bnsqUZJsZyBuugT7lZu7LqC81k=;
	b=y9sxm93xTeQg1Psx9phxgDG/bxdnKD8tRydxWgIOLGM2Kf03qDIq9grX33lGq1MwINzw
	 A5bTWQz6w2zE1V47GuqjZlu0L3YSkAcczSR5lAnc0PwjYDEUSGRQKr6QJ/iPQ32AE1U6s
	 1d6G8EYAZw50hI8GSxwC13nPJP6FZ75sxCAqS84ZnFnqa+4UHAB2/5VckD3v8wFugJ+00
	 XuxwXVgiWxiYFGSU3sJTmuG2sJ1cxNU3HjaDVNetwi8NLHIq3wc+FYzMIQya4mdRUCmwv
	 rRaedNUCteWeMDTiToRtUd0M4Rok60Cj9rDS+5GSJl7fnIRIiCeI+zp3lAmNOG5uAiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogXXPRku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212F4606A31A;
	Tue,  1 Dec 2026 17:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogXXPRku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B646F1F00897;
	Tue,  1 Dec 2026 17:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145347;
	bh=jMQl8H5ug1U3s66c6bnsqUZJsZyBuugT7lZu7LqC81k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ogXXPRkuZIwGOID0x/19a97W8y/YTyoSf2n6+yJeT+IiwWI2OrK4MiI3H9tij3F3g
	 hc2VS01Qhm2tXysmpgUREn7HKAcX4abfkZtnRva282iLD4j1LGWGpZcxEm6wVqRVXv
	 O8VdSPeSlQ9QbtLQfm1Nu4MPWw/4VkbTe2kUsh/is5wywkf3unBIO8qEoWN6/bVHwM
	 oA6xQmoBWuLZ4fW9jAXZVPGeAPE8O9k9phPhezADB5uhj5BLigMJXmrDrPU5sgT5MI
	 18261IWd6iw4n75MVvIOmLcdaFau18xaX1oVnYk22Q3sgQvfKbkXTGKRGVAOArRMn6
	 juKAaZ5yNMHzQ==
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
Subject: Re: [PATCH 0/7] dt-bindings: pinctrl: qcom: fix issues in pins
 patterns
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>, 
 Sivaprakash Murugesan <sivaprak@codeaurora.org>, 
 Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>, 
 Rajkumar Ayyasamy <arajkuma@codeaurora.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Srinivas Kandagatla <srini@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sricharan Ramabadhran <quic_srichara@quicinc.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:15:39 -0600
Message-Id: <179614533926.1559807.2866538182984469494.b4-review@b4>
X-Mailer: b4 0.17-dev

On Tue, 01 Dec 2026 16:47:50 +0100, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> wrote:
> dt-bindings: pinctrl: qcom: fix issues in pins patterns
> 
> Fix several issues in the pins property patterns across DT bindings for
> Qualcomm pin controllers.

Acked-by: Rob Herring (Arm) <robh@kernel.org>

-- 
Rob Herring (Arm) <robh@kernel.org>
