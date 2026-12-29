Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575992;
	b=bISaxCaA63YQyOqiv0StLJV8DYQV7DTwRHnHywaE83keOXu5uqZzbKXfrtbmX9xANy9O
	 nqt+BQOKTvFIIRZ4kmwwRYtuc3gSdj22fp3WrTDdlgt64ZXJtBqV5NPuTOcS+YyC1iw4D
	 3PX2LWBGcYOLDmp5yLllvOgP7f9WhKb+yyFIZDqQ7X9pFNB+tj1gjg++6It8DPiTUjQdc
	 QgKBXc2KmVYT/SmtqPOMGIagHdwa1DXxeSHB1tQZs0nh4e+YsPRh5hbMoHL5L4RdfzT1k
	 SW8NfF5pFY4KzXDiWeDIfUF0IGk/IqfrWJSQi7hAUejwtB1+cvmm2toQQDbzVs5idyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
	b=hchH7gYlJV8dPlKnu+mDJHKz2bnTuTPnBPrXKgpIzLgg+g8XntPqf+3DyWnTOwXKILBf
	 hiwkovkiqqPV11CRujGAV82NJiB6dT5sE0JpOmhym96ZZ/Nxqa3lkP5DCSid8xHJ91Hqg
	 sY/kTsJ0TDOmmiGi8WOgUrGj1sFmLfnis5ySq7DS/KdGYTMz36mzielQSDQHj+pdNd+BD
	 1oSL4VLCnk5QMD+xAcIEsH0CfhVXxYN+COyd4Gb285uP15CPKvHPO9tbEFgVDfF1UOWt+
	 b0GScunNNO6W1igP4zCgZL+kaZ41YpkouVEyc9F38+QCnFH/QpBD7OezsQS+QilCqXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN83N8zG;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6998D606A682
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 20:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6998D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN83N8zG
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94b098d8ce5so522467285a.3
        for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 12:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575990; x=1799180790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
        b=KN83N8zGqO8luoOrd4DTUisl+KAHRv5BX8roXlHMRnsmX+J+Eie39YjyEh4ncm2K4P
         dQb5x4P63y6GYVROFlhZ2QziZZAhpysNdmb9gAVrjSWPLWrlhXrFhC2G9EOEdBqkSTYj
         s+Jjh/hh94EL3FrcdZeXlKTjuVgcO0YSruxIxzW23niXeJYsXztfcMWqQGrl9S3n0Bq1
         98fkGzdSY42q4OHiMHxWCFY9GLMk/TS04lTj4yqrerly7dyu8CHyXoHPprHoKOePBpJd
         a12oXUox5x4EAvCCZJV3v/SfGepCYzbhK4hb5NAG0dEZj0UeH9oEcKtji4quOKutapDo
         I7UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575990; x=1799180790;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
        b=1oGUC8Dbb8lX1pzRX+4balgGwDbkXEF7xMsdeGjHkeXeLzrl8MLzdenk6Vsun5gYmO
         QmCC604xOxHjl+Go57JqKMkP5NxGTryl996V93hE0fNdp60x1fBudRqghlAOBR1WFbGV
         Dg3ppT+/CMSRe2FM7wocaIgOasm1O44Y14+7FE8ViKwqWoBqP/CH2Q5kUUcwYY9/XMGX
         qiicQvwWkon9Zn6ANRdzhYzKYwpA1CpkiCBfhI4FTv+oiRO8o7c0qOOdYlCNSvd9i9lx
         L2ugJJOAkccqWZtsasiVPlj7MSofqoRiQDJ3CiaV2FUMvwEI2alzv9LfAzrjktzIGaoN
         W7Gw==
X-Forwarded-Encrypted: i=1; AL+hErHFzr1tlxSC/O56gLhzP/NlCOzPn5LxI9I1/76igHVCLUm1SVJuJXB/PAjTKWaK4EdWXHY1PO4Xzwvs@vger.kernel.org
X-Gm-Message-State: AB4q+uG6mIpZe57R6lsmVJUdH2AuUUjRLqAZNQa1FZDlhwTxIXiNLr2N
	wtRJXffqh31BxKPaQWxW8/OHXsFPGcQV2kV+D4beh+daYR6vS37TH9B8
X-Gm-Gg: AZFdTZeHkMCjmFcT0h2Zer0df9Qqyaw1nWnOO0qGnricdR8g67sCI0Us9RKFQNp9QRk
	PdnDRjDJmvZ6/UBaH+vcq0gP89N3t0R4vimrSP5uITqGYj/WJf+8hehtBLKZ8Ht8A5HNrTmZwad
	3B64y8qHC9Y7wzwPGhJdPXUEjff2Cn887OPmPbftKqtmy8y+dIDDzEPmZUxDu3lDlGZF8Z9kONA
	GTX0htyL9PgFIllq/mPNCKfwmbaqmgbU4QuumrXbrTU7IIngZjwk17HS9mn+AgXbXwX51R9BBW2
	DI3aCdhXR8qOjO77LBn3GJadSyPXtI617hnMAwXt/MQyeLIWXsRQhua6ebp7lCF2g6PQ6BafX/g
	pzVzu0GywKMv9tItqaQQrzfijGYgNFgGHksSPSRMuBPOljcerXRGnYdS6OeaHSeiE7MDRqFU5WB
	9z1pRzH4pzudATvqdtkCEdVXzBioeOhmC3fBKj/vaJRQi17xirBF98lv4VecFm+iMzBA/A8B1kB
	KfoJN8zr06rXFjnrrNBiRS0f1O2hTRWjRltVduu2F9zmyg17mVXUHMhFKewQuomXUFjh4fHtAFf
	fMv8jWxQ5zlAKCAeV4BUCyHGysLBV5qzN78Gm9AiJNIEOQuvaFJ/6FAH5r+YNp76ZU8JVz+VSkh
	2O2FXQ8aXceyEaUn3TDTY29q8ftjXioDQBcsqvff/UKxntwfRYq6JmACZp2ux
X-Received: by 2002:a05:620a:471e:b0:94c:92fd:38c8 with SMTP id af79cd13be357-9562ec8fb0cmr4923313785a.82.1798575990484;
        Tue, 29 Dec 2026 12:26:30 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:30 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/6] pinctrl: samsung: Add gs301 and gs401 SoC support
Date: Tue, 29 Dec 2026 15:26:21 -0500
Message-ID: <20261229202627.735341-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds the pin controllers of Google Tensor G3 (GS301) and G4
(GS401), which have the same banks. The three controllers in gs401.dtsi
need the PMU support in patch 9 of the SoC series [1] to probe.

Testing: booted on a Pixel 9 Pro XL together with [1]. With my development
tree, which has the same callbacks, suspend-to-idle and suspend-to-RAM both
work.

Based on for-next of the Samsung pin controller tree.

Changes in v2:
- Rename zuma and zumapro to gs301 and gs401 (Krzysztof).
- Make gs301 the fallback of gs401, not the other way around.
- Store the wakeup interrupt numbers of gs101 in the bank data too, and
  remove the counter.
- Move the system core callbacks to their own patch, and skip saving and
  restoring the banks in the device callbacks when they are used.

[1] https://lore.kernel.org/all/20261229201955.731569-1-trijalsaha2012@gmail.com/

v1: https://lore.kernel.org/all/20261226165841.95848-1-trijalsaha2012@gmail.com/

Trijal Saha (6):
  dt-bindings: pinctrl: samsung: Add gs301 and gs401 pinctrl compatibles
  dt-bindings: pinctrl: samsung: Add gs301 and gs401 wakeup-eint
  pinctrl: samsung: Store the wakeup interrupt numbers in the bank data
  pinctrl: samsung: Bound the gs101 wakeup mask index
  pinctrl: samsung: Support system sleep in the system core callbacks
  pinctrl: samsung: Add gs301 and gs401 SoC pinctrl configuration

 .../samsung,pinctrl-wakeup-interrupt.yaml     |   6 +
 .../bindings/pinctrl/samsung,pinctrl.yaml     |  64 ++---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 221 +++++++++++++++++-
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  34 ++-
 drivers/pinctrl/samsung/pinctrl-exynos.h      |   6 +-
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  57 ++++-
 drivers/pinctrl/samsung/pinctrl-samsung.h     |  15 +-
 7 files changed, 352 insertions(+), 51 deletions(-)


base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0

