Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267974;
	b=tdHLi0lIM1tl1lbzBWGnFLisyUOIc5Y+I3KmTFnQhYNFpHDr85BH8e6n44MZVYO8cE2/
	 u3/2FLGWPF/U8EvSpOJ2B31NpbgJdKhCeI43C5ZLhT6KBEw7JyJW+SHZ2Nw6vXOTPeoY1
	 iUTgrNRiNrC0ioE06Ep+Vq6haZSfPp8tY8mYBWIkexQE4YCPr38Q0TC225TLu7u03l/wd
	 n+YpdD09Cx8mrkvBbuV7ivcQU83SIUQn8etnOxzvZz67nHDTh/9aU7uhQaxHfgHVFuNT+
	 LRV6sdygYdTGMjpXo6NFe2Tk/f12/S1ODKtjnn4bM0fhli17U4Ge7I1jh77sxDg5low==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F9/OCZzBCoD0fP/FBeStexKgs59n9QniBv6HvTOZ6SE=;
	b=U6QVoCxQk7Wz2di3TsZ+P65hj62aNgon9r9pus7XDrBkAjgWxhakw8HmPG9GXN36VRBH
	 HknUkUb+SpvY5Tk+OXAZaHdneKv9QO8a1AkzVM7Q9nUsnZZ5B1fabpJypf9vXViy7QC9n
	 mgYl9EizNzTX1lGlrdI+uW3o8rhROOtP/Y5KNwR9psoVVi7u18sn+E0ROrW5hb/EkNe1P
	 Th/dLqqBVaT5HiNwunaE8zUOSCbeYZBfN8vKVGlGZDJGY9Esgcc3f/knAEH9YROHTWdtd
	 3pywiZisGyCS2f7jGj8Jh77cqBJeQ8EogNSkVsQgsG6pZPy+QJSivmkvzK8IGmpa+TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mk6tJTVp;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E66606A680
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 17:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E66606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mk6tJTVp
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492690dd5daso2770666f8f.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267972; x=1797872772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F9/OCZzBCoD0fP/FBeStexKgs59n9QniBv6HvTOZ6SE=;
        b=Mk6tJTVprCtY3SkH6qBoKQC7X5+NwpAC4BByKRtj6V9PPtmEaM4y05RZhG9pG6H46e
         Wb70dgwbkDi0AiGLHqSTss9pkobfXOY7/5m1j9TqUv78Pvvnhc/15lH1Sg/oCNeRnQQ9
         wA7TW/R6XdUgA30HjrC1XzzWpdCF0JPubXTh715ikCdbYl4G0PhAUuzbGgtiYmZ+3hsI
         R8llYMvcbe9ycl8sv7wi85psfH77LX67CRr0/y/mYqSa7UCLGqwYNq7DMsLsM7vS8tg2
         Kf6ASd34vdXInYFHg0G2xVVYwMNK0Z+5MgeFLsMnMNmMc9YfFY6NPoB2ohLb/S8capSa
         zq+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267972; x=1797872772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F9/OCZzBCoD0fP/FBeStexKgs59n9QniBv6HvTOZ6SE=;
        b=xPHfhw7umfKvHJaDb4ethYXGCWMfP1f91qFKStq5Qu4o90YVF1rBnJ+xXLJwhUBQ1L
         3ASyOiPBx4FKdFwCn3ERrJCqxkIwINvzW117C/MH2ImyTTbCrY8sDR5+YFlL6ht51iTR
         bybMEejUZWrHgBbzQG1keLV1RFC5bXNJ+OgGSCZNvA64OuRUnv//qo3p449lwrxDoWi9
         q3Yq8nsPen27Zz1eO3MRlzI89DGKTiUtTXvyYlakwPIvS3XIsqfdQNWNuxkxeg3dgzU4
         SXH560n49v3I3Q7tsjVUGZM/h/waaK5d67d91Sfrsg5CsWTPQ3ylqyV9buDv5GsXxOqq
         db9A==
X-Forwarded-Encrypted: i=1; AL+hErFtqXc7yDWVNCBTviPgfn1BB0LULIy+GiKp6oOO1yChmS6HUKdUfFnNRUsDNkEfGKoCFUMsJYughAr6@vger.kernel.org
X-Gm-Message-State: AB4q+uFRk+bYnL8072suA2P5tz+BFd6Sgiptou6w8O1Z7q2k3tOqK6fK
	k51BakpPo8+2BmralPSzT0o7dF5B78flK/K7hj+UCD+SSASc86I/aVg=
X-Gm-Gg: AZFdTZcNyNqFwe8/S44BchDUbLgvfaWNRy2tOdMaqfnnyqCd5gIIcqYvYB2N2jVN0xe
	2kxS1B839r9iFCc1ce8lZQtrqPFJ3lVESx4RPwZE1xtHEZFd2G9sqqKEMLr19t72vHLW3KJhXGK
	vmwSmB6+eFLVJAvIOCRBstz57B9KSR7H076lhYF+7Mk5fDVF6NEl7n8Aaz78EyZjSQUI8apwr8g
	j1ouJNspjPKxsmG7KbsgMk60i+z9OEgChe8zvyQwEVD955n6OAVUXVNm6P5KoWINZhhtjOXftML
	NL5hjU/bZ1MS/N/pSWFvh1+A8pX5kwvEBKSv6wxzlj11oqnyt02XE3fvlPvSu3AjOVyGmAozudH
	4Q758KVQ0VSmH8gY+zfsF2JtYi/Tycgn2Jh/Pyn7fgPy+eq4O4iYoZh5J2gekfLke7QRVaWyUhM
	+Ek8qz00lWWPKfmj73M5OGCGecHmwnVvMZiKCsJCR9mVqH2G9mAzzFoqaHvXFyCyhczLnLtPiC2
	TBfuCOeXm/lQzx8KrQwXCl/D2SAcUFOgRPCPHhnDykinMkVgeIh8T9FYprpH4gZZyytPRodfsb6
	0pGgs9luH5Q1NMhhg25FYHjejijmzJ01HUV+kdDpzyp3Vd9WAE5ZwPojGntrkOWK+jLPy6qY
X-Received: by 2002:a05:6000:2004:b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4e558ee1f18mr12193472f8f.42.1797267972471;
        Mon, 14 Dec 2026 09:06:12 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:12 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 1/5] gpio: fxl6408: Fix reserved register access and disable burst transfers
Date: Mon, 14 Dec 2026 18:05:59 +0100
Message-ID: <20261214170603.121255-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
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

All valid registers on the FXL6408 are at odd addresses (0x01..0x13),
while all even addresses (0x02..0x12) are marked Reserved in the
datasheet. In addition, the FXL6408 datasheet explicitly states that I2C
burst read and write modes are not supported.

Currently rd_range and wr_range specify { FXL6408_REG_IO_DIR,
FXL6408_REG_OUTPUT } (0x03..0x05), exposing the reserved register 0x04
and causing REGCACHE_MAPLE to group 0x03..0x05 into a contiguous block
that regcache_sync() attempts to restore with a multi-byte raw I2C write
on resume. Meanwhile, the read/write OUTPUT_HIGH_Z register (0x07) was
omitted from rd_range, and setting num_reg_defaults_raw without
reg_defaults_raw causes regcache_hw_init() to issue raw reads across all
addresses 0x00..0x13 (bypassing rd_table and volatile_table) and to
snapshot pre-existing register values as hardware defaults, which skips
restoring OUTPUT_HIGH_Z on resume if it was already 0 at probe time.

List only valid odd registers in rd_range and wr_range, include
FXL6408_REG_OUTPUT_HIGH_Z in rd_range, enable use_single_read and
use_single_write, and drop num_reg_defaults_raw so the Maple cache is
populated on access (priming FXL6408_REG_OUTPUT during probe) and synced
unconditionally on resume.

Fixes: 03810031c91d ("gpio: fxl6408: add I2C GPIO expander driver")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpio/gpio-fxl6408.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpio-fxl6408.c b/drivers/gpio/gpio-fxl6408.c
index 8a7e70180efd9..c82a5242dcedc 100644
--- a/drivers/gpio/gpio-fxl6408.c
+++ b/drivers/gpio/gpio-fxl6408.c
@@ -45,13 +45,16 @@
 
 static const struct regmap_range rd_range[] = {
 	{ FXL6408_REG_DEVICE_ID, FXL6408_REG_DEVICE_ID },
-	{ FXL6408_REG_IO_DIR, FXL6408_REG_OUTPUT },
+	{ FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
+	{ FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
+	{ FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
 	{ FXL6408_REG_INPUT_STATUS, FXL6408_REG_INPUT_STATUS },
 };
 
 static const struct regmap_range wr_range[] = {
 	{ FXL6408_REG_DEVICE_ID, FXL6408_REG_DEVICE_ID },
-	{ FXL6408_REG_IO_DIR, FXL6408_REG_OUTPUT },
+	{ FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
+	{ FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
 	{ FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
 };
 
@@ -78,6 +81,8 @@ static const struct regmap_access_table volatile_table = {
 static const struct regmap_config regmap = {
 	.reg_bits = 8,
 	.val_bits = 8,
+	.use_single_read = true,
+	.use_single_write = true,
 
 	.max_register = FXL6408_REG_INT_STS,
 	.wr_table = &wr_table,
@@ -85,7 +90,6 @@ static const struct regmap_config regmap = {
 	.volatile_table = &volatile_table,
 
 	.cache_type = REGCACHE_MAPLE,
-	.num_reg_defaults_raw = FXL6408_REG_INT_STS + 1,
 };
 
 static int fxl6408_identify(struct device *dev, struct regmap *regmap)
@@ -104,6 +108,7 @@ static int fxl6408_identify(struct device *dev, struct regmap *regmap)
 static int fxl6408_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
+	unsigned int val;
 	int ret;
 	struct gpio_regmap_config gpio_config = {
 		.parent = dev,
@@ -125,6 +130,11 @@ static int fxl6408_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, gpio_config.regmap);
 
+	/* Populate OUTPUT in regcache in case bootloader configured outputs. */
+	ret = regmap_read(gpio_config.regmap, FXL6408_REG_OUTPUT, &val);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read output register\n");
+
 	/* Disable High-Z of outputs, so that our OUTPUT updates actually take effect. */
 	ret = regmap_write(gpio_config.regmap, FXL6408_REG_OUTPUT_HIGH_Z, 0);
 	if (ret)
-- 
2.50.1

