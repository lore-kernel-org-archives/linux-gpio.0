Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112978;
	b=WHJJGnE3gv2nA8WVkJH/71KQ+BbTuY9V5YjfsY2CsAFYXB/5tJPdsLPe5C+bkZo2lZCp
	 MeCOYRiALCgyO1IiD7rW47eoFd3+xMlPl2XsA9DoxwoTc34rtkRaMC3UOyn5OKUIPkmyz
	 Yeh/pgiBhhzuLoYZdRg85w9O/Ny+k/3JHtEOnYWQddGGNpfYwfzteF0/+cGHizL5+Yrk2
	 gDVjRqMUuHOqT9PXulZpw0Cri5WsXX0IYJ9ogMrKl+cxJziaCClGToLSlO68CdT0PrwkN
	 7cxgH7EL/waXT7eaMR+V4CMl6GMTgBT8RYU5nDH2VCfWohQmFuNYivAo+DHQ8yMJgvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XmYJs9VaGyUPr63ClYrEYz0Qkrr7995HZIJGA85fBfE=;
	b=F/m/ewzupqTtkDwQhePYv3Yakb7y+ErYtLDYa38kXayI+XtrwuHyMXTBgNp3TtD+5Hr5
	 BY4dcQvJm2G7yeXiwDZQKCCFON80PFkriCqQy+72AHPkCsJjo0YoJ4vsmTYteiNcqEnTZ
	 qxYaeGYQBzQGqmZyw9t2aMEi34yNMgRykXuyh6UNyRNamI1kyT2+L52AjNxtT0+L6OnPy
	 FZXRzfq6N80CEvB444lNzBRSSfbIC3DHx4aVo5EjZjvAro6K93zgQhPYKun/OSF7PCR2a
	 OHYTe+LKRvwTfsb35w/mVw1JU1jPpfqnM74gO/bC+2e3VgksyzxVhzT92shU+J5LVFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0ejEXZa;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267DE60A2600
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 267DE60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0ejEXZa
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so1241018f8f.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 14:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112977; x=1797717777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmYJs9VaGyUPr63ClYrEYz0Qkrr7995HZIJGA85fBfE=;
        b=c0ejEXZagHVlRA/J2hl4hzwh+hIP0vNqytJKqpQhu32JTjAjMu0ErcrMs4DDs2OdyG
         rhaFiwYxA3zJFzrGyu/F1dVRQnOIuV/n5i66vhWWTx/s1wua3mQbRAFtciRrC3pdJcpL
         ss3/SV08jk9WXVvI4fX7iVnUZHn6fr2+G4RG49sUMeHl+9WIqHCh2uzLhahsqKM3bdA8
         +VbZ5WZH9vQb8ixmx+kiB8lzdcBxrspaLyWlHqcGmun0H02XF7zZfLHt3noYUkgiPNOs
         msfju73aJcdYq5awls4MIntTdOrA63NynQshuEm4wOHmyaSEjaMLo0BvsPfdj/dgQbPo
         YWUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112977; x=1797717777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmYJs9VaGyUPr63ClYrEYz0Qkrr7995HZIJGA85fBfE=;
        b=ECX1t3EMQm4Tyde0CVXh1xw75CmuSrAN6+rliwVBNofDTEpY546XONtwVRFuOziScp
         7/n6UfvwMXJ1bpJlmE5A1kGkqno736f5UStlLA7PoWSpUVAVsJpwtpgQ5RmsHwIQtRc+
         wp3qMq2yaalj7JIwSYweYM111jpoEkEHWVK3ACwsn2EMwdQg2daPtMzlCp+yQybg8MmN
         8gRlSckpmirq6CwZelx9v+/HoYbCdJP669kAZYPTNaCypk7vS2QS2IsFgl/62yQvjw3a
         xLAXLSGUh1tFe3gp3FseIm+b6OWD+1B5n1R+UHnKC0iSFdFx9FqY/kldQ27svM256SDD
         aDWg==
X-Forwarded-Encrypted: i=1; AL+hErFt4HAFQ5IzGk8288RwUwRjhk7O6ReAJbloZr60B6WQvHnEDutQM0PnXrJGCmCGV2x+d31dNrbdX3BC@vger.kernel.org
X-Gm-Message-State: AB4q+uHqZ5xMK534NhT31In33QtbEj10QsNIK7cXpa1FhQnbfWqdNn5s
	pcVujlmUGuvLQBKPT1cR9MPtmAFhwXUtRO4QWzrzxAjn0AMhoFZT5l9m
X-Gm-Gg: AZFdTZeJudH4eWmwbdsUVCswJqsnY7St1WiokADdxb30JsmqlFnKeYVmtPFyXUpsjcv
	cLJr7/4xK992KsOOXYMZeyUQhu5X7uiwiWXhr0tBpY7ykvXwQWCKTbL/NrG3Nb/ikIIRcVtjJUQ
	mFVLo5wGVtCLWIgIFp6yhOB3518A+wvMGCp+q2TnvvrjvrJJ7yU43EsdO1FsXKrrD83tGn/Hq/j
	QlT5oqGOZyPp/knnpNOVC9+ZBahO6uYDMDKsq0IYE5zwX8H56PbqF67OpqqepSa0xYxOC/zm+Q3
	34vominSjlOXewhjmF6d5+8fRHDAd2YzMr0mJJoiw4WdI7bG2CIE8NJqgdd3M2ofkqdTHNrvCo7
	pn7X0KJy2rgl2Tw3Vw+oh8zf1HXtYm6EvXtoUi7/GBxvlyhmiN3S75JvC4d2AsS2BkvM/eowGAM
	a50UITaFpyE/qYd6LtTf08zl4bCXnbwKgkpxLYpWz8PFH3Onv+qhpv36RiTp4gyhXGEfpQxwdvk
	/THfI6gjTJCbMnvIKGpgfJmXMSyZvyaiip0fpcwXkIVYmzXNTIWnNtUl9Q+URT4XIgf1041soJd
	bFi948JxViPSmWpKnT0Ssv4cOflPuvroiQn4ffUe8EBN2ZwTyg==
X-Received: by 2002:a05:6000:2407:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4e4e25a8dd2mr6097637f8f.5.1797112976567;
        Sat, 12 Dec 2026 14:02:56 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:56 -0800 (PST)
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
Subject: [PATCH v5 12/16] HID: ft260: i2c: abort in-flight transfers with STOP before reset
Date: Sun, 13 Dec 2026 00:02:18 +0200
Message-ID: <20261212220222.26874-13-michael.zaidman@gmail.com>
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

A transfer that ends without STOP leaves the FT260 I2C controller
with BUS_BUSY set. I2C reset (AN_394 section 4.4.15) restarts the
master but, with the driver still bound, status stays 0x60
(CTRL_IDLE | BUS_BUSY) even when SCL and SDA are pulled up. The
next START then fails with 0x72 (arbitration lost + error) and
further resets do not recover; only a USB replug did.

Add ft260_i2c_abort(): a STOP-only write (flag 0x04, zero payload)
then FT260_SET_I2C_RESET. Use it wherever the host tears down an
open transaction:

  - read wait timeout
  - read status check failure after the HID report arrived
  - write status poll failure after the report was sent
  - SMBus block read with an invalid count (count phase has no STOP)

Leave ft260_i2c_reset() alone for HID output failure (the request
may never have reached the controller), sysfs i2c_reset, and probe.

Tested on a UMFT260EV1A with a 24LC512 at 0x51. Five 1 ms read
timeouts each followed by STOP+reset left bus_status 0x20; raising
the timeout to 25 ms on the same loaded module then read 16 bytes
successfully.

This matters more with the 25/75 ms completion timeout from
"HID: ft260: i2c: reduce driver module loading time", which makes
read timeouts more likely than mainline's 5000 ms wait.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 43 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 36 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 8a623efee649..597ab6fe21a5 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -593,6 +593,33 @@ static int ft260_i2c_reset(struct hid_device *hdev)
 	return ret;
 }
 
+static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
+				   size_t len);
+
+/*
+ * STOP with no START and no payload. Used by ft260_i2c_abort() when
+ * tearing down an in-flight transfer: I2C reset alone can leave
+ * BUS_BUSY set even when SCL/SDA are idle, and the next START then
+ * fails with arbitration lost.
+ */
+static int ft260_i2c_stop(struct hid_device *hdev, u8 addr)
+{
+	u8 buf[4] = {
+		FT260_I2C_REPORT_MIN,
+		addr,
+		FT260_FLAG_STOP,
+		0,
+	};
+
+	return ft260_hid_output_report(hdev, buf, sizeof(buf));
+}
+
+static int ft260_i2c_abort(struct hid_device *hdev, u8 addr)
+{
+	ft260_i2c_stop(hdev, addr);
+	return ft260_i2c_reset(hdev);
+}
+
 static int ft260_xfer_status(struct ft260_device *dev, u8 bus_busy)
 {
 	struct hid_device *hdev = dev->hdev;
@@ -662,7 +689,8 @@ static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
 }
 
 static int ft260_hid_output_report_check_status(struct ft260_device *dev,
-						u8 *data, int len, u8 bus_busy)
+						u8 *data, int len, u8 addr,
+						u8 bus_busy)
 {
 	int ret, usec, try = 100;
 	struct hid_device *hdev = dev->hdev;
@@ -691,7 +719,7 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 	if (ret == 0)
 		return 0;
 
-	ft260_i2c_reset(hdev);
+	ft260_i2c_abort(hdev, addr);
 	return -EIO;
 }
 
@@ -730,7 +758,8 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			  rep->flag, data[0]);
 
 		ret = ft260_hid_output_report_check_status(dev, (u8 *)rep,
-							   wr_len + 4, bus_busy);
+							   wr_len + 4, addr,
+							   bus_busy);
 		if (ret < 0) {
 			ft260_dbg("failed with %d\n", ret);
 			return ret;
@@ -771,7 +800,7 @@ static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 	ft260_dbg("rep %#02x addr %#02x cmd %#02x datlen %d replen %d\n",
 		  rep->report, addr, cmd, rep->length, len);
 
-	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len,
+	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len, addr,
 						   (flag & FT260_FLAG_STOP) ?
 						   FT260_I2C_STATUS_BUS_BUSY : 0);
 	if (ret < 0)
@@ -839,7 +868,7 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 		timeout_jiffies = msecs_to_jiffies(timeout);
 		if (!wait_for_completion_timeout(&dev->wait, timeout_jiffies)) {
 			ret = -ETIMEDOUT;
-			ft260_i2c_reset(hdev);
+			ft260_i2c_abort(hdev, addr);
 			goto ft260_i2c_read_exit;
 		}
 
@@ -853,7 +882,7 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 		ret = ft260_xfer_status(dev, bus_busy);
 		if (ret < 0) {
 			ret = -EIO;
-			ft260_i2c_reset(hdev);
+			ft260_i2c_abort(hdev, addr);
 			goto ft260_i2c_read_exit;
 		}
 
@@ -1037,7 +1066,7 @@ static int ft260_smbus_xfer(struct i2c_adapter *adapter, u16 addr, u16 flags,
 				hid_warn(hdev,
 					 "smbus block read: invalid count %u from slave 0x%02x\n",
 					 count, addr);
-				ft260_i2c_reset(hdev);
+				ft260_i2c_abort(hdev, addr);
 				ret = -EPROTO;
 				goto smbus_exit;
 			}
-- 
2.43.0

