Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260983;
	b=iqQiN+KIw/lajyEbjl0qeTvV6MGVj5p+bwmfGz0cZRU8V3TT8PhL77O6ZtIQMSzxZF+V
	 xjLq0vO3g2fYgC9Syq4F+3g6hxtDK/Bsk6dQMTSgpS3OeM/dn0lNBORYT5NHyGVFw0tZV
	 g/r4tIq22jhWXw655Y+lTHKsX3DGBWUpDB7RlEvtHmFUjzmLJyuJhHTS7rjMwmgUZhrGx
	 HL239LxTjh9FmL/hFjnC1ERRZMacrQchqsxKEamfKaClkBysr1Gnum4/HosO+fAUjMq4K
	 oIy/OLuvHe62Yvp4l8VcbIBofDCXRnYlQCzpG8G2g2jORzl2QBQYAsZquZjpJnR2FkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=rquW4Y1Dab15BXvaXKViODbJNYEZ5JYj2kwpqWrNMU4=;
	b=FWJ0/yv9guhmPSBKkRffEneLS5XOvTO1e1sU8Thg2KHeJoRqkLNZTfchFILnuSNegSkS
	 S3ArckpUrJAOde/xH3c3kT31IeUrjmF9fELZuHIMyag+zo1kUiDml2rLOnNBs7YD9GTzm
	 INxDvooZtK8s+4Bv25yj7SoflCT1FEI9/sU+4g8fJTouF+gZd5tFEyi6+GZxUQldHz5yt
	 7oEc5ZCsAdP4ogkrprfn9luY1rfxivhuxhmrh36i+L7FJxj0NTFsWH4GEjiMGzxrf5/Az
	 ffhbkecHctGPy6Cplh4JDrqlp+fz6TMUFlRYdVqekealOy821HSq14NrdAt5BUO4jrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=2dCWcY1z;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBF3606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFBF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=2dCWcY1z
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e47347279so2148681f8f.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 07:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260981; x=1797865781; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rquW4Y1Dab15BXvaXKViODbJNYEZ5JYj2kwpqWrNMU4=;
        b=2dCWcY1z4HrVQFlNspyvnskEbzNpJG7Ib2MWxSUt2FFtQZf1TwBj2Z/0+nKvW7c9BE
         OUzxAvd+Dxws4Ew4QdNdAuGXnnNxj/IIgrwKTPnIXNLWlLvLaKpL4zgIqVnizB415PXp
         sT14J9u1L/MZhhT1VTPJ0p5DHjpfngtPzAC9DAZROvUSxE9ycI8zezL/TnT4kHGjoYTy
         8ur03R5R1vj3wGjxZJOvvhtS8N4GRGK6B7DhIX0NsKOaGkDTEwpY3g52rrUQ4sXcrhYl
         yGelfexc0Vsnc0oabubISZs9SWCD+VS5Gx6dSlphFv8vSQu7btH41LzIfvFFJrktBBzY
         1azw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260981; x=1797865781;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rquW4Y1Dab15BXvaXKViODbJNYEZ5JYj2kwpqWrNMU4=;
        b=iYP9VSiovc8l6U3uPkcEzivz1EKBi4in5Z85vGwzehfJC7xHyetXPj43qMbgZoV3UB
         0D4A08RAT3+w6/W6oG43ePcm1tsSrMxs4uIccztOVK+ipJho4VYoSEmIwtqmNCbsXrCd
         a+xY1SEb2tyvJPWotO8zf62ZgVkMbRPLMFzlIEqEGFCAROB4GEJRzCfBrmducdfTO4HZ
         05WHMDbp9q7twU6ithW34adUzBUM5dMU8DVD5JddpFhK6+LAK98jGZyLiTpGh0FqZSBH
         Fj7YH782DFVwj3u8yP3oNMSokl14OlL3OVKF3qINSVPRi/XwWuweptakoPzQAstu/Z5R
         UpOw==
X-Gm-Message-State: APuU4Z9KLxpbMUsYcE9/4O5R3fin+iShKJfxkCtntsfMCNX/Sx27KgHg
	l/pe+Vcvwdn+0WnZMgXF3imppNp/HqokxcTMI3dbsjdV0SmvTuU5oqRCzrX+F0IZeCc=
X-Gm-Gg: AZFdTZe/PVdHxqVohbDad+vd+J5MWnkGO67zy0DHHc/2mjcgPkQoRuMaHFiqYysDV7x
	XLtTq8/4jYuW5S7Z9/YfV+K3mJ3pdlZAD/K9joyb4Rl6zoYPN1AvFUMoGHH1uBp8Ib1mlvTTad1
	s3hqC3v6cYQxoOEJ4Cw8mdz46Yq8tL43l9Yo7lRg/Vm3dXXNeV9ntkBvzIEDzKsCiBDKLXIhR5i
	LCdNuaJhCxBLhgiCAgd7PZekggXjl/lJgyT+2cT6j1UdhfDoYRn/+rLqfXxzNpWICMMzim11IKA
	Qxb5wJTfYdRc92KQpv0Ki4hjsfAYiKxc3SbxJ3TH9ud1cqkJnPhkf/TT/xFJteYAsmPSdl87TWs
	AQEEzO+w+YT2enrq4C/y4QwgZCmjWP7PFgamPjo5Vn/aZye0jMyoshfMKfxMEbGnahESBVl8XG0
	8kHgADb8yurEnHMNYUV5WhSEX7XZNpuKlRb7jozE3RNdbAID4trDuOU3ZHVbv8lfDlOEjyHUbYY
	w/Oz0Slxgim9f8AGJ+rq8YAfRoILILkmaeHQeWdryCicZuswcYSEVyNb0UnnTYJItivsWrzubM9
	KBRSAKjG7uYIaf5zT3sS7vz2isiZMYuyIzmfm8JSeF5RSJdWxUn8wkbySHVof5gkhyLthDY380y
	cilkvYKgAY6a+3z6JR2nrXD0+zZbSEjw=
X-Received: by 2002:a05:600c:8012:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bc3681e7d6mr115631095e9.1.1797260981217;
        Mon, 14 Dec 2026 07:09:41 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:40 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 19:09:30 +0400
Subject: [PATCH v4 1/5] gpio: pca953x: Don't wait for the IRQ thread under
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
Message-Id: <20261214-pca953x-level-reenable-v4-1-8ad94586bc57@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2855; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ppB1XrzVJtBryvE1b+Z5VsEoWhOjaEEc8XvTVLFob1M=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK2ryFZcXa1k8UP357K7OnfPFlwKUvfbmcN49YTzT
 DOfu7+UOiayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZjqx7UM/2tScpu4g3W0nvdH8Bns0ki2ajj68ClzpvJj6d4yoQA9GYZ/+itra/Y
 yiqmuLHT6/I7r3HdnLhe2073/mhPDN18+tXcRJwA=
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
 drivers/gpio/gpio-pca953x.c | 32 +++++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 270cea8b4b49..9fa9e7349844 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -1382,14 +1382,11 @@ static int pca953x_regcache_sync(struct pca953x_chip *chip)
 	return 0;
 }
 
-static int pca953x_restore_context(struct pca953x_chip *chip)
+static int pca953x_restore_regs(struct pca953x_chip *chip)
+	__must_hold(&chip->i2c_lock)
 {
 	int ret;
 
-	guard(mutex)(&chip->i2c_lock);
-
-	if (chip->client->irq > 0)
-		enable_irq(chip->client->irq);
 	regcache_cache_only(chip->regmap, false);
 	regcache_mark_dirty(chip->regmap);
 	ret = pca953x_regcache_sync(chip);
@@ -1403,20 +1400,37 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 	return 0;
 
 err:
-	if (chip->client->irq > 0)
-		disable_irq(chip->client->irq);
 	regcache_cache_only(chip->regmap, true);
 
 	return ret;
 }
 
-static void pca953x_save_context(struct pca953x_chip *chip)
+static int pca953x_restore_context(struct pca953x_chip *chip)
 {
-	guard(mutex)(&chip->i2c_lock);
+	int ret;
+
+	scoped_guard(mutex, &chip->i2c_lock) {
+		ret = pca953x_restore_regs(chip);
+		if (ret)
+			return ret;
+	}
 
+	/* Only once the IRQ thread can read the inputs */
+	if (chip->client->irq > 0)
+		enable_irq(chip->client->irq);
+
+	return 0;
+}
+
+static void pca953x_save_context(struct pca953x_chip *chip)
+{
 	/* Disable IRQ to prevent early triggering while regmap "cache only" is on */
 	if (chip->client->irq > 0)
 		disable_irq(chip->client->irq);
+
+	/* Lock now: disable_irq() waits for the IRQ thread, which takes it */
+	guard(mutex)(&chip->i2c_lock);
+
 	regcache_cache_only(chip->regmap, true);
 }
 

-- 
2.56.1

