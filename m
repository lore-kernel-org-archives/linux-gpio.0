Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820409;
	b=t8Z+1vYzBW5JDG0hSoPTzBmY6LniPye8CgjP7lb8iHMfqJY1ZOSoC4q3sKGoEARGw5YL
	 DuCrFjNB8AzyGTYkPmLZtcUbaFZfDQiqdksur1+TQdA7KWG/i1bUWwboGyhe4vrB0ARzW
	 WRbbFghX6gRjfEf0M+UPnD1pFcj6UB0V9ywgDtJXcLjPHZDoYTYxjqeOggBe0UTTBI6JN
	 FBV+XwDkvooF1PpuPDsIj6m9U9LMBH3rntqDUqRj8inxvdhfoOchYFdcr498aYH+RW/5i
	 Hj7v8vG5g2uQ2FOlpqemh+vgTeQXyqmn5yS/wMWZQLZBLtV4j8PtDSLj2ljizZ1gMEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820409;
	h=DMARC-Filter:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nYPnrmD847Z4Nxi47dDz26RhJqtdINOV/5G4A9D1JKI=;
	b=MlhuNHzrhJVQi+F9m95KWDwVvN3YWh79CbgXplQ572z66KDwsaump7bjZZLJCUJHVurt
	 1ia+tWUfT1o7uH6c0sOhUD9J170FFQV5Jux2sfds0m5xT86B5DJrO5iEIh/W3FVBDlb1v
	 ZJuVek3b7PNaS90+zVGzzWptcN4V42ba5PaKcFAsINIG0qii5F8y86s7tQ+GfOTCjlZ+s
	 2DZDebgCveG9auf0/N6pZNtY3utInbr8CNztdNsGXezDrtap9xWk39fK6pg9pvhjt28L8
	 8Ij7nI8e21NNmrXlWqQ+ITV2+4N43sPERiv87Lr09HvCVsPe8QVFApciDg3bK3nJA5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE719606A332;
	Mon, 21 Dec 2026 02:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE719606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from [10.42.0.96] (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id 37590818;
	Mon, 21 Dec 2026 08:03:20 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
Subject: [PATCH v2 0/2] Add Qualcomm Netrani TLMM support
Date: Mon, 21 Dec 2026 10:31:52 +0800
Message-Id: <20261221-netrani-tlmm-v2-0-c09be3da8a5d@krgm.moe>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WNQQ6CMBBFr2JmbU2nlSKuvIdhgTCFUVtMW4mGc
 HcB3bh8yfvvjxApMEU4bkYINHDk3s+gthuou8q3JLiZGZRUBpVE4SmFyrNId+eE1LjPbFFok1m
 YJ49All9r7lx+OT4vV6rT0liMjmPqw3v9G3Dxfmk8/KcHFFJg3mhbycxok59uoXU71xOU0zR9A
 FKdZIK5AAAA
X-Change-ID: 20261201-netrani-tlmm-03145f99365f
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 SignKirigami <prcups@krgm.moe>
X-Mailer: b4 0.15.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=995; i=prcups@krgm.moe;
 h=from:subject:message-id; bh=qLZWPTig6r2vXEOVUiZH/JASSr6wqDk9TooHL6u3ji8=;
 b=owEBCQL2/ZANAwAIAV0dOJt2umJjAcsmYgBrKI+raoVJ6o17XEwSy9P9Oa9nnLurRVx4YKSl+
 +tIrymg80OJAc8EAAEIADkWIQRSClJ2zjncUdNU0FFdHTibdrpiYwUCayiPqxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDIACgkQXR04m3a6YmPndAwAq/iRgqO8fU3tmLTIA5MJi7/HoAV5OJK
 cImnNvl8o589K3oUTDKB/KOBNg3f2ZiMmobqS9E3rf24aEVF5ONgg068lls2Znn9gDx7uYX3pbH
 mko+Uk5l4HJr7TkOxVLi4L8TxEzKvoqIMKFvc0LhXdtYe7GrVAFNQKba7VJ4Gl8S+TazgU54y3Q
 qpExnGX1vrGDe3OqmNEeMLV5nlXIHC0viHuThMII4VKVGLsVwnoCZOunHafsNLxA7MysuZ/gMPB
 NC2uVeulZCS/H6g/yM2xc8AcqE3k2M0yn9DzCk7S7z+owJWqFdhwrd77JHXNsy7oTYkeEpe8i/D
 dZ7ZKvSJeketAFTpsus69/Z4GFC4lwuA5wtppIkdlyrBLyD3A+jUCTTswLxJrMGWH/ELt83SE2z
 z/pFJfHcCRGHsoghwwHqrmjuxvRwEol+0/D/rFQKrOax75O6lEHtZfNcApoma3hEmMH0Y4jBdV/
 UhcI/o86ezCQHtdqmsk245iorDBoLD6
X-Developer-Key: i=prcups@krgm.moe; a=openpgp;
 fpr=520A5276CE39DC51D354D0515D1D389B76BA6263

Add the devicetree binding and pinctrl driver for the Qualcomm Netrani
(SM7435) TLMM controller. The controller provides 142 GPIOs, pin
configuration, eGPIO, dedicated SDC/UFS pins and a PDC wakeup mapping.

Signed-off-by: SignKirigami <prcups@krgm.moe>
---
Changes in v2:
- Rename cci to cci_timer.
- Link to v1: https://patch.msgid.link/20261218-netrani-tlmm-v1-0-17d3fa056367@krgm.moe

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

