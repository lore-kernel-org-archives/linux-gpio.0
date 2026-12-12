Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112980;
	b=GPhsZETUeRZ9KtW/BSswACieYhkZkXLaR1H7N9d6xFX9YoeimQ2mIpPnwEptgrbV8eKv
	 yzeRS046U0HEaPjxjd5ALTW/vLrkR+3PQB5YxuS8dxEbofUAU2r7raUrIbuZzG9oREQX+
	 MNC5AdAyZuEdApYe8PM1/CaLCESO2IQWwzNgmzCNV+1cgJ3CfN73cqZLi+oexCQFDRQJL
	 +EjqilbVsGtuBZlmQFzNaYzYwZB7npYkWa/ovThZzvfRmZDwAGXGgauxQW0wUEqBWv70j
	 vU74iJRt4R5gdIobUL5lfah2BH8vNWMsHwT1c3Ed5mV5f7427Po5gqvtD5B/wI1Lr0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Piw0p/ilb3PzocBnInxDYYD7ofSvxwoRzpq/apjK8ZM=;
	b=fxQQZHLDfSWkCbww+P4Do/vRrcH5/i/vAWEJpb34tcJba0LAzuQgneSQevC8MI4QWVv9
	 uVoMJhn3UsB2yaIdHfN5NbPrlmpDZQlYXvlNEcn7rl8Cuihv3tY5E26AnMRFylqtWn/9d
	 VzBCdtCL638hA5DBxsa2Lm0UGkW2EMaCxZRLmJdSz84JZHR0hkj6DGbOmrEsSjwK3IS1T
	 V/pDlPPP5cPZG2pYcqo4HXCKANrvX54H7sy7o/h2hqth0im+MCEyoZRTlrsg8IMskOuOq
	 mL3Hsz45PbnJFTUSm1jr2aTf4mZPwOjUFYl89SnR4TdFx/0IvzaBlCkAI17N8X12eIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVrhs51z;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FD2606A33E
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17FD2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVrhs51z
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a32576da88so1207003f8f.3
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 14:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112979; x=1797717779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Piw0p/ilb3PzocBnInxDYYD7ofSvxwoRzpq/apjK8ZM=;
        b=vVrhs51z9XYPMO+KClJN++gll3Mrr/K/o1ZXFAACEypPUBECzynKCescBOn12IGvbb
         cMcap+mSQ3CqmVw2D9S1o+L4QGd471g4qsEmsDUOq7XZMvBOf4Ew6jQXFyEOzd3nHH+Q
         ruvTk+uUpR1+CC9FeltTz9zIs1uypaLeaj7FBfD8RdmeJgYlpk7U4bvnQZ1iAIltjzR6
         2m7ErBb6tXfk4DfLMNOZeewdSMPADFNt2Dw82v1feMZzIUPagJF/iO2dLzINDLuyxIqz
         9tY5sFm9EbRd/LcZuQcmdazTRaE3TQRFIDi8XXypl40Uh2eZ3Bv/CxWmXzvpew5d9I3y
         p0VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112979; x=1797717779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Piw0p/ilb3PzocBnInxDYYD7ofSvxwoRzpq/apjK8ZM=;
        b=M3LZs8V7K4lRCOjNkTox0CuNiKpbSOwP6EBc5q0ovFufFfbVAouFTzZqCZUd0r1i4g
         15YZfKHVpboC2m1v6qxLx1aNzSeaby64hfkwDnByVxcfYK8oBXSnmLlMIYANScceRUQQ
         rjL5Kb9DyRI4dtEs84OCI9MveSy0gpNaKZmzUD8md+7THZHsyeN7DTFg9CDofmXSPjYM
         SDRy/ihNAeAvH++k0fzq45M5/mi162Oyks8zPcWY9zKvVQQ76oLbb1vLxKTbbqbQp8ag
         FU8lMrxamTueKuXmVwvz3GUrXMQd/Mi3fQuSvF8Ff5esQzk3Tq5FfstuTTwNpr/BYEe0
         KV1A==
X-Forwarded-Encrypted: i=1; AL+hErGP9QqiaSQz2mfrJYY1aDcMlbidNQhO4tWn76TB5g+NYsCkCsV9FIW3dN3/rOqtyFenqrcJGPDLohV4@vger.kernel.org
X-Gm-Message-State: AB4q+uG2juQM7XYN/3aepaoAbEkI90eBtPlNGh0DfD54/sk3OkAFM/N2
	75zNzisUq+mqZzaPJ4jvG55onyFihsOM99RUdYQkAFIR682pPP6uTKp1
X-Gm-Gg: AZFdTZeG6aCmkmVtuqGiUQRU0WaDIvYK4rMFFEQ4UGcqm3GiUFrNybSunUWSAb9Qete
	rTJ1BKIMMBJ8vA3UOPOBvvvBGraTF+46N25YOWu8KfzicmT/4ymZgQay1/p/JD0D1bAFan1ES2/
	pl9qvZ7ibNGUU9nYske2GYj+R0BcZX4QlpyPpkEjUc9uPlgTqLiRKzFyvzGu9imx4kaXW3+oVgo
	dQU8TAxlPvi3iuKDGb1EmEWWKKDw4EQCUSbdtcvJdWJz+BQmfjllr9eXKF62QjaqpvR37wQurEg
	F9NkTrEKKcRMPXmvNz9MhCNYgNI/MjJTWgJWT26oguvFSrMdHQ0qlNZeGpT3ZbBa9D3lG4aakUU
	iCE8A6qk6zDCCbR6EuSG2pzQvtDMOLkyigZ96AO+6tUj8vaAWiX2bpMD5WH1TV5vLHhdALw/Bf+
	6ij59NRJ9HunTokwmO7lRbf/3YE7WYF/ki8uLSnUtBpg5KOSDS0tzV1pNO55jpRDu2Ai30g4wR4
	XbCH96apSVp+ZY8Rpmk/3++ApECmGg1EwvGM30PcydFnxM7hdXTQCGkYtgnaJbkjRhkUxgu6bec
	1vC3vJrAbO6cHPXBWOtmnbMKJ2AQChwalnJsvP1D2Ooyb5vAEQHQFInZWOwhDTvxLWubEUI=
X-Received: by 2002:a05:6000:1acb:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4e55ad99808mr3187622f8f.21.1797112978571;
        Sat, 12 Dec 2026 14:02:58 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:58 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>
Subject: [PATCH v5 13/16] HID: ft260: i2c: reject an I2C clock outside the supported range
Date: Sun, 13 Dec 2026 00:02:19 +0200
Message-ID: <20261212220222.26874-14-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

The clock sysfs attribute passes any 16-bit value to the chip. The chip
accepts it, reports it back in the I2C status report that clock_show
reads, and runs the bus at the 100 kHz default. A read of 2048 bytes
takes the same 0.298 s after writing 50, 3500 or 65535 as it does after
writing 100, while 60 and 3400 give 0.387 s and 0.058 s. Userspace has
no way to see that the value was not applied.

Refuse a value outside the 60-3400 kHz range named in the datasheet
section 4.4.16. ft260_uart_change_speed() checks the baud rate against
FT260_UART_CFG_BAUD_MIN and FT260_UART_CFG_BAUD_MAX, but termios has no
error return, so it falls back to 9600. A sysfs store can return an
error, so the clock store refuses the value.

FT260_WORD_ATTR_STORE() takes the parse function as a parameter now, so
a word attribute with no range of its own keeps passing kstrtou16.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 597ab6fe21a5..ab6cf2539ee5 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -85,6 +85,11 @@ MODULE_PARM_DESC(debug, "Toggle FT260 debugging messages");
 
 #define FT260_WR_I2C_DATA_MAX 60
 #define FT260_WR_UART_DATA_MAX 60
+
+/* I2C bus clock range in kHz, see the FT260 datasheet section 4.4.16 */
+#define FT260_I2C_CLOCK_MIN 60
+#define FT260_I2C_CLOCK_MAX 3400
+
 #define FT260_GPIO_0_5_COUNT 6
 #define FT260_GPIO_A_H_COUNT 8
 #define FT260_GPIO_TOTAL (FT260_GPIO_0_5_COUNT + FT260_GPIO_A_H_COUNT)
@@ -1546,6 +1551,25 @@ static void ft260_attr_dummy_func(struct hid_device *hdev, u8 req, u16 value)
 {
 }
 
+/*
+ * The chip takes any 16-bit value and reports it back in the I2C status
+ * report, but runs the bus at the 100 kHz default when the value is
+ * outside the documented range. The report gives no way to tell the two
+ * cases apart, so refuse the value here.
+ */
+static int ft260_i2c_clock_parse(const char *buf, unsigned int base, u16 *clock)
+{
+	int ret = kstrtou16(buf, base, clock);
+
+	if (ret)
+		return ret;
+
+	if (*clock < FT260_I2C_CLOCK_MIN || *clock > FT260_I2C_CLOCK_MAX)
+		return -EINVAL;
+
+	return 0;
+}
+
 #define FT260_ATTR_SHOW(name, reptype, id, type, func)			       \
 	static ssize_t name##_show(struct device *kdev,			       \
 				   struct device_attribute *attr, char *buf)   \
@@ -1603,9 +1627,9 @@ static void ft260_attr_dummy_func(struct hid_device *hdev, u8 req, u16 value)
 		FT260_ATTR_STORE(name, reptype, FT260_SYSTEM_SETTINGS, req,    \
 				 u8, kstrtou8, func, FT260_STORE_NATIVE)
 
-#define FT260_WORD_ATTR_STORE(name, reptype, req, func)			       \
+#define FT260_WORD_ATTR_STORE(name, reptype, req, strtou, func)		       \
 		FT260_ATTR_STORE(name, reptype, FT260_SYSTEM_SETTINGS, req,    \
-				 u16, kstrtou16, func, cpu_to_le16)
+				 u16, strtou, func, cpu_to_le16)
 
 FT260_SSTAT_ATTR_SHOW(chip_mode);
 static DEVICE_ATTR_RO(chip_mode);
@@ -1639,7 +1663,8 @@ static DEVICE_ATTR_RW(clock_ctl);
 
 FT260_I2CST_ATTR_SHOW(clock);
 FT260_WORD_ATTR_STORE(clock, ft260_set_i2c_speed_report,
-		      FT260_SET_I2C_CLOCK_SPEED, ft260_attr_dummy_func);
+		      FT260_SET_I2C_CLOCK_SPEED, ft260_i2c_clock_parse,
+		      ft260_attr_dummy_func);
 static DEVICE_ATTR_RW(clock);
 
 static ssize_t i2c_reset_store(struct device *kdev,
-- 
2.43.0

