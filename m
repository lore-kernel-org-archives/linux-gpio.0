Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112966;
	b=OsxgifVwKsOaoi/fQ929QTxFPFTNupK3GICcP3r4/tMhehvAcQLtp7Rp8gt0ItVbsyKZ
	 DSjkrxrlgmXgPJaXZsUOKpJytJYlucJwhrjBdzsb/DjoOTLcB7HzeSc6MB1qpOCESKpiF
	 dMu3rM4N7igPiS+oiFnIgCwqOY9ryHpgdvIf5xAJdmSZtBmwaNRHFfaHBYJ9UgJqTKpCB
	 iwnvj0trq9TiAf/yWKbIMAMzZQv4GXcgnV7GFtEH0Rlh50/G1wVD5m2zsXfF0Dcl7e+OE
	 z1rv1+sqxfwEwh4NYszcP/f2H2cELFfcL+KFgOgUnPTkEPCMF2NV3km08FSI9E4L97w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TpOh71P0sxxJNqrjnLpJimffUZs+xVs2bpFELXEcYTY=;
	b=jXQRkLakB4akDQA2e85mA+9WMWX6jrnNQTXrSguHuvmhNI0S6wm2ZP4/MczMdkE66BJk
	 /aaimlkh+5SeazV4TmriNteAAeHpBpqil4KN1kAq0O+p7x+3yFTosqPHkDDnsszq/WQH8
	 AQ5RFvojfx8bslimeun8BywpZAUxeAr8xGIS+YZTfXgRIAtvQgKqIPBWWxupMHivp5RFI
	 /uZ26BKg1AwvAj7rM+aP46yagYljrzeDKmjdqweTOvYlrYFP9XRjkKcYxF/y5EHOnzV8F
	 O67nMSQYIaqoz+2N+n7IQxovA6YzX29f/0e6k/VABSPrLUh1SquXovP575KkTTSiMYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6t5pSLr;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D217606A6BD
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D217606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6t5pSLr
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e3b22e971so897294f8f.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 14:02:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112965; x=1797717765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TpOh71P0sxxJNqrjnLpJimffUZs+xVs2bpFELXEcYTY=;
        b=Y6t5pSLrgEheccOjrqWYjW6sQYT5+GB/qU8efH/anrKfd8D7QyloOn+e3BVXFCWpjy
         21JZRDJFfKUUjo5sevI2mYJPI+bXQ/IdVSkfbVZ45+b83RR5fHJnnwddc/yoWaS6nMiq
         xreIYPN5AwRJNt08QhTyQLSt7bX9CU4x+cGWuc7uk57mbosexnpNa7qy+r+SrTyObidi
         8k6JgToxFqUzdZtmx1noGNptt5YbTtsUGeq2JR6Kv64Cl08hhovKY7UWJDCMCOVsIduS
         /j2Q+Rwq2NLBmIQ1aXX5W++JPlupGNVEu4c3JFmSfquiMyIpW2cZEBDy3Q6CGJ1cFxJB
         3+fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112965; x=1797717765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TpOh71P0sxxJNqrjnLpJimffUZs+xVs2bpFELXEcYTY=;
        b=S6y/MR4vDSIyyRDl3Jc8kC8zHyURHdl/dKm8HtCGst0GLVn7DBJsrg46aurbGszyt1
         4tZEJLsO06z/IN3fkTTfmPwpBJZ6RX8fVYk3HfgHtlFCIK7nPLq5BAT/hIa8cxLin/Hi
         UwPoRI91EPVQdrljayZ2gk1rl94t2mjbAYwQysQPD4mb5uJv6ZcgduMxX0cJN1Qor3BC
         PRAHiT4UdxYHeHAwtQBVyXlYAOcBp4J/SmPeVmrjejZcZU33fYY9xUizmLiGSELNggGj
         PhP5B6ePh42t83oxq0X5cYUVoKyUHtyH2MrtJ8W+JsFAHKpXXCNDm/pA1IRUFLoCngLp
         CWog==
X-Forwarded-Encrypted: i=1; AL+hErGRF3egd2/7Xs7wrNzQGzrYCePHq8P20s6AnNofxaLfKyzZ9CCPjNoXUxkDYlOF5L+fAuxSqs7uVsAi@vger.kernel.org
X-Gm-Message-State: AB4q+uEmXgmPftkPtOiI48WA0Q7DnWBG7LcSErHpCWFC58K0NrZlWPSl
	Cq6A0pfyJcSH4t2uLS/1MPb0NbK4eL3gwIZTDZA2cRq1zzJ0IoOhxzgf
X-Gm-Gg: AZFdTZe/uLMFoCWMvpIWfeY8gjv9WcfH8LrNJY0mWEUn0MNM7OI1Lh2a9zlsmniPEm5
	YTrbbJ03SZTy2TMxKhT/YBhJemcgTNLntKdccs4Pqx8guXrsVTxaxTgfDLjJsxGeCVwlS0gwtsG
	gV1rhP1hM6NbyKXZ40RjhWG807gBjZ+RmdySX7ybLTB2JpGoZPda56eJxW3KztvZMzCSs/3h4b0
	6cbS23wL8ZQOjqv5E34KMM8vwj7AyZhHgBz0QkDgQGLF2+EzlpTnfcbtbcFVfZTAiQyTgGtpC4l
	D/+IXgS20g8AtqVFpPGuORe988Bc9H2U0wPL0HAeHdadp5jonGtRkEqyY0DAl2ACPUcok56bcaV
	iVYO2jpBT6JSy5WBDH0q06UNDWGs5hKaACPYQ/te7+Tk8m1RwdfTUnrZ5lH4DLhOBIGuNFtJsGm
	s58Utj7GyOi0DaDtEwK52KcHmGyLur87yensX/qM0/14wKqwOx8m8krAlJ05iwlcls/vru/xl6D
	0SEvvIhwz3awS+2Pg16rW7X6ZWDfs4NXn7i7AiCsBf8hLRiK1byOG6vuW6I6FeFat/hr8UHNbiX
	JuzhQZNVOEF2do4AZ6gPOtju7IKB0IFSZghubKlnWeXJ+LR/0YYQxi0KUaspnnrIcVO7bx0=
X-Received: by 2002:a05:6000:45c7:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4e4e7428e1bmr3315121f8f.29.1797112964599;
        Sat, 12 Dec 2026 14:02:44 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:44 -0800 (PST)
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
Subject: [PATCH v5 06/16] HID: ft260: i2c: reduce bus errors and transfer traces print severity
Date: Sun, 13 Dec 2026 00:02:12 +0200
Message-ID: <20261212220222.26874-7-michael.zaidman@gmail.com>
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

The driver logged errors when the FT260 reported an I2C bus error or
when ft260_i2c_write / ft260_smbus_write failed after such a status.
That was meant to flag unexpected failures, but bus scans (i2cdetect,
HWMON discovery, transceiver monitoring, and similar) hit missing
devices routinely and should not fill dmesg with lines such as:

  ft260 0003:0403:6030.0001: ft260_i2c_write: failed with -5

Keep returning -EIO, but print those via ft260_dbg. Still use hid_err in
ft260_hid_output_report_check_status for actual HID/USB transport
failures, which are genuine errors. Its text becomes "failed with %d",
the same as in the write paths.

ft260_i2c_write_read() printed the read offset and the lengths of each
write-read transfer with pr_info(). Print this trace via ft260_dbg too.

Drop the extra __func__ from the new ft260_dbg calls; the helper
already prints the function name.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fix for the issue reported by Sashiko: the write-path messages
printed the function name twice, because ft260_dbg() already prints it.

v5:
The pr_info() to ft260_dbg() change of the transfer trace in
ft260_i2c_write_read() moved here from patch 1 (suggested by Jiri
Slaby). The transport error in ft260_hid_output_report_check_status()
keeps hid_err(); its text becomes "failed with %d". The subject names
the trace too, because the trace is not a bus error.
---
 drivers/hid/hid-ft260.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 3faf2ce7f681..7c3245a76b89 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -555,7 +555,7 @@ static int ft260_xfer_status(struct ft260_device *dev, u8 bus_busy)
 	 * to 1, bit 1 is also set to 1.
 	 */
 	if (report.bus_status & FT260_I2C_STATUS_ERROR) {
-		hid_err(hdev, "i2c bus error: %#02x\n", report.bus_status);
+		ft260_dbg("i2c bus error: %#02x\n", report.bus_status);
 		return -EIO;
 	}
 
@@ -589,8 +589,7 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 
 	ret = ft260_hid_output_report(hdev, data, len);
 	if (ret < 0) {
-		hid_err(hdev, "%s: failed to start transfer, ret %d\n",
-			__func__, ret);
+		hid_err(hdev, "%s: failed with %d\n", __func__, ret);
 		ft260_i2c_reset(hdev);
 		return ret;
 	}
@@ -630,7 +629,6 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			   int len, u8 flag)
 {
 	int ret, wr_len, idx = 0;
-	struct hid_device *hdev = dev->hdev;
 	struct ft260_i2c_write_request_report *rep =
 		(struct ft260_i2c_write_request_report *)dev->i2c_wr_buf;
 
@@ -661,7 +659,7 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 		ret = ft260_hid_output_report_check_status(dev, (u8 *)rep,
 							   wr_len + 4);
 		if (ret < 0) {
-			hid_err(hdev, "%s: failed with %d\n", __func__, ret);
+			ft260_dbg("failed with %d\n", ret);
 			return ret;
 		}
 
@@ -677,7 +675,7 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 			     u8 *data, u8 data_len, u8 flag)
 {
-	int ret = 0;
+	int ret;
 	int len = 4;
 
 	struct ft260_i2c_write_request_report *rep =
@@ -702,7 +700,7 @@ static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 
 	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len);
 	if (ret < 0)
-		hid_err(dev->hdev, "%s: failed with %d\n", __func__, ret);
+		ft260_dbg("failed with %d\n", ret);
 
 	return ret;
 }
@@ -823,8 +821,7 @@ static int ft260_i2c_write_read(struct ft260_device *dev, struct i2c_msg *msgs)
 		else
 			read_off = *msgs[0].buf;
 
-		pr_info("%s: off %#x rlen %d wlen %d\n", __func__,
-			read_off, rd_len, wr_len);
+		ft260_dbg("off %#x rlen %d wlen %d\n", read_off, rd_len, wr_len);
 	}
 
 	ret = ft260_i2c_write(dev, addr, msgs[0].buf, wr_len,
-- 
2.43.0

