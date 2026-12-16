Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386813;
	b=Qsaf9sY5IeA/2rXj6sM0tGes0pFTBDh3vWd8bYeZ4YEOc6D2DU13Gb+DYrACoSz7WoX/
	 ryk5JyebGRR4KmSU2ZJDqLC5/BJV+LEd8tnb3Ef/A2pIiGPpxmRo38mi/29hKjW1fpQxY
	 15lXg5+CH9MD1AhChTtEL7TBsLi4bOPgAHUnXuK1kUg+GbGlzIMxZ1P2WykumIeunm1qS
	 HxPnHO5MBuLmehzvlQRYNVc8mMhYLSKiLYDtznUXpkrte9TsobpFifoWdxN5vfs4QDY9e
	 bi7wFOeGU1ZQRcBKM73BoYThE1+TW2VYpKDZkOrpKGnGe3ffoPM+OmPpDMOKHtulnVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LqYHOUT+il1MQk2llIjcHwReU5rruv2Kn4/+51dMAIo=;
	b=iegYOKnSPppDxxhiUcfrmAIFncAG6QOlilt02TuX9Z98FYE1ZCh9cIKIqVjjmr/k2dSF
	 X+DM6TxFeXs8FcwJMUGG5+l9+ydgvQcRW3PblkGhRqIMXgQOQnDKgWVuIaAMMG8fEAnns
	 TzOMLiB992A9l5G0YV6HzdQWsVsxXvvmt1bLWSra79yH9GI4VxrYMkq4npixfRTE1IimK
	 GfLC+ahsU4nKIiD00ZUYJbi+6JUXJemc3DDaMtbHCJzhnaNg33SMQ2Jx9ajy70DL2hiQg
	 +h40yqJam3mB0ga9x1mAvOgAXcIlU9lU859ySVFfgzkGAvwdR8H0w9HiXpgHsMeK75w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPa8gsH3;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5622606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 02:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5622606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPa8gsH3
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2217162eec.1
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386812; x=1797991612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqYHOUT+il1MQk2llIjcHwReU5rruv2Kn4/+51dMAIo=;
        b=vPa8gsH3C00TwCvOj1E7JdxIfxUImbNLcGYvjXso55cZHph+2jD5YTu7zloA5PRXn+
         PFy3z5X6kxhRq//yT05LPSzIJ7uz4utQzkmHapTgZchGB52YBuGeaudXkX2+7acxuSeT
         6FD/Dlrx2PbJ9EJhwB681LlGnf20lwWzK4BdxUWBZe1xYDq0qd3Cxng7EbyDXT7tj3dg
         ZTvG/FnDCxTuLCiItITb54xWEpFhLIozBacf2s6RqWOAC3lGpmXhXXrr4fMs6xEyJtMO
         SJOkRHxrveohCmaj2qeqLgzaQ2cCEpTdL9JDDabme89xHqDBbFAQO6vnLC7QT9UKVL+b
         DAqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386812; x=1797991612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LqYHOUT+il1MQk2llIjcHwReU5rruv2Kn4/+51dMAIo=;
        b=QtFOBOrqKwbrrzL6fn6AUyT4Xv6tXCM0L3dF5Ezm0eJp8eR3tIDFTBrCI4YLL4oEfe
         j6t+BoTOdoy1wq1I3dlJO1cY9B+ZHdfsPbm/pqsy4MHd+r/96Ew1H6v5hyzYT8L4HchT
         qhYkmLgiCwG/72YmaLGxwJ6p97Kvb6VK7oQ/bOcbWlOkRrpNb7ZjnUxJBjaJ6OPpFDIu
         npn2576AOE1IRQYywTQFE/Yloh+9UAVgcMkIx2FYcsDKpyo8Akf64ALDwrFbvB63PLp/
         U1jgo3YWoxRtVeN8VjpGEvLGYZiUFDKh7Zhv0hIvy65hI1aVvz3G0K0B9KpUIBD6/6nM
         SqEw==
X-Forwarded-Encrypted: i=1; AL+hErEJx6X4K2cN1LT5leXC1RiUJkMNu1jOa2gvT8AqEOCQsN93O9Wnj6ZR7KYUOXLwFflBERSc4Eu80oIS@vger.kernel.org
X-Gm-Message-State: AB4q+uGnO4poAdi5WgEOfN4W1r2v8EXyUIwnJgHVHi5lyfwL2G8jzhYM
	Tyw1YqJB1Ts4ScxVqZvkLTvRb5VvAZtCL80o9Kqj7cSzk9hbCHcBLW5N
X-Gm-Gg: AZFdTZcBE6ak7LEOmJ4IlJvwqX1wHJF0Fjh44QsBxqgiEnuryInGo6CK2IXUbUTew2W
	zATQbSWqDk5QhyU/HmFqbZ1XdkHXqW9LlduB4t0uXr8f9SNbt20gKODVid9bBMJOYM6dcOhGRVK
	vXunPuCKGsSHAH20ft1yUGeOlgsOrbyNZoiuf2VOHGvxyTttX7VFRR8x9NrdOOSpMUzrGGxv28O
	x72mLdpbl1L/gr6/8A/0yuRbAOK6jjjFFnENFD5CnEjtrmEvFTuMmmclArlpHToT1kA4yNvc5kO
	p4XQN9EwXFwgwxfuQeXdBgxcz5k41vS/CrjrAVjvevKj4PuVcOabmI8chbWOwdUeS2vUvkWJ+5x
	dGfzQ7ONc+9bOhyiAb8/b+EBaBWN/nFykb/nnEd7hX1rxEo5jokvxQlxI/rfJz7BfpHSHAjSesh
	iEzwjFrJBj/D0rms59EZL4ki5lQzK7uXs5HxsLCmqgvMvASG+RUYpFgUtt+/aiCdttp1xzhD22p
	NAM9BqWlxgquozUy81AIvcEus7JIelagI6i+eE+lTQ6WpICFlDMoBB5fS0l4DxRSweg13JkibYn
	V6FXw+j/DPx6lBhG6u4aeKpjVpMKJW63px0ACm/kxZxzQQCksq7BSPpEH4jlcQKMe0L2xHlT1zp
	wZ5qBchbNJXIDQtwxMLIBDOIyvNPUy03p6E6dpFnfcwkytbOH/lkElFUjlcmxGTfxu5vZ2BrQ50
	2yVMmOjes0VnmOXUAg174WTZ5BqtMoBwmSouz4Jmm8Z0Qchz03jjNnrgmqpJU=
X-Received: by 2002:a05:7300:bc10:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a540bcd96mr1752994eec.9.1797386811760;
        Tue, 15 Dec 2026 18:06:51 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm9500603eec.8.2026.12.15.18.06.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:06:51 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 2/2] pinctrl: armada-xp: restore the MPP configuration in the noirq phase
Date: Tue, 15 Dec 2026 18:06:41 -0800
Message-ID: <20261216020641.12973-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216020641.12973-1-rosenp@gmail.com>
References: <20261216020641.12973-1-rosenp@gmail.com>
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
did for Armada 37xx.

Within the noirq phase, devices resume in dpm_list order and suspend
in reverse, and dpm_list follows device registration order.
of_platform_populate() registers the devices in device tree order, and
in every Armada XP device tree pin-ctrl@18000 comes before the
gpio@18100, gpio@18140 and gpio@18180 nodes.  So the pin controller
resumes before the GPIO controllers and suspends after them.  Nothing
else enforces this: the GPIO nodes have no gpio-ranges, so fw_devlink
creates no link between them.  A deferred probe moves a device to the
end of dpm_list, but only a GPIO controller can defer here, and that
keeps it after the pin controller.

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

