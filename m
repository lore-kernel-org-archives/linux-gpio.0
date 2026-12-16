Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413549;
	b=MK3fJAryo935MMpNoW8MP60u0Y0WXr4CY2X5LuPoH9U/0e/xkWFm3zmFg4Zm+5s3/lFR
	 WjIgwmTTHz9ZIDmzbXs4tZOFMDlgQujRy5EUVs8WZCFmK5OhCJoX77vilSPoHY7x79lAt
	 6xkfrtyrF+ccnQMl7Qewso/JrpII9mi+mxfo8kwoQ3t28ZK07qvWcfFY8P44zXAE3g/09
	 YVvexiwBirdT6ZBuu9HfJ6+agItZYDsjkia1pSARE5Ap8ZUQUmA5QouhmmupqDZWXguul
	 GaP1X0PHClRFMzzS69cvD+m10deogjX5oYrioapW9UxD+jfM6QiNFl2XIXr/7dKu73w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xOJG5S9/hrebgMNE386VPM9siIsq9IEbdFcxaH81Uyo=;
	b=28J+kybmgpjjjJ+Hul4C5PCn7i6OiUSIlY6s1Pgy4Fe24F2hwbOzoUhj+Ef4Y61ourv5
	 NvgQEGFQrp6oWixBRxY4y67Iz9HnCqBq/hOJDk4juJaE6ZcSW0RhjTbYM/yKdo+pGyJ0g
	 TBn2/7dL4476AVIlz212Ezga1lv0ERl6bEn6ShBfX1GWe+8q5oY3nD+JZhxpP8vU9kXaH
	 fA/djSK2zK7OFwM3czd5Nrl4W75q5i/nWEB0pio0TKkaHK0iuG2lQwJUUXfN0EYv7xkHW
	 rklckhdEnB0asAlat5tZzlwXHlezKW4gNOccxxbVnUMXJB42AFxLZ6nhz3hi+JCG+7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzzK0v0h;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A463606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A463606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzzK0v0h
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so15433535e9.2
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413547; x=1798018347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOJG5S9/hrebgMNE386VPM9siIsq9IEbdFcxaH81Uyo=;
        b=XzzK0v0haVvMiRtB9IEeHEuOHU6H4fNQAyOeFQgx1eKydnnpvsKfqqKEhDCVu9LGwN
         VLnEb+YFI9Eo/uzicFQTLSlrsckbhfGbGDh01I/Yng0CoMbRKU/qA8jQ2K12lD3iEvxu
         cSopO/uJQ9MyQA5yt+0Bv1Yq787H1S9MXwBjJaaatrpZKXaqKuXOXXIjWIXtLo7xD4yA
         lpIWt4XfcxBttOORh9ivnlwxRTy7Pnc06EEhAYUpkav60KA4QSCQV1fXUAzqizGoQc7b
         +SUuO12DO/ZvKr4zsW6UyrT6WWe9bmrrEV4eAQwIOLpG4kh3zL9NC/N9CEgrW3FOQjJj
         XERg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413547; x=1798018347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOJG5S9/hrebgMNE386VPM9siIsq9IEbdFcxaH81Uyo=;
        b=xJZjiX7/QFm8bcedShJKlMyN9PAZFLHuyJfEQDi05siJXzZjq5vM+liPWf0aBQ6Adf
         GftLpMy3eWHGdAEWgzyjDICCjuk775gHHIPBUsQMeE+WcRk/EO9+kTonhTH3EO37ECn7
         THilk0tG68PQc8pI0d+mo8gmQQe3zAT2bLbef+UCA2vPW0gWXV60QYPBJPKTroRLlLk2
         1xkAjvQtNCxq/OMJ+7fi8FlqxWB0QkMPobzMTPQcWBY1h+2y706PWTt+/3NfgtYSjAKh
         guNyd3FWCyvoVbY7GNSTijcREm5G8jlhlfz7i0W22nqSuX4Oks4NFnW5goaFvCZYOkWh
         QR8w==
X-Forwarded-Encrypted: i=1; AL+hErEQVHa3i1cmC2xBIWpvjmCaIYI+pm3cmWEqwiTC7Mir3De88TI4dXREaXcLEVEv5P61BWApuLIMAZ2W@vger.kernel.org
X-Gm-Message-State: AB4q+uFy1EMJMKR1BWrSviV6XkD3r1daH1RJD0TC3ppOtxV8l/k+QwWY
	wey+/IoAAWfimuCNKj7+MNNVCpq3L2vjj6AVdX8dapn1enxyQoo7DDn2
X-Gm-Gg: AZFdTZce2MSMCRCeQa2DwfFk/cLoznqMRMbid5WQ9ESW9eGN66f0eAJtdCfM3ypQPDS
	2DS5bwhPrnVCA/Wr+bGm3Dyv+34aPd8mufMxOIgBLRqDAZohbI7AL6X5EPgiubivXiHIADuQdaG
	+yt+Y7pf6HY/XL84wV6p081kclKLTCjYzP7AX71KQoDAhh6o/KBdCmbNUZk4FFyWNNN2bF6ne7C
	bnVJ0+5XcngaL4HjyC5uQyz/Bn/sN2AHKNMRruaBorP9b/LieQoUdhse9HAIWZpcprKJhLpepsY
	CPQUVKiO252G6bo2wZ7iBrgxK2eFNLcIQCUrAMsJZY9a8/3rWzzafKTwnJy77ZRC3QaZZvNxS+G
	cl3YxX4Ou3+rg8o6zGCYhdgh3gdFU5D4g7PP/LTxDPiD2JKJ7PTB1kgUEWD5j1VVgvT4phbyQGc
	MrqUZZFOzQmpWskrB3vyDWVSO32xT9cKJnozkfeCEoIuY2bA4OsIZ+SlZEhU9HwFKgWeM+5BAxl
	8FxGTrBqsfHPeln/q5hykRnVZn1Ocr5+lZnbZJqWykYTCugj1AUMHjfTtBUZ8dATYySvpt/I+AF
	8ijrrIJsK/wD1N/GTTNrjpuiQBwPNrSxJHKO5kFXN8LU2ROKtAf7JjHqh24XiLU5YqdfplfQrIc
	=
X-Received: by 2002:a05:600c:64c7:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bd936c779fmr27956995e9.33.1797413546933;
        Wed, 16 Dec 2026 01:32:26 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm45428235e9.6.2026.12.16.01.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:26 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] pinctrl: Add MStar/SigmaStar pin controller
Date: Wed, 16 Dec 2026 10:32:22 +0100
Message-ID: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Add a pin controller driver for the CHIPTOP block of the MStar and
SigmaStar ARMv7 SoCs, with the SigmaStar SSD201 and SSD202D as the
first chips.

Each peripheral has a mode field in CHIPTOP that selects one of a few
sets of pads. The driver has one function per peripheral and one group
per value of its mode field.

No pin controller for these SoCs is in mainline or was posted before.
What the driver reuses:
- the pinctrl core: PINCTRL_PINGROUP(), PINCTRL_PINFUNCTION(),
  pinconf_generic_dt_node_to_map_all() and pinctrl-utils.
- the shape of gpio-msc313: one driver for the family, with the chip
  data as match data. Infinity, Infinity3 and Mercury5, already in
  mainline, can be added as tables.

pinctrl-single (bits mode) does not fit: it derives the pins from the
register bits, but here the bits are mode fields, not pads. The core
could then not see two groups claiming the same pad, gpio-ranges could
not map pads, and the DT would carry register values.

Sources:
- the field positions: the SSD202D datasheet [1], table "CHIPTOP
  Register (Bank = 101E)".
- the pads of each mode: the SigmaStar vendor kernel [2],
  drivers/sstar/gpio/infinity2m/padmux_tables.c. Where it disagrees
  with other tables (PWM3 mode 3), the vendor PWM driver of the same
  tree confirms it.
- the bonded pads: the datasheet pin list. The first 58 pins are the
  pads of gpio-msc313 for the SSD20xD, in the same order. The vendor
  names the UART2 pads GPIO8 and GPIO9.

I tested v1 on a Purple Pi R1 (SSD202D), with uart1 using "uart1_mode1" and
a hog of "uart2_mode2":
- the bootloader leaves all the mode fields at 0.
- the driver sets UART1_MODE to 1 and UART2_MODE to 2 in the same
  register, and debugfs shows the pads owned by the UART and the hog.
- sending 0x00 at a low baud rate, the uart1_tx and uart2_tx pads read
  low about 90% of the time (start bit and 8 data bits low, stop bit
  high), and uart2_rx does not move. With the mode field set back to 0
  the pads no longer follow the UART.

I tested v2 on the same board. I set conflicting mode fields from U-Boot
(DMIC mode 4 on the uart1 pads, SPI0 mode 5 on the uart2 pads), and the
driver cleared them when it set the UART modes. Requesting a GPIO on a
pad of an unclaimed I2C0 mode cleared that mode, and requesting a GPIO
on a uart1 pad failed while the UART owned it.

The DT nodes will go to the soc tree once the binding is applied.

Changes in v2, after the review of v1 [3]:
- Selecting a group turns off the other functions that hold its pads,
  for example a mode left by the bootloader.
- Requesting a GPIO on a pad turns off the function that holds it
  (gpio_request_enable), and the pinmux is strict.
- Drop <linux/mod_devicetable.h> (Uwe).
- Use devm_kzalloc_obj() and devm_kzalloc_objs().
- Add the files to the ARM/MStar entry of MAINTAINERS.
- Explain the family compatible and mode 0 in the binding commit
  message.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
[2] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m
[3] https://lore.kernel.org/r/20261211171601.2032235-1-angelo.compagnucci@gmail.com


Angelo Compagnucci (2):
  dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
  pinctrl: Add MStar/SigmaStar pin controller driver

 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        |  88 ++
 MAINTAINERS                                   |   2 +
 drivers/pinctrl/Kconfig                       |  14 +
 drivers/pinctrl/Makefile                      |   1 +
 drivers/pinctrl/pinctrl-msc313.c              | 918 ++++++++++++++++++
 5 files changed, 1023 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
 create mode 100644 drivers/pinctrl/pinctrl-msc313.c


base-commit: 1762b328e8cc2d7a5cebb3162b47ebddb6ceada4
-- 
2.53.0

