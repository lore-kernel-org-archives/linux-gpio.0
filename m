Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826953;
	b=TUvgRKvPkAFj8ehy7oLEHeLYOhJBmBJUdHh/ogKe0GZv6IPJHG8C/AvNq8OEFZf8Xyu3
	 ZDUVcdNHWLNIQZuvKhjyYg899jc39d1dV/OCxIvflVJOjnlU0iNGmVmFKw7gWBGG0GoCh
	 bXgdiCgl6tWYVqKSgfuQ/sbeOvoHWS1ULAxzw3IU/56ejIfYrKFfNQzPfuCfxsFcKeebj
	 N5i9bfON5h2MyC7T5byUZYywxmdLBbjTfzjNnLX3ZM0QjD/WWGVF+pdIfPJ/mw/+nvwOa
	 X2fW9GioeFsvhl/bTj4RmpSk7z6fCNZXpZv2oAn3dBwJEB6YElnpUbCtg0uLxfZ3RyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DnUyVaPekaIUxzIb0O0C06fnMnniCGDagunkPmK96Sg=;
	b=Dc4Iagu61wkCkG+Ai9mwOWGN/1IomyKqogf4ydaqx2FKf18FF5TaOywLFJtQTZHO62Tn
	 lcaOJ3szchfq1ErMMQnw16sQqYo0q1ERb4nSaIW4/1GOWTijVnug4xyo0GGoRQpxgSuCl
	 EkU6Oa8RlFlwS3Tl7lTTx93HgCTsPGtGRLzJdQwgVX493r14UqavNur0cANAydNQNLzGs
	 ICA+R9OrGqz7Xpf+tHOIeAu/rwrTDWkVc5AwE5Duw0yyHq3pNm89x0RdYZ0a5Jz5nOjGq
	 s3Unk7UIf/CCkpEHU8Em7Q+NExcprPDTIbKloO+1qc7USYZh2uaEjr2VnPaBDZ+bmbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rXGxA4R;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1090A606A335
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1090A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rXGxA4R
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1328327a12.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 06:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826951; x=1797431751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DnUyVaPekaIUxzIb0O0C06fnMnniCGDagunkPmK96Sg=;
        b=0rXGxA4RA0e8napj13jX6p0aig3qy1kbRfYrCRQO4PCa0cF7QfLdlQqc9NrfCbMMKA
         bD23A1kJ7q/H3s5af7+zN5KLkZEM+KP7DbRQsZSaBbhVgYyUfyCcWd+BUOh+C1P4h+x0
         oYzaj7Im2yGPH1qoNvS6vltlM3nyJFPCfSXjmpGm14vg/GLMLAe5ie45So6k70KtKbZ6
         HejbJy6h/xt7WJmXMdVy+He/plDOaWP9mLIOCPt8/P0CYlIZ5CwbXHEmtBZE/VzmT+Dc
         18C55sRk5YbllYCjW2b4vI744yYVhs2lbPBxDZQO3MSiSM7ZusDP8Vsod3mixmW0mvO3
         rG1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826951; x=1797431751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DnUyVaPekaIUxzIb0O0C06fnMnniCGDagunkPmK96Sg=;
        b=WodMZvRjsTBd/xtioXE9IhbLJntOhRG9X7y+fdK0b8f6thnMj7I7KAB7jlBkthLnzZ
         63sh/zJvzFFzEY/8bioeeRhVthWdzTfe/8icWelNbQTFs94Bo8SZbrJBPzUTX1sCjLqC
         u1l0OtHVR+vkJOqgxFIDFoGnD7YRn1BM5yQOFN1juYILuFjD2Rb4OTSHjslW/W21Kdz2
         EXWwcPrrECTWqJ99KpgCVWfzGLBs6KlClw5kV971IHZkuS2bSQd2OIcQCWXMtdZ709FH
         OKsJABKKZRN7BZMGp2DD1r+dNEeONEpij1TabmPFo+9l7nTt/YonGLjEsmDTvJG0K2tA
         hMvA==
X-Gm-Message-State: AB4q+uE6+U/BNtx1iKz8tkCYeN2/rsgTMMpmc6cIKU4RqJL9R66eThNx
	F4Yn9IoY29dQO5dLJ7Uspi1aeB+Ugd4fEcX5spaJd28PzIrZt1nsnm1sKW9oTj5dMgg=
X-Gm-Gg: AZFdTZfEwD0cweYHv2P36TVG0+g22Xb/bYlDvPdelHQW4907ILIZZcy9vJHiC/l3uXc
	uEyLtw2oWVNXaC0xGkLiPpkK6+M48fYNDiwgcEeB9VzPMxGVB8yQ6JVlRcqI605k3Uq/CHn6D3T
	b5bU5xfs5/jnPBzRbbTNXxkuKHQYZXx67KTL5uqVGusWv4wiKly+8TfrQm1iI+XxNllq3hT6wg9
	imw01oITFz8R04vH6ULXGtzHGydom69BER8H0qcOs0riyQEC8ID2qnX8AfUjvo2Xm54gc0fuwxo
	S3PQbS6Kyq8fIUELWG1uekY614rKhmHapS0kBw++bPfsggW2qySKB6z9xuvE9zCdGnvIk45rvAK
	lKeE/Pryc6RIlXw3nD10P82cwjmJO2vhmWPDDJk/aqtFmalxYNF6paroVZNBHdWoHJw1fLZ/cqJ
	Ny6EYS9yNIoll2fnaE/r5VeEhdsxuEWAcXc421xzQE9qRYZUyYcMHfvDuAcd9VyAD78Xe+nCYof
	y8Rd5r+nyDSTGYNKJQEOFFJK63bT3ZwABb1X8g55Va5zhvsPjeFMp79bhDfAo7oWndgnWPn36g7
	1JIOlH8wtBlF4jbVN1MmNi+61t3ni6IAe4HTNexPPgRfZQwrVQ4qThX01epHB1ZV
X-Received: by 2002:a05:6402:4504:b0:6b7:28f:a3ac with SMTP id 4fb4d7f45d1cf-6be65de4746mr1673839a12.7.1796826951354;
        Wed, 09 Dec 2026 06:35:51 -0800 (PST)
Received: from lin-mg.qblox.lan ([185.177.137.147])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c10698sm84937866b.50.2026.12.09.06.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:35:50 -0800 (PST)
From: Maria Garcia <mariagarcia7293@gmail.com>
To: linux-gpio@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Guy Morand <guy.morand@bytesatwork.ch>,
	=?UTF-8?q?Theo=20L=C3=A9brun?= <theo.lebrun@bootlin.com>,
	Maria Garcia <mariagarcia7293@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] gpio: pca953x: Fix TCA6418 bulk transfers and input caching
Date: Wed,  9 Dec 2026 15:33:20 +0100
Message-ID: <20261209143321.95348-2-mariagarcia7293@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261209143321.95348-1-mariagarcia7293@gmail.com>
References: <20261123113234.197852-1-mariagarcia7293@gmail.com>
 <20261209143321.95348-1-mariagarcia7293@gmail.com>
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

The TCA6418E does not support PCA-style 0x80 auto-increment on the
command byte, uses MSB-first bit ordering in Bank 0, and requires
input registers to be marked volatile so regmap does not return
stale cached values.

Disable REG_ADDR_AI for TCA6418_TYPE, apply bitrev8() to Bank 0
in bulk read/write helpers, and mark TCA6418_INPUT volatile.

Also, add IRQ-related registers to the tca6418_check_register
function for the sake of completion: GPIO_INT_EN, GPIO_INT_LVL,
GPIO_INT_STAT, INT_STAT

Fixes: 6c99a046edfa ("gpio: pca953x: Add support for TI TCA6418")
Reported-by: Guy Morand <guy.morand@bytesatwork.ch>
Closes: https://lore.kernel.org/linux-gpio/CAFOBSkSHt5nwdqsf=V0esBh23oTkOzy--9-vBQFPBoroGK3-HA@mail.gmail.com/
Tested-by: Guy Morand <guy.morand@bytesatwork.ch>
Signed-off-by: Maria Garcia <mariagarcia7293@gmail.com>
---
 drivers/gpio/Kconfig        |  1 +
 drivers/gpio/gpio-pca953x.c | 41 +++++++++++++++++++++++++++++++------
 2 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 55e4280029d8..de004be9c2ba 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -1263,6 +1263,7 @@ config GPIO_MAX732X_IRQ
 
 config GPIO_PCA953X
 	tristate "PCA95[357]x, PCA9698, TCA64xx, and MAX7310 I/O ports"
+	select BITREVERSE
 	select REGMAP_I2C
 	help
 	  Say yes here to provide access to several register-oriented
diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index b662bcf7b9be..45cc5a05297f 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -10,6 +10,7 @@
 
 #include <linux/atomic.h>
 #include <linux/bitmap.h>
+#include <linux/bitrev.h>
 #include <linux/cleanup.h>
 #include <linux/device.h>
 #include <linux/errno.h>
@@ -37,9 +38,14 @@
 #define PCA953X_INVERT		0x02
 #define PCA953X_DIRECTION	0x03
 
+#define TCA6418_INT_STAT	0x02
+#define TCA6418_INT_STAT_GPI	BIT(1)
+#define TCA6418_GPIO_INT_STAT	0x11
 #define TCA6418_INPUT		0x14
 #define TCA6418_OUTPUT		0x17
+#define TCA6418_GPIO_INT_EN	0x1a
 #define TCA6418_DIRECTION	0x23
+#define TCA6418_GPIO_INT_LVL	0x26
 
 #define REG_ADDR_MASK		GENMASK(5, 0)
 #define REG_ADDR_EXT		BIT(6)
@@ -384,22 +390,37 @@ static bool pcal6534_check_register(struct pca953x_chip *chip, unsigned int reg,
 	return true;
 }
 
-/* TCA6418 breaks the PCA953x register order rule */
+/*
+ * TCA6418 breaks the PCA953x register order rule
+ * Access masks: BIT(0) readable, BIT(1) writeable, BIT(2) volatile
+ */
 static bool tca6418_check_register(struct pca953x_chip *chip, unsigned int reg,
 				   u32 access_type_mask)
 {
-	/*  Valid Input Registers - BIT(0) for readable access */
+	if (reg == TCA6418_INT_STAT)
+		return access_type_mask & (BIT(0) | BIT(1) | BIT(2));
+
+	if (reg >= TCA6418_GPIO_INT_STAT &&
+	    reg < (TCA6418_GPIO_INT_STAT + NBANK(chip)))
+		return access_type_mask & (BIT(0) | BIT(2));
+
 	if (reg >= TCA6418_INPUT && reg < (TCA6418_INPUT + NBANK(chip)))
-		return (access_type_mask & BIT(0));
+		return (access_type_mask & (BIT(0) | BIT(2)));
 
-	/*  Valid Output Registers - BIT(1) for writeable access */
 	if (reg >= TCA6418_OUTPUT && reg < (TCA6418_OUTPUT + NBANK(chip)))
 		return (access_type_mask & (BIT(0) | BIT(1)));
 
-	/*  Valid Direction Registers - BIT(2) for volatile access */
+	if (reg >= TCA6418_GPIO_INT_EN &&
+	    reg < (TCA6418_GPIO_INT_EN + NBANK(chip)))
+		return access_type_mask & (BIT(0) | BIT(1));
+
 	if (reg >= TCA6418_DIRECTION && reg < (TCA6418_DIRECTION + NBANK(chip)))
 		return (access_type_mask & (BIT(0) | BIT(1)));
 
+	if (reg >= TCA6418_GPIO_INT_LVL &&
+	    reg < (TCA6418_GPIO_INT_LVL + NBANK(chip)))
+		return access_type_mask & (BIT(0) | BIT(1));
+
 	return false;
 }
 
@@ -577,6 +598,9 @@ static int pca953x_write_regs(struct pca953x_chip *chip, int reg, unsigned long
 	for (i = 0; i < NBANK(chip); i++)
 		value[i] = bitmap_get_value8(val, i * BANK_SZ);
 
+	if (PCA_CHIP_TYPE(chip->driver_data) == TCA6418_TYPE)
+		value[0] = bitrev8(value[0]);
+
 	ret = regmap_bulk_write(chip->regmap, regaddr, value, NBANK(chip));
 	if (ret < 0) {
 		dev_err(&chip->client->dev, "failed writing register: %d\n", ret);
@@ -598,6 +622,9 @@ static int pca953x_read_regs(struct pca953x_chip *chip, int reg, unsigned long *
 		return ret;
 	}
 
+	if (PCA_CHIP_TYPE(chip->driver_data) == TCA6418_TYPE)
+		value[0] = bitrev8(value[0]);
+
 	for (i = 0; i < NBANK(chip); i++)
 		bitmap_set_value8(val, value[i], i * BANK_SZ);
 
@@ -1251,7 +1278,9 @@ static int pca953x_probe(struct i2c_client *client)
 
 	pca953x_setup_gpio(chip, chip->driver_data & PCA_GPIO_MASK);
 
-	if (NBANK(chip) > 2 || PCA_CHIP_TYPE(chip->driver_data) == PCA957X_TYPE) {
+	if (PCA_CHIP_TYPE(chip->driver_data) != TCA6418_TYPE &&
+	    (NBANK(chip) > 2 ||
+	     PCA_CHIP_TYPE(chip->driver_data) == PCA957X_TYPE)) {
 		dev_info(dev, "using auto increment\n");
 		regmap_config = &pca953x_ai_i2c_regmap;
 	} else {
-- 
2.52.0

