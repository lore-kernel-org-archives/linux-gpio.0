Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585924;
	b=0qbJKMYk2SyYbjxaAXCarrfyTmHrAEz2L11CnXBlAKEXJ5TX/M2Kc2MmuLFk9+TR2Xej
	 d95eUyzTVtGmcGr+aIRcbpfHhepZzCJPjfiSmat0geA9519KfXGiAOsFAYcTNzrBevmQ/
	 4Nj90XKnFTkZgs6MksG2CpK9CS0+qI1De3+J2NcHPv3IuGE5+AJwo+Ssi1LzXRk6jp/7L
	 tLm37/YxgH+t/jOLQY0gwDX33gYZVf4XCxRH/E6qwatAnzwPI2II5UCoqpZq9TMITwGec
	 aSRLcXmU3Uc9lJVw0YDt0uAg9n5hzgE0QX8RXDzrqyUlL1vNKLVBuw/pQj7re1EzCOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585924;
	h=DMARC-Filter:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ga0r1MhkIiUrx5jgruSriT2XTZM8DYtb32PAxSejKfs=;
	b=g5izJRWrmTRsiRtiFRGQ2Fl15g7HN8/smVWMgmnOmTCdG15yxo3PqlyDYyZns+hOocxy
	 TAaLbLkvUt4/b4gobctlBI0bWVaRZKYarFjxasVumjX2AaxDj13co6aAAXJXW/YtQkgLZ
	 EC6Yhd9SfkDlsa0fZhR0wW+3lXw44WJvtjDC1YHNM816pnvUziU2dA57swYBK9FdBMuU1
	 RyRVB1jMsMvHAB+U4ZhW10lm+czRdWzlou32GuaaFizCU4Pe+KiQAPILY9Lr/7YtQ2JfP
	 fZeJxlxK2bgYJmOnTjc+u3wF9xcyet19RmblBmV63mbuiLkm0JCHHdXZs+w6WUy/KFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8F25606A32D;
	Fri, 18 Dec 2026 09:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from [10.42.0.96] (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id 79E13818;
	Fri, 18 Dec 2026 14:55:14 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
Subject: [PATCH 0/2] Add Qualcomm Netrani TLMM support
Date: Fri, 18 Dec 2026 17:23:35 +0800
Message-Id: <20261218-netrani-tlmm-v1-0-17d3fa056367@krgm.moe>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDVpiyZcRSz8TBmhpC2RSO+uW
 H6L925waAkdVMkNFk9ytJkIkSbQT60ZkdEQDZJLJSQXzKC3rSHml3VlPBN5ocsyU4WGmOwWNV3
 frm5+u6ObsffvA0J4AAT2mE1wAAAA
X-Change-ID: 20261201-netrani-tlmm-03145f99365f
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 SignKirigami <prcups@krgm.moe>
X-Mailer: b4 0.15.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=855; i=prcups@krgm.moe;
 h=from:subject:message-id; bh=iz3TvTKqIo+edQ3QxSLr3PusJorBgq0SaNgbfpDY25k=;
 b=owEBCQL2/ZANAwAIAV0dOJt2umJjAcsmYgBrJPuyT8cOjwj6H0flADYg1+5KyjYIhO6jU7Qz2
 c8G40Y3QnOJAc8EAAEIADkWIQRSClJ2zjncUdNU0FFdHTibdrpiYwUCayT7shsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDIACgkQXR04m3a6YmNZOAv+P6lxzux5oFfHQHS7Dtq6bgjS518ddDE
 6Zmfdt+HQh5QCTwigKNe8vhbCV849AlVYQGBYY492R+mJMtB1V5Rp/BshhAxChCgszx1LnBa77t
 f9atQmLIcNi9LpwbymdGLiLiBUJq8EeTPduPXHfq5bwa0f90BMEDkpjCJ3F9llFSlfeqTJZKoE8
 VRCWAMileSByBqkMdI0wcBcvaDrr5wEidEXnlCKcdmzjKuIyyA2hlJRVEfuTzhUU1prmfLOh1as
 1AiroDEI/TxK9U7VDaz5os1bZzCW9zQggbY+TDzGEGUmIvwnAfwJ3kTza117rjfw/H69+dCw1s8
 QT0NCxQfLreRE7bh83a6MDBOuI4EOeT9glss1zYr/d+TsE5gg324i4Yrj4smtrI9h/irtc/fyNf
 o0woF1vQIGZe8rW1UrJkKA2v+fUCRqtxzVqK09Rf51jp3/8HlOeysO+FxlYY8LSCjcbyyxLAkZF
 /eqaaUQTPAxFfu5DAKzH0AyipbeJEOy
X-Developer-Key: i=prcups@krgm.moe; a=openpgp;
 fpr=520A5276CE39DC51D354D0515D1D389B76BA6263

Add the devicetree binding and pinctrl driver for the Qualcomm Netrani
(SM7435) TLMM controller. The controller provides 142 GPIOs, pin
configuration, eGPIO, dedicated SDC/UFS pins and a PDC wakeup mapping.

Signed-off-by: SignKirigami <prcups@krgm.moe>
---
SignKirigami (2):
      dt-bindings: pinctrl: Add Qualcomm Netrani TLMM
      pinctrl: qcom: Add Netrani TLMM support

 .../bindings/pinctrl/qcom,netrani-tlmm.yaml        |  144 ++
 drivers/pinctrl/qcom/Kconfig.msm                   |   10 +
 drivers/pinctrl/qcom/Makefile                      |    1 +
 drivers/pinctrl/qcom/pinctrl-netrani.c             | 1489 ++++++++++++++++++++
 4 files changed, 1644 insertions(+)
---
base-commit: d84438ebdf34306bd1a2936485abacce078f8a8d
change-id: 20261201-netrani-tlmm-03145f99365f

Best regards,
--  
SignKirigami <prcups@krgm.moe>

