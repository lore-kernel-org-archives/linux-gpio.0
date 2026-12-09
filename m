Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816259;
	b=XuTJFMMNbX9h56SZxPmwbN2v4CgyDu7CeHW8p7jRtxKCsovUsJgbj33Hms955TksZ6Ed
	 65eVEYss1LUUU37vlTDDjBUPs5V4rXzT3BQVNXeWiugg+2O5ppWJ4NoU5FqyEPUxch2AB
	 eeBWwlT5WBZ9BNI3jm5U30g1pLQfZ0bR/n8usHnoZujwGiDoNJPo5pZKHtKxwRFEYhoft
	 yF9Vy1k625Ge0ymn82BMiHkL7Z4q2yG2HQLFsPCOBP8OtxWer2p6uwHugkg75I6ag7dl9
	 qkXxejGs+wG+Mo+SwF7lLNoRXfOVo61Y6bAlAt03SQWQZVbfhuF5yXxdNXRaq6lz83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lOwGhJ7vR/apC8YY+FajoLqpK51/tXwIbFpl/YCzCf0=;
	b=gLcvo3txvKZbjUEOwEFaJu8mfEQPUvwOOM+P9YADlRq0l/dcyN8x8wUR2ToPqPV7N+E8
	 bRPv20az1I3Q9t/BJHFHqkkPHbJbkviHgxMlskcuAKGgKlYTIkPPdHuHVjRzwv2eUFVvQ
	 sGCSLWxuwxCNUv/dZqdfJfcIXp2IlB+Mierz3uGQix4pLuPvcZiLQlWlkSnZBDr2Ce+jz
	 29pK2Xj0EqsW1mduW1lrWE73Sv4TxYitFbWyFtydCzNar/+ACNPKDUITI9dKPkYJT87J0
	 f5oVQydan9LmR1bqIcyqZ8a13dh4JWxz5waORRwlSM/IDJFJnfbLpz4suUummMJrUxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=OBSNLZlX;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2FF606A686
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 11:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2FF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=OBSNLZlX
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so5723455e9.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 03:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796816257; x=1797421057; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lOwGhJ7vR/apC8YY+FajoLqpK51/tXwIbFpl/YCzCf0=;
        b=OBSNLZlX7scEPXnRxKlya4CiXyu3UjMdoU7gQKe9TubunjzGN+PpyJ+QdOe3tTOBKy
         tYex68cAU7R1RIbldHXOWn0C51NuxUFHwYrQw4YtyJbZCBgDbtdUd6YYCzT9RbHe2sAd
         ZSpalCjqurffhc8nSBzTqnceqfmcx69WubBXL/URigqYO6t1ksqbsuF65v5CKUqSyXNg
         fMw9pU48iHPe82t3cLKKdn8iuW3W+nT8LoZFxEQLd3zhwW8I79U8AexejkDy6zdCzQeN
         KrzjBbY3YVrgCTITtom/W4Ko/uuevSqGUEZ+Spi1Ds6ARtqQZ9l19wcwKP7ijzIg4D15
         OwdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816257; x=1797421057;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lOwGhJ7vR/apC8YY+FajoLqpK51/tXwIbFpl/YCzCf0=;
        b=08gjfT+DbDNrT/ftdF/fu5AAzs9o5vehKUr0o681tkisjJrXNx6LfWU6PDYuE8/aVi
         qbSrZym8G8dU8lc38fX1dB4+awiaBuPXxwznHJ9cBmoa4sa4ZZpq5qN4WjuNk4HsvWQ0
         iCC12AkSNYCVGZASJ35R1ik56ykiHb0P7RQSITCzgjdDcaL1NUe32yQCkqqvs5Ou726/
         L4/822N5k8NQqPRJa7GC6UeC2u8zH0ViJrwzZMU9REtEUP7zpCOYvSrcKKCm755nNN/Q
         CRMLve/uNyJ7LJMD4K27/sJKkTSndLdh/9EFW6B3mbq+uZ6Vf8Oh0Pc6i4klaub4rV/D
         nZdA==
X-Forwarded-Encrypted: i=1; AL+hErGgmx6S2nat1WJVeXyyNdpOx0lrVTTGU2GUfWbxhpQInNjADtYLVEB8dzLnYpCQLUCw5XXVOW6GX9R7@vger.kernel.org
X-Gm-Message-State: APuU4Z+eIZS2l5nh3gA3V54oyRhl7+qt44X0NoooS9d1kBS1GXIKIP4b
	yjMPG8LSj29mu2inzDvAGdkdv6Pk19yaZRO5E+7PYodSc1+b8ER99jxvpLNnAGK61uY=
X-Gm-Gg: AZFdTZc+RSjzQyfwpMp5rsmHQre9nhk7yY1AIbw1iiHSZffHxdKYuETPSLzt1qld/lI
	IgaahrlkVo9wodeuiOoZ6qlzyXMUzyHo4abZgvDyB44Y7XAhFLGdrotgtBP+PzzFZsM0U0/Lp0h
	ytNTA44vKH/z9HLAPLohzdN+MeLN0MFu5wjiNohLzRUxdQzU/cC3bE+9vz8uBtjNVV/XOwna+3r
	CHReGAw4VUOU4fcv2QgVEPQt429dQpQiyoQNHc3+cHrAzvGtCs7E/w7RtanUU0ubeWRMzku+F69
	NjKEbrT2+QIHsZYBZ1fKBQ1DbW6Y+S30LabO5cjFGl/k+F1f8UaUIU0HmtXSBrPzz0NOfXcKLty
	9vfRMaHhZGqU3BUvDFc16RjgluvQHYS8cIefDEw7uednx0StkSLZdKm2ny7Q/mpTAyKUe4qDxwW
	SD/49nqY7BrgmonqIm4/8E8cxJPWeNfeHLOE9q5mwOmhJx0XlLdEQwu6VYrja1uvuQCF4hCBF7f
	9X15SVv9Q10ZLWfeVHOV+0td095ts6QIrllaH5vIDxbmM7pyulmr7wrsriu7Zc+bu6bVM/SpH2Y
	2HBFTMJ4mdMm2Ib9Kbrt3xLI4mL4QRnoSdUzkhz7lqoxwUjsEOCnM6TL84LNXwzHrmaDERVViyl
	qESVXqto3jA==
X-Received: by 2002:a05:600c:5394:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bc0ec6f393mr49865105e9.0.1796816256901;
        Wed, 09 Dec 2026 03:37:36 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11db9284sm26981825e9.15.2026.12.09.03.37.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:37:36 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 09 Dec 2026 15:37:09 +0400
Subject: [PATCH v2 2/2] gpio: pca953x: Re-check level-triggered lines that
 stay active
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
Message-Id: <20261209-pca953x-level-reenable-v2-2-cc0431b9484c@flipper.net>
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
In-Reply-To: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Potin Lai <potin.lai.pt@gmail.com>
Cc: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8882; i=alchark@flipper.net;
 h=from:subject:message-id; bh=bePTt6vODU3F4zu/uwVkFMhmhjwoJJOFFF8CEAL+a6w=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRL2pbzm5/5bir/K2ejhVM4o9SVeTfvakmprhVvPvY7p
 H5/qkF5x0QWBjEuBksxRZa535bYTjXim7XLw+MrzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 aKRjrGPEwMUpALe1lpFhzqSE8rvRwbnSsU5v4z1Zz1/kPMVz7hXffL3UFadWad/WZmR4/n7VBCc
 1oXuqXmX1HAVZzRYFU95LrJ8hF56wV3OpYTAHAA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The expanders only interrupt when an input changes from the value last
read, so they cannot express a level that is still active once its
handler has run, or once its consumer re-enables the interrupt. That is
the case whenever a new event comes in before the handler, or the
deferred work of a consumer that disables its interrupt meanwhile, has
cleared the last one. No input changes, the expander stays quiet, and the
event sits unnoticed until an unrelated line on the same expander happens
to change.

On a board with a FUSB302 behind a TCA6416 this loses the source's Accept
in most USB PD negotiations, so the sink keeps timing out and issuing hard
resets for tens of seconds before it gets a contract. A FUSB302 driver
that handles its interrupt in the IRQ thread rather than in deferred work
stops getting interrupts within seconds of a burst of USB PD messages
instead: its RX FIFO fills up and the chip stops acknowledging them.

Read the inputs again once a level-triggered interrupt has been handled,
as a level-sensitive interrupt controller would raise it again while it
is active. Do that in the handler itself, as an expander nested behind
another one has no thread to run again. Leave out interrupts the consumer
keeps disabled, which would only spin, and stop once the expander's own
interrupt is disabled, as disable_irq() waits for the handler. A level
left active then raises no new interrupt, so re-check it on resume, and
abort the suspend if it is a wakeup source, as a level-sensitive wakeup
interrupt would.

Have the interrupt thread do the same when a level-triggered interrupt is
enabled, so that nested handlers stay serialized and never run under the
locks of whoever enabled it, except while the expander's own interrupt is
disabled and its registers are cache-only: resuming the expander does it
then, which also covers the lines resume enables before it. Hook
.irq_enable rather than .irq_unmask, as the core disables interrupts
lazily without masking them, so re-enabling one does not unmask it. An
expander nested behind another one only re-checks after its handler, as
it has no thread to wake.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 108 ++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 100 insertions(+), 8 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 4b75de984352..6b78559bb1f9 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -24,6 +24,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
+#include <linux/suspend.h>
 
 #include <linux/gpio/consumer.h>
 #include <linux/gpio/driver.h>
@@ -232,6 +233,8 @@ struct pca953x_chip {
 	DECLARE_BITMAP(irq_trig_fall, MAX_LINE);
 	DECLARE_BITMAP(irq_trig_level_high, MAX_LINE);
 	DECLARE_BITMAP(irq_trig_level_low, MAX_LINE);
+	bool irq_level_recheck;
+	DECLARE_BITMAP(irq_level_active, MAX_LINE);
 #endif
 	atomic_t wakeup_path;
 
@@ -834,6 +837,19 @@ static void pca953x_irq_unmask(struct irq_data *d)
 	set_bit(hwirq, chip->irq_mask);
 }
 
+static void pca953x_irq_enable(struct irq_data *d)
+{
+	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
+	struct pca953x_chip *chip = gpiochip_get_data(gc);
+	irq_hw_number_t hwirq = irqd_to_hwirq(d);
+
+	pca953x_irq_unmask(d);
+
+	if (test_bit(hwirq, chip->irq_trig_level_low) ||
+	    test_bit(hwirq, chip->irq_trig_level_high))
+		chip->irq_level_recheck = true;
+}
+
 static int pca953x_irq_set_wake(struct irq_data *d, unsigned int on)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -852,6 +868,21 @@ static int pca953x_irq_set_wake(struct irq_data *d, unsigned int on)
 	return 0;
 }
 
+/*
+ * The chip only interrupts on input changes: scan for levels already active.
+ * Left to resume while the expander's own IRQ is disabled.
+ */
+static void pca953x_irq_level_recheck(struct pca953x_chip *chip)
+	__must_hold(&chip->irq_lock)
+{
+	if (!chip->irq_level_recheck ||
+	    irqd_irq_disabled(irq_get_irq_data(chip->client->irq)))
+		return;
+
+	chip->irq_level_recheck = false;
+	irq_wake_thread(chip->client->irq, chip);
+}
+
 static void pca953x_irq_bus_lock(struct irq_data *d)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -899,6 +930,8 @@ static void pca953x_irq_bus_sync_unlock(struct irq_data *d)
 		pca953x_gpio_direction_input_unlocked(&chip->gpio_chip, level);
 
 out:
+	pca953x_irq_level_recheck(chip);
+
 	mutex_unlock(&chip->irq_lock);
 }
 
@@ -919,6 +952,10 @@ static int pca953x_irq_set_type(struct irq_data *d, unsigned int type)
 	assign_bit(hwirq, chip->irq_trig_level_low, type & IRQ_TYPE_LEVEL_LOW);
 	assign_bit(hwirq, chip->irq_trig_level_high, type & IRQ_TYPE_LEVEL_HIGH);
 
+	/* A disabled line is re-checked on enable */
+	if ((type & IRQ_TYPE_LEVEL_MASK) && !irqd_irq_disabled(d))
+		chip->irq_level_recheck = true;
+
 	return 0;
 }
 
@@ -946,6 +983,7 @@ static void pca953x_irq_print_chip(struct irq_data *data, struct seq_file *p)
 static const struct irq_chip pca953x_irq_chip = {
 	.irq_mask		= pca953x_irq_mask,
 	.irq_unmask		= pca953x_irq_unmask,
+	.irq_enable		= pca953x_irq_enable,
 	.irq_set_wake		= pca953x_irq_set_wake,
 	.irq_bus_lock		= pca953x_irq_bus_lock,
 	.irq_bus_sync_unlock	= pca953x_irq_bus_sync_unlock,
@@ -1035,15 +1073,24 @@ static irqreturn_t pca953x_irq_handler(int irq, void *devid)
 	struct pca953x_chip *chip = devid;
 	struct gpio_chip *gc = &chip->gpio_chip;
 	DECLARE_BITMAP(pending, MAX_LINE);
+	DECLARE_BITMAP(active, MAX_LINE);
+	bool handled = false;
 	int level;
 	bool ret;
 
-	bitmap_zero(pending, MAX_LINE);
+	/*
+	 * The chip only interrupts on input changes: rescan while handled
+	 * levels stay active and enabled. Stop once the expander's own IRQ is
+	 * disabled, as disable_irq() waits for this handler.
+	 */
+	do {
+		bitmap_zero(active, MAX_LINE);
+		bitmap_zero(pending, MAX_LINE);
 
-	scoped_guard(mutex, &chip->i2c_lock)
-		ret = pca953x_irq_pending(chip, pending);
-	if (ret) {
-		ret = 0;
+		scoped_guard(mutex, &chip->i2c_lock)
+			ret = pca953x_irq_pending(chip, pending);
+		if (!ret)
+			break;
 
 		for_each_set_bit(level, pending, gc->ngpio) {
 			int nested_irq = irq_find_mapping(gc->irq.domain, level);
@@ -1054,11 +1101,23 @@ static irqreturn_t pca953x_irq_handler(int irq, void *devid)
 			}
 
 			handle_nested_irq(nested_irq);
-			ret = 1;
+			handled = true;
+
+			if ((test_bit(level, chip->irq_trig_level_low) ||
+			     test_bit(level, chip->irq_trig_level_high)) &&
+			    !irqd_irq_disabled(irq_get_irq_data(nested_irq)))
+				__set_bit(level, active);
 		}
+	} while (!bitmap_empty(active, gc->ngpio) &&
+		 !irqd_irq_disabled(irq_get_irq_data(irq)));
+
+	/* Stopped for suspend: re-check on resume, or wake up for them */
+	if (!bitmap_empty(active, gc->ngpio)) {
+		bitmap_copy(chip->irq_level_active, active, gc->ngpio);
+		chip->irq_level_recheck = true;
 	}
 
-	return IRQ_RETVAL(ret);
+	return IRQ_RETVAL(handled);
 }
 
 static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
@@ -1402,6 +1461,16 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 	if (ret && chip->client->irq > 0)
 		disable_irq(chip->client->irq);
 
+#ifdef CONFIG_GPIO_PCA953X_IRQ
+	bitmap_zero(chip->irq_level_active, MAX_LINE);
+
+	/* Lines enabled or left active over suspend; set by the irqchip only */
+	if (!ret && chip->irq_level_recheck) {
+		scoped_guard(mutex, &chip->irq_lock)
+			pca953x_irq_level_recheck(chip);
+	}
+#endif
+
 	return ret;
 }
 
@@ -1450,7 +1519,30 @@ static int pca953x_resume(struct device *dev)
 	return ret;
 }
 
-static DEFINE_SIMPLE_DEV_PM_OPS(pca953x_pm_ops, pca953x_suspend, pca953x_resume);
+static int pca953x_suspend_noirq(struct device *dev)
+{
+#ifdef CONFIG_GPIO_PCA953X_IRQ
+	struct pca953x_chip *chip = dev_get_drvdata(dev);
+	struct gpio_chip *gc = &chip->gpio_chip;
+	int level;
+
+	/* An active level raises no new interrupt: wake up for it right away */
+	for_each_set_bit(level, chip->irq_level_active, gc->ngpio) {
+		int irq = irq_find_mapping(gc->irq.domain, level);
+
+		if (irq > 0 && irqd_is_wakeup_set(irq_get_irq_data(irq))) {
+			pm_system_wakeup();
+			break;
+		}
+	}
+#endif
+	return 0;
+}
+
+static const struct dev_pm_ops pca953x_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(pca953x_suspend, pca953x_resume)
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(pca953x_suspend_noirq, NULL)
+};
 
 /* convenience to stop overlong match-table lines */
 #define OF_653X(__nrgpio, __int) ((void *)(__nrgpio | PCAL653X_TYPE | __int))

-- 
2.56.1

