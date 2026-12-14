Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267978;
	b=oCpOzntQd4hD5028lPocDpN2VgusABP0dI1h/ObROC4+h4NClarUyBrMS4sG00MindtF
	 jLQ18Rrh4M3b6V7lWD+lDCyNJ2w/4FMMtnZn0zLw077OmfhM89oplRqgc6qWaCsf1z1iH
	 3hPNhc5+gS6RFuozQtZNlrgdsbxcrxxcKsq5sK5P78pKf91LvmC6wOg1VAtfm309vOGAU
	 M7Vmt3vN/GnEIA4t4Y1hPs2s/Owdv8DqyqlSyAMJ6afeLH5PYKVtGE4dvznZFX/y6vwAZ
	 2wzhmJjev3RdrCKiPXHRNnl/htGVHoNxusv5UGVQDfoHqg+lbLeXRX9cmXbGpGDo1/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jGJLSMs1y716YdvO5b8FSvKVvuoIj1o9wovBrm9hMxc=;
	b=ZF2S1jw1GriKQt1sRIXVnGec5sChSiEOt0CIQfcQXYs0d3Vn0vRQM0OCytYohfk2vN4/
	 +oPkt4HgF1pUs7wU9IhFay3CTv2UIPEQhG5l94SsBAqwjxj5WW8OHCuRc0fTXmHCkKcgN
	 zX/HYmdGU2ODUms9codF4yaFq85jId0uTYZDS7jMRobsKQfFY9/jbkVd3Z7AGUVN8Sxxa
	 jtJ8FBz2uoABz46661a3aBgTV16YLz3HRKOTSd4XH0GEx0O7TJJTBVipUC5OWf+6B0HTz
	 CvdefSHkKfjkyKPcB6V9sXcSx/PaipoQxveELdFwWVgpJc/vwRVQBdh4HFRfEfCVeTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QYLyW/kf";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661DF606A33F
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 17:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 661DF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QYLyW/kf
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2673455f8f.2
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267977; x=1797872777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGJLSMs1y716YdvO5b8FSvKVvuoIj1o9wovBrm9hMxc=;
        b=QYLyW/kfhBqYRPwnCLyuNzhG7GldYokiPk4CvIrEXqXlBxMSvPfUOtCgYZwFIRp2pz
         T7VNWHnhgs5ohDUabrpgO8CBzbpN89pQ+bMNBNQfIk+FlAQZlAb+oW4rBiPBxFX+3Kss
         KvXFoqmdGIgGxZKrjRdTR66kd7qN6bwdp4LSfW/7PHnKcfSKVOuJJITm7/dunRF0U0aE
         V1Vpt140j61ySATc2xLxIsuDJGYzEjKUnKb2Ld7y2agfEXihMwS15ULSIQbQzLPfAr+w
         /5erOrBLeg6+YxND1ULI+PmNxrLveKs7T/TsITm/KeaNF3RTfn0RHCJ2qqQ1NN2JYfI+
         229w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267977; x=1797872777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGJLSMs1y716YdvO5b8FSvKVvuoIj1o9wovBrm9hMxc=;
        b=dkNtsaFLG4HwvZKQbAnmaDEnAUPosj+ioproZ9kDBxPQtEpS9Ouq0NGVXQkoZ0PHvv
         fgxI2uFsrcBoIEdYB6v7CzrGlywjWunWIw5sR21nL9iIkMvs20hWI3/IqW6gYsj0GMGH
         8/YTrvVx0h55ZTSFCnphl2cS1tddvMXz3YaL+ddmKVHko8tofRAJRccYSn0lw48N9Oku
         fWRhr2sTTqJfFmTiEp9gqD/eAony7I25tNx5TaUgmx/gpH3BnrM6+zoAFbSDH8MhZcGZ
         c6AT+dYrkXqzezUQYhsJmAYr0VA8A5q+hJLjsNq7yIzz0b61qNhz4tyrExTlQph6Q8cl
         8YbQ==
X-Forwarded-Encrypted: i=1; AL+hErEBLPtOvBgqTZzgqqVVKhPNUCuvpLCL2GoMGctl9T7Y/Ec7zmPfci8g6O+ZsPH+8DnY7HJNuyU2+k0V@vger.kernel.org
X-Gm-Message-State: AB4q+uHbIkN+QE60K/ENny7Tk2P1aEUIlE0VhxlUdAmGXqurJkALEY6w
	A+RuNkUXLQy6ME8s0FwSnhijkFTiy/AeuZpjOKwtdn/2zVwgslQ6VKA=
X-Gm-Gg: AZFdTZftd9WqVUXbSAOiJvWhXBqUlq08WLybns0Dygk6bVLkO2jKKxNbGVtqfP3RxfQ
	yLss1nf2fYk4N4xQ1zsAjey3MB6da9lQdW8AU+5HPa1telpGWQ4633/ZphYUXdZxqdNQR1w8z2I
	4Efs7G9b7+0XZ/w9d8UzQJFjGLlKxpaAK44+hiiRcXYgz2LxNPEtNZe2h8uMLY7sLt5u/IhpKEt
	n5Bj3gL/To4cBt5r63CytxJ1J8g4kPUAOtWeTOWuZGJfBUuxtdCCMdxD7xH2lc/xjKq+C/gwTDa
	ZOm6sUgewR5HROt3gzUWjzje8JH3B4nR5hZJBfzilojEJLtdSu8CLiAGJQybC98nJfIRZXe2dlY
	kUY72oF5EKderkvCwJlQ7Hi2q6y4sIrld8JY7fK0BK3RQD+ZGjYPJY0WGYUsrJ+r+F1FoJlTUmy
	zRGHcTSWKAGn5FDxk/wkfyA+FNK6XBZI0hhhbMw7lFyuAIncezwRb+Ud62rBTa7rBiBZ3m8cH81
	tjP2cXxtUxFV46lw65rugBrEaayTOfvYJoldcBTp4etzFAVFOjwb/qkTFmmHA58ooW3xqiyOZcj
	PCDbmgRr/gwukzTes7EitCHznkg1TIXjshoRjqg94VjDCwKsWDUTWlbYHH5EJMv8sg1x/f9h
X-Received: by 2002:a05:6000:4211:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4e4e5586cd6mr14555840f8f.11.1797267976480;
        Mon, 14 Dec 2026 09:06:16 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:16 -0800 (PST)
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
Subject: [PATCH v2 3/5] gpio: fxl6408: Support optional power supplies and reset GPIO
Date: Mon, 14 Dec 2026 18:06:01 +0100
Message-ID: <20261214170603.121255-4-gianfranco.mariotti94@gmail.com>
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

Enable the optional vcc and vddio power supplies and pulse the optional
reset GPIO (minimum pulse width and recovery time of 150 ns according to
the FXL6408 / PI4IOE5V6408 datasheets) prior to initializing the I2C
regmap and reading the device ID.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpio/gpio-fxl6408.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/gpio/gpio-fxl6408.c b/drivers/gpio/gpio-fxl6408.c
index c82a5242dcedc..7a5b078c395b7 100644
--- a/drivers/gpio/gpio-fxl6408.c
+++ b/drivers/gpio/gpio-fxl6408.c
@@ -7,12 +7,15 @@
  * Author: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
  */
 
+#include <linux/delay.h>
 #include <linux/err.h>
+#include <linux/gpio/consumer.h>
 #include <linux/gpio/regmap.h>
 #include <linux/i2c.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 
 #define FXL6408_REG_DEVICE_ID		0x01
 #define FXL6408_MF_FAIRCHILD		0b101
@@ -105,9 +108,15 @@ static int fxl6408_identify(struct device *dev, struct regmap *regmap)
 	return 0;
 }
 
+static const char * const fxl6408_supplies[] = {
+	"vcc",
+	"vddio",
+};
+
 static int fxl6408_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
+	struct gpio_desc *reset_gpio;
 	unsigned int val;
 	int ret;
 	struct gpio_regmap_config gpio_config = {
@@ -119,6 +128,21 @@ static int fxl6408_probe(struct i2c_client *client)
 		.ngpio_per_reg = FXL6408_NGPIO,
 	};
 
+	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(fxl6408_supplies),
+					     fxl6408_supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable supplies\n");
+
+	reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
+	if (IS_ERR(reset_gpio))
+		return dev_err_probe(dev, PTR_ERR(reset_gpio),
+				     "failed to get reset GPIO\n");
+	if (reset_gpio) {
+		fsleep(1);
+		gpiod_set_value_cansleep(reset_gpio, 0);
+		fsleep(1);
+	}
+
 	gpio_config.regmap = devm_regmap_init_i2c(client, &regmap);
 	if (IS_ERR(gpio_config.regmap))
 		return dev_err_probe(dev, PTR_ERR(gpio_config.regmap),
-- 
2.50.1

