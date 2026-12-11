Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978394;
	b=KYDlUrgzD8AwwzqBmyZZlt4AHGPR8l7LqtfwjL+DhIuY/ILWVWjbk2q7is1guHwNFxvW
	 QQ66pPFakaMWjqf/NFRusEEmqnH+JjhcLFuE0wzWPbKpH8WxibTNZuVqzWuHL0SFXYm47
	 nWN5Pdv4tf9BPy98f93LuJtlT3WyOx25qVwSo2cij652KlcxQF3KMkgT4ywh2PqnK+byb
	 UxDROA/CldgQIgUSnzL3qLpnvp5gQNTwk5QC2WQSVWBNsNhw+iIbd4+J2EoEjHziAtvxM
	 b79aUJyFeb/k6fii9J/0ECXiDeevaKJ/D2sI149ygNrNEUko0BF6z971r/9DsbzrEUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=RoKvEXaFsML5AqCrUNNZepCfyXwuAbNU5TPzoDFsLss=;
	b=WlKcGhDXho6VweV4FA3Twx7TXkyhqJxptLHAuH7EPXcGJYdKkMWOPKAdS+Na3MpmYdfK
	 JWgPAVOELZk9BNLcmZbiBhHUYKIwPcbdjghcwF00g3GRn26l/ZEkt+/mg7Ai7VCcoXlUm
	 CM206mSJLA9kDCpyg46MCV5zCC7S5myspMDUvptedu3ewoWdziKr2W7GTGfIQ/IbWKLia
	 B5uOA1YInpef0gmI7dh8EVfDHWAJsgZB4bTZ9q9Tz0uGssAmstAjy6OxnhBw1Gkqm/DO0
	 MzFprrNnNvrDfIEznk9lgPmts/RjXaue0SPiCxN2KTHjWRKLIl9yd02sIbx6MjxMrvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=V2vUuSIk;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B3A606A68B
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 08:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B3A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=V2vUuSIk
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so2940305e9.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 00:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978392; x=1797583192; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RoKvEXaFsML5AqCrUNNZepCfyXwuAbNU5TPzoDFsLss=;
        b=V2vUuSIk251tE++nt6EBUxNAiwyjW2MMoAPhWlZxPzn6I0JDzhhig6ZXTJIJ1JpSab
         26BYNc+kQq76ZEYflm/pUy+Q6jg8XfCOYJ5xls1KTb9S+nxxuWMsVzvYmkcb32thiF5b
         sv/RW5O1IyFrLjK2ONl2EIBlK7binDlU4d7o4VrwBg/eEfm5WxX/djvKcYwuvIaUd8fS
         OzJgrLAEASvmwHIemx3VCo530kScpe0XNKKeW8i73373Rx9ZSIOx8uACa3PLpr2wzZfw
         OJqsmfdp6fd5QjdRn4IfVTNDviB3hby8XV+FqPp9sLLN8gTJDEY+PpU4nIFA4B1jtqQD
         iaow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978392; x=1797583192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RoKvEXaFsML5AqCrUNNZepCfyXwuAbNU5TPzoDFsLss=;
        b=kUkeTDubppjgXr62HguMz2inXYpUVRFfYqi9x5o5nYqGgWL+PmbnBZTpFUxnhf0cTf
         ZMU9hHdwqgyKRyUDnaC4w0bNplepZLz9LFgrm3P1Pwc8V4TAfrtbYJYpZ2tDgIncEwTp
         NN2FLqlCv496bk1BCUBdRo0XV1VBQiqK9i6BBv8HOjPK12eBOvaHHykBTxn12g1GiUuN
         a4wySZ9xgm29puYi9aJCrgsX7KT53VcKDAnPF9duHFg5WFes0yq8sB5x43rsmqUiV0Z5
         +dPK7UyVqkmSKMJPLdWsldyZgA/fqhfwrMBvw4wikSBF0zAoOaP0hyMqjl2bWBBZeCQ5
         YOcg==
X-Gm-Message-State: APuU4Z8mq6KUsTGEsYoNR66+SMNWdEADJ8NeccbUOoHRcExTzo4XaGDI
	H+OCsn2jq5Fdho/vbJXLJpvgqCqqa3qupSLv6NizrXkWazPRRWzlww5hT3URHhigN9M=
X-Gm-Gg: AZFdTZfDTOTHM3F96hc1C1lKgzDcqE3Loojfe/SsRpYc5+Cyw5/+Xa8iW2fzDIJU9R2
	N6baOODlpEOu3FnfOSgUxyvJ/4e4Vq1q/5mgUjWOEHU/5t43TaL338lOwD7Irq9etdsciIMws3l
	/suBtUc2QIVZjpc+Ln1v8FEwTjRMXfzMu6C7AGPYJBQCR/Y4heNH5n8KMSZAIyEMHUtNHM6I4yv
	iv2l37sYTWRRv2yv7OfXf6wMpPRFiB8s2VklGk4kq6hczSkNcYxUgsHoIfN2q9FSRYTKfjkwrKU
	Kc1xpZO6g22WwZQjcRB2E4EWCpo0rdgx304AmHrxg42uyueNoSJAsVSSNCvEM1PK8zwGvkoMhZx
	m+Q4JNnAgDS7eekSHUgHtxAhD+lLCYraxRYCIZ9LIfN52FFTnLr7JgUhagZk2gxkiVteGcktDo9
	hkkS1ZUP+EimxBoxGtV6w4m+nCtrls9hCXU6l7XtMwr1ujVwM/hZq15d/VMlqxJ+co4PSBJAEiW
	Zc9owd4/0TlCBX4a7y9gm+QhwpHToa3gYVAXlGu8U6kOM2DHM7NrNzw53GZ4EvdWyQwHv9+p9UI
	wwTn8zCnvRnS/Ci1c1SI2vlfJHbrC7LG2GMLqUI8PLkULuhMVsHcpwZK2Rl5rnurKjvnct7ToMx
	xAKziUkQgBmb6zt+4oxeoD2BxNNEhA50=
X-Received: by 2002:a05:600c:5487:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bc27a3f109mr32664535e9.31.1796978392295;
        Fri, 11 Dec 2026 00:39:52 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:39:52 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 12:39:32 +0400
Subject: [PATCH v3 1/6] gpio: pca953x: Don't wait for the IRQ thread under
 i2c_lock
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
Message-Id: <20261211-pca953x-level-reenable-v3-1-5faa8dccbddb@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2650; i=alchark@flipper.net;
 h=from:subject:message-id; bh=RG/J/S2XUDgNJ4s+aXsbtJiL/Ay8P5N1dLNu5jSL3uI=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLb7sqy8i5NyTPXlfe8GbDM3kjI5Mk+c3H5zLPXFTg+
 XZBguifjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKb6tw8jw5IkR7edOuGH33vUM3U8TXHk2b0lb96uPZJz1u5VdU1mFWZk2NBuZeU
 /8ZSS8aV7q4wn2S96zMjxYdVHJUauDRx3lQosmAE=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

pca953x_save_context(), and pca953x_restore_context() when the register
sync fails, call disable_irq() with i2c_lock held. disable_irq() waits for
the interrupt thread, which takes i2c_lock to read the inputs, so an
interrupt that comes in between the two deadlocks suspend, or a resume
that fails to sync the registers.

Disable the interrupt before taking i2c_lock on suspend instead, and
enable it on resume only once the registers are synced, so that a failed
sync leaves it disabled rather than disabling it again. It still stays
off for as long as the regmap is cache-only, and a still-asserted
interrupt cannot keep the thread spinning on unreadable inputs before a
failed resume disables it.

Fixes: 3e38f946062b ("gpio: pca953x: fix IRQ storm on system wake up")
Fixes: d233087c19f6 ("gpio: pca953x: fix cache_only and IRQ state on restore_context() failure")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 34 +++++++++++++++-------------------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 270cea8b4b49..1af8af80dc90 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -1386,37 +1386,33 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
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
 
+	/* Only once the IRQ thread can read the inputs */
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
+	/* Only now: disable_irq() waits for the IRQ thread, which takes it */
+	guard(mutex)(&chip->i2c_lock);
 	regcache_cache_only(chip->regmap, true);
 }
 

-- 
2.56.1

