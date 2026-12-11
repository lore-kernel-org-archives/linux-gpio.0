Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978411;
	b=TiTE98yGX3BQLoPvb4rAuKqHQlXtkPREJTfAgM1AjBt7h7JyvOQJ/4GGDgzTa3Xc5VMs
	 SkiZ7Ibg0gK+bAxsAGea+LRZI++XtEtcJBf0g3vMKkhhBciSUGvbPn0tKPBnxt5VNIb2q
	 ZGZEi8vH7ytTZQYe7y33nj+jh5jR9DLKCqa3c4gsDZLEuxFDWqrTnFkW1PMRXMPYTuuEJ
	 GKPpV6FTOk+6d4O2uy2aMPBD/B0dvl69S2BUlWzCe2uk6ofDGGadk3nqLx9RpMdWQihO1
	 ZC/ZItafbS6eWHWMoerLd6Ju/NeO8iFxTEDH4bzNQRoGKfe7uqUCGRg/piUD03tpwMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=KyoRx6slV83XPBwhIFoM1y+fEGaTvWrJLBQgr4k5tR8=;
	b=CaeRNLDBEeAJPEsn/JbcwRwW4oNfKlyLfkHXJ6TH6dLIL1sYPNA3k0Yx9Czzbc++nsF/
	 i1KznaSIEn6/acuXeX8hg7kVffZB0iUwiyPPLdTCaJglorBqnl8WREv5hLdVJ7tp9ZUHp
	 JVohBfgjQQDixCgr/Yshyyvj0E7StqLAtWwolqJ5BPMamHlV+o4ZywkfSeY4BoxyjCqge
	 LVHWjkpyb1lpX37i9jkS+63sXK4IYkdH1vONFssp477im4iJucOeyUQvCje4owE4NIvGf
	 vNjbqwQ8nF9zg8NkjOUkQL8kiYZ65Dvj8KiW9OkNVk+lzgWRs7FVpUZrlMerPG/449w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=TmTIGU0A;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A4D606A6BB
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 08:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A4D606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=TmTIGU0A
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so4732235e9.3
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 00:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978400; x=1797583200; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyoRx6slV83XPBwhIFoM1y+fEGaTvWrJLBQgr4k5tR8=;
        b=TmTIGU0Aqoh9xRb01MvV4z/q382/cMUaE/HhtJnYJsGPeRA8cJ8DacN9AW7ShZntHN
         Sl57iqD5M1XekVXdH4Bk8hGHG5XHLeg03UlQSuBJ5a2Sz+8p/7yFFWA4IfWJBg5lKwlW
         oURSY5d9DQ4QAdRnMqJ/cz7McULtETB2af62mGEty/yH4l3PC4cbCkZRynk7Ix5GdbJH
         cF4w2oAwtNMBrMNXzg/3DzZVQhDpYajc/m2WqLwPTqtwxYugLjnIkTsswT6o9N4xZugF
         45jCYZIETO49hrS+xJK4EqkK+xeTNqa3Rh0hyVu+yqzj2glqjA0u2d4AuCiHTHDvbQ+M
         l+4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978400; x=1797583200;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KyoRx6slV83XPBwhIFoM1y+fEGaTvWrJLBQgr4k5tR8=;
        b=KEwUCwldzDv+gGujgpAVxnkpQ8U/k+qWQmMFbXHOXzwisXLbXdmkWAKK1s++KuTneW
         IjHvJqyko4U3sdPeWMpSabHOJxSG9Y8ZC07o9x8nxdk88w9lJ3EbmkCyLcATn5VthZ1B
         qoiSSrofaK4d/3W1OQwQjCJnfPLEJAZzgmo1/CLcBr0dnj9NNGdChnu+vrIe3mWOwsVS
         P+0Oq9uRkcm+WsvwRAuaxa6H5bXxnNYQ8tWsiUp4w/bZ6ub3W9YP7XIUZuL8W8ihL5gx
         hCkkY4tY4wbXdXWL2AwPSnNluPme+svwymzpcftcAbfepxyWfK7n2PdigqIN5AxYWwTo
         h2tA==
X-Gm-Message-State: APuU4Z8SpyamabpiWYWNuR6BBEYsrdjxjWiCsvY4lHHejc9UCG55Ki3D
	GywEiTZkTdk7lPrkGr4Z50Mj6G4YhHkaHOpgEXCbjeV1AWAiFphVa2XIXXPj/auwl8c=
X-Gm-Gg: AZFdTZcpUvqg8Cy0U8iD93dL5n+QFHTfCBbSWAKdou4RCQeEFCHpXg7GGkq0i2qi+qX
	WwDb9mZXgqSKOQib8GaQWjrCBIGU6xdvB4SfBtnWzteYd7Jv5VbKmaDUFaECQE0oLs45/JSTGmQ
	qNJpfCXeObUzxAPO5EcFcrLsgjSCV5JoRTmAgbWJpdX03RgiZTtr/DrZxs2l0QSjllhPjwHySiY
	6+LRTRNGmkWMqVCXQGMFUjetXyyhpeD/kjweHsO93zeozp7LXokJdkVxc015mBvwm8SARbUGqtV
	/Px1IfT41J5rUbO9TTx5XSK4FsXPGxKx9qEoyOuRdFZ15fOTBoVlKvaRaLC3wZffe7na7Cxttxk
	2v/tWZLaTw9CSQ9Q6wPvTMXGNKkAYKQQOSCxwb326Ue0z3au1PljFSbooTZwEfDkHIwlL825ZMQ
	fCSYIchwDWhbgfXb0SONHDOOEvfkzCX0THpXusAGVu+dIlgh9CPV/xeNNwlP8z1VUU5BPAiU33G
	OQZJGtqTT2vLLa+SCK7Z6AEsFxr1g0Gl+7cWDFF8ydLFHHwhrwaMtFhddGexUiigNDilVFSAzRL
	HrHBhWoFOQbH8iEwUX2jP+0+ZSkeXrgiaM/Su9mFTVX6cpyKh+c6lb1VVcf+VF5OaWDkP2m6iu4
	VdQhV8Kfn4xguaTH+Z3jgD8CK8OkgfIY=
X-Received: by 2002:a05:600c:e557:20b0:4bb:fb24:c508 with SMTP id 5b1f17b1804b1-4bc279f8be6mr20107385e9.11.1796978400260;
        Fri, 11 Dec 2026 00:40:00 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:40:00 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 12:39:35 +0400
Subject: [PATCH v3 4/6] gpio: pca953x: Re-check level-triggered lines when
 enabled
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
Message-Id: <20261211-pca953x-level-reenable-v3-4-5faa8dccbddb@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4086; i=alchark@flipper.net;
 h=from:subject:message-id; bh=npAi4KvsQ9bpxaj/8L448rhWzWdrlDLfwYzfobZ3dMw=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLb7vabz81JcWmZCLTvh0bnjZfnZzt0f77R8A+1eWLN
 vH11US1dExkYRDjYrAUU2SZ+22J7VQjvlm7PDy+wsxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkY6xjpGDFycAjDVgoUMfyVvZUSxRgk3ssnPfBJx9f0Jewv16ImXa6sj8y7WdU5nTmBk+HzJSEf
 +0pz3HR8NzqT+1f+wS3Vdx0WhWUVhT7eGVek/4gcA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

A consumer that disables its interrupt until deferred work has cleared
the event finds the line active again on enable if a new event came in
meanwhile, but the expander raises no interrupt for it. A FUSB302 behind
a TCA6416 loses the source's Accept in most USB PD negotiations this way,
and the sink keeps issuing hard resets for tens of seconds.

Wake the IRQ thread to rescan when a level-triggered line is enabled, or
an enabled line switches to level triggering, so that nested handlers
stay serialized and never run under the locks of whoever enabled it.
Hook .irq_enable rather than .irq_unmask, as the core disables
interrupts lazily, without masking them. Leave the rescan to resume
while the registers are cache-only.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 28b3ec2d0061..c030bd499607 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -234,6 +234,7 @@ struct pca953x_chip {
 	DECLARE_BITMAP(irq_trig_level_low, MAX_LINE);
 	bool irq_level_recheck;
 #endif
+	bool suspended __guarded_by(&i2c_lock);
 	atomic_t wakeup_path;
 
 	struct i2c_client *client;
@@ -841,6 +842,17 @@ static bool pca953x_irq_is_level(struct pca953x_chip *chip, irq_hw_number_t hwir
 	       test_bit(hwirq, chip->irq_trig_level_high);
 }
 
+static void pca953x_irq_enable(struct irq_data *d)
+{
+	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
+	struct pca953x_chip *chip = gpiochip_get_data(gc);
+
+	pca953x_irq_unmask(d);
+
+	if (pca953x_irq_is_level(chip, irqd_to_hwirq(d)))
+		WRITE_ONCE(chip->irq_level_recheck, true);
+}
+
 static int pca953x_irq_set_wake(struct irq_data *d, unsigned int on)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -924,6 +936,9 @@ static void pca953x_irq_bus_sync_unlock(struct irq_data *d)
 
 	pca953x_irq_bus_sync(chip);
 	mutex_unlock(&chip->irq_lock);
+
+	/* Once i2c_lock is free for the IRQ thread */
+	pca953x_irq_level_recheck(chip);
 }
 
 static int pca953x_irq_set_type(struct irq_data *d, unsigned int type)
@@ -943,6 +958,10 @@ static int pca953x_irq_set_type(struct irq_data *d, unsigned int type)
 	assign_bit(hwirq, chip->irq_trig_level_low, type & IRQ_TYPE_LEVEL_LOW);
 	assign_bit(hwirq, chip->irq_trig_level_high, type & IRQ_TYPE_LEVEL_HIGH);
 
+	/* A disabled line is re-checked on enable */
+	if ((type & IRQ_TYPE_LEVEL_MASK) && !irqd_irq_disabled(d))
+		WRITE_ONCE(chip->irq_level_recheck, true);
+
 	return 0;
 }
 
@@ -970,6 +989,7 @@ static void pca953x_irq_print_chip(struct irq_data *data, struct seq_file *p)
 static const struct irq_chip pca953x_irq_chip = {
 	.irq_mask		= pca953x_irq_mask,
 	.irq_unmask		= pca953x_irq_unmask,
+	.irq_enable		= pca953x_irq_enable,
 	.irq_set_wake		= pca953x_irq_set_wake,
 	.irq_bus_lock		= pca953x_irq_bus_lock,
 	.irq_bus_sync_unlock	= pca953x_irq_bus_sync_unlock,
@@ -1059,6 +1079,10 @@ static bool pca953x_irq_scan(struct pca953x_chip *chip, unsigned long *pending)
 {
 	guard(mutex)(&chip->i2c_lock);
 
+	/* Cache-only: keep the recheck for resume */
+	if (chip->suspended)
+		return false;
+
 	WRITE_ONCE(chip->irq_level_recheck, false);
 
 	return pca953x_irq_pending(chip, pending);
@@ -1490,6 +1514,7 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 			regcache_cache_only(chip->regmap, true);
 			return ret;
 		}
+		chip->suspended = false;
 	}
 
 	/* Only once the IRQ thread can read the inputs */
@@ -1511,6 +1536,7 @@ static void pca953x_save_context(struct pca953x_chip *chip)
 	/* Only now: disable_irq() waits for the IRQ thread, which takes it */
 	guard(mutex)(&chip->i2c_lock);
 	regcache_cache_only(chip->regmap, true);
+	chip->suspended = true;
 }
 
 static int pca953x_suspend(struct device *dev)

-- 
2.56.1

