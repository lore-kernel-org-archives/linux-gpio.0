Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112962;
	b=2suAXl5HY88IV5UUztM4qDb8S6xeUPEdtajnRxYwuMZvezpI4nqfy+3qBogX1OePD1rA
	 frlw5p4G1LCNLkvIiRxi1/D+CVMNEG1SsVxODkrM1D15Lnnkq5QCSG1loLKLWuGWz6d1E
	 8IKIIHk9HgCbHGrcCLBT7/r5cu20/GQwY6ICIW3nDQvpXE8PKnFoBroX6RavMSbN7FART
	 vEdvdkw4xwpSr2hmZZcBZ2NuW/0NakF0kD+ylk8eGiQuBkh4C9Vpkh4FzPgZ9pL9VkROz
	 Ows1rBhmkNTGaYeruHWxnbxkmzywusBzLsazG0c7PpL59kba487k+Cmg7fzPo70YLVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
	b=uf4IJFxlwWbatzMegNkEAOiedCLAs9NF1TRi6e8MtWCEH2Su3DfuWSJeNr+sqX0byPFv
	 JvwoWkIcdQL/ZyP5+sQpHCtQBZp7Sa/hk2m4hYzQZ7YoaC4XLcIeXAVozG1gpuhZc4FIz
	 J2iPe+C10xejyPoaM+g/AUJsBziqeWdNqXWHFiMTi+f16dCglTrQtKRije2OCVqgDLddA
	 oLQO3edojiz17JEX6pycsG+PHYybCmMsdnRMMVbfrsyrFt8h9eImjGlQ/NZx5qwNpzdH8
	 XkEG+e8JfOUYHBzc7hzOcv93iu/Js7tNLUiM841B52IfPrrEt2SYv1ahYj9VuiHSJ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UgVaUI/p";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5191A606A697
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5191A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgVaUI/p
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so21707395e9.1
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 14:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112961; x=1797717761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
        b=UgVaUI/p+kOJiTl3xUNFLWszrvaYp8PwXYkEVECazroG3mvBAc8+7bgF7qS1wdRkD5
         3+mSocauMVu5c/cT+eT0A/23q4pKOv1UIo42K5crDto1UipD0wmhouJrxbOjE1Z9ZqjR
         YfOj0tY6yQ6yQuF+j2xOmbQv3wJgxexIYfURkuU81JNWB016e8ASOWDCWlarOWypTMv5
         1/vD4Wqa1Sp67er6ZN/SednqYPkEbPzNEzRjM+ly0AZylhP+lI04tY4NkYUG+bD/mVgb
         EiKKL4yly70QDeiLdjF8Skuttv7Lk6CFCrql/usnM93a/kPLONKIKm1XGqzGtngKl1YH
         Ngzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112961; x=1797717761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
        b=wM5oOZvdhA687O7OMpc45/m/MPoBWhuuJWrI0Gv61OJyrLm3HOtz/jVh1udKlPNj8w
         E6Awn+/Lu9N51esAs8rBW4keVQy5+5n3MlnV8WlK1Nic1j/oe+3aaNhUrWSZNbZV/iIg
         VAKo7G0iq5JosLtZRr5BxYgXUKcevbuGqw+1m6jCtKHvY938oBfahNc/u6Pf8SXluDk9
         JuCx/4AhqUfxzaekFUe9+mRhaswARf4BCXzz/XI+5IJDRGIxgWMN910ZlElbamiIxjyN
         B44db4YsHgWURpZUv2MpnDHrHyfx9WMOpBtP125XNgfsDFaYvAFT3px/Nw4ytUCDf2XR
         b/pQ==
X-Forwarded-Encrypted: i=1; AL+hErGfRxGZyycMSxp5pRetIeDHlwtKi4kSoEtN1BP1HWvzmS7Fi4PX342gjml9YB9xSTnvFWc+qO4V70KW@vger.kernel.org
X-Gm-Message-State: APuU4Z82yVc6hav66ACjfXNw289Kxk79ZgaNRkxPFpN0Uz6mAMXYaYWa
	jNpj8KznI4yCgzk3nPE3BHbYKTJ4lZLCeg5doCjqfRkQ43cwCir6JBhp
X-Gm-Gg: AZFdTZeHw3HUkRaYyBbcdUgetyf6d8bX9juOiWtvpwI8gjEw2OQa3ZZOCQjqVarBEWb
	cA8by9iEIDVyyyqXldI2RFOCKfVAB9Nkn2AzzojU88TtOAqLHNb2/kOGs5uXnnRAn1pEI0eo1pY
	MaSM1p5UyMJCe6s4yg9BkqQS1dtGV7VdEHCqHBya9wBM87J/l6HKOQLRhc+9s6JuomhLbsr2crv
	aYCdK7HGlJpFKHqRrt+7pc1TJRy+wdIWTDQnZiYFi/BzFkC59wtMrQy9NSGHA9Y3QNNoeokc0bY
	TP+iwXtzqP0SpHQ//osVxey7TwBDDpzb+sAkym5PRuwEdJOE+xSutFwr6SiNbPlO7Z4OGp6U5ov
	4StK7qjxTTPMvVaIQLBZOzNmLk2Fe8oQCTzPEz7er1CbWOPwp3tA5kYTNjTh7NaH5IRF2tJQv8+
	B2pm6EYA/ieGrv+IgpdcHTWGCfGdF+2UEPhRV6QOKlNiX/OZR+KtvO0NgGJsTd1qbUE2XMPanD0
	T0eet4ZArUkZgxl/Nlz9UQg78f3+DsT29ZSMLnLzNQNRcIo7ldP6Ov1BjpRO154pGdoQfk1d8DF
	cqEqX49JRrcIzAsqMfAkUtflsD34ws3sbsD8c+omtCwOXAoMsg==
X-Received: by 2002:a05:600c:474f:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bc368b5f11mr40086195e9.25.1797112960613;
        Sat, 12 Dec 2026 14:02:40 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:40 -0800 (PST)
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
Subject: [PATCH v5 04/16] HID: ft260: i2c: reduce driver module loading time
Date: Sun, 13 Dec 2026 00:02:10 +0200
Message-ID: <20261212220222.26874-5-michael.zaidman@gmail.com>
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

The HWMON class I2C client drivers register the address range to scan
during the I2C master module probing. For example, the lm75 module
registers eight bus addresses scanned during the ft260 module loading.

In the case of ft260, the bus is scanned by ft260_i2c_read, but due to
an excessive read completion timeout, it took about 40 seconds for the
ft260 driver to scan the lm75 address range before exiting the probe
function.

Adjust the i2c_read timeout so it depends on the amount of data to
read, reducing the lm75 address range scan time to about 200ms.

The 25 ms per-report budget was checked on a UMFT260EV1A with a 24LC512
EEPROM by shrinking the timeout until reads began to fail: a 60-byte
read still completes at 9 ms and times out at 7 ms, against 5.4 ms of
wire time at 100 kHz, so the fixed USB, HID and scheduling overhead
costs a few milliseconds. At the chip's slowest 60 kHz clock that chunk
needs about 9 ms on the wire and a 180-byte chunk about 27 ms. Scale
the wait by 25 ms per 60-byte HID payload so a last chunk of 61..180
bytes gets 50..75 ms, not the single-report 25 ms budget.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fix for the issue reported by Sashiko: the timeout of the last I2C
read chunk is computed from rd_len, so a chunk of 61..180 bytes gets
50..75 ms, not 25 ms.
---
 drivers/hid/hid-ft260.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 0ee56a9605d9..b12ddf4f82bd 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -19,6 +19,7 @@
 #include <linux/i2c.h>
 #include <linux/jiffies.h>
 #include <linux/kfifo.h>
+#include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -65,14 +66,20 @@ MODULE_PARM_DESC(debug, "Toggle FT260 debugging messages");
  * The ft260 input report format defines 62 bytes for the data payload, but
  * when requested 62 bytes, the controller returns 60 and 2 in separate input
  * reports. To achieve better performance with the multi-report read data
- * transfers, we set the maximum read payload length to a multiple of 60.
+ * transfers, we set the maximum read payload length to a multiple of
+ * FT260_RD_ONE_REPORT_MAX.
  * With a 100 kHz I2C clock, one 240 bytes read takes about 1/27 second,
  * which is excessive; On the other hand, some higher layer drivers like at24
  * or optoe limit the i2c reads to 128 bytes. To not block other drivers out
  * of I2C for potentially troublesome amounts of time, we select the maximum
  * read payload length to be 180 bytes.
  */
+#define FT260_RD_ONE_REPORT_MAX 60
 #define FT260_RD_DATA_MAX 180
+
+/* Time in ms to wait for a single HID input report at ONE_REPORT_MAX */
+#define FT260_RD_ONE_REPORT_TO 25
+
 #define FT260_WR_I2C_DATA_MAX 60
 #define FT260_WR_UART_DATA_MAX 60
 #define FT260_GPIO_0_5_COUNT 6
@@ -704,8 +711,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 			  u16 len, u8 flag)
 {
 	u16 rd_len;
-	u16 rd_data_max = 60;
-	int timeout, ret = 0;
+	u16 rd_data_max = FT260_RD_ONE_REPORT_MAX;
+	int timeout, timeout_jiffies, ret = 0;
 	struct ft260_i2c_read_request_report rep;
 	struct hid_device *hdev = dev->hdev;
 	unsigned long irqflags;
@@ -730,6 +737,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 		} else {
 			rd_len = rd_data_max;
 		}
+		timeout = FT260_RD_ONE_REPORT_TO *
+			  DIV_ROUND_UP(rd_len, FT260_RD_ONE_REPORT_MAX);
 		rd_data_max = FT260_RD_DATA_MAX;
 
 		rep.report = FT260_I2C_READ_REQ;
@@ -754,8 +763,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 			goto ft260_i2c_read_exit;
 		}
 
-		timeout = msecs_to_jiffies(5000);
-		if (!wait_for_completion_timeout(&dev->wait, timeout)) {
+		timeout_jiffies = msecs_to_jiffies(timeout);
+		if (!wait_for_completion_timeout(&dev->wait, timeout_jiffies)) {
 			ret = -ETIMEDOUT;
 			ft260_i2c_reset(hdev);
 			goto ft260_i2c_read_exit;
-- 
2.43.0

