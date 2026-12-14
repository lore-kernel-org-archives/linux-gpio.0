Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289407;
	b=MbZsWbHdGB3yZlB6Dpmw1+5dKyEIlX7LDnBhnthaai9dIXPv5V15OTuUweaEVROrJrJJ
	 aXinw/0XazPxKMDHQfp7hPXyd5Z2PWSefKUvHLQDgLbHUo+XJ7GI+cjmvLg7f8isTkmI/
	 bSlTmQFRSjBrw+pDN4C8c8We2Zh3uVWg1F+egh5PQ724fF1pLnUtDNAODT6EreUGQbWkD
	 c/Y6n9u5BVSe0pNpDae7c/IpuOjfqqaN+gM1cclyMhTk0Ccymxjxw1hMYAahirO7auNqR
	 a7AfGtL4l9j6b8WTA0G448fiai1ZYkynH0ReVyjfZ1fTrskpjSw+ITB35st7bm9t3fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AaeGmzvJSFLmiydkldF8d/6tsoMQB+Gz5gxKrIQKf28=;
	b=4VAVWD1/VPnJ8w8niLKNW2M0XTdUmSN8IubM6Mds/aEbpYFCWnOxel5O0O6O9tm6Wr72
	 jpnKW70m6EwOUHtCkKReUKWCK4nI96WnMF8u0jW+COXgcDRzyMifx+0ykx2FrAZCD8IL9
	 uVp0GWUJzi0K3HU/GP0Uc6xnV43hziyFPy1Xdy/NX0b6PsJayrVhxEnR8P4CIIehj/sSM
	 4X4Jytln6sJilkky66m9wLUXL8Fb4jf4zc7ehKoYwJZ5K7b9DChKH+P9fiXLG2lMp2zgt
	 6doMrTwV5m0QOJNBTUe4Sxm8qn24/sy94Nrb1SnQaa3a8G4uSiAI2L0h73BFbuTdSbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/jEQnx5";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD51606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 23:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/jEQnx5
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso19320a91.3
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797289406; x=1797894206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AaeGmzvJSFLmiydkldF8d/6tsoMQB+Gz5gxKrIQKf28=;
        b=O/jEQnx5joboDnbthbegWuhEqI2cltyyXsnBI3b4bFOlnbfRv31FSb07vPhi/w9JdH
         8k68LDRms4NehOKGt9fOkz73q/5wGY5eojGVXBwydBeMx8BAw+2oDKQxyfWuLuESY9t4
         eHzk2+zSTgYrSPsXpH7SPvRuirioeEHKOCnECyYb53SP6uKmwYjF1QAkhjsK9BwrXcgQ
         rk12hjB3toB6hb1VrW7I/L2cGxPjraRxYsA1Ji2ZcMbUmUtvxaHcduE6HyYrfiUr6N2z
         bS1+4tazbv+sKNSAqCYadRTmWh3uHABVEikglm28upWsYZv+RFOa/N+NIPxOjDRQ2HL6
         9tuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289406; x=1797894206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AaeGmzvJSFLmiydkldF8d/6tsoMQB+Gz5gxKrIQKf28=;
        b=U1EAOIqvLV1BpBup1JPLoCoV/QbcKILruFXFgOHoimyOTW+G/CPD7dB4kdhBEGpkdW
         DaIpWekgrA77oaALDhlRz9B5eBIMlXvgaRo9bMi0AiVpGlUfzt2A1iSpFzuHrFOuc9r0
         NIX/Qyhft0Z4QAxrASCdW1erxiZEyL/SHU9Ot7ShqaNOeuMTCaUcw3MzJqr/keWVzqx+
         uCljuhhbOcaBXT2hkJaVoLNEnSbK/t6ksbRBLfIdQp+beffyFQIzSDKIUiwZXAZH5Ax1
         bZIaSP+VUiklXrmButkJyqGmscKBi95twdlS+9V9qTgFkGG1+ahcFzW2CeAFDIRDd4S8
         z87w==
X-Forwarded-Encrypted: i=1; AL+hErHJnpYuzhOiv7Q8GRC9aAUg+wbdsPmU2CtBaJELWsGMI7L1sJJlubAJygLk3esX8ExRfKQSWSAcL4tG@vger.kernel.org
X-Gm-Message-State: AB4q+uFH2optVR7GQMo0Vigw4KwMpxZYmb9V0nLJlU/CXjBsfVUVKAlf
	uIaZnCHgxN88E5WKUA7ZRnlqeYNR49tCb8hfUnzWy/LbyQGw4ad4v+G4
X-Gm-Gg: AZFdTZe7sdaUGxEnldel3lpJlu4JYBsxssccHxy9uDjl3BRiUVtJ1uQ61sRadKDgxKZ
	uvO3V+y2d81b7Zw1hKcsvZMvVKg/Oczxi2xEVgmDoxSmH4Z+HDH5bX0HP330Fs1aDV9Li/iYge1
	ntfDjNEteHvdmSJcfl7KaQKVR2yyibXUw6AcX60LmeS9n90gN685RkZI1gkuiRYH5so3WFPD4se
	oEC8OeOQ9DoYCVITL58IMUb1VTAlq45ONxPmpYtXj8SOImDu51xXyIqqtLm9l/zPV6k841lA7PD
	StA6PEY7jh7BzkojqJwBU9xBoWqeUwA4YlpCQETtglZFxeVtkd5p+pv+FH1I8sOiG+8K26SyTRu
	2xyBdWgkMcjUdlpctTqE84/Qn8/WqVMcECOs3ruyvs4FNBxt/3HKuFdZU5cczcFPR+wa6FY8KRo
	5qV5ULLe1kf4/aQXxYcsekh8orwBOyMYA5p3oisJn3vR9ZqM0ezUSY3MeyJLN23rghuJM7UAOev
	V3F/xFjdfr2hAEI1uSanwZ7xRRVMRAiEZhP9AQDpQ0wn6/IeGROFU3h8ouwvbGUGHj2VlnfE0DS
	FHLmKbqAOmJO7MVz4ILTuWGo4hg9CFcbTAmnAMQ2lFfDp50TelhNk5lWV3wH6UvcbUpZ/GR88Dh
	UiHlCpGDz1LynhGzsM0RANuGjAQS0ZFPYoH6tRM25f5APNViaDJpCprggrJHzHvbH8Zf0wRCMEL
	IIvSAzu2xZCX8zNRUNxq9Xb+OikESZY3mJ6FCvSx4NW7OVde6xj/84n+YqvYQ=
X-Received: by 2002:a17:90b:4c84:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b8ea026264mr5823944a91.58.1797289406222;
        Mon, 14 Dec 2026 15:03:26 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b933adc798sm159363a91.2.2026.12.14.15.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:03:25 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 2/2] pinctrl: armada-xp: restore the MPP configuration in the noirq phase
Date: Mon, 14 Dec 2026 15:03:21 -0800
Message-ID: <20261214230321.327865-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214230321.327865-1-rosenp@gmail.com>
References: <20261214230321.327865-1-rosenp@gmail.com>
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

The MPP registers are restored by the legacy platform .resume callback,
which runs in dpm_resume().  By then dpm_resume_noirq() has already
called resume_device_irqs(), which unmasks the GPIO interrupts, and the
drivers with noirq callbacks have restored their state, all with the
pins still muxed as the reset or the bootloader left them.

Move the save and restore to noirq callbacks through dev_pm_ops, as
commit f4f1b0746912 ("pinctrl: armada-37xx: change suspend/resume time")
did for Armada 37xx.  The pin controller is added before the GPIO
controllers, so in the noirq phase it resumes before them and suspends
after them.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pinctrl/mvebu/pinctrl-armada-xp.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
index ee2d8c54ed89..59255ac26da8 100644
--- a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
+++ b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
@@ -536,10 +536,9 @@ static struct pinctrl_gpio_range mv98dx3236_mpp_gpio_ranges[] = {
 	MPP_GPIO_RANGE(0, 0, 0, 32),
 };
 
-static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
-				     pm_message_t state)
+static int armada_xp_pinctrl_suspend(struct device *dev)
 {
-	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
@@ -550,9 +549,9 @@ static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
 	return 0;
 }
 
-static int armada_xp_pinctrl_resume(struct platform_device *pdev)
+static int armada_xp_pinctrl_resume(struct device *dev)
 {
-	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
@@ -628,13 +627,23 @@ static int armada_xp_pinctrl_probe(struct platform_device *pdev)
 	return mvebu_pinctrl_simple_mmio_probe(pdev);
 }
 
+/*
+ * Restore the MPP configuration in the noirq phase, before
+ * resume_device_irqs() unmasks the GPIO interrupts and before the GPIO
+ * controllers and other IO drivers restore their state in the noirq
+ * phase.
+ */
+static const struct dev_pm_ops armada_xp_pinctrl_pm_ops = {
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(armada_xp_pinctrl_suspend,
+				  armada_xp_pinctrl_resume)
+};
+
 static struct platform_driver armada_xp_pinctrl_driver = {
 	.driver = {
 		.name = "armada-xp-pinctrl",
 		.of_match_table = armada_xp_pinctrl_of_match,
+		.pm = pm_sleep_ptr(&armada_xp_pinctrl_pm_ops),
 	},
 	.probe = armada_xp_pinctrl_probe,
-	.suspend = armada_xp_pinctrl_suspend,
-	.resume = armada_xp_pinctrl_resume,
 };
 builtin_platform_driver(armada_xp_pinctrl_driver);
-- 
2.56.1

