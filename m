Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474387;
	b=Tj3C3odjsRH6H5DG+QxteEkfg/fJ8BMqKJUY9xWHX5H31qlmqhruREOKs22uAA5MnNDg
	 cg1x3tf5Ey8t8x96sg/FZ5QTw7Dt3s3sUvbzxjES90SRTUtdzzPqZ6F+jwc90JEwRRM7X
	 2g3KppGHvotcYvN4qeLfuXosO8muN3yFN9IY09S3a/jvopwlT3uziOsetLEwEm2Hrow24
	 88QR8YQQV0TRRUpvNGdjPjQmCTz3edrn2/vnBi2UTxOrJFHUAEgLItP6jvRYf3kqEplP0
	 ylKdlxjMHCxFz+cu+UnvOGHFBqb7mSCkxdFUE+pTUIsYQcMK5WiKo6hiph8mgLUQJ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=714RLtUOVUB9/aycsGDZNyeWnObyza1+LnZmUpXZjFM=;
	b=dhkG8DvSocwJGVsd7OLqSgM5KQHv4AJHmq45P98e7NJ3hJzEX2gugekOXIt47QKEfG/Z
	 iFxhGsssb5av7ZgD080eusFDeJrlHlOWduU5/9Kd0NCexlQYX4zZufDBDPihAZS0rdNPm
	 Q0jPtANphjKT8I6xds/4J442b46lMYVhv76cM/IQndwuhRNlQJNMO+Cn1t1upmCRHyvTl
	 Skk5paqr0N4gIOXUBLTpHnjtb8ly4fqvQ+WHwlaHul7vNUuua2KpgySJq4SLyRNrEw3qS
	 1gXB8VC7noYPk/gUvUHPhMM3h3Xphybzpi3HLnV3lBIlXJnK9kpqzVFlhKc9W3udAgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCu8pwgj;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E2C606A322
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 12:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E2C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCu8pwgj
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso1374522e87.3
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 04:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796474385; x=1797079185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=714RLtUOVUB9/aycsGDZNyeWnObyza1+LnZmUpXZjFM=;
        b=GCu8pwgjklYsFsd433fY2AQmKEgCgdF+Jd3orVBa+CNUJ3tHMWQQjxjvC8g7PAw+wx
         QrddxH7j/EzzIsFoTW7Ve7RU2wQXFPv/loDunUxLY3kOAJHaS8FagxeEZE97G/5bNcFV
         h+7/VWm8OL+XgvW8zdBOvP0KoC0AgfpGhkNgK56yituEHONUKykBxVt0nJ7jA9PnwbWS
         88LRgX6dRyefkUwTUenY4Xn8C5+zRyzkBl6CLHKrYDA2ZbiUf2dQFd2fEy8Knzznyhqi
         ioe3uX1MiFNxBM4/L6HN7pXfnt9Vw+JBBdXCl1+MCiq/u+H26qwD+wh5CpGK4ZmfrC0I
         eazQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474385; x=1797079185;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=714RLtUOVUB9/aycsGDZNyeWnObyza1+LnZmUpXZjFM=;
        b=SG9T73f+MtKKW7kmVaEnxwWsgxUYI3zTHMyE4z7/q02rPu1IK4eExJginQiEledm7S
         iNS12SMCcRfzRDpuTJ2c1Gzxt2PHAoFXk+XcGX0vuh2epZgZVY7HTTgLkJFYeLWvawyD
         qDLw+Rgp1nGzFt74RYx1L/3y2bsSW55KcT3ztmRu/FlPrhO2IrmX4xOJIFvk27E/TsUN
         Y8DaDnyITMjCQzDvgU+3RSgr4kgsiUsHK8zKYHiYLPSGrH9UAACKKz6CrrMnlLf3NP5A
         ej8255sJq0tQ7evfasQMPG+N+BPcPBuivb8WfWVROA0mCsV4PdjJH1k5Jx2yc4O56hA0
         XaNw==
X-Forwarded-Encrypted: i=1; AL+hErG0ZfNW9vRcY8FYIaaJNiC3jVp+L+EUEk6b8xpqFgVjSDeBKOIRoHj6J9Jr2bcmrXY31qIsKt5XixCy@vger.kernel.org
X-Gm-Message-State: AB4q+uE0SX9J2jY/wy4Y07ULC0OFrC1tOXnc7TBzoU6rWw68QqM7g0UD
	vcOnN93JodtXVAMeWBiGnqyBtFkpdQwGdxQP1edKtBJNvqUEn+OiXcRNzAtU4msg
X-Gm-Gg: AZFdTZepWNZSYwW6dbrczfPTMPcp1jBTQAIadSrgt/W7Rfx17EiXhezmpNGQurxiKBG
	heYN8dqt2AcaxZJMRUHnITiKGLl9mj3FJRQQ+gTjS1flHiK5aa4hZabXWXKuNTjYRZFgn4ZXZaL
	oIu0sBgSaaww/657ccan3JXWQ/3gt8FPnNAc6maC6LUmn7KrllbSkFxDs3gbuxOaIQT793xpmMa
	7TARbBv2QRyblRvv2lwxnl/QdigDVfduqEDRhQg5UEEshgvYS1SS4yECGslAcJoU2uIV/NsX1NX
	0dkoS/KXw+SYP77nvLJ0Wkyibuf87B4nzSRge2BYc6UPDQwJ947Wg1NYksGO/FUeahlC5h8yAZh
	TtZoBzMVGu4956ipv3s0+XtVfHWPqKfoHscL6c3luttJg6Jd9k6g87/ajb/4oCm4uIS7N17Wr19
	ryvK7a9rp+WmmGlqG+SrmIghbLTkf/Klewt+Zg/51c5UgHoLP7NKbd+WaRoOGITBjvHMTzZdDdf
	69cgrZ7wvZ3wF2zCfxYCaPfiMylEKVJBopmpZZk7OjYhvKj1fqTydYhrj5I3Nn48ovm0cftyIpO
	ZSWOfM2BARyPDX3AoXL+VZcbnFw8gyAiu4SLjZL3BfVBvqShDYi/Jx6+wzR5WQFCQLu9MYPU2X/
	0W934gmjnn5ks5xyBaPbjpTr4NVCBSVVvCtEx1KyicuffIm1XFF7qo9V48ZP9OvDHpQLvzgT2eL
	SM+CQG/kauRTKx7EyC7A965GZUH+Fxsls=
X-Received: by 2002:a05:6512:3e13:b0:5bf:b7d8:dc0c with SMTP id 2adb3069b0e04-5c3861d5508mr1278596e87.56.1796474384535;
        Sat, 05 Dec 2026 04:39:44 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm18213331fa.12.2026.12.05.04.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:39:43 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH] pinctrl: qcom: lpass-lpi: Don't touch reserved pins
Date: Sat,  5 Dec 2026 14:39:13 +0200
Message-ID: <20261205123913.1063058-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since commit a22d2598a563 ("dt-bindings: qcom: lpass-lpi-common: add
reserved GPIOs property") an LPI pin controller can have
gpio-reserved-ranges. On SDM670 phones such as the Pixel 3a these are
the sensor pins, which the firmware protects: reading their registers
hangs the bus and freezes the SoC. gpiolib leaves reserved lines alone,
but the LPI driver still reads them from the GPIO debugfs dump and from
the pinconf-groups debugfs file, and pinmux does not refuse to mux
them.

Do what pinctrl-msm does since commit 691bf5d5a7bf ("pinctrl: qcom:
Don't allow protected pins to be requested") and
commit 27030ff78772 ("pinctrl: qcom: fail to retrieve configuration
from invalid pin groups"): refuse pinmux requests for reserved pins,
fail pinconf reads of them and leave them out of the GPIO debugfs dump.

Tested on the Xiaomi Mi 9 SE (SDM712), which reserves <0 18>, <26 6>:
without this change reading /sys/kernel/debug/gpio freezes the SoC;
with it the dump lists only GPIOs 18-25, and pinconf-groups shows the
reserved groups without configs.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Writing the pinctrl "pinmux-select" debugfs file calls .set_mux without
.request, so it can still mux a reserved group. pinctrl-msm has the same
gap; this patch leaves it alone.

 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index f693e5101a7b..de5bab0d28ec 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -171,7 +171,15 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 	return 0;
 }
 
+static int lpi_gpio_request(struct pinctrl_dev *pctldev, unsigned int offset)
+{
+	struct lpi_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
+
+	return gpiochip_line_is_valid(&pctrl->chip, offset) ? 0 : -EINVAL;
+}
+
 static const struct pinmux_ops lpi_gpio_pinmux_ops = {
+	.request		= lpi_gpio_request,
 	.get_functions_count	= lpi_gpio_get_functions_count,
 	.get_function_name	= lpi_gpio_get_function_name,
 	.get_function_groups	= lpi_gpio_get_function_groups,
@@ -189,6 +197,10 @@ static int lpi_config_get(struct pinctrl_dev *pctldev,
 	int pull;
 	int ret;
 
+	/* Reserved pins may be protected, reading them can hang the bus */
+	if (!gpiochip_line_is_valid(&state->chip, pin))
+		return -EINVAL;
+
 	ret = lpi_gpio_read(state, pin, LPI_GPIO_CFG_REG, &ctl_reg);
 	if (ret)
 		return ret;
@@ -466,6 +478,9 @@ static void lpi_gpio_dbg_show(struct seq_file *s, struct gpio_chip *chip)
 	unsigned int i;
 
 	for (i = 0; i < chip->ngpio; i++, gpio++) {
+		if (!gpiochip_line_is_valid(chip, i))
+			continue;
+
 		lpi_gpio_dbg_show_one(s, NULL, chip, i, gpio);
 		seq_puts(s, "\n");
 	}

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.53.0

