Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207941;
	b=i/6YPXsqZrf837nHs1OVYlor7h2HdecqMb8rxR+8DN5qL3BE7dMpVMs3gSnA4RXzk/vo
	 tfJzcu8aJ+UpotlSjbiWjVWgzDvKodr96Ed6qUDvFVeNk01VdPWd2Xht40Qqqk0+r+CXY
	 xughFDiP3SkcOXJGN8vaH+41eHvj7rSpcg18SUQUTdPTiyUHwXyJzLWk+gtCKSqomRInD
	 Mxyb3l4C7T6bd7dsI83hgjyoZC/jFUKc73qDeWtALSjrrM9bwDPparropigRdV1DW2Hdp
	 dD1Y8nDeKMnReup0X0dn3af0RS8nc/JN7uiRc7PVDbwihnp18LeFtKhGaL/Qk3zIT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
	b=TBkDHCjimTyRekLiH884v8B8mrz+TxVutEtjSA1iRZcS546AhOqZ4QbtU1MQFd9HVEBr
	 ucX9DYpHeZC3mY9opZcquusI1eodDTB9We/x/XtBKsyNY74wzsB7Hl9GkMXZLnJXvjYkY
	 Uwq3CQpm7EfLx+7r1YJCBlIgJqydpOE3WuupnMc9fx3dRgw4PW6Itic4pB1lQyi+Cxqsx
	 I9vqp/SDGkXqMAbTE7O8K7pAFf9r99mfHLUrafGRC5zaPbjruxjH+Tj7XPOO22JhrsxWK
	 PyKrELW670p29tgtagM6iq5RVdAo0zX2r5qZH9gXVU04ccwsaFhgPet+IkMCYAv5mXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T49g1jyL;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC3C606A688
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 10:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC3C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T49g1jyL
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so20924299c88.0
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 02:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796207940; x=1796812740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
        b=T49g1jyLL/Hyuu/EprX4ybLWXmJAlWaCpQfOIRN9f/lSmj+RJgLFiEgI9vp8Vemext
         igKMJftl2mgbp7JOuCgGN1Hnc0CPyjTRrvAPLMXeE8A+7wZH+50okGprZbirI3ul8Y65
         0+H/hKQeJ7tuxWpXAdmT0rBxcoEKEwGeNNjxks9cDfoSWcAMNa1omYiGQK30gdS0EO1Z
         sL8oACEzQOZ3XnAuoYnd6YM5xJ/Mi8bzh7OqvcB+/d3eXP+xL87hDhnTZ+DWuBiHJ9j9
         BJEs+0tHbmsAHSnj5b392/cqwTPHV1XgNQDWFAkgO2Iqjj13fYYCDFHl+H2ZmSwlymbi
         XpeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207940; x=1796812740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
        b=j3j8ahuKxUHazqdGNDLU4rEubfEnMxlZMG5FDW+WvVxYS7sWqRQ/QNUD9uOz22BZeX
         tQVVxu9kKXRFw7lGybvyboa/xifCXTQEXkxDAYyEkf23U928c8GKecbZMwpvtNHSLsru
         sL2EVNjX2Ps0IYeXA6yfs9mAlxq+kXuPdcLPi/7JgOH1rxhUbQC05dwYZk8VthIm3WYp
         R6+2VD3VUq7LwWYypxxwjVIYwUNd0bu2zW4HsSw7xdmCaSJTmXMqdKUcA3jR9uLU4ZRO
         MtXrm60tRQMv7wMskyYZSNjlDIfgLZ8JF0bluBSRaN1qWRPsN9lwhd+HbC4ra5pxxh7R
         VBdA==
X-Forwarded-Encrypted: i=1; AL+hErFNOGTZnwByNakkN7HYSNRnVa2EquFsgm1Oew/4vCvOtZIEouh+GBBaqF5fVPQBtDwwK1NE/YWz8qYQ@vger.kernel.org
X-Gm-Message-State: APuU4Z97sHeFzUHP3TdovTZ4qXmeqSzREeIvXwhHFu4syW+xFAOcnxIk
	xk/CCR2j1RbnlTIqZpvUE36AYuNPcCBuygma4as5gshp1aAOGMR4U4se1Bpk+cWNVw==
X-Gm-Gg: AZFdTZeh/V2/1cvRsQ/MdV+Op42pjqfEdANIbS7KTlkqApSrZ7sL+E4pfynQupuaoMZ
	DOEgKaVAMmPe5EADCL0Rk/oVteqFyaTGXvR3dZiBAIIm6+HONmbsZnHC5frZWCw8iTm3Dy2lldb
	nDAUzc1PxXcfdH31POZa6TSTjLjdJzMm9iwoHXiucS9yEmFDhEZ3QpA+4xwdLGS1dNbTZdxcydF
	CJrJ4p5lrLmdfFj1FupIh8QxYZPI7n5ozD1yaVaRBpsyKpDseWLzNa9O+BQ2hyYJHaxkhgvvoR2
	R04rzcCF5IjeWY08feTMi7Csb7ZPRy+6cMG0afkHg4K/2HYMyo8kCMRnsxrPUfUt2h5UhN4A+Mj
	ydZ0L/UVOBak7H5ch/7CCP7azGoaTr7N9ipYA+mE+fY3IenB6HkZ6JW2zomdZUrATU+WeHW+sXc
	HlkwP45MF3h7yONVIfKcBgC6fMRNzlQskkk9Ud7IQiRUIuHfBMXP9JZ83n4/ukuLvZs3OG/vhjb
	JeX9MqzN8lsXcPEPUQRllZIILfxJy/YIavtWS1E2UDq8edrlvlB5WppQE/w4B9luO27HPThThbR
	/QvlNZSOI0OIlxnoixNv08pg8LK7FiI/FMumkEp3jfZADCKRnA2lqUNUnKGIGTyl/gyL5o+jHcb
	eQbCVa5jHHelAwYZnNw==
X-Received: by 2002:a05:7300:e9cd:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-3872d4d5a9emr3714965eec.38.1796207939833;
        Wed, 02 Dec 2026 02:38:59 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm58172718eec.4.2026.12.02.02.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:38:59 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Wed,  2 Dec 2026 17:38:53 +0700
Message-ID: <20261202103853.3885406-1-jjc@jclark.com>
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

This reverts commit f918e380449880824c415a39214b553aa7f64d5d.

Since that commit, the BeagleY-AI no longer boots. The reset GPIO of its
on-board USB hub is shared, so it is now handled by gpio-shared-proxy.
This exposes a bug in onboard_usb_dev, which loops in deferred probing
for about 90 seconds during boot, and systemd goes into emergency mode.

A fix for onboard_usb_dev has been posted [1] but has not yet been
reviewed. Revert this commit until the bug is fixed.

Closes: https://lore.kernel.org/all/20261030114705.3159093-1-jjc@jclark.com/
Link: https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/ [1]
Link: https://lore.kernel.org/all/1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info/
Signed-off-by: James Clark <jjc@jclark.com>
---
I am sending this revert at the request of Thorsten Leemhuis, the Linux
kernel regression tracker (see the last Link: above).

Tested on a BeagleY-AI: with this revert on top of
v7.4-rc5-48-g693c2e04e3f1, it boots normally.

 arch/arm64/Kconfig           | 1 -
 arch/arm64/Kconfig.platforms | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..dc4292f29a7f 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -196,7 +196,6 @@ config ARM64
 		if DYNAMIC_FTRACE_WITH_ARGS
 	select HAVE_SAMPLE_FTRACE_DIRECT
 	select HAVE_SAMPLE_FTRACE_DIRECT_MULTI
-	select HAVE_SHARED_GPIOS
 	select HAVE_BUILDTIME_MCOUNT_SORT
 	select HAVE_EFFICIENT_UNALIGNED_ACCESS
 	select HAVE_EXIT_THREAD
diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82ce..c52dc955df5f 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -37,6 +37,7 @@ config ARCH_APPLE
 	bool "Apple Silicon SoC family"
 	select APPLE_AIC
 	select APPLE_PMGR_PWRSTATE if PM
+	select HAVE_SHARED_GPIOS
 	help
 	  This enables support for Apple's in-house ARM SoC family, such
 	  as the Apple M1.
@@ -336,6 +337,7 @@ config ARCH_QCOM
 	select GPIOLIB
 	select PINCTRL
 	select HAVE_PWRCTRL if PCI
+	select HAVE_SHARED_GPIOS
 	help
 	  This enables support for the ARMv8 based Qualcomm chipsets.
 

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1

