Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913220;
	b=CeXjMcaNqu+R7z8e2ZqDj7XPHpFv9T17b/60UchSsTu+wtqXYa9NvJjJ7Xj3JiAuc1k+
	 pP2t7Pdf/3ZxYRz560sPyVJqg48aaM7n1qdZ8gX8awgUXjDlYB1Ttr36V0ApBMa0FsFsp
	 3bGhc2ydkq6Q8isZSF0vdKVFWDtU3otOSGKT4HeYljRVw1eHIswQhNoPCb4CfJLDwqu5Q
	 W2DzLlodeGbQuRiRuK4MKDxytZC1l/6C06b7ul7HDHwUtQGjaEPC88Asyxibfnz1YHsx/
	 rYBMUw92HJqZ2e3qQqAl5dhkF/EwBvlkbbgrpkYcMIDIkZUsbAIQnL8otj+/LEsZUqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913220;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=R0H5qqW/XGjnSAt+HDZOf696fIV7vghP6UarsCQZ+LU=;
	b=oJlPmuiUYjE8v8AapWc5/C+dkLlA3WMDuvsYQKBAc79NPmqtPskwrfcAXplDLkys9Dka
	 9IpCTkY5cSa4OegwlF5UvqaJVbnDs1IJj7EwaMNPmfrsHBQ/rWBKnGw/nhn28h8E4rAox
	 d2BQpWfvHTWoU3uKPuRQVU51+9tNuT2P2y30jzoBGTRSUo/gNLqeU14cFIT68CTRvtcvQ
	 RR7Qxsy8MCxgcQMtUfJ7bqW9HqsqraMWq22pX0Rj8SAo+YkpRNB/6t5Jenm2p3ahe84Ja
	 6n3UUQT2K5TXwe8qQpbcLXV02mtU8OAdbsPH+gC5sNlnRLPRp6auEUE4KQPWLwtRrRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=OEgSKV4Z;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8654606A69B;
	Tue, 22 Dec 2026 04:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8654606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=OEgSKV4Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=R0H5qqW/XGjnSAt+HDZOf696fIV7vghP6UarsCQZ+LU=;
	b=OEgSKV4ZrlSssSZRXapGVQwOwC/Nl5d84A0YOWZTZxeBOQeWH9r2zFLz7CTXfe
	WnwMii7xsski3fnq92/CduNqikoSNSud3BQRNiQsBadpkFeMMMEoVaqEEGWbaju4
	LUtvvevSFNhtpTDbYxtvkY3OV0NjOjhEDYdtJBZWEwYl4=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgBnXRh++ilr_j+MAA--.37804S2;
	Tue, 22 Dec 2026 12:20:15 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wAHD199+ilrRkYdAQ--.3326S2;
	Tue, 22 Dec 2026 12:20:14 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] gpio: pca953x: disable IRQ outside i2c_lock during suspend
Date: Tue, 22 Dec 2026 12:20:13 +0800
Message-ID: <179791321332.243262.17363714643088895973@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgBnXRh++ilr_j+MAA--.37804S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxAw1xtw4UJFyfJF4rtrykGrg_yoW5AFy3p3
	9xGr1qyw4kX3W09an8A3WFyF1rZry8KF45ua18K3Wxu3WqkFWaqF45AFW2vFy0qryDJw4a
	ya12qFy8C3WDZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvlb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8x
	CEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0U
	Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lYx0Ec7CjxVAajcxG14
	v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK
	82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r4UJVWxJr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvj
	DU0xZFpf9x07jGCJQUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUJCGspRmUYZAACsa

pca953x_save_context() acquires chip->i2c_lock and calls
disable_irq(chip->client->irq) while holding it.  Meanwhile, the
threaded IRQ handler pca953x_irq_handler() acquires chip->i2c_lock to
read pending IRQ status.  If an interrupt is in flight during suspend,
disable_irq() waits for pca953x_irq_handler() to complete while
pca953x_irq_handler() blocks on chip->i2c_lock, causing a deadlock.

Similarly, pca953x_restore_context() re-enables the IRQ while holding
chip->i2c_lock and calls disable_irq() under chip->i2c_lock on the
regcache_sync() error path.

Call disable_irq() before acquiring chip->i2c_lock in
pca953x_save_context(), and enable the IRQ after releasing
chip->i2c_lock on success in pca953x_restore_context(), avoiding both
deadlocks while keeping IRQ disabled whenever regmap is cache-only.

Fixes: 3e38f946062b ("gpio: pca953x: fix IRQ storm on system wake up")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/gpio/gpio-pca953x.c | 33 ++++++++++++++-------------------
 1 file changed, 14 insertions(+), 19 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index c90371eaa10c..7759829c4344 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -1386,37 +1386,32 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 {
 	int ret;
 
-	guard(mutex)(&chip->i2c_lock);
+	scoped_guard(mutex, &chip->i2c_lock) {
+		regcache_cache_only(chip->regmap, false);
+		regcache_mark_dirty(chip->regmap);
+		ret = pca953x_regcache_sync(chip);
+		if (!ret)
+			ret = regcache_sync(chip->regmap);
+		if (ret) {
+			regcache_cache_only(chip->regmap, true);
+			return ret;
+		}
+	}
 
 	if (chip->client->irq > 0)
 		enable_irq(chip->client->irq);
-	regcache_cache_only(chip->regmap, false);
-	regcache_mark_dirty(chip->regmap);
-	ret = pca953x_regcache_sync(chip);
-	if (ret)
-		goto err;
-
-	ret = regcache_sync(chip->regmap);
-	if (ret)
-		goto err;
 
 	return 0;
-
-err:
-	if (chip->client->irq > 0)
-		disable_irq(chip->client->irq);
-	regcache_cache_only(chip->regmap, true);
-
-	return ret;
 }
 
 static void pca953x_save_context(struct pca953x_chip *chip)
 {
-	guard(mutex)(&chip->i2c_lock);
-
 	/* Disable IRQ to prevent early triggering while regmap "cache only" is on */
 	if (chip->client->irq > 0)
 		disable_irq(chip->client->irq);
+
+	guard(mutex)(&chip->i2c_lock);
+
 	regcache_cache_only(chip->regmap, true);
 }
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

