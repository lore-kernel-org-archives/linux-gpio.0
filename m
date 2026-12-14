Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260991;
	b=DkL6b4PQwPHqbTMM7iJkKix8wegoOqPVhyGzwaOO0+l9nMEby9H/R6DE2c8T6ukhu8lA
	 lgSbvNjQjyXkO5aM0a8JikSHDeSWqyaMN29Vx3wTiunoALSF98JieYl7rm/0pAKYTp0+I
	 grVUox20SOC+7XlTqAfyFbnlkVJs0STangLcOG+jut8LmJhwigIiLK5BcuYPF3ln1C1RZ
	 lVCn/5ZMxuCLV5B9rsiKH/fITcEz/64168+OCw81OitN0lb/BNzww9UQ6icIqmeAkS5zF
	 d6qgxaAG+v0iwekrmNL1eK0lhUI+zWSg2WNXE1BhDzwtyAwHI47RHbErSxt1DKIfjVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tReRwAo4NCBAdZiOgRzGGM/lNV/LrjBZl8D+ILxughY=;
	b=sH2TtqxWyhzw8gIyQWOFuiquVV9KM5gtaIjDOBnyjw9ehr5wQrh/XAxAn5LKW25FRI4+
	 CKiFSVDyBhDCIQ9F0XyHAZmCdTk4VghmqIYQk6XZN+pXlziqAjsuVrdW7FjydT8/BgqOs
	 FRThRT3WCmY3YoeliGOZQbdsATwkJ1gxjqIjA8b+hjLITCInXVshnlRuW82RLRHdb6+ei
	 gOT2wlU47GzHVV9mujkSd7Tyo4+aVM5k6YonMd8f59Qm+P6qPCqjE4SmpIMyQ5/Yhjz9Q
	 C3Qt5J85n7jWNDC7FNMwASubbWgQbpfRx+2qiEj73m5yx8Y6V0uj1Vee8+OyQZLxBKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=UlPc1FgW;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C81A606A699
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C81A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=UlPc1FgW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a358881793so2148372f8f.0
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 07:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260989; x=1797865789; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tReRwAo4NCBAdZiOgRzGGM/lNV/LrjBZl8D+ILxughY=;
        b=UlPc1FgWkvXpT8sfYuQmONwdqUW6XWzn+D3isVgsrA+9rIOcTf2Pc9TnDliBiz8eNq
         GuxqJcRWqEepqcPbFeocsalLc66UZMhBFYIYxvNY7BeEgWvwhvnlVc+vTkknPlS+UE9f
         WbaF5ZfaXr2x6kbo7bN5FOVRxnDijDoz1jNsXy9aVUUkPJEdXsyGN9ixvYRlgHRqsXuQ
         Yvll1nSqJ/i6SArXYfLzt8zLHHuf+C06BKHCWND50EO2bfI6H1ELABmS9na3eTkPTPCX
         FymKmSpeEJsdE6KNZYWVSruXmLQ0s7QfA00Zm/NRucK3Sn1iohuKjL4uo77YxHk2qVNR
         xiLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260989; x=1797865789;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tReRwAo4NCBAdZiOgRzGGM/lNV/LrjBZl8D+ILxughY=;
        b=JiU2rQmMBLwaO7Eu88JXVBVN9XcT1y6HhWnsabNYwXWLczEUus4wB5hkEESoXE3iIl
         fwIkJe9MqR/7WVelndia03+czh9/6sqSHd5zCjyIOyi26/TMKtCR6L11Pen67rC0AmcV
         sL8eu6Neo63q48NMp5g7fWyt9gkiz31bZTGsXiAYqFWLznXEVA0nbRRfdWd1AaE2HWBi
         YPDxaq8DoBRTi5TaepLbmD8U8ex+hO58T8GTm0M7Jda75bNcwJoG5mIizFTNZptYb7nX
         kKLVOYmeGsq5RNwChhA/QorD2WldOawq4fMjTHD6nVsLoMn/MzplmBlpGKbdjhbTXDwq
         O0QQ==
X-Gm-Message-State: AB4q+uE8Ux/GHBOGDlbipgCqyQyY38qygva2GKbmP8XnuDYjZrawZ01s
	UuFNQg6TYj++rh55GVGYsvzFqyHL118lY4hodR90XPpGe0q9blkc2hMBfZcdGPpWF2o=
X-Gm-Gg: AZFdTZfcc6POc/MroF9BiKUDQaYqIivX9CkFHvNoxeXiVC5S960PY75U1r4EJQY9QxO
	FRXib0rJXp9jVn1jZ4xpY+o5hurE2pGFILQimHdsQPqXZcz9imdRGiu49fJtxkhtLdbVMCrsm8M
	nFaaIETnXD/vz/UJadBOIsnhtAywuXa7cSRgsqGN5xIn/GYu8Qtyisf3GaqfSmAlXLdbVJahdJH
	87tIf9gewA9ydrfviEcVDzDX7ykuzN5bIVNJUH2QoWLk9/Gy5U5R1O4ilLeAypConhxh0v3IOUs
	5IgfgkDTXbV2jd521G4a1anGaWOmvWa3Y2YPAi+kp7ZOtCQFC/nuJqBKUHAIMfmYuScIhUvSFd4
	Y3tEQYGd+gmb0kuH5QDkAFSSeob63GZdT0WapEDwoF2DHMfHpbfMJDKavh5TZQqsB+3onrglKVl
	V7LOGJ1SRePXAOJc+q3DRrR+iF9euAuHDy6h7j39Z966ZXB2pTpV0KgeDZK9vaZHXCjPsKbNKFd
	4mdRRwIlakuzOTqHj8s9/zHPeldPZRzXXJgQvHQHehMLsbuZlaiTUmSpyRaMDUG38pndS1/knKY
	dxULW8Q2bhF/IBo4Sf+oC8nBkH63FiK3ZYgPLFK4wUNYBEgaRZugY5QTt6sOpF/hl/WCCgyG9k8
	/R43cGIWEcrH9xZCVa4XfrTkfc1of2ph6
X-Received: by 2002:a05:6000:2888:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4e4e61055e7mr14400916f8f.48.1797260989506;
        Mon, 14 Dec 2026 07:09:49 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:49 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 19:09:33 +0400
Subject: [PATCH v4 4/5] gpio: pca953x: Abort suspend for an active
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
Message-Id: <20261214-pca953x-level-reenable-v4-4-8ad94586bc57@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2745; i=alchark@flipper.net;
 h=from:subject:message-id; bh=mQMZQH7rTtX49IQ2KYa1rRPS/qcEL7VP23Qi67tGioA=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK2/YHiua7KrPou77XmRq9NdPBYEefxMmHPT++lpW
 ZdXWpWHOiayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZjqhHhGhm73J+zLLedn/zc+7Vw2I/H2gUcHFkwzWKwzrzPuU1/1sxuMDD92lc/
 PN5Dacu3Prcy8qTffz1WoCj78pMvF9s7mtcpH6pkA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

A level-triggered wakeup line still active when the expander suspends
raises no new interrupt, so the system sleeps through a wakeup that a
level-sensitive interrupt controller would report at once. Abort the
suspend if the inputs that the handler last read show one, while a level
that changed since then still has the expander's interrupt asserted for
its parent to wake up on.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 36 ++++++++++++++++++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index a4aa84f93ec9..04f1da2ae10f 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -24,6 +24,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
+#include <linux/suspend.h>
 
 #include <linux/gpio/consumer.h>
 #include <linux/gpio/driver.h>
@@ -1171,6 +1172,31 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 	return 0;
 }
 
+/* An active level raises no new interrupt: wake up for it right away */
+static void pca953x_irq_suspend(struct pca953x_chip *chip)
+{
+	struct gpio_chip *gc = &chip->gpio_chip;
+	DECLARE_BITMAP(active, MAX_LINE);
+	DECLARE_BITMAP(low, MAX_LINE);
+	int level;
+
+	guard(mutex)(&chip->i2c_lock);
+
+	/* As last seen by the handler: a change since then keeps the interrupt asserted */
+	bitmap_and(active, chip->irq_stat, chip->irq_trig_level_high, gc->ngpio);
+	bitmap_andnot(low, chip->irq_trig_level_low, chip->irq_stat, gc->ngpio);
+	bitmap_or(active, active, low, gc->ngpio);
+
+	for_each_set_bit(level, active, gc->ngpio) {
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
@@ -1182,6 +1208,10 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 
 	return 0;
 }
+
+static void pca953x_irq_suspend(struct pca953x_chip *chip)
+{
+}
 #endif
 
 static int device_pca95xx_init(struct pca953x_chip *chip)
@@ -1493,10 +1523,12 @@ static int pca953x_suspend(struct device *dev)
 
 	pca953x_save_context(chip);
 
-	if (atomic_read(&chip->wakeup_path))
+	if (atomic_read(&chip->wakeup_path)) {
+		pca953x_irq_suspend(chip);
 		device_set_wakeup_path(dev);
-	else
+	} else {
 		regulator_disable(chip->regulator);
+	}
 
 	return 0;
 }

-- 
2.56.1

