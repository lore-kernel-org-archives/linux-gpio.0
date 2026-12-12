Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112982;
	b=scC4bFFHLTGYHHza/jlmmky8AFHdOEu9t/8AdjoRHPlv11Ugv+gzqqcl+EiwAgMuYqsx
	 1vwJaSnlq3akOO8GGEiwzyJd98iHhkQwKxF3NS/EVyFE9DYTZhcE2lRgBgJd61GTfAo35
	 CsUbLdzn76KZYt0Ax/RDwPNR4PjdRfaSTCxEEmTQZ9dhDpR6/JBBozoVWLM1IGBsPP5IK
	 m4g52vEfXPZivWvaDvB3xZEAJ2VRC0FdWMQLDVwvsxkG5mi83iNrPgKWDEF0+TSYZF8dq
	 emSWdxCePVRBAjW/g9bbgePJL5gJwpnVKl2vVY+wj7BgBQhOnS5NEPnjqCJwLnpAv3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
	b=sohNVsN15rLanxE4okd3RrWcSeCMCByK0jtdUDrJ5r6MG03pKri10UDCUbQO7nETet1w
	 xZ8xnn/pcbhmur9GtVtP2ZDb9TvgGdVBpmL9Q5qnREhVCikOrlDLwpl5xLZ1n143BNtj1
	 A2KtGlI78ylwFmA5efmr52H4hL5tXz5oxTuLPYT1V+pAsAHGbwaJxtl5hqiWPf/JOofEv
	 J07SNqUT/+2DBlxmMzpras1zczYPBz6J0J1k38q1dScCE9hog1kTw3XE4vE1BTvPZzK0b
	 GEX+A5xmiWKpRkw38cfyji3Kqwx0E6QoV3R4QQBNw8TJl8xDzpajCmk0Uj/91N/jLag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUu0rdM6;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA32606A6B6
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA32606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUu0rdM6
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1320721f8f.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 14:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112980; x=1797717780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
        b=wUu0rdM6YHf5e5+kSn1TELuVyFyTPFQuVhqyTa0W8WzNG8DjB1ycdZUlxG6LtT7IKg
         MrUYJ/a8YftMr8vQsJ2mX2ERqaDAE50aNMcEKIYi9K9TGkOXfL7L24sacHvYmtGmeq1B
         VS0WOOpJ80J9uAMSZJ7tG4kcRsp0XlvtIw7KZtgp2EGkUPuZ2D0A4RgVR+Ha31QToVUb
         5l6Rr7JVu0k2pt0hS1ob6wE/Lz8FLUq4xdR7gTBpEzztPgS7ZJW97/XCxQ8xJQDzUNzh
         tniG7D06jXHd9HNLuxtgf7g+5/ptTH9neiB9UxOU9Dr/xZ6aaiC7Zk7z4rMieNTq3bYj
         Gz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112980; x=1797717780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
        b=fFvLqDOURabef8Nf5sOxqJ/4mjApdYT4sJF3xqeJVexopKSrDogkqg2MhHv8XVN/jV
         qIVq5ECYXFMG4uPCWtgZdalZpiWB4fpo2bkXeQ5z3V6qrTgIo/cR6WVAzVo6KzMOpsoB
         eDMwGHmy7zPicNKjidGSk3l/fylhmCNsUNzXO4f01VxIpsjp2NeTu2n57fvf9XoX5RCo
         24kdAMohdhX/S7oxnclZHlH+R31mdSXH+rjyDkR2WGTZonBNBU1wgdrVKJTgbESxqyLy
         ZSPZeDLTHjJJhNz+QoWe75uMM6OYva5LpAYEn7ZT8nB5dzkmZT3oNpto8H0e/pQdJf2b
         M4cQ==
X-Forwarded-Encrypted: i=1; AL+hErH+30hISXhba2xzYOShcXRCeGCVA2EhX+NTAt5kBkLn+poY7T7H3r/eV4zT0103r4adNoe7bft8nDCO@vger.kernel.org
X-Gm-Message-State: AB4q+uEI5rsB6NdQV9R4KA+hK43nBgBt8SHtlM0hyS6M8Fiwz1IBgaxX
	jaSGPAfYTyCZhpKluZ0SmbkKf7fbcrK29yNzmVWb4u0j7tL3UdOBpxJP
X-Gm-Gg: AZFdTZf/NNVuN/XjHsRf2s//lcsWBjAUK7EmfT9QmWDE+M8ra7s6biWe7bFaS/XWBSM
	R/r+LDtilnyIh6/YxizH5tc40z/PwAnd9sH1hZKVBGd0APps3XoUbRMpVLIrL+vPTWF7vwpfFQU
	XKh2uQZF/Zc9sd4XZeXSmnH4oxUFBEMMafXZcJ4INnxYvTpYNudryHcMD4FBhWGdpcu+XA2vtSO
	dRixWXn1TL5MqPnzYWEJYAi7OfrMncTNfqmuDNrRpCJf5QwPQcDYHS34VKGuaCPxxtZGMt3m6+q
	8y8I6CVxgWjMFSP6o6JXputpQIEpytwYJ8suidCtcWXGdq/MWe5VlLO0e+wHgowQE/3wm8NykJN
	R1SQNVtSCrxxP3khEH2GTKyGZiX6p3pU4TTljJDotJ6SVTXBndL3sfE7Uz/Cq22Fg00Qxl2uHrw
	68CMkH2N9/6jg+DF4pJzCQ7+jR0cksVxrtYkAVsy6oYl+8BAPATsI7oKNYk7BdRrZToWk+2u7sT
	jUpX0YfTj5or/Y212L5s7sncGzTvAXEdaazI47afKdTER5GcCeFwZ4KHAohfuYHKqN4WDtCkNMO
	tuAgxMtRFisD9Qjt6t3XQNJoQtVuNSCC4Tkxh4h/Mnx9IY/0Iw==
X-Received: by 2002:a05:6000:2484:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e55823f46cmr3213959f8f.29.1797112980509;
        Sat, 12 Dec 2026 14:03:00 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:03:00 -0800 (PST)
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
Subject: [PATCH v5 14/16] HID: ft260: i2c: fix i2c_reset sysfs store return value
Date: Sun, 13 Dec 2026 00:02:20 +0200
Message-ID: <20261212220222.26874-15-michael.zaidman@gmail.com>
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

A sysfs store must return the number of bytes it consumed. kernfs
hands that value straight to write(2). i2c_reset_store() returns
whatever ft260_i2c_reset() returns, which is the length of the
feature report it sent, 2, not 0. The "return count" below it never
runs, so every write to i2c_reset returns 2 whatever its size.

A write of two bytes is right by coincidence, because the report is
two bytes long. A caller that leaves out the newline, as C and Python
code usually does, writes one byte and gets 2 back, which is more
than it asked for:

  echo -n 1 > i2c_reset   1 byte, write() returns 2, bash ignores it
  printf 1  > i2c_reset   1 byte, dash reports an I/O error
  echo 1    > i2c_reset   2 bytes, correct by coincidence

Return 0 from ft260_i2c_reset() on success. The value is discarded by
its other callers, ft260_hid_output_report_check_status(),
ft260_i2c_probe() and ft260_i2c_abort(), whose own four callers
discard it as well.

Fixes: 6a82582d9fa4 ("HID: ft260: add usb hid to i2c host bridge driver")
Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index ab6cf2539ee5..67b56e7c1273 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -595,7 +595,7 @@ static int ft260_i2c_reset(struct hid_device *hdev)
 	}
 
 	ft260_dbg("done\n");
-	return ret;
+	return 0;
 }
 
 static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
-- 
2.43.0

