Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938935;
	b=5q2XPFH1zm9FuW5L5qRRum1tDQBSYrDvboVSPQXNzIRdh7pbI00qaVpxDZDBYfD6XdSk
	 egO3K6xhYk4d7tqZ+9WoPoKp+RsCBIvfoQq76Ck3tbUPZLCGAjPPtoEy36aHxa4Vi9NqR
	 FDachyE4xWMwOX/5hF+KZ/PRMT3EHCUpYaHaNiPhw1REYZaly4T6SbFhHPDkCETdKW51f
	 YQYp6G2OG1sHJ9bwhNseETalvhY7BlcuMZ/ZGvHSq4HJMGjt/Ku7VP/rC1nITQhnaBvwD
	 aopY2rPkqbBtGmV/HxqOEvpAP7XACfipYUqR7+a/SHzEvigiFsK9xqUKkFlKdCNJyCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
	b=E/e//gmalDZXPWP/2X/eM1RqK5VLV8mhloQAaKZdF9BLMNC16+RBoecaxbTW+zx6c2nW
	 GfoWHoTfBgXuK5QE+eK2Li5x4hZY3hdjbxEyA6dNpJlflo3oawPBt5Ic+8uuJR7++P8jJ
	 w8UZVUiAeWoh3NsEzJGFOQUp4OQV/jDzX2nWkXkvgui0L88h4sqjIywiKE0w64aRmQE3M
	 hMLHI/UBIL2c1gAcdvzB85kXat/gznvb1eLaClkaupI+j067IZhg7yRgidj0FnTT3zaEd
	 MbJCRufQ0GRifuAWjM7ETMqc46/dpql1iBUSDh2jnj2yBtX3mYZg7T/deo1cfW8SZFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvS3NyZC;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2172606A333
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 11:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2172606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvS3NyZC
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so356283f8f.0
        for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 03:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938933; x=1798543733; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
        b=wvS3NyZCDL5RFd6yiF3Y5yhTaRUCNU1/EeW6rg+r263F1fVS6SwGgVk60A/82KUn09
         Sg4mmJ7Kp1vAqqrJOZ7+s7xkxVeNmX/RuDzbUDu52Bd2RoaPjx8IV9YaIvGaxvOlFcPj
         4fIhxbwVhpG5XZknZLgpv3GQGg5fIl4eyayuXRNuvb3P6CTRQ6LAtOUG0JOCKZGo9z1S
         qjJK6k2qC+2eJv0/6giUDF6/0+6jbj46BOGUjv2jd1O/+QaeDovTIniccIZ8OH7wpOli
         vwmM4r5HhULqe0PtRwOlGiHEXbcwA0NcDCXO3rm4M8APuYpjnGL4RcPgu0pNdhpFadJR
         CEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938933; x=1798543733;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
        b=Q4FAsc1L0gAk9cGrZqhWPJxZBbjw2Q+oeCfdoaYPVlXaNNwnCk5I32GAj8FwbBQlfp
         YWvf2JTByWuro/ujqZf0SQwTOCu+YKNdfZ0YnaUsq4cTIAGj+z8L218MAidC7hilMPpZ
         /2MSJdYwIYS7EV/UY1WqqH6eGbphnStPlkX06FQn3mAfochDa+C3GOxOXljICkClLo8T
         JHsqmPXZWB5wr6yV0RTjw4WEpaALyI/pEbMhaM9PUI/qZ5xWTNe5KqqsVlCr7Ah+kFMx
         Yk3W9hTAZnk8UsSgYv7PJt9s5cBq3sujDkkDV8r0XEhnzejISGmxRygUhTAzDpTq981l
         9tsA==
X-Forwarded-Encrypted: i=1; AL+hErFyQ9PQe9TcdtR9oXmaj5gqwY4c0FmjUkbhQyLklc3+ZVjuIoxClV4Xk7EBNNVYU0/0S+RUQaNl6gJV@vger.kernel.org
X-Gm-Message-State: AB4q+uETlh5KBQOvGdUKiUDzgzwNz3OQ++u2jisK2a/YRJRjiDSamrar
	dsjcm2xAOyzVTC15C16RmT0JHavx2w2bDirWpmFek52ut/iA/I7EDZ4a
X-Gm-Gg: AZFdTZde+sTst7QA0oyecv0uRyHQtwPENdkyV/JoRsmSYlESzF3WjK/UOki5665dk/H
	k/DF/uhgya+hnuOQ9InfMhYhdd8661pLPYGzWDOJ1tHKasnQxPsFuwqvNMPZctw+bixgx2mzgZW
	XUDoOWEBNfP2qal/um/o9Lm3XaY0uWFGD0KcGnspdN33u10z925gmdo5O7rzgpB3VsOLz5qvjfZ
	hZt+77utzrnvE3ejau9iDMZbwmMzY7o90keTDA0b0MF9izc4P2ogqEW5hI+h7mLLCiiUHU7SMyQ
	nzljTDOPWGBkHIXCaNCcyDvsPpikiCXw6gGHKQUZn8DpUlBASCMAXW8kUqt9u2O0ofzBMgtEhiG
	+eG/K9wkP243shi1cJFcl9QPYR1A1iPdhAx4XN0V5kxMAI4+8KgG1ZznybUWe4nxtCKhwISJNfe
	hzsBbbbwH9N/gL/Ru2uuIbmitYmCp6bcPZ7QVAjCZxYbEYN2d+k+eP4lD4kexWJmQhTtJXIRJj0
	P3VgYR4LKNYtRwzARxtbSc6STjbnO7d+qHsHy398pO6a44EKsE6HP9NaIXwh7Wc0vofhpYmy82m
	UySqdTsR89xXpijE2htX6rc3Jl1R0GKc8tTBR3y57DxSJU7OkSL01PWG18wb4bSonS1l5gB9dXg
	IjU32HMPjIszwLkYY3SDhOuKAiusNSzw8rrI=
X-Received: by 2002:adf:e00c:0:10b0:4a6:4f35:336b with SMTP id ffacd0b85a97d-4effb7b5564mr2328570f8f.5.1797938932819;
        Tue, 22 Dec 2026 03:28:52 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:52 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/6] Add xSPI support for Renesas RZ/G3L
Date: Tue, 22 Dec 2026 11:28:50 +0000
Message-Id: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAPJeKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3Yrigsz4oqp04xzdNEOTVMNUoyTDVHMDJaCGgqLUtMwKsGHRsbW
 1APdNtmBcAAAA
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=1496;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=JcUdOX59YWvWqodxCR7FQ1IY3dd32gh98M2MSy60BYo=;
 b=GfUZeYwrP1JMkNGRnjL8rwjzpQW6BC74CRFvY9itPFeX1tP+dTzSv9nYgWYKtutbVcGqhJBa6
 F30uuGPypAZDPEFnMOjpjj11V7o0pIuDJ5F5YER4Q7xaadww+6USA5A
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

Hi All,

This series adds support for the xSPI controller on the Renesas RZ/G3L
SoC and enables the SPI NOR flash on the RZ/G3L SMARC SoM.

The xSPI IP is the same as on RZ/G3E, apart from its interrupts being
level-triggered, so RZ/G3E is used as the fallback compatible and no
memory driver change is needed. Clock and pin control support is
specific to RZ/G3L: the xSPI pins have their own I/O voltage (XSPI_POC)
and output enable (XSPI_OEN) registers.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Biju Das (6):
      dt-bindings: memory: renesas,rzg3e-xspi: Document RZ/G3L support
      clk: renesas: r9a08g046: Add XSPI clocks and resets
      pinctrl: renesas: rzg2l: Add XSPI POC support for RZ/G3L
      pinctrl: renesas: rzg2l: Add XSPI output enable control for RZ/G3L
      arm64: dts: renesas: r9a08g046: Add XSPI node
      arm64: dts: renesas: rzg3l-smarc-som: Enable XSPI flash

 .../memory-controllers/renesas,rzg3e-xspi.yaml     |  87 ++++++-----
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         |  22 +++
 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   |  50 +++++++
 drivers/clk/renesas/r9a08g046-cpg.c                |  39 +++++
 drivers/pinctrl/renesas/pinctrl-rzg2l.c            | 164 ++++++++++++++++++++-
 5 files changed, 322 insertions(+), 40 deletions(-)
---
base-commit: bdbc0fc2b9e25ec827737a8a44bc2cc6091ee0fc
change-id: 20261222-xspi_rzg3l-f14e1e2b1e70

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

