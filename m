Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260986;
	b=vXxxE3kSbeRG5xoinz4RfnDjCTiJYZ8pfAwctR4o6GpwKqQ8sLLYv2x1QzrsiUQB2Hpx
	 CQddbHdJtqLTxV2OJHbQVonzeJtRu/cbQNxQybcgO+ygziz1nxHjvNWYdxPw0OjzfJyKv
	 oa9kRhX892DW6oGph9raa7nw1n1NwYHRy4kJ8AQUOPTx0ffw2ggQ1e8/DClpyagYMsORu
	 t5Zs/AGrTYU5480jUpRI/s1ugBcF51sjF6f0KJsslr07PYw0O2WqoKySU9AamupUIHJYm
	 +xW5D9R9g8K8AMKa/7DhnE3tacozxn7ncwkBVwgHfhFFjMsaNc4LrRzEg+dU82pe1cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=R8bHw0rObKXsC/NE10VeWcqCHCrE0sfydFpBbYaihUs=;
	b=ApK9sRGD0sDdX8C3CB3nOUFyrqdAaU9iqVTSpwfWyHWB65mN4uFm5kXoPQkSGAy/HSG9
	 CP3KLZx4qCZf523eMPfel2rWKybrkkra2bFtOec95IedD9b6VCLJQzto2kzmXnWzFrj5B
	 1+LmqAAymOaPmVZBNpVVCvTITP8itgq2/HOgU1a7pAJ9rzJ6/pz7KUupXQytnPxSFQi61
	 Kn7LkgwA8R4FKsAuaXolA7H+5aJBsoVx0uLWJ6gp90pT5u/GxD3Mnc4vXXQBbNHih7Ag8
	 LWwn+jnEnc1PU7p/EedWEnYb6Ohqts9hFvER6JAKDEyNyyTFwrinHA2VfIoaMJrThvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="qAW/ItbK";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948A3606A330
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 948A3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qAW/ItbK
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c530a7692bcso472165766b.2
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 07:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260984; x=1797865784; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R8bHw0rObKXsC/NE10VeWcqCHCrE0sfydFpBbYaihUs=;
        b=qAW/ItbKfzFLMYwt0XG02TCn28N+6OW03wBgEP1FZpAuzXfgV8Ed7L8EIsj7Y0OPft
         BICYjXacwzTfHf0JesC9p9vg0IVArWzObW3hH5DmdRSzkR0/05cB7rePt6sQtmtgJmsV
         6PJ+RRV8cSYdy7t70ZvsqVq0QhRz9GRcVEPWMlyxmdgYfEzjLoIcSHH8p4ZmcIivyKtJ
         h5wjvarO3Wa8+gBaAjUEUryR6miN7LWlTxik+y1wgmstCNG5xAZ8C4Tg2fDlOFVVwk83
         PUiX/oI+d6aJ0/WeksN81Eg7QVY00Wax0E+I11n+JTb9BIYIUz7FwXFK4ZJ3TybmEkuF
         Wrxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260984; x=1797865784;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R8bHw0rObKXsC/NE10VeWcqCHCrE0sfydFpBbYaihUs=;
        b=o5PLgk4kmz4WwxiP5WdN+vBWqJUqHgr8d2YLttpAU2k01JRCE1pGEFW+x7Cf2UXnPP
         MOJcZ3UxzXgVG23TS3FliBzQ9yJtuhImplcMhEfloSpmrZt0NBOCOlFwYlqRyWOIKE46
         wkPGRvXECFpkPJfkLiJu9xMSqK0iXmXRktVmrz9kNxylAMNy8FY2lKXr9gXO/3gHcYFI
         FvWbVkUv5b6r9mlob6olCr9xNJzW4sFbNyTTTpiT3e6wLidjFX2U7yxFR79JfM6jssEF
         qBLNjYcGSl52VPfnb1FzBMl1vRPdhDJkDTffgcN1sdAQOS1qU8/XjHsIBf17JQP5B5Q/
         03lg==
X-Gm-Message-State: AB4q+uGqpNWJoSzyRkNKSlMtdC6Tw6jj4dcYJ2G+IN8IrGoINkGnX046
	JkCeZ6HPxV+q+gltgn5UlwVvmpNm3OWkT7Xg/4mSJTyhR6tqXcday/A6rMwrIkM1nDY=
X-Gm-Gg: AZFdTZeacL0WYT1MFGv2WcEKYQqAE8FsvefXOJvjlY3IMl6HPD6lcUm96MB8U0UVwbs
	k6ko+d27htEoeKFS56kr0ROCO7ass5uMjaht6JKI9X3uewBvH7CwTH8uvjH6WqXtmWXkckQCv42
	E6ZRx7tAvg9zRkdNN6gWratMMg/esPmaafQKdWwOd8OV+qKVIDIUdJkHzFqeaP8y8sARmytFMDs
	2H1W/tLxzQMNMV248wtYUoikD4OZcbvMjILuiZwYeJQlZ1mi1aB2bGQcV1X/PNRZY4BYGHgpoX0
	YWeQl0sSG2RdFOBXY4kDlkXfTi5n3fMSKtE6yRBJ4e5Py/wwvPKmMW4WtZ/OlQJR3aX7XGk0w1L
	1mgavtobw49OfpCpdUmre/d+bN0Y7fVbkx14TCHo+ILaNxB72XDqYAoOuiazne5/efsHZsSDfTS
	/+voMovz2E9rRVGVJZHz08sDaRCT85nY7uWOS/NSoCEQIhgE+u4k5u53b1cL2Fe4cReXAwQwR0c
	Ac9mszJjfhGXlAFPOjKBQKpTEKx+e6HVFFywfOLLOBe9r0QKNVL1UNLew5cT7yaEKqVu02atpbw
	6+gTUFL4YwAz7UaB4qEKM3cgemEja70U99YsiUBrl8l6WbO96AXedxU03wXfcgcbgn2o+ykcN5D
	lHo5qCmp1upi8nnvAIxsWq8cXlf6dvU4=
X-Received: by 2002:a17:907:9620:b0:c55:9359:ee5a with SMTP id a640c23a62f3a-c55f384080dmr411471066b.4.1797260983943;
        Mon, 14 Dec 2026 07:09:43 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:43 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 19:09:31 +0400
Subject: [PATCH v4 2/5] gpio: pca953x: Re-check level-triggered lines after
 their handlers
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
Message-Id: <20261214-pca953x-level-reenable-v4-2-8ad94586bc57@flipper.net>
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
In-Reply-To: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3581; i=alchark@flipper.net;
 h=from:subject:message-id; bh=7yC1EvIS+jw0MwcX9hKsY0ILEr4owF3KkZr4KdTBwBo=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK2r/rn4bYVEwN+7LznanQs810ZNPOIm8THhqm1A4
 bmdGv7mHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEz1x8+MDJe6rrz9fnLjrc/6q0REisKU1Y+Ee5y/9XNO8ao/yUJdk1oY/plfXHD
 wwPVs88uhGQ9v5B8q0JyRqCn668iq1sk6XHuZDRkB
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The expanders only interrupt when an input changes, so a level-triggered
line still active after its handler raises no new interrupt, and sits
unnoticed until another input changes. A FUSB302 behind a TCA6416 that
handles its interrupt in the IRQ thread stops getting interrupts within
seconds of a burst of USB PD messages.

Rescan the inputs from the handler while a handled level-triggered line
stays enabled, as a level-sensitive interrupt controller would raise it
again. Stop once the expander's own interrupt is disabled, as
disable_irq() waits for the handler, and rescan on resume instead.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 46 ++++++++++++++++++++++++++++++++++++---------
 1 file changed, 37 insertions(+), 9 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 9fa9e7349844..977dfb4aea20 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -834,6 +834,12 @@ static void pca953x_irq_unmask(struct irq_data *d)
 	set_bit(hwirq, chip->irq_mask);
 }
 
+static bool pca953x_irq_is_level(struct pca953x_chip *chip, irq_hw_number_t hwirq)
+{
+	return test_bit(hwirq, chip->irq_trig_level_low) ||
+	       test_bit(hwirq, chip->irq_trig_level_high);
+}
+
 static int pca953x_irq_set_wake(struct irq_data *d, unsigned int on)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -1035,18 +1041,24 @@ static irqreturn_t pca953x_irq_handler(int irq, void *devid)
 	struct pca953x_chip *chip = devid;
 	struct gpio_chip *gc = &chip->gpio_chip;
 	DECLARE_BITMAP(pending, MAX_LINE);
+	bool handled = false;
+	bool rescan;
 	int level;
 	bool ret;
 
-	bitmap_zero(pending, MAX_LINE);
+	/* The chip only interrupts on input changes: rescan while a level stays enabled */
+	do {
+		bitmap_zero(pending, MAX_LINE);
+		rescan = false;
 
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
+			struct irq_data *d;
 
 			if (unlikely(nested_irq <= 0)) {
 				dev_warn_ratelimited(gc->parent, "unmapped interrupt %d\n", level);
@@ -1054,11 +1066,24 @@ static irqreturn_t pca953x_irq_handler(int irq, void *devid)
 			}
 
 			handle_nested_irq(nested_irq);
-			ret = 1;
+			handled = true;
+
+			if (!pca953x_irq_is_level(chip, level))
+				continue;
+
+			/* Unbinding frees the descriptor under RCU */
+			guard(rcu)();
+			d = irq_get_irq_data(nested_irq);
+			if (d && !irqd_irq_disabled(d))
+				rescan = true;
 		}
-	}
 
-	return IRQ_RETVAL(ret);
+		/* disable_irq() waits for this handler: leave the rest to resume */
+		if (irqd_irq_disabled(irq_get_irq_data(irq)))
+			break;
+	} while (rescan);
+
+	return IRQ_RETVAL(handled);
 }
 
 static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
@@ -1416,8 +1441,11 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 	}
 
 	/* Only once the IRQ thread can read the inputs */
-	if (chip->client->irq > 0)
+	if (chip->client->irq > 0) {
 		enable_irq(chip->client->irq);
+		/* For levels that stayed active */
+		irq_wake_thread(chip->client->irq, chip);
+	}
 
 	return 0;
 }

-- 
2.56.1

