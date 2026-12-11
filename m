Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978414;
	b=jtpyXZJ7gHFi1Vgxjj9xOuG3oYI6sD0RvhUf7tZjPFAMO2KshIgBaWBRucNpAlAN8Vj5
	 k6RWMwsJFfrM9HxY6Xyk+bnL9+kDC8ps3cHhr1YY0ezSGn0ixgpLBorlzyJchic6T1hr1
	 FBWDJKHq/ebfSc1J2Nvv9xyXzUZeWx8ydx9yjPegDMpKGAA/2lP/wqYK/KyXHla130oPh
	 Dn+1APvKQIOh5IszVGWBJSD/MjhOszSoKje1S3Pcvab8CW84ErCoSMss1DLsFvbG9rHw0
	 0EpOz1xKSreT2/IQ5hTNgXY2WDOxA6FTVwKnesNjDFOO5wEMABp/+ly3i7N98SuIgqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=aTTtazsGZQU0k4gjOI5kLQzrLw4j4oK754bNuCHG64A=;
	b=UAPoRfI0stvPur3+5kZwdxVLmgowAU4AzQIANu/f0GiN5IA5lwbJCU5QAIwqSvlEHYM4
	 0UaLhP/lDx7kOfbI1KoZhEiq6O8PANj4ywMm4HjMpJLAxzuyJFBm22B1y8qxCWvzNBpnO
	 3sGnnSZ7OuKotXSuDRhTgcXBcMNXMCG4o0ejYqusi1CGwt3lXsmZMVLPmtrUCJr2nmNcH
	 xnNF3zmhLaJJzy5js2RvRMRQ1YbcDgPJtZ61jxLxcp4h7k4Tft6h4HZc1YVPBAG7UJhDe
	 cPwL9SvQLVyhUUYoW8ftoQkA3vsC1j/fQxa4EL3fla4nydy3x4n54Go0g31XoqxoQFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=1+ilGG0b;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89204606A688
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 08:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89204606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=1+ilGG0b
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so5950325e9.3
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 00:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978403; x=1797583203; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTTtazsGZQU0k4gjOI5kLQzrLw4j4oK754bNuCHG64A=;
        b=1+ilGG0b9wuo4dVQAXy0YYqT8l4BW/W55vZ/BnlbgttXcBKpO9He1pq9o4NKrxGT3O
         ct3ugdmAVCZPs89Pst1Mpe0kaoXS6gYyjnqG+kY4CPOfWB8RwozgA/czqANyEKtXC/Fd
         nsRLOSIJod1xhU2Uyi0knTCtaCis75YRa6NPGan2IDBHxL73Vcs500MNZIo/XC062Qk1
         2oByh/e50w9vEZH9rRhvE18xsdu8ddc1OUdkAf1VULAnepOZpqgbmVOI1qUgvNvS3le7
         m1PshISBYjZSl3Isct1QI2GWWxiELBw/kAljnWiO/nvkcVa6Jwq1bekley7eWVGekg0t
         GiAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978403; x=1797583203;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aTTtazsGZQU0k4gjOI5kLQzrLw4j4oK754bNuCHG64A=;
        b=PsFV+nX4Supe7W2v/q4226WC87TlXtG4dNCLURiq1r8onbwClm1eQ15qaaIkKHWTdR
         CMx5LGpIYdjy13PoT7p4pMW7UN/o1l7ZAsGldhAymhzJ+QT2IxtvOCSnbnKbMbSUo35J
         E9dG+75iFhucFTC2xfBD5ulml2gVSU4em/j2vrCwfkvKWuC33MiCHXx9mjQGIgugfTqv
         EoO3OZbzlh5TN08gNG5ET7zLL2zs97gZyVDyTlsS8qPjgZSxHmlzNkk1o0th3kbu4KZ5
         5In20QSBiiTCtxxmSOmmTlAzbLkrjxpYj6JqUHy5xnv8jwEcCAPKU73JuHNPSz48ipA9
         J8nw==
X-Gm-Message-State: APuU4Z/qnVWCDR6ljz2CLd8F3JkqC2McKz7IJbanY3WcXEL6VJE+wrlp
	yaLQB6u9EQkeuxYcl785V8p0ehG9WHwPoJPbXJgHoKNgsYiYOSkdMhaEq/FMLet88II=
X-Gm-Gg: AZFdTZfRVY4omv/Uu5FZm9s93IsyQ07QCoOil7ULkenbP+1a8q6Acj+bJko+R9c/9bu
	OMSI6WVaXcJZaohOtaBSdPXo3GOCXhLg42OQjGiAk1ed7jfBgqhuM/d13DjCqyBTYIAE43rhiTf
	E3HDAhEQEYbRwzMbgT+956YX7q4xIGomg2ICAzbpob5EMG2+qNxPSeR2dLKvOrto4yakvy+tOXY
	QiuDJMrLvsIOopBhRh7YdwdraZke15bNPQftvXHcMDZourkbaTYFWS0eAs1NRKZpRBBt4RdyhUp
	LjycfVqm1Yt74oOjhiFx5/dteZQow0KtABjNf4BE3x9ShdKCmfOl6mb1vwKr0g1SKt4lxuWP2ku
	Y0vU5mjxzGXOFJNgZBvbco/TbaGRy2XrC8Xmij36T6YyYsApzkwN4srJ1xYoORtwMIUf9/pcwoY
	/WnT8Gn/fSD/2sicVGOBxAEZ7qmreOsmie7VLR2iiwkgktrFu4W5Oyed68HpyCA5wy9PJaqbuEb
	THxm+V9tS3azEj7Oh2TWWN6TWsYcJZ4lmPoI498MHdqiVLcBnyHlXQ7ZNvahpq1YeVeYOobVIwN
	vjSLEqazhQnX4ozo9lMp8FR4y4vBcEWOSydrYpasBz45LnVqHumu4f/Vph/zTxmSXoIaNEXYnRC
	fAaSE2sGQYW93jif1PO0VGY7zG80F4Y4=
X-Received: by 2002:a05:600d:82e1:b0:4bc:2ebe:a29c with SMTP id 5b1f17b1804b1-4bc2ebea73bmr4928635e9.2.1796978402994;
        Fri, 11 Dec 2026 00:40:02 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:40:02 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 12:39:36 +0400
Subject: [PATCH v3 5/6] gpio: pca953x: Abort suspend for an active
 level-triggered wakeup line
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
Message-Id: <20261211-pca953x-level-reenable-v3-5-5faa8dccbddb@flipper.net>
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
In-Reply-To: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, Potin Lai <potin.lai.pt@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3964; i=alchark@flipper.net;
 h=from:subject:message-id; bh=93TkM8bFpRXRRYxaaRc70DK1i50Rug/qgSl71Pw5PxA=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLb7t6xm1PvEpkwrmjCQ1vcu7EGCyUtSv5XWxbd1RG5
 axAit6EjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY67zbDf/+8S3wxDgcy1/jfuLbknEXqjamNvq45PGWyct+O+3BPaWRkWHj50cP
 fLvcWZjNs2Va3WuZ/QFd46/kKz2tn6js9/PdUMAAA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

A level-triggered wakeup line still active when the expander suspends
raises no new interrupt, so the system sleeps through a wakeup that a
level-sensitive interrupt controller would report at once. Record the
levels that the handler's last pass leaves to resume, and abort the
suspend if any of them is a wakeup source.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 47 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index c030bd499607..29e8928a2eaf 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -24,6 +24,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
+#include <linux/suspend.h>
 
 #include <linux/gpio/consumer.h>
 #include <linux/gpio/driver.h>
@@ -232,6 +233,7 @@ struct pca953x_chip {
 	DECLARE_BITMAP(irq_trig_fall, MAX_LINE);
 	DECLARE_BITMAP(irq_trig_level_high, MAX_LINE);
 	DECLARE_BITMAP(irq_trig_level_low, MAX_LINE);
+	DECLARE_BITMAP(irq_level_active, MAX_LINE);
 	bool irq_level_recheck;
 #endif
 	bool suspended __guarded_by(&i2c_lock);
@@ -1144,6 +1146,7 @@ static void pca953x_irq_defer_levels(struct pca953x_chip *chip, unsigned long *p
 	DECLARE_BITMAP(levels, MAX_LINE);
 
 	bitmap_or(levels, chip->irq_trig_level_low, chip->irq_trig_level_high, gc->ngpio);
+	bitmap_and(chip->irq_level_active, pending, levels, gc->ngpio);
 	if (bitmap_intersects(pending, levels, gc->ngpio))
 		WRITE_ONCE(chip->irq_level_recheck, true);
 
@@ -1235,6 +1238,28 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 	return 0;
 }
 
+static void pca953x_irq_suspend(struct pca953x_chip *chip)
+{
+	/* Filled in by the IRQ thread that disable_irq() waits for */
+	bitmap_zero(chip->irq_level_active, MAX_LINE);
+}
+
+/* An active level raises no new interrupt: wake up for it right away */
+static void pca953x_irq_suspend_noirq(struct pca953x_chip *chip)
+{
+	struct gpio_chip *gc = &chip->gpio_chip;
+	int level;
+
+	for_each_set_bit(level, chip->irq_level_active, gc->ngpio) {
+		int irq = irq_find_mapping(gc->irq.domain, level);
+
+		if (irq > 0 && irqd_is_wakeup_set(irq_get_irq_data(irq))) {
+			pm_system_wakeup();
+			return;
+		}
+	}
+}
+
 #else /* CONFIG_GPIO_PCA953X_IRQ */
 static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 {
@@ -1250,6 +1275,14 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 static void pca953x_irq_level_recheck(struct pca953x_chip *chip)
 {
 }
+
+static void pca953x_irq_suspend(struct pca953x_chip *chip)
+{
+}
+
+static void pca953x_irq_suspend_noirq(struct pca953x_chip *chip)
+{
+}
 #endif
 
 static int device_pca95xx_init(struct pca953x_chip *chip)
@@ -1529,6 +1562,8 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 
 static void pca953x_save_context(struct pca953x_chip *chip)
 {
+	pca953x_irq_suspend(chip);
+
 	/* Disable IRQ to prevent early triggering while regmap "cache only" is on */
 	if (chip->client->irq > 0)
 		disable_irq(chip->client->irq);
@@ -1573,7 +1608,17 @@ static int pca953x_resume(struct device *dev)
 	return ret;
 }
 
-static DEFINE_SIMPLE_DEV_PM_OPS(pca953x_pm_ops, pca953x_suspend, pca953x_resume);
+static int pca953x_suspend_noirq(struct device *dev)
+{
+	pca953x_irq_suspend_noirq(dev_get_drvdata(dev));
+
+	return 0;
+}
+
+static const struct dev_pm_ops pca953x_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(pca953x_suspend, pca953x_resume)
+	.suspend_noirq = pm_sleep_ptr(pca953x_suspend_noirq),
+};
 
 /* convenience to stop overlong match-table lines */
 #define OF_653X(__nrgpio, __int) ((void *)(__nrgpio | PCAL653X_TYPE | __int))

-- 
2.56.1

