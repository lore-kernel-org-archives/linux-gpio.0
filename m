Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304332;
	b=kWlD6kIoHuK3AENRu5KQJ15erXsxlu9Vw5lZ+57fRDUiMlsvp+U+XzF1kJuxODqpNhfE
	 S/CSHPRJyG/XQ4bPNcFB891ozPSF3CvFdpdLGClw2ibnibu82Aj0cacRt1AjkmHpsKtq4
	 LjqNgNXAYE795FubNN3ctuxzHzVys0NmHH8e2YO0Me8jMrJSPqVmf0tn5OzBTrEUcMUmp
	 7d4SOG+myxFaxYw25MWUiO/EyM9a6gn1kA6YNqQzC1qrRI9i2zBVXV3tPIImRb0TpuUMN
	 R5kAt3I/vOHsovKmuR4mb6liHT86zZtxQbVhHKfRKPx3rp8VFXtPrI5B4cOHQYq5EZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
	b=5WoNdu2p8fphgelf8k/lsxuRHt8YrfCCGxqpUAq+JpIgevC4q6BE6qAKDi7De0UdpOaE
	 XLo211tIgUOdEVAdy9Ok21SVvLPZhJem7i6jrB/jGHAcWYBMnjGwzdXpKcgo8Zh4nRwHt
	 Epa0CQqMyB8wTpk4qtBA1F5Hrv1G1SdBPp0Rr1NJTmkGxvaZ7uldilQ7aXExqipT0Ez+F
	 S/yGbuzWJJ1XubZdCGYk30U+Pog5XAdM2T2xTLF9sA5XRkNhJBV3EWROqFXS76TWTfoMx
	 wy4d2kWVHdootWFESHVXdWPVNDTVO5YjdPn4EMZcRvETagmWHPrrRzl60cUwcvwr9zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVlUFnhp;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A74F606A320
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 16:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A74F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVlUFnhp
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9265d3719feso22283976d6.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 08:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304331; x=1798909131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
        b=GVlUFnhpdLWh9a2gT519qV6ygBytgsHiGJkoNsWvPhfmlXHxltmviijreXhOJZfWWR
         lUkzV71dE5nUxDdFNx29SrWBrthu6g/AoDSt1u7ztg5uXP2Fi6n3Kxc2eb1lgQ0MKh8V
         9xEYOz85Dxq7cU7cGo+gyIP53c4u/Q7BXkhPylBfklr8mkjq3Q1O7GUATb8Mx5Y8q0Ah
         oziTu26M9+ZH5c5BTVADP09f5sT2sq6Q/MtSZ9hSnN/zmHOOE7qSMaJQWMkiZz5wd1b1
         DT8HfxCxEK+oq5HAZRzVmeYXs55cQG5cOm+Zy6NrAd6Za+tLHO3cdEBYuJowXKjij3Do
         d7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304331; x=1798909131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
        b=1A2oMOY3mBqu/uvF/ZauFpd1s1yOgqHBAJi3MbMIQJmUul5WyKRILEeo30bTfR04GB
         qFlXgNvZG5NSpINH18wlmI/JMNEsV7faaP1qCf5czonLJyajwZ41EVfXe20lmlQref/e
         6sLW+rueCVdormOSwvxZlkN9iadUmie3Wx4mxYkx6qYh3KpN3kscukxZtzDGg2aCKijw
         o0KB01LDfNDu22+TlEUlyKQ5jMjajXbghQKGSzo3sU28ZM+IHlR45Bz+isvcYi/lAOPi
         d76COczcMxw+UbAKHhJ4fPE6nwyobf91PvBBm+Q8bwstsQDtID31CVvAIXMpvQ6sEuYv
         l9kA==
X-Forwarded-Encrypted: i=1; AL+hErGVUtlPfucQC69c2uAt3qH0THeTfZbmJX3DTNmH8ApFgZcarbig+rKtqsCDnWTQY8jOul0OJnJNRfZl@vger.kernel.org
X-Gm-Message-State: AB4q+uHXYlFeOImIE/8RO/yHNXepMHWDfsFoHl0Tlq8V3/CM+CDz8AmF
	kQMOdta4fzWJgnsJozEYHNFoYmdBX5S1l1ylVa375wywT9FTfsglOi5W
X-Gm-Gg: AZFdTZf5K4p3rsoU4b8JjweVqMfCJ9Jxo4rEaCL60WMOxVRmJ4jCQO5pqsaDPJ5ipJh
	vGmfqdREL0OW/NWUXHP8cHOcqFkEg5moivnjeHNYzbYzeJ5GLL9PPUSa/RN3RAsWQ1UJ0G8bdmn
	Il+xFLFdu7ipWWMZWkMGvgW63TJXcP5frKt2bu4pu0KCcz3G1xvs8cNvfgEDt92jX/uw39Bx88p
	AtdNmNXaUZDjyAx5xZOhopwuFInc0vUSBsrDq9N3U88jdG2G2S03lYTzMzOpb4astJOHdpi8hqM
	lyYRSvSH1htg2P4Vlhrvt21VNCDFh/rhWkPT4hy2HGXkrdTClDrmW0y9T+FV21R8m+nmI61V/Cy
	UkXy1X/vIyaMfWIieOSwqdRkHNDpobYujp13NZx1EswWeJJJda8MvfjBlNo86hJGbPK4mWvg7A3
	w/MmMRMKzlFwbbepaNWwrWTIWCMHOLHrxbNDEVhmqtCJxbc2CWm6wYC//4FzRYHk2uez0sZSR76
	oWv1dxgQGCa7emD5UXNsyySVkaRO67/jbwyzCtZD7ytE01Ig2X/zBovevmtknCK8ODXb+JI/chs
	kLZ8RvOChlOF2oU2sGyMkZoZye8NQTDFFZWYzdowa9htN693Ls1T6DTxAeK5EMjIg7FUGpE/LY1
	WsLN7G0dJa9O5jXYY3i0NkL72At6VQX15JIFVFWqVq9ZIVG80uo4KwnMjJFtNRfLCXk+fz2LJeE
	PzPTvnaw6Iy8sePd6N9XiVzr5ZjijzvusQRPnkGqIiTSGHLc3Nv76m1Ol1l/9d6scUtRAO60wPF
	OE=
X-Received: by 2002:a05:6214:248c:b0:921:d25f:bbbf with SMTP id 6a1803df08f44-9249fc7236dmr274138966d6.12.1798304331012;
        Sat, 26 Dec 2026 08:58:51 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:50 -0800 (PST)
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
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] pinctrl: samsung: Add zumapro SoC support
Date: Sat, 26 Dec 2026 11:58:36 -0500
Message-ID: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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

This series adds pin controller support for zumapro, the Google Tensor G4
SoC of the Pixel 9 phones, and compatibles for zuma, the Google Tensor G3
of the Pixel 8, which has the same pin banks. It was tested on a Pixel 9
Pro XL, including system sleep, and on a Pixel 8 without system sleep.

Trijal Saha (5):
  dt-bindings: pinctrl: samsung: Add zuma and zumapro pinctrl
    compatibles
  dt-bindings: pinctrl: samsung: Add zuma and zumapro wakeup-eint
  pinctrl: samsung: Allow banks with fixed wakeup interrupt numbers
  pinctrl: samsung: Bound the gs101 wakeup mask index
  pinctrl: samsung: Add zumapro SoC pinctrl configuration

 .../samsung,pinctrl-wakeup-interrupt.yaml     |   6 +
 .../bindings/pinctrl/samsung,pinctrl.yaml     |  64 +++---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 197 ++++++++++++++++++
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  38 +++-
 drivers/pinctrl/samsung/pinctrl-exynos.h      |  12 ++
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  43 ++++
 drivers/pinctrl/samsung/pinctrl-samsung.h     |  13 +-
 7 files changed, 340 insertions(+), 33 deletions(-)


base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0

