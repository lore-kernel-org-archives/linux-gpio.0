Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867108;
	b=s8nO0xYTVvPgbHjYLRWf7DiAvNteLoVvm1pb45w27n0utM6s0+FWfL58K6Hi6Tgq1i5j
	 Uhmcuv7kM5obP3WVsuZdGPqP5BO5iTeE9libx+dYK45hcB4ioJJC86TiaOlbxlY1G/deR
	 ZMBcXVfp9XO0G3FyCnm/IWyAoICaCaTneRBuQrSzbpeVhKwitIplwazGdXEsYpw3dLauv
	 coTzf/aVFyv72yisa0xhPzMEcN7AeyDxm7jiiThCUybNTDH3K7p1Tug7pp9Bi0ue6j9rt
	 VvVGpl00ek7HsrirTcfLRYF5oRd+vWEgNlik1G+V0JGngjORfcti2qzHLZg43JHILbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oYcRodLuoeEDElogTTsnYMpHZxevA2s4K726/DHZaSg=;
	b=nFSly42VQQX8WOSCMVw8cKvRXb3LFAi0rDgxPYHZCHlEdKuRy/3JOHj6u7hsJLJRhkP9
	 2cwCmZ+Nf+NkeetIbm+U0+TPs7DuoYDiPaNG4K2VvrZmjaOVNyn4qudZA/QyoE57mrGW3
	 dqejzx1DDUTasKQSEdEWFgdNL2enIvwsKai96Zn3j+wMDbBnCxyq6V7Y/jzHoP4qTykk3
	 qmpuje/BLNkT9i4qhULM+xudF/LBo+Ct6XdKoL6DQmLSw8r6q2NGwLm52iiD9JUvTaSEe
	 O63h2xd3yDkSnz7youW9TOMZWXUMtitUHxPeUSzjAYHDd6jFGUkg/2c+533HP0+2N2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBVtOxp5;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59830606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 01:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59830606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBVtOxp5
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b439e37813so941650a91.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 17:45:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796867108; x=1797471908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oYcRodLuoeEDElogTTsnYMpHZxevA2s4K726/DHZaSg=;
        b=kBVtOxp5D3t1wNsdSruy9Z5kMzlz3I8TLAeqoaiUZPw5mtr9qZHJ0qcUrCcrASCDc1
         MMckCqiLUNqg3BojWuUYVBhawDPG8Zz5M/IYrjX9oOFFegDyyIrfmvs4v0lZnXYaZF2h
         ntgTTHwabmp0zki2ArwF+CvBxOy76re7LvU+LTD/As1QLO6Q0f1SBuvmAvY2L4pG5H1H
         tQ9p0NlI7G3CadNtPqlAOE1+r/vDy56IAyGkWQD25U+6jgHWqffuzzYnEyoWIKTMO+hA
         sQPl9E6iS+GkIhzYvuRwwaIsZ/ZsDHLc06e1cnFo1HLA75df+xXJgdVaNDDOu6aYB0Xs
         lJ0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867108; x=1797471908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oYcRodLuoeEDElogTTsnYMpHZxevA2s4K726/DHZaSg=;
        b=Kfq1fIOCxvC531dyUgiA2sPjpG/AXFWXPWu/sZwrbgQAP7JqXThih/AKmpukvTb4tL
         9Z0bzbmqtSukDNp3gDK2H6ZHebRjKln4NJe0JZN+uW4AGXD58a5GZE9S7lMr2tmkLbg/
         WkN9pen+5nwNoYHBRJRiJFohRhda6CcV9pLs5Xw+HnAI1TOvltYVBWgs9Sbh3K3ZsxeZ
         K0xR7qXlgh+7izQI4SEaSQ6VS1yn8X6jJsxNC+hfzhlgesisigOd5f/LOx6hmAFw+z6v
         a6femW0bLiRQIXGPZBAdgwZqC7bGHz61zwfGHct96VsdEzvgCAUCntYuZQvC9pwlOqME
         dDDw==
X-Forwarded-Encrypted: i=1; AL+hErGbJ4p/Tiuq/KTCkdVGhsBDFcxipskxhvgJtjm4vMqs3wBYQXaNNAWjFbpAYsCLCzNcavXueHE7Zqpu@vger.kernel.org
X-Gm-Message-State: AB4q+uEbXKHQ/1ICzdV6kY29fxlrmYiNRwYCF5uITF0R+bjpqPVUEAP7
	3nwn8mtGCSnk/9jJ7vIKF/UJYe9ipn5coRvdWTuGm2sy/fnNxUGgHYIP
X-Gm-Gg: AZFdTZcqlxFNjhwyeJ9XCajfy1hP37t5wfE1V8hltai1vzLlRMGGD494vsNRALtR89E
	D2XfS+u1OD2j5e4g4reZba7kgOTiSXu5OThM1848C9y5iHI918LhtIGvuPaP5A5wDa6qgXVG2B8
	Tonh3mHCt2WFI0jOno+DbgflhtN6+J2HIwupKqKysd3Nvn8FpPalvh7XkF0ApZoxNyqh6QNPPkU
	wofENCU+zDzJbYaSCAJbDO/m9HXYCdOTLMakttFC4sNTHXV7+L/rATTAHB5CI3JGEmECGTjuO5a
	JCokb4u+an5MXNn0R1BLV2u0rdHqhSNpJqId5A0FOH0l3Mzwndg7bRgHZxOOy0L+EfDczItjrMg
	yRYJs7hXpyHLGl+kZYfWcs4KKsKxF/FC70cFQa0QE2V4sBx5xGfVjEKuxF9hJhl//9UI42zTg3A
	f+YgU0R46Aqj2IP9Mph4fFsjRPy8sPevQ00cb6hN8VTcYPraj9+WIZMLEfo05//76mkbQqfMRyl
	YJPGsyTDbxZKXBwnCX2X/T3c4//eDGjv8pYJJPF6qvhfmCK2Pat3N+FF4doTLbW89J+YJcOXVDc
	B6NJOY89ysORm4qoR08uGqe6Z8gMyCfKWShux0Ip9ltaeEh7nfbMDm0CU0DpkDW4SyrEWgMntpw
	NusPbJNzGAZ9Nz/ZHZFynK4ZtiQJ6mE/lGUm0RxtVxlIIXcLjAfgaYTW4kGVdZGDh7x5OJOOR0Z
	0Iew==
X-Received: by 2002:a17:90b:3809:b0:3ac:a11a:7c7f with SMTP id 98e67ed59e1d1-3b86f6b969amr4118872a91.23.1796867107652;
        Wed, 09 Dec 2026 17:45:07 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm1475462a91.13.2026.12.09.17.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:45:07 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org
Subject: [PATCH 2/2] gpio: mvebu: restore registers in the noirq phase
Date: Wed,  9 Dec 2026 17:45:01 -0800
Message-ID: <20261210014501.22418-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210014501.22418-1-rosenp@gmail.com>
References: <20261210014501.22418-1-rosenp@gmail.com>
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

Since commit b67e64d4eb97 ("gpio: mvebu: add wake-up interrupt
support") the irqchips set IRQCHIP_MASK_ON_SUSPEND, so
suspend_device_irqs() masks every non-wakeup line in hardware and
resume_device_irqs() unmasks it again at the end of
dpm_resume_noirq().

The driver still uses the legacy platform .suspend/.resume callbacks,
which run in the normal phase, after dpm_resume_noirq().  After a
power loss, the lines are therefore unmasked while GPIO_IN_POL and
GPIO_IO_CONF still hold their reset values, and a level-triggered line
whose polarity is wrong fires repeatedly until mvebu_gpio_resume()
restores the registers.  Before that commit the lines were only
disabled lazily, the unmask was never written to hardware, and the
reset-state mask registers kept them masked until .resume.

Move the callbacks to the noirq phase through dev_pm_ops, so the
registers are restored before resume_device_irqs() unmasks anything
and saved after suspend_device_irqs() has masked the lines.

Fixes: b67e64d4eb97 ("gpio: mvebu: add wake-up interrupt support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 0757a784b3a5..7e397994df69 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1045,9 +1045,9 @@ mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
 	}
 }
 
-static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
+static int mvebu_gpio_suspend(struct device *dev)
 {
-	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
 	int i;
 
 	regmap_read(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
@@ -1097,9 +1097,9 @@ static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
 	return 0;
 }
 
-static int mvebu_gpio_resume(struct platform_device *pdev)
+static int mvebu_gpio_resume(struct device *dev)
 {
-	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
 
 	regmap_write(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
 		     mvchip->out_reg);
@@ -1410,13 +1410,16 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct dev_pm_ops mvebu_gpio_pm_ops = {
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(mvebu_gpio_suspend, mvebu_gpio_resume)
+};
+
 static struct platform_driver mvebu_gpio_driver = {
 	.driver		= {
 		.name		= "mvebu-gpio",
 		.of_match_table = mvebu_gpio_of_match,
+		.pm		= pm_sleep_ptr(&mvebu_gpio_pm_ops),
 	},
 	.probe		= mvebu_gpio_probe,
-	.suspend        = mvebu_gpio_suspend,
-	.resume         = mvebu_gpio_resume,
 };
 builtin_platform_driver(mvebu_gpio_driver);
-- 
2.56.1

