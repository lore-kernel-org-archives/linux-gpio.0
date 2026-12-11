Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009366;
	b=c+WxfvHBivAeG5oHWpG5K64lbBwah1Svw8Uor6VQDQSRBMr9i8IoY9r/NsqU+hJ/mI2L
	 SsC9u8STgryp66KGPXNdZWdfe9ajKudf+udBGQ3Yipvv/0ccBAQI3XwZAkLnV1mfR9NSk
	 r7JY/0Qxg1Wabag8CRNSHl1LIr4aNHzHI2tt5y4T4bTfDdZtvMji7OYYL3w1Ef4ALue/t
	 4cziouZQCwIqp+q/pHNs5FfW7mPU4YEHKVY6fNqY3VFWJN0XedKiNzCoDcLL4rbDrEhwi
	 5F8cbGQEP4D2KIoEucIQ7PgPM8rdBAX8gOXO5hdAnxcSX4Q+XobYpM+8kjRstLHXbFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RJZMoCppt+2T+l3I5hCWtxUrouqLAW3z68ObKsBVkwg=;
	b=3BGIV5oewFspSN1BK7JVxPLVpwhcKCv6bIqLbgbDYEiaqipc7cUmbg6XNAaiiAMZUtgP
	 9jm94SIdWBnY45jqELMe1AId8Dbzo1eG43iz1q0Jxf3F2InqgPlzC/7UYxZP5P0DfU2o9
	 ajWcKnIxv0dy3RYh8/rO0duKbjQtVhpWOPt4QJpBdek5kfLL9yzIgz/gJwBu85FzAZ6rr
	 A5MCoZbdmSZ5rU845/mFMgjAzftcgBYmTWEorhAY0NLJ5mEDtBZQPgjYRUjYAhQNjneE7
	 w40xfcMT4rFNsYs1ASCOgwzUSPL/flbdgMElB3Y7HLmXHDmSlxk0a2AoB/qI+uQBk8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQXiyI1O;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55159606A32F
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 17:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55159606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQXiyI1O
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so10366255e9.2
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 09:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009364; x=1797614164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJZMoCppt+2T+l3I5hCWtxUrouqLAW3z68ObKsBVkwg=;
        b=kQXiyI1ODhTQf7z/SNOTLUhdupOSOPeudv2BeDYGJ9Hh1/pVTutXfZz5RSEdjEO068
         1kRmketaTitMgXnimwuG4JdWLOCaFSSVm5zoAw4gEoXqRnP3sNLa+EMQEHJO4zptlIKt
         aVaAkTHBp+mTmGCZiTNIZkwMCNcKiPRrolf5tM8K46JPAF9E7N/aPb0Xze4Rm1vMullh
         NXAa7rFWyqw/jek+SKKvnxigZ9w9fUyG+ezmfs+DlDzvMyJt2GFt/35tsM0zKjeP5Z5l
         IXqOobguNyP7AP+bJT8kP/kKXEFcVQ2ZpxtSKuoQ8jiu6iC5PQ1bvR3K2+GDF2Qh6FM9
         YOQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009364; x=1797614164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJZMoCppt+2T+l3I5hCWtxUrouqLAW3z68ObKsBVkwg=;
        b=CwThOpeiPZEt/BujRKDwBLvJzp05oZ+WQB7AD/+T4AsdaKVViqfd1Uf68mq67HsH4l
         11FSTlbNhC+dWHTo++37liVt3LqlmZ84UcNIGEtm8Ih80k+TbiZHTrXuvDN35DKgGidF
         bO9KLZpXi8gR0/b8P9WJsp/jEk1cxR0nmlSVPpxf77wPsQfjFcAp9NRPxe669g8ooemU
         aKMXMaIYs0+O/AF/ghGgV5iMBt/aGmbRIiIfrOU13EvE/khj+ETSL6eRzyKHy22SeVy6
         aArg/4FsUxDtZ/C9xkl6DtYJCo+ZM05VPOtegwq0zmHgnyGbWPdTK38RfE5WxVwxPkUw
         7bfw==
X-Forwarded-Encrypted: i=1; AL+hErFbL1iCHGksYV7jpCPP4LUG0XP6Vcso8ovwfjTs5wlNsCEfsByiIqlGaviAe45LNwtNfzTGEjivSRZE@vger.kernel.org
X-Gm-Message-State: APuU4Z+7gOU292OETgNxrgLXqjY9JigNgQpwZoxdqOMwWWCRCyOZaUdo
	ELO1KdHYUnNBBf8d7SOOtu0n3b25zOaRAzrEBsi1YDUyLwknAmJeN8Vb
X-Gm-Gg: AZFdTZftNkzqSDLyOwn8/2g/zzQRY05l1dwNOqu66wmoRTfwc3lbrGuIdlQQaXtNryt
	I9bKaViuWAGWRAq4Fant+7XU1AMgsH6+B14uiWoLI4LqTjd6GA3goHdBSXGH6Inj6vf91IM8iQM
	0JwEBs2VbG9pdTmwwW+QiUizrk1h0FoFHfJGPN4KGcC8nxIUk2EOTf+ochYyoTYCLXmSEeEUaCY
	SihjR27XPj7HNsEs3035f/ChXyEO9wbLOVQHVR8WQmUGrfDjsayMnzuVPQXu4od4DxN+p9WnOL3
	qXhi5Iy/6GM7aqvlpHuBrogUg8wQ6BnMqUETwozf8putpJjq9X6YLSxnEDPqCu0rbqfFoAKNTs3
	WD/yrPfagejJwVwSmEwiOeEUKbZbqw1wrB49kAILhikGjMpsE6StztuSENtYoMbqSZHzSVhTZ0t
	E9XG6nATFwJdIsK6B7I/hPDuSPeJ33Qc/lJNq8Wc1I23652k6WjLJcJqYMcZ51HRsaVZrqJWYxc
	OEtCiXEsNDH56S2VJp2jKvEze/2pCxvPTWAGvpNUEJzwZYYoaI/JHNJHft6lzAtukGwrfOLxtXu
	vSH9FohBe3z8XqbcUVynyW9ISVgZNVTF3ZNQSA+XbTWQirc3j8GsyOyW+9YSSlwmHeNro/NQ
X-Received: by 2002:a05:600c:870e:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bc28255814mr62876745e9.8.1797009363627;
        Fri, 11 Dec 2026 09:16:03 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm51405225e9.14.2026.12.11.09.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:16:03 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] pinctrl: Add MStar/SigmaStar pin controller
Date: Fri, 11 Dec 2026 18:15:59 +0100
Message-ID: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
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

Tested on a Purple Pi R1 (SSD202D), with uart1 using "uart1_mode1" and
a hog of "uart2_mode2":
- the bootloader leaves all the mode fields at 0.
- the driver sets UART1_MODE to 1 and UART2_MODE to 2 in the same
  register, and debugfs shows the pads owned by the UART and the hog.
- sending 0x00 at a low baud rate, the uart1_tx and uart2_tx pads read
  low about 90% of the time (start bit and 8 data bits low, stop bit
  high), and uart2_rx does not move. With the mode field set back to 0
  the pads no longer follow the UART.

The DT nodes will go to the soc tree once the binding is applied.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
[2] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m

Angelo Compagnucci (2):
  dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
  pinctrl: Add MStar/SigmaStar pin controller driver

 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        |  88 ++
 drivers/pinctrl/Kconfig                       |  11 +
 drivers/pinctrl/Makefile                      |   1 +
 drivers/pinctrl/pinctrl-msc313.c              | 810 ++++++++++++++++++
 4 files changed, 910 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
 create mode 100644 drivers/pinctrl/pinctrl-msc313.c


base-commit: c0bfcf2e2b6af52df7b28ad3ba5b63b42cddba7d
-- 
2.53.0

