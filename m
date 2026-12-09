Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830368;
	b=LEa74AN4DaOHjm9ys9wKoZcXE/eL/NnguF/Tvs8sTcR/t22aRACkgWxJFcggljWqc54c
	 3AJ6FTV+TR3W9g3TPahfjz7aJu0six+CStb+YKBTIoxK3vLReOIsi+npE2kWISAbD3AGv
	 XXvtyzxqHfXTvv/IRJKHiJ+pIW9brDj2IDhLWahFX7moN7jgsJq3edbQ9S6ce5LvnTU8h
	 tbBGtqko8SGFAWzQ7UrslHmfqJiFbv21X8+zYvWnTfJ5Oc5Mc5/56j9WpaulVsXzqhDFo
	 n24kxjQlEqzLPueZ/1kMSmfnwLu6Sp01ujeUGqMzIdMz0mV4hwcwDJ3pzQeQsv9zhCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xgHFwSgDf0BJVicirfEGbivLBac3OIc8NTnnTk7zocE=;
	b=jldahZXS7CRY7K1nr3MSuLF1Ok2C9ZXU3Un9VnrcltOEKMkL1czKhLH+EojJSviHy1QF
	 NCb1IK+PKIzFCD54cQxpwamSVrqUkAj00ThyPJAVEOfRFKhWm3Qc8qFvsup5wdyRXF4U5
	 QitD3lxOgGDKvh0SSPGBK0i1TVpHYEvCeNqCKlB4PXcO0xzUiLCKRvnLsSa79dkjaigMV
	 15F4OyI9t2ZaHi02bJrkN7v+3rqRa83wAQJHfAUmJ4zCUHAM6AcDE00HyftJohn+igtmP
	 j1cDhHb/oXhQmoSws6ORk0yDwWgeDzFZRU7rD8iI65f3tZ6FmaKuxNVMt2gxkV/qzSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="EGU/Zx3r";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366DF606A330
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 366DF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EGU/Zx3r
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4aa5833c263so966090f8f.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796830365; x=1797435165; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xgHFwSgDf0BJVicirfEGbivLBac3OIc8NTnnTk7zocE=;
        b=EGU/Zx3rq/OFQO1VRKmu/vW8lyihi0CkcmTgSehebl3sNeG3yAZ0XhQj0FI+rNZVFH
         MPX4WZZwfJ3xLvx0XckYp1M1S4vQd0zRE04kvH1N+ojskVcd8Xboe3izKA3ITSjE5MS3
         XPMjcKihJG7rpCywWw4naD73zpHUrErjrsrHUp5/SNZk+MwmCQfXp3ghotwsHLzod4ye
         LtT013cVMEbsKGNVVmMAl3DlTIU2/FxT0wOQbbm/dG27+5jKKzuQ2/N53oyF8FW8cc8K
         YpT2NV6nccrFemQTYpWchlC/xWJDunC0vqkpKOauUHnEF/36nWpEi1A8DK09isM2wsst
         Hmfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830365; x=1797435165;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xgHFwSgDf0BJVicirfEGbivLBac3OIc8NTnnTk7zocE=;
        b=kdzlfIINp4JCWGyDmak3s6knmwRDhsOHBDZaI8ahAtIuPDrxOd1388psdtOU2ckvkE
         r/uDhbY/X1avkXEq+ovLeKK1Mh0NHy4BpXHje6NCpd3vgApR7CqNAt7+0JDng+FX2Jiz
         72Fiqq5VWB3C6UMaFGQ1RMwITK0t8eoO7x3aQbgBAyysT24HaaHUODzKiIj+rwEFraZZ
         bLRoe6K2dAwzOvWXbkyfOQlK8IxJFV6aa5yLAtN1/M2Yo6Kph5KOMSXAl6psejRRr661
         e+TyT+KUnnCSj901mwoT/4mmjfevD/d7uybdcsBkBj3fDvxybfB6tMRkIv6a1DICkczK
         mDAg==
X-Forwarded-Encrypted: i=1; AL+hErGbW+sO8nXcqMDfiP+0oPv1KqMYp6GuI3Din00yuCpLCtrLl9d3TEwc6byv/7cO4ppg7sgE+1ACNOp+@vger.kernel.org
X-Gm-Message-State: AB4q+uHcecp8botfEB5W7aB5z4LyRZnu9wIf2a8hd9jWTfL7RedkzMfq
	JZGMyMWA0kIBPJvdKCsPRLwH3c3M2FL0YjKVnu5AKQZU4P3XO6QWQ427q0CapVEldTI=
X-Gm-Gg: AZFdTZfeYjAWoJCPkfG4+kWS0Npdf3D89ydQAFbdtZib5AMXcCcWjZZ6Macrq55YSMN
	HgEkv/AMcvybhFVyHdUfzgWhCpPrbRQr5ghVpgyXfXOFNJXupM7wWoyMg6g+YIu9B45SIKKju7+
	+WI2gMUzxTF/XgwJ8CUy7QfB8od8hm/iGwk8M5wWXf2KB31gmWV7pEfYgUEhVJW7QfpIxBu2QZ8
	hwau9pEszLZk2gTNmKr3u1S2NBpw+gknwenk36misnDpgn64I/tUwT9snUkal+o5Dn4gQhRw8Yu
	L0qIBwhjO8NGCCx2uKU9XFPoLLZjGKEBZ3329VbfUAHnoB50uZD5o35f2vcTlVagXxZrynyQ0mV
	N2yuIMFLmmKp39NFf34R/vha81NSagetedhZqpqpFg6kDHqfxN8T2iQJUTcVqMtdD/m0v8DH075
	7/+nJJn5BcNNei+9DWiMNBHCHABGi8K/yYeCUciqdflAcWpJ15B4FDYPl+MdNIhA9FF1KsYNa6n
	QOt+PDuiGvt1EcSZueYoOwUnNumgeFFwBYeYtMS4gntSpAzSTCuAihF9YrLEZknwewCXh6FmTk/
	4Rh1wDD0uRh1d1DW6Hp3wRQ+tkE63wb50qp4viMf1Zia1Hnx2sM=
X-Received: by 2002:a5d:6f1b:0:b0:4a7:9630:7b57 with SMTP id ffacd0b85a97d-4e04a0801f5mr5851247f8f.44.1796830365166;
        Wed, 09 Dec 2026 07:32:45 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm7294179f8f.2.2026.12.09.07.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:32:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v4 0/2] arm64: qcom: enable SM8650 audio without ADSP
 firmware
Date: Wed, 09 Dec 2026 16:32:41 +0100
Message-Id: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAJl0GWsC/33OQW7DIBAF0KtErEMFA7ZJVr1HlcVkAslUrrHAQ
 Yks3704XbRV1Sy/9Of9mUX2iX0W+80ski+cOQ412O1G0AWHs5d8qlmAglZrbeQURyaZP1zbKOl
 7kCMPNKVeUksYLJiOsBP1fEw+8O1Bvx2+cr4e3z1Nq7c2LpynmO6P7aLX3pOZoqWSjXYmtIjHX
 aDXngdM8SWms1j9Aj8EsP8/WqBK4aQacqZzqNwfyXxLoNwTyVTJW4eAHZKz+EtaluUTYoq/D18
 BAAA=
X-Change-ID: 20261113-topic-sm8650-el2-pinctrl-c6caf4237ca7
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2293;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=685GbcOYYtjgohMlZHWgQxwDOkfxTvOtFALPdflkf6o=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGXSbjNeL7XilBQpygiXN2SKir6qJPuDexdWOajcF
 OzIz4jiJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxl0mwAKCRB33NvayMhJ0auFEA
 Clbb5fZ18zFEZ/ALwjoR7NIHoWsdz56d2NkZl53SXPg3w3Z2vs7nD0ebE2mOjwCSwCtVUNKl7QYv2r
 Vc/L/u/BQv7skOZBogUnJOs6RGOste+GCRqg8OtbmtNxaSPuPC0Pwy+3T9T04SrU3odeZNLdawX5pL
 qEjbIJy3EM/5LufmiAaArw3pg49ZNFdQ5wZFPQQ5atturw8/2vU25sti0DxlsegWXI2AtlSkd/w5AH
 HbxS73O0G2uatHcT7TKnppu7LvAVX6lXE+8LxIqAmzfaCLyD1lZxs1Po+apBbpzr7xa8Baa/AORP1g
 1nnauy/rErN/iz8ORnPhDtKwTfw9FtckfpHpEGTy6AX/cwR6QhJrcKY4r+lLqtf1uQJ3Bdund8qxzv
 Ux8cujBjxbqA4K0+4P2loJYw42dOGfYjSNCqxTy5m0+zSZAP7yiDo+2eqXy80xvgZtYkO1VI/AnmyS
 4/yOeCQ715/dywZ4+rHh6tGDgBbTlfisW5SB5b+ye9BNTC+G4diWjo2tN1I+m82VVAFEhmHH+IVy8B
 AXrcwVZ4bSkQ8lCZQ7j/3+oupyOj2lMBdiBgzmpIJFv27DMfZQqx++28aGuANsIeSNkJxix11n3kX3
 PyC0jinxB0P4pTWqGildFj+MNnNOkVU/J7S5vqfnim1aK+vWo7gE7DKBQQYQ==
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
Changes in v4:
- Drop pd_link from context since it uses devm to unregister
- Fix typo in patch1 subject
- Link to v3: https://patch.msgid.link/20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org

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
      dt-bindings: pinctrl: qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domains when ADSP is not used
      pinctrl: qcom: lpass-lpi: attach all the power domains

 .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     | 42 +++++++++++++++++++++-
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           | 10 ++++++
 2 files changed, 51 insertions(+), 1 deletion(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20261113-topic-sm8650-el2-pinctrl-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

