Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739851;
	b=UKL3vHCTPvlukMqcWjwaDS4zLws0Z3/kPt9lZa/p46tpyuvrD1KuDZMLYA+7Nm0vtubc
	 ZzzblmAeLvB3MuRTHX//uJmNFRR8Ur76q3vNiaENNcjIvJIHq2G6dapwFdWmtMpxc4jry
	 Lhfujhh8KbG+b75xolGKqiTO95WrldC9D2AcIO8U37POC0UVySX7PbR1VJhAZYYw69bz8
	 v0uBdIG23RKrECzsD34oabVmVsj3Nvjx6iGUdCs6zi8cbveOCMCHuYWCga3zEsPY6MSWW
	 1pwztPYoXqNs0Zev0iAni7c0h/F2smjcmbjnVAjzxbonmBlw5N6LoYLEDdv3tZD7HpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RRMKmkj8Moh4v3FYR6L2KYdFm4qxkQ4JOipQrXADFNw=;
	b=cLOMgHCCZRHTL6QsQ6xIvRA43t3+pT7qit1Q/yGoZRPTO1lypDb+btOnUb9CurklmJy6
	 yFWfCNi539WBh0MY6SUzLAZ2TMxzzu/qevWT2auVjuzgj4t7h9gF4fOVHIDbSPERWoTIi
	 djoPVy1InCtmTql1Anrh86B6FKhcQma4NRtCDJ6Zsa68LRg7OTh7VJdjJaPwrDkJO0wze
	 UstEbBySj5sV1s+N2+nQewo7cf0Fy9S/cYX0IMEMk/oO68dJM75/7c+a4Kl/wN7dZVG/f
	 l1yyIPGfbSsBscQ/dpl10r8TMkQXXeqUlEm4zsCrIcC2OwR99Gxgzvc9icEVESUeinA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFdWEvKn;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B207606A32D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 14:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B207606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFdWEvKn
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa5103so3022930f8f.2
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 06:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796739849; x=1797344649; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RRMKmkj8Moh4v3FYR6L2KYdFm4qxkQ4JOipQrXADFNw=;
        b=AFdWEvKn8wjQvFA5e30WafBkV+kj/mYDKTvigYNX+lgzEdtTxGXxx48WI/aHlaD2gu
         KDwUuoERPazuYkthEnbsHP9dnhNsgcD/x576exEYU5QTq3EwgcONKDksgQNtEU7jsvGP
         h531IFchSdEm5j+pr91kOT55W5QYTHYJIWbA4EufqppNmM5809IMAMyFTVX0joH/hLUF
         ocWunEtcnFOC8BQutwtrZWQgBmetrJzLLw1gUcSu7jEBqlhdLWrMsqhu7AMTx9dwTc2J
         4dx9NquBm2Gb2tF2ICjx3mTMU/Bwxm72dGRsa+D4vVmszXfhiyi1DhIe9ECm8d1HJppK
         GDjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739849; x=1797344649;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RRMKmkj8Moh4v3FYR6L2KYdFm4qxkQ4JOipQrXADFNw=;
        b=IvLGscPDYcfuPNri3F/K54PrL/ERXycMhbsr8N2DIRscuSoxk31JY+4NR2rjA1lVTk
         XHwclhkpHYZCxPBCHyoiDmDU9Rz5zCiyVLq49/j9B4oKI8FlY+OIyuZeaVC5aoiT7ikc
         OHMOkyVI+PrVR/7srl0A62tdaBPpv1GJfJHwcwZc57ROOtJK6o2VMw7yH0JCeYWkWXbP
         lUUZ2VsfbVHx1IvX80fKDMdx9zbbHnQ+Tc2+buo/Cgi2cEeufxRxFSB67o0nQqU9eJ5k
         +VQE2nIfiILFe0NSTh870M1Hl9jUsWrkJUknW9pSx7yxsYD+egNedkDxVdXaxeGkfRhG
         XHhA==
X-Forwarded-Encrypted: i=1; AL+hErHamfwMP17WNVwZ+ZrBhRrF4D2zKClADk1DPPnoPkQ6Qkm6MPtt8y5mLLmaeQwkzRk9XgtEEt5yaG/j@vger.kernel.org
X-Gm-Message-State: AB4q+uFjHhpV9U/Wpuz/69nRCEzIU+Sb50yaasQjHwfnKLTKEep5U2wP
	W8Ry4qvPNsWTVMeZDZVxRaGw2UC/4tL3btCcDORJFZWF5pZFWZco6MMh1FPlPoe44Xo=
X-Gm-Gg: AZFdTZdf7ERjNI2NJpZTVSOuww04AvywDrCqgrNb2I+einFQCAME37yb5bFT7NTvbBI
	XjX+2jslr0dm6TL8kTT50mqHmOP3yhQhTS1RPTWLrXkE6/NJbF83reoQgw6vSOu+hl7sgs9sgEm
	9wSeUShcsMuKDTZtHx1d5Pw2+gve3QFnOhdTxce27IfDto+r2yzP3C02XqpmOWlIP0IzeGnh/aa
	8Sl+0PwpdvC/qhIzGLPFAvdqGtt6W8ibljFqmlfNCuXysFb77Xsi21Y7WaTWLvu8ePjEowGW/ma
	U2ttxvUUEiEZkygbgdJM3I3fhsGLjf/VL4ICJ/nUhCTZl62Tpg24TrXRUEP0nrlSOFQRFEg1gQK
	/HDJMqwHzLleYBWiW//jpIzoyZK53ojP5NF932ttZoolBHbbixjt9EKC408Qe7uGRzY+AN5O3iP
	AaQAZHQFd59wkQM836baVT7FjHh/HwqrgkLA0kT1VoAGPnOV3YSEUyvArgGGL+jnq+I14q0qEb4
	8KQmAFe0r4RFoH4ymnQYPhLFHxYcdGJrWuZzzojnBz7q+HYY399yH1LWDqGIWRUYb2ow+UjO9y3
	gb15ElMJM7dYtHyO0n5qzuIuKRR7Lfh+60GRbWj4HZH7ltA/PA==
X-Received: by 2002:a05:6000:2c13:b0:48e:5e20:1371 with SMTP id ffacd0b85a97d-4d1e291ed3emr27953343f8f.4.1796739849356;
        Tue, 08 Dec 2026 06:24:09 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm32228167f8f.7.2026.12.08.06.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:24:07 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v3 0/2] arm64: qcom: enable SM8650 audio without ADSP
 firmware
Date: Tue, 08 Dec 2026 15:24:03 +0100
Message-Id: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAAMTGGsC/33Oyw6CMBAF0F8hXVvTB4/qyv8wLsrQwhhsSYuNh
 vDvAm50ocub3Dl3JhJNQBPJMZtIMAkjercEucsIdNq1hmKzZCKYKDnnko5+QKDxpsqCUdMLOqC
 DMfQUStA2F7ICXZHlfAjG4mOjz5d3jvf6amBcvbXRYRx9eG7bia+9PzOJU0YLrqQtta4PFk49O
 h383oeWrH4SH4LIfz+axCLZhhWgZKU0U1/SPM8vMdc8wRUBAAA=
X-Change-ID: 20261113-topic-sm8650-el2-pinctrl-c6caf4237ca7
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2080;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=LutbiWeG1opbTjNIqx46v5lZAL0ee1Je7WxZ1Gfqua8=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGBMFYQj3phNmka40n+ro6v7AtcsC/jXgIZPST+8Y
 B0G5A6KJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxgTBQAKCRB33NvayMhJ0aeRD/
 91PV5UnxIiCIUjuHU0XK0Rn5Y1zwocAGlTEoB6wlHfei9pbllLZu2gU+IScvrmS0HLbGTDwhhs8pmY
 cGSb+NCUJMoVWwwc2pau1XfdBr7g+JBWxKYVW1qmw17ikvGz4qa4Gp1QVQZvX6jGRvxnRnf9LFp5Li
 aRj7SYco2iefkTlwmSZ37np41Lj89wDl7aZw1vBX0QJWqt0Rf67AjfPOg8r9bsnw2k4tIrmMHHW0R3
 9BStMJeIZM9oOO6mjKXZil5cFfTSBlF776pxwZVLSxJQ+oq9ERKDjQLvpyNnocvGuWSfDdAqX0OO1b
 mKftJ7XtqEbKQTEKY+hlhw+k1pmqeCdORYuLS38Lrx7EDxqT5FF3hW+b87mnvkVTky+a2Jnl+6jRtL
 jUxyoCJzTJP/5qKukRx2x0BSd2x0gmjutvNVnV9NdNrXXTZxnBMgW3H3+sPUXfFeyXDFbDlrmILVbt
 davQ+SM5qrBfiojGO/2x9T+LBK1ma3EM/uqnRBdHvk4MIs5pkIY3nrhssscs46oznoVkdh20z5pms6
 0/vdz9I0Xamwn6tq8yuLiJhdUQ8xKhYlIYXn0zq+58/1vcJ/gMTitRBKLqoffo+TtEASzu9C9rHkcD
 4sokgAibWocAKDZB+xH39rXeevzxIzbT7ulBvI6YopFBth0fYqromXn+nU5g==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

This patchset is part of a serie adding the necessary plumbing to
drive the SM8650 audio interfaces directly from Linux.
This is required for boards like the Valve Deckard that boot Linux at EL2
without the ADSP audio firmware, meaning the audio interfaces must be driven
directly by the application processor through lpass-cpu.

This patchset is forked from the monoliothic v1 at [1].

Without the ADSP firmware, the resources available to power
the pinctrl differs, and the LPI pinctrl power is controlled
with power domains instead of DSP clocks.

[1] https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v3:
- Fix bindings according to review
- Link to v2: https://patch.msgid.link/20261124-topic-sm8650-el2-pinctrl-v2-0-fd05c8378a08@linaro.org

Changes in v2:
- Simplified bindings change
- Driver update to use all power domains
- Link to v1: https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

To: Bjorn Andersson <andersson@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Linus Walleij <linusw@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Neil Armstrong (2):
      dt-bindings: pinctrl: qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domaines when ADSP is not used
      pinctrl: qcom: lpass-lpi: attach all the power domains

 .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     | 42 +++++++++++++++++++++-
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           |  9 +++++
 2 files changed, 50 insertions(+), 1 deletion(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20261113-topic-sm8650-el2-pinctrl-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

