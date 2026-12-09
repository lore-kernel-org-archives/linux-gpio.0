Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816256;
	b=FLxA/BAhxSbbq2q7+EZzDW+Mst7kq+DGHdt5q9r46E5oesBoKputLaH9+5yzf749ZvUk
	 e7ETXLxPRuTxA6+L2dsXma49XONns0vlpmMMmGFDPxUiMmLYVseH6vysRTyS/HF+ktn6k
	 I/mtdXPJiryfXa68MES9QZHtp/Fup63YYbzNQr+sTTnna7tCb8nCRAJKhXTx+f5/rZOo5
	 umAggwDbEKsU5GRw4ok8uwmfhSJPZm310xjFJcVwXgT0jMNDSJL+iVLDljCf6ml5o/JY+
	 Pq3+1r8tfpb7TZ6+5lJDHdSbY+O/++PxIMVy3oUjF6c4lFCaXdXFZFv7n11DKpqyGIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NmAXMLclRi/dXv8gF2+2hWvLq4tJHryYA1qY/ia2Uyk=;
	b=0VlUMLnD+lKt6G/yzy2DdYI/XZx27UKXEZEyIEm+4zhfzwdzaTsw0dKHQkzOaL1nXEw9
	 ztgqmkINZYq1LucOU6mlcV03onHv5QSHy9MRGFgDUxtRmQXfcCA31M4yehdyS8CGc/SNf
	 VTKnTGrYORD45IoH6llKP2OXWz5n1neNpzbVLrBJOeDIaqaD4ibwV5symIeJ2K7tYRH4G
	 8toXg/RgcTttxkzCqSZI8hmx0MuZmHMuzC0N75AlVnaVrTSl8gz5d0y20FyxEAhv0YfCl
	 iK3p+lGMP24ik0QNDsFPzcv+gfQ0vwyNfDbEnlmCcUHXm5gwcVK3zPnsg4UfIOdNQ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RCt3K+UD;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61923606A336
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 11:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61923606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RCt3K+UD
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso5062615e9.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 03:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796816255; x=1797421055; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmAXMLclRi/dXv8gF2+2hWvLq4tJHryYA1qY/ia2Uyk=;
        b=RCt3K+UDyWu3AKbOHF2sLOZEGSYRcBmeDGJMKAMGhZ8KSv7pkzcvBfItYPce1Zc4YM
         0O5+6LG7mg3o0aXS0qLjoIgbXK16inE+4r5SzcjNNdU3kWsX4QdIRBa8cQjEJmCEmFZM
         3Ti4lwjXzuaCsFcDb5Yg5t4O20ecBGAnpwOiBSEmTt2xr2HWEL/iaotQlvT3SXaEYZ+Q
         6oihqLl2hfV/s1vTCorav7tpdEqOBOzrCoNUkzEAAR+sk+qj2zB1LXj+E3yyQPDUmQNK
         i7LK6XA7GS5zmcDp0ERVihWkTQMyIWJ0InFZ8gXxmbZyO18e5s4P4hn4+PkTvBO31sYp
         WlgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816255; x=1797421055;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmAXMLclRi/dXv8gF2+2hWvLq4tJHryYA1qY/ia2Uyk=;
        b=SmaVEQn9PJ/izbn88g6LfxA3hk8NPHfoC8n+43BX8giY9liQwHC8qzc9mqkNNN72EQ
         z/Cfu7BfoVyY03NZc6bRX4w34qFLwND1s20zoOIrlpuHXDUDU6wSJ3TW7b72405VzcSn
         sOqFub0W80kFTmasYRdy2YnmD8XfNuJOnoaVfkjWLuvLn1hGFeny6rhNnk3K5ts98IVE
         O3ztlPnZE9BWuIHx79rHzHJtyxgA90di5iTTIs8P+7pOXAM2UXfDpUmtgBMPDW3pDfMe
         cHriteVjbs9vruEu/VcG0Ji5kZM9a9jLBKxyYWUosq+S49c/oWQwNk5lCYgts65WmHG8
         bDkQ==
X-Forwarded-Encrypted: i=1; AL+hErGWv54JlQIzaqmT/ZebWy1zZ6tirU465qxr3PkuQfZmujh9c6+7l8nd+D30HqI3XfzA0juxWorPomSy@vger.kernel.org
X-Gm-Message-State: APuU4Z96upze/8rqJxA1jsdISc/yzexpuiB/YzVQK1DHNgrn7hjHabaJ
	5q++Sy36ZziIV73ThJrLu5+TM/0hC8D6GmTrvVWhMr9310gsW3JCZkfy+fpQ03mKBfo=
X-Gm-Gg: AZFdTZeJPr5gwhihFFmE4U8XbOI+uhQubItD8vZ2IRLj1MnJe4P1kkWZM/Hzw/9qIql
	wjjKHb2a1kfAa8Lt0TGuM+hLdme+SUkpsbnc94gncIjXHkJL9U1UHnYdetvuEKvsuDt0DIjW80l
	09+lIkVT7mkHYPKHzapwdQi2tqln5n4Tsr6YHlfgPxO/5FZz2PSlSyUhWJ8kkVmsL4gsSunqdQO
	Bc4KzavXdvL0iJtLWqib9fOEN1EElKCX7LkuWkocJ6OwHJRoBvGXJ0U4VYmAWxGQylRe4go75An
	GTrz/WMijy3Z+wCFTHzsm3NDLYdFTuaBF1fL+snKShwDQK8Ak7rNNZeByjXX4z30NYUd6+Ff9hX
	3fmX6rS3bI7iNf6xrydvak2SoqJUcG/wEG4audl2OVGtdXUzq0lROR9oMhr0AFHZ10DBSPwdJxs
	yUknYR75JAMhUy9xhV7aoIPVD++kItT3gb5fGoOMity64QNcdTY7eEPCgQp+qcCmleuUrG7cPkp
	TSexMHf3X2PPEwOUaelSKBLoXXe/vSELcEK8M5fTiD4gxPhJKdfM6cMF4zXK9RxgJT1TimndU6E
	0SnxtwY89CiIZJ7lrFDwMF1hV8UKZbwTHnFe71O7ka8JKDbHtG9hh7MAmMLakTJ43X5k9BcRMMN
	RGFr1OGtJB2mjipZHFJ64q6KTF5jtQP0=
X-Received: by 2002:a05:600c:4f0e:b0:4bb:d8fc:22f7 with SMTP id 5b1f17b1804b1-4bc0eccb793mr60791855e9.4.1796816254777;
        Wed, 09 Dec 2026 03:37:34 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11db9284sm26981825e9.15.2026.12.09.03.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:37:34 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 09 Dec 2026 15:37:08 +0400
Subject: [PATCH v2 1/2] gpio: pca953x: Don't wait for the IRQ thread under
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
Message-Id: <20261209-pca953x-level-reenable-v2-1-cc0431b9484c@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2587; i=alchark@flipper.net;
 h=from:subject:message-id; bh=R0+TUQWuoQzJ/daPJMBjx77OPlxIAOtZjAq8sn0Cfck=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRL2pZLf13h8dN6gVzrLIedbmo3369csvT6/abL/XtPr
 vsbuPXvkY6JLAxiXAyWYoosc78tsZ1qxDdrl4fHV5g5rExgQ0QaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKb6/x1GhncLFcy/sh9yEc4zf/ZdQ+r9XjHhK4fWpLNPTXhlUOCXsovhn87BNYX
 hCy+nq96MZ/zv2XfRRPFeb4Kn8O/FC05ti/HaxwkA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

pca953x_save_context(), and pca953x_restore_context() when the register
sync fails, call disable_irq() with i2c_lock held. disable_irq() waits for
the interrupt thread, which takes i2c_lock to read the inputs, so an
interrupt that comes in between the two deadlocks suspend, or a resume
that fails to sync the registers.

Disable the interrupt outside i2c_lock instead. It still stays off for as
long as the regmap is cache-only, and should the thread run on the
restore error path before it is disabled, it only finds the inputs
unreadable.

Fixes: 3e38f946062b ("gpio: pca953x: fix IRQ storm on system wake up")
Fixes: d233087c19f6 ("gpio: pca953x: fix cache_only and IRQ state on restore_context() failure")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 36 ++++++++++++++++--------------------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 270cea8b4b49..4b75de984352 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -1386,37 +1386,33 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 {
 	int ret;
 
-	guard(mutex)(&chip->i2c_lock);
-
-	if (chip->client->irq > 0)
-		enable_irq(chip->client->irq);
-	regcache_cache_only(chip->regmap, false);
-	regcache_mark_dirty(chip->regmap);
-	ret = pca953x_regcache_sync(chip);
-	if (ret)
-		goto err;
-
-	ret = regcache_sync(chip->regmap);
-	if (ret)
-		goto err;
-
-	return 0;
+	scoped_guard(mutex, &chip->i2c_lock) {
+		if (chip->client->irq > 0)
+			enable_irq(chip->client->irq);
+		regcache_cache_only(chip->regmap, false);
+		regcache_mark_dirty(chip->regmap);
+		ret = pca953x_regcache_sync(chip);
+		if (!ret)
+			ret = regcache_sync(chip->regmap);
+		if (ret)
+			regcache_cache_only(chip->regmap, true);
+	}
 
-err:
-	if (chip->client->irq > 0)
+	/* disable_irq() waits for the IRQ thread, which takes i2c_lock */
+	if (ret && chip->client->irq > 0)
 		disable_irq(chip->client->irq);
-	regcache_cache_only(chip->regmap, true);
 
 	return ret;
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

