Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386811;
	b=QxrPp+JmLGddCRuAs7JfQCukq+vz4Q6IhgPFZL+/YG5hHnEHJxLxrIaHOimHKKq6t7TO
	 9okfb8onIvGV0CRDl/dPhpS7qCm/4OwlYaTkYeIGQClpVApLxCRhdOTCLrkYSPgZotgWG
	 PH5PYDI2y2GOPNZn30PnfYmEwhwNywJPkAOPtGyPKj3nLFY4EB1QznJtE7cycglkadTzm
	 nV5nAmuTUwdE966kjrILmDPUhJxLaf6sUACLY/nLM73bbqFXkP9/JEgUoE3SlVWLWlMPe
	 1J+RvPBRgajAEt2+RaEUijfHNxaCosljDwuAbDmKbENNVhkVfflU/ZCbXD0oT4QUDhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9WlGC0WhG8ieJ8CaFYaJRb42rnKEg26aZY2ssOGcvlo=;
	b=yPCzi8d8EH04Kq/I2I25MJZVEHNR2Qi4v8NnD3viPJdwp0euGdZmVD2ooJE5yMw6Yke/
	 qyLQMpm1mkk3dkQznJ/Q2Ld9e06zhjaCgXU4lAJP/I+JOiFxP6J7Yi4v0t8qF9fmR7tvf
	 Q/UfSIhUbKqkWBL83DKfBjHD/Ttg6P43T0ZQ+yluVnXIDxw8uqUvIucWE1ms0/B7SoDG8
	 oZ9/n2zwJcLctDVWEIKpinc1WzzIWNb181hL9wDaR0VbkxueW5TgNWs6x9f/VEKIy/UHl
	 ZODn2V1fyMBDGV7fwxfDAnMH3KW+R1wbfrYNqJ5HZIwRKiyCKXSPRkIhRukT32opiIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaZocvom;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3245606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 02:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3245606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaZocvom
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38692f62b22so2745091eec.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386810; x=1797991610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9WlGC0WhG8ieJ8CaFYaJRb42rnKEg26aZY2ssOGcvlo=;
        b=qaZocvomPrdVkylSVuh2ebKP1UgbI1fu0pGgpYsQRcPENO7vAt9/jiK/kx4hh2pY51
         XMQOHUP3WAoRUzQj2ZrLLMrmA7cfocetavX63lt2/SKXEeli3C3LSxQwRTVYvcO2BBBH
         8zFgveyLxBjNxHk65/Gow6C4wvbjtBqi/6wPmqmfVAlk2xVRCB1AAtD162POK5yNOtG4
         L2E5iVvmgj3+POj3OoOO61hYja0D1GY7cZlI2J70O1PlCdoHWmoweozC6wRmwp/AMDQA
         6xS/EKg7Tq6QsEbPj7ZoiIVmPHN6iuIbNG/Pdpxcuz4OLEriXorXuUH6Nji/GIz+a6Hx
         F29A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386810; x=1797991610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WlGC0WhG8ieJ8CaFYaJRb42rnKEg26aZY2ssOGcvlo=;
        b=sHYK1TfeH2HGv+mRFS/Vo4k7Nl2UxXAt7xfG60GMiykP/49OF1SyKT+wfXRDj2NTfV
         J1jnPp/HiAAfflk8Qvplw/1FMTYUMbx50kdigUggiTU7k3+ui+cOJfaxkTxf13U1B0fO
         yJtrDQR4NiqEwKjT4bbwqEB/uuEQtImsj1m9iGKEIucMwnN8XD1869XhYRPjeyDrP6p/
         UExLT5qn+5q4JrRvJ5p/uq4JpzgPqJEGf7hxIXZeC9x9fjrOpwlTQ1Yh8m0CAAcoKzUy
         QRrNYwhl8d3FYKXPUCF19IFXdV38cYTWfjxi0Eg0qa87rzYJbZhIlDS8BqFVRS1S17Tz
         KZ4g==
X-Forwarded-Encrypted: i=1; AL+hErHhR0BqZmwXQWT8AtJ+zYyeyRpfZqWUeYeRzVN/VrVcTrZ5zlF3MhzHOgPjGNZ0mSX5EwMQSaFTSA3e@vger.kernel.org
X-Gm-Message-State: AB4q+uH2MzggaYla3ls/66f5ToCB1N2rOGrHUJEdEnXx/p/Oia+WTPh2
	AeHtU5X/YDmKwM6QmEKAKFZqv0E1fDLymwe8qhoewAQZerAcu66+AWdc
X-Gm-Gg: AZFdTZd2JSNzJujxSkSG0f1JSk8nLkTTDKaaeu1jNJMumitwXf9Ud1McDcVO8EpJN47
	8gT1+rGpTc6MsY2jazc5TO61xdsaWWSffAsaSssxcq+BFixxx4onAkWPFmUhsQKa0ACCp0C9DhV
	ltfb8sWzww4q05Vt0Cd0r+T1+7WAjErVlRxhIeN8WGRZqfakZFJrtu71/dDB4+dC7HK2maEbDoX
	DB49VimWG5L9gg+If49KrhLjJ9ObVQpZ/4RRCIaEUJPsehLHPWCVTqrrkhc67+b8L8HD131ZLBj
	85D0RZN8z3pDPjYm5wyjQofGSiVGxYEizCWooeLxOTuLZVDiTkBQRCP2T/5sVZHjQmHaCMs006k
	9V1pnMZFS0KG33AwBuJhcdsnP4gB+On4nJq2JBLBTJPEVgxwtfwjjW8GNhchqi8ajj9I/mooune
	p8PwaaLohhq8AaXc8bBNZVDV/S5/35spH2kZGz9SOB4PyZ2g8yzqAVf+qckyaa2YqwyZTuDbkv2
	NWKeeePL4m1W2mzpqLi91B0Jw5S3i4aaAdpkJ8aa0sTK5NhRiOa0PEvY1FGhTQpOIIxGyMBiNle
	h+M5c9PumTNYeKzmR5DSTXY/WAvzpRP4AIogQEDvXOh2vcuatd7FSmGsCARR0+meUmkUar9t5OP
	K4DfDaY2sGW3y9zCxQlvSLLu5mg1l3JLUBV+hicV03gdXPH5+mUKghIn2xU7CbM/HFzlvK0nlZL
	DFbu3zDmXHSDjEjqHgg5VOF8/Tbpc3ocaO6KIzmkg1wqOWHJcWUuGlU1VxlrHc
X-Received: by 2002:a05:7300:50d:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38a545dce3dmr1908691eec.8.1797386809609;
        Tue, 15 Dec 2026 18:06:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm9500603eec.8.2026.12.15.18.06.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:06:49 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 0/2] pinctrl: armada-xp: fix and move MPP suspend/resume
Date: Tue, 15 Dec 2026 18:06:39 -0800
Message-ID: <20261216020641.12973-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Patch 1 fixes the soc info lookup in the Armada XP MPP suspend/resume
callbacks. They read the driver data, which is the struct mvebu_pinctrl,
not the soc info. On the usual 32-bit split this makes nregs negative,
so the MPP registers have never been saved or restored.

Patch 2 moves the callbacks to the noirq phase, as was done for Armada
37xx. Today the pins are still muxed as reset left them when
resume_device_irqs() unmasks the GPIO interrupts. This came up in
review of a gpio-mvebu patch that moves its line configuration restore
to the noirq phase [1].

Changes in v2:
- Patch 1: reword the explanation: driver_data holds the struct
  mvebu_pinctrl set by mvebu_pinctrl_probe(), the soc info is in
  platform_data.
- Patch 2: spell out where the noirq ordering comes from (dpm_list
  follows registration order, of_platform_populate() registers in DT
  order, pin-ctrl@18000 precedes the gpio@181xx nodes) and that no
  device link enforces it.
- v1: https://lore.kernel.org/linux-gpio/20261214230321.327865-1-rosenp@gmail.com

Compile-tested on arm (multi_v7, W=1, with and without CONFIG_PM_SLEEP).
Not tested on hardware.

[1] https://lore.kernel.org/linux-gpio/20261214221310.98932-1-rosenp@gmail.com/

Rosen Penev (2):
  pinctrl: armada-xp: fix the soc info lookup in suspend/resume
  pinctrl: armada-xp: restore the MPP configuration in the noirq phase

 drivers/pinctrl/mvebu/pinctrl-armada-xp.c | 25 +++++++++++++++--------
 1 file changed, 16 insertions(+), 9 deletions(-)

-- 
2.56.1

