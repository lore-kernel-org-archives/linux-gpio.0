Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797264560;
	b=KbKH0aSr1mYId3uStV3ViIbUBuB3dV49S4RpBwK4P/W1sjqwCR1fKW57LDHL2e6aUUPH
	 MWb3/6aSE0+cVFnMfgiBFmay+/6Tf/t5WenWy01RJkrD4zTCmll8lYBdI4gcRmhWjluvM
	 7bOqQwG8cHB042GPHiYWXH6VtfVKrpVXPulggUnmnhgrjqkdIG/ChrjYlijoAYPNuuIvw
	 ME229uuau8Nu2P1HTF+SdAK0oDn/PRamb67AIo19Uvup4RSDaCAqMJ+WwIQwxha8/V35s
	 SC7t0wH9i9AZ+mFiA94Ski7D8yzgXU6Yu+ARuT8plqZS2xPDAS/34LVSnUccxnaBM6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264560;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=ydGuAiVugdr6WoA0QeqzAeHaCqOFJh7anp//Yp6tk/0=;
	b=T6STRux3A0KJ65MYJQuqG4gOU9bHN6l8fDEL1d+SnFtvHF5CyyMfoCLAxRZzNvAJZ2xs
	 RsItx5kSMqsqcSPEyX4AKf2aO2Ygk1uXxjqaQ+SOoQ5O4Ju/4pa7loZoAKXut8XnBRi0F
	 GDWGBe6TIR3Zu++2SOhoDjmf/acyO3wHlJYy+OCaCLr4YGJZmz2KAYqjP7jbeI6DbsO+Z
	 eDz1gVEvhfB12FhUnURAfpR4wmKxWXiJJvxRZmiwLN8Uw3A3eoIlsuYYBOi0MV+vodaAL
	 NKX0lwUNaMsW2tNmkS9lSu60yvzNqSFQ9FgzyZkRQj0vzAI0yiqUxnPoAIhch4SMamw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=WibggqqJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF990606A31D;
	Mon, 14 Dec 2026 16:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF990606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=WibggqqJ
ARC-Seal: i=1; a=rsa-sha256; t=1797264549; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Aa2mQUZZPb4kY71AFOT72+XrDrXQ4qks6+ceuhCflLiJz8K0aN6uQBXGS6aclIakV9AGGOaD8K3aV9cWz6uKGx7Q8W7RjOt9PGobmDrOpKBlelqp+QyCSKMsnUNmS1wMeg4IGYSRhEFZdwiWkiiQTDe2BdIFy8dCeYtK+/E/680=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797264549; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ydGuAiVugdr6WoA0QeqzAeHaCqOFJh7anp//Yp6tk/0=; 
	b=VqN328mG8Y3Dj1nsNokBYl6GP5R7reDnwxRE9KOI1IS1Yx1vwNV5mQdcqFtMg/jkXCDnMy0fhSN9S3O3t8gDnlrlBdfCzx5JoY3vnlnVQOBoejhdT0OyENvfGnw6AABS8EnqMrhUAi0QJpgdSVM12klA5VDKAoN4e5GF2h6DTDM=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=WibggqqJpVrn7h/4K5dnBQqmflvCUvXkHgX2S2traAlwvlmyD4everXfxY7fB0IckJahtkEgdnlmOqkBdy5TBDmY88icvoA3uG9UV7JcLjCUUg8cm0xmJMbPPoGfY+wwYD0NexvFhEzpO5YvJFfewznrsMxLuNbMf2wvtM5o01I=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=ydGuAiVugdr6WoA0QeqzAeHaCqOFJh7anp//Yp6tk/0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 17972645472851003.4782216936474;
	Mon, 14 Dec 2026 21:39:07 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH v2 0/2] pinctrl: qcom: Add Camano TLMM support
Date: Mon, 14 Dec 2026 16:08:55 +0000
Message-Id: <20261214-camano-pinctrl-v2-0-bbc722e61a6b@inferno0230.in>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NQQ6CMBBFr0K6tqYdBIwr72FYlHYqY3RKWmw0h
 LsLGDcuX/L++5NIGAmTOBWTiJgpUeAFYFcI2xu+oiS3sAAFtQatpTUPw0EOxHaMd6nc0bsKjev
 AiWU0RPT02oKX9svp2d3QjmtlNXpKY4jv7THr1fvFD//xrKWSviktqLprqqo8E3uMHBSUak8s2
 nmeP4tR3lfDAAAA
X-Change-ID: 20261211-camano-pinctrl-0d8fd5eadb2d
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add the Top Level Mode Multiplexer binding and pinctrl driver for the
Qualcomm Camano SoC (e.g. SM7550).

Tested on the OnePlus Nord CE 4.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
Changes in v2:
- Add the gp_mn, gp_pdm_mira, gp_pdm_mirb, grfc and rffe functions
  (Konrad)
- Link to v1: https://patch.msgid.link/20261214-camano-pinctrl-v1-0-f73c206b7553@inferno0230.in

To: Bjorn Andersson <andersson@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Linus Walleij <linusw@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Aditya Choudhury (2):
      dt-bindings: pinctrl: document the Camano Top Level Mode Multiplexer
      pinctrl: qcom: Add Camano pinctrl driver

 .../bindings/pinctrl/qcom,camano-tlmm.yaml         |  131 ++
 drivers/pinctrl/qcom/Kconfig.msm                   |    9 +
 drivers/pinctrl/qcom/Makefile                      |    1 +
 drivers/pinctrl/qcom/pinctrl-camano.c              | 1495 ++++++++++++++++++++
 4 files changed, 1636 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-camano-pinctrl-0d8fd5eadb2d

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

