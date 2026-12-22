Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930502;
	b=Vj8OxdLFWV7GGKXnLFwlzOHFEl3YPEjxpJMv22rSV1qo/8ApUTsfFMgZx9ihQ+FZB5mH
	 BYDLNqBmWUFeO+ubcW5+gjQRTZaorm5fS7VTMgg2DaTv/av85oTGhg8Lym6Qs5bRfBj3q
	 N9Y+T9R8s+eo8rSUNazOJqiXOS8NoRi3bOLTPfAZ9nzWtYyzKcg+4ii8Dc8oHPLSDaNbo
	 t+3gKw3kn734aBfIhPtf6sDwl8vldUwpTKic/bsXZemief8S3b2vmjWpwRo7V8/aZzK8W
	 jWXs3LpFn7da5RZZUDcxk6ozEypTnAflkBKlCY1GGIYqnsCDglg1TlDMr8zHPltunHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930502;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=GhsFa00fqFzRG5WX/7/O/YUBJEUyUryNYhvYjfcc0SY=;
	b=pj15yLqGSy0y/aEy8buzQQ9XiRYD5LROSOiWzpaAa5BVOo1UV4xke8cyoidX5q6njhDS
	 AO03lN40lqxBhasmWDpCNxPATvidbqC3Ou1b3fU5KRynfWpuG98EVex4oPRdkFztK0gpU
	 yF5Uk81ye5avhm+Hj17rr84DJ68GAHAxkYqJEcskjQ0ys2SneExAHwq5e4KilIVDQToUA
	 nsVYz+KEG9diOb7a6QA6qxdqv+dqDzNUpkwp5dze2Wy8EzLYcCaJZ+8Nf3yvopib8ihYv
	 8a9ZE8b0nAeNSQYinNgVaNJHimnRx4qWIuHvCaZ6Ykey6f+8aWdsszdjGcDWgZfXr0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+UjyBFp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960C6606A33E;
	Tue, 22 Dec 2026 09:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+UjyBFp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930502;
	b=g+zfBqH1XJJE7R4yYAl+8ulqjvR3fxRYriS3b13NckIEAxeJfdQB1JQFVPkpos+r0tVX
	 u/GeFrMbE5FQXJs6xmADSR58pxgxwS8JSdjNGwByYWVYLTww/TzFLTtaJHStXt0IoeG7o
	 gCysOL4cGqtUs7J1EloAihEPWJqTLSDrjFngx/kwHkOTPlRVutpOjv+R9ItmIKTWDmrSg
	 ZfHqKNOh2fGq83+H6e4KaExI9dmWHLhdVtR8Z0Dx6QIB+gcU1fm2NM13MFOIbLhg/asv8
	 UJkmrCEAX7LYfRylK9yR0HQ46aOwbcWQ8Ytm7TsZluo7biLuB4fSm+GGmP3rovYLPJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930502;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=GhsFa00fqFzRG5WX/7/O/YUBJEUyUryNYhvYjfcc0SY=;
	b=zNXOOf0j76s1gEzei+npJp25Em0c9qarxZC/etd7FGAmTFHcAWcldlTJ8ONWNlt+HiDD
	 rWbeeu7xiiaR3XOpg7q/PsZ3zct+yriDUSsV3dcWaK1gXlUwr6S5Rdw+f1kwot2J03AgT
	 pr64wvo3dUb8qEm7N6/wge4s7aael6kVzI5RC2D82siFh7GlMVwBhbe0GQDpYv/AGYTsn
	 9ThlB+WTKLnHQFg6qKPslzFeFgi3pRM4cd7fn53fKPSMveZukYqmn7Ot7uiJ8Z3Z4IRaJ
	 CRD6r9iWdz7YLWfE/L9sbrafXg/aM2nB/y/p4PMnN4fnoIjMQOtOHm4eTOKbTbPKXCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 734F41F00AE7;
	Tue, 22 Dec 2026 09:08:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930502;
	bh=GhsFa00fqFzRG5WX/7/O/YUBJEUyUryNYhvYjfcc0SY=;
	h=From:Subject:Date:In-Reply-To:References:To:Cc:Reply-To;
	b=D+UjyBFp453Nak1GHGnuNDnftLdZpBDzlQ9b1cJrwDsqi6ZyV/Ej4cFDCRYmfAZgx
	 4kvnlrBovvWQx4juK58PgLRZG6HEx01uDvorFHvVjtJ/0UPxWq8ed3eB9WRiwxKq1Z
	 r4HTjqcJT+B2l5M9wilMmzqHA/fR0UIw1piak4wR/Hm80fRgFkCzSdpW/sQCHOFUuA
	 4se7IMkn7EIROWg5vmBPce4jz+5ynYC8H196H4u4ShPMB77aYE4VC/brGdQqI49ZrZ
	 c/SL/tzwQqkKxIB8Nni7+TYtiG/JVyYz0PLM964lvGSOgUEbqHYT16pDy5BzEM3vmx
	 CVGg25quXWpbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0076D566D4;
	Tue, 22 Dec 2026 09:08:21 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] pinctrl: meson: Add Amlogic SC2 pin controller
Date: Tue, 22 Dec 2026 09:08:19 +0000
Message-Id: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAM+KmsC/22Oyw6CMBBFf4V07Zi2ahFX/odh0ccUaqCQthIM4
 d+lsHV5JveeuQuJGBxG8igWEnBy0Q1+A34qiG6lbxCc2ZhwygXjnELUHEbndQodWFoJIdGYu72
 RrTEGtG7eba/64PhRb9QpK3JCyYiggvS6zacsU1fwOCc4PrAyx1oX0xC++6qJZd3/ARMDCra8C
 F5VhmqFz6aXrjvroSf1uq4/v7+wEd8AAAA=
X-Change-ID: 20261220-sc2-pinctrl-f0966aedd8f5
In-Reply-To: <20261220-sc2-pinctrl-v1-0-f736299d0cbe@gmail.com>
References: <20261220-sc2-pinctrl-v1-0-f736299d0cbe@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930500; l=2852;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=plDWLR3kPkH8hnqSO/bONx/szOE2x44FbEZsAa+lB0M=;
 b=7stL7o/jFBPHBbtnPVril54pMwPyJunB0VVOIZ6ihlRUi+WNrY5eP71l7FeISSK1tOvZeCOUo
 0nYe/t/FRLCA5s3WMcfLy6u6FKoWE4+Fd8EPy35ulpWXnIoZ754IKtf
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com

Add the 87-pin SC2 peripheral controller using the AXG pinmux
driver. The tables are adapted from Amlogic's 5.4 kernel, with
the bank D interrupt range and group names corrected.

The SC2 device tree will need the GPIO IDs in patch 1. Please
make the binding patch available on an immutable branch if needed.

The GPIO header and the driver tables are adapted from Amlogic's
dual-licensed Linux 5.4 sources [1][2], keeping their copyright notices.

Testing: Booted the combined SC2 series on next-20261217 on a Jio
JMSC200A. Unused clock and power domain shutdown were disabled.
The board booted from eMMC and SDIO enumerated at SDR104. GPIOA_14
and GPIOA_15 were unclaimed; I did not measure drive strength.

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/include/dt-bindings/gpio/meson-sc2-gpio.h
[2] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/pinctrl/meson/pinctrl-meson-sc2.c

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
review, builds, hardware tests and drafting the submission.

---
Changes in v2:
- Set the bank A drive-strength offset to 14. The core doubles it
  to bit 28 of register 0x77.
- Clarify the original source license and use Dual MIT/GPL for the
  driver module. The GPIO binding header is unchanged.
- Move the source references from the commit messages to this letter.
- Link to v1: https://lore.kernel.org/r/20261220-sc2-pinctrl-v1-0-f736299d0cbe@gmail.com

To: Linus Walleij <linusw@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org
Cc: linux-kernel@vger.kernel.org

---
Mayank Raut (2):
      dt-bindings: pinctrl: amlogic: Add SC2 peripherals pin controller
      pinctrl: meson: Add Amlogic SC2 pin controller

 .../bindings/pinctrl/amlogic,meson-pinctrl-a1.yaml |    3 +-
 drivers/pinctrl/meson/Kconfig                      |   12 +
 drivers/pinctrl/meson/Makefile                     |    1 +
 drivers/pinctrl/meson/pinctrl-meson-sc2.c          | 1364 ++++++++++++++++++++
 .../dt-bindings/gpio/amlogic,sc2-periphs-pinctrl.h |  105 ++
 5 files changed, 1484 insertions(+), 1 deletion(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261220-sc2-pinctrl-f0966aedd8f5

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


