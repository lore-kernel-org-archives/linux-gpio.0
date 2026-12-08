Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695265;
	b=KWA3RG7i2kpMc75wIv9HJCB8P80pOf2cbegC88Gt6oLxk0+yTVe/Ygmi4qASGJfguuoX
	 77xdk+ASyi6UTWfRZAeMdSc3YhITyAx4Q5dzLM8+UB3atmWy+5IqXO5+GM39fSHcIFfoV
	 KknT2tCxrTb+jqeZO/Hyr6XhI7vgzi1qZnWUMDWplmeRiyb4g5xw6bxuNpst1rMfUB/D9
	 47FPrzDTQmIOtg1qnf19pCTumDuSoXSgJXe3e/UXurdT///SMnVCVQeL4TLPenfculJvN
	 5Nyq4iWzNT9jSqwJZNvuwmxyXMBU01LgIDfOJFWmqOSqLpyINCLEtEjjJIju1yK/FNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=5kK9w2qOO8E3c8uCKYPSU5cTAN1QFOgeZE/JsjrA45w=;
	b=31mBqfY0cZjjLdKIhB8vkzz9VEvW3vjf8XET2kmpSR+nnQCIA3JzTTw4e4knMia6eLzW
	 QCn+vbl0UtaZNqysbatEa/SM78iX6LxsoHdR+rG2fSMtKnNEhtnctNENNACloyMB8F47k
	 LNWiJPz7D6IgRNf4yZKTc34d4R45yE9T4cdjug7GkZBerwcvdrsFGF5+ZXY+0YMfsDtG5
	 jB3QP9k8c9Os0aVn0nmO1Kt86g8+upsOCZKMkrmA2p7pAJgWnKkxAUFVV5VS/Qz7gQVDQ
	 1rp8j/Y/oIlg2lpa+82fy8M++XFg4MlxQbA/TQI/BUT0nB/lz1l/U6IlmP8MOZ7sALA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8ve61F4;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373DB606A685
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 02:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 373DB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8ve61F4
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1013009b3a.2
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 18:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796695265; x=1797300065; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5kK9w2qOO8E3c8uCKYPSU5cTAN1QFOgeZE/JsjrA45w=;
        b=N8ve61F4wlhe+QsZYLtGGX61XbaJeonyKU4/e/v40ZQYLZsOuXIBWCkuDribe+10zi
         VJjDO2uxswS+3u1J/L02YcDw4YUT6yzd5akLnAbFZknfyFus88ziCCnD8S6fbMH4LVp/
         D2h6X+Wtkqm3fuTHyVO6WIKR8iUQgqRKO1PkFNlJZl0bagQYrwamL+ImlazoG04UMBuZ
         Caak9AEQ8k8cG7mXcaqdqV3lFiZ62UbPyxwQeCKko0hEo2fCB55ACAClWqw1wRF+dpXW
         rDhsFW6kbLoi4vVygQHu9nE+bBmxvk6fhbcpymqCzmnSgfuZHKPSxPS9PgaGPSfMVKFc
         aN8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796695265; x=1797300065;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5kK9w2qOO8E3c8uCKYPSU5cTAN1QFOgeZE/JsjrA45w=;
        b=kG8Zar1BYTcRpc5c+9xz9Sw0iP6KEUyzkxYrZYwm8k1kE8XicS+F/TZ2MH2gOxboss
         +uudmRSX43nIrMJU0kRTn0oQT7Gq5E3fVV1VW73B+Znxd+0n7tBKinzduw1FUoNKzRGm
         xrbYXupkUdWTna7HgHz+u/YMtqRs+AUYvpm8xChfoLAjefXEtOOdZJYD5YfKKrgsV/q/
         E8xZzQAAbNuax+/qx3t1gV2w0afw+RmBWMfT6VRU77mu1MnAAYRMOXMkLC3ZIgehLC5h
         1afxM20TVw4N0HOyUt/kfBPeqwhxOz3n+L4a7OxCkX25Tsa6cATcAV5rUiVxgUy76xNp
         P1xQ==
X-Gm-Message-State: APuU4Z8DvVISBp19DOV26CMuPP0BMsfthmzI6izQT/mYyDPzPyv7tVWd
	YtznO6+zuOYIBmrdOCZIRl+fCclo4wgA/VYQDIolJ3J+Dhjnxlqaa/I9PQEL6w==
X-Gm-Gg: AZFdTZd2rWAWGvbpw6izs3wX+MTCnhbFu4CLod1O7xEHsmrO8qIuGqI6HgJxwTsw7/u
	0t/NOrPsneggR0v/7IRDZzBDnSfzJxg5ToEymz3oPgmtW59tdmX9ZAGOmWkaxGCLtmbPMSgovHz
	U+5J3ITRSXve5oiAnmDamSFx4vCNz2IevaeaBz91/9RmDU4WUH5Ox+gA+dzRm7wY9fRzgsmbI9P
	+Yx3mPgMsUjE3pFdOd+qBh6I9fGRYqg6Sd1YAzVBEiPE3spQzajMCiP/hmmjZq9ikNrbK0chpZf
	ffSo4LcNb9sLQJR9B3wnPXDcplUMkEHz3CwGX0RQIJBjN14GjbmRglKi80o9ddnjqjNHE6oF1BS
	n9XLpfFm0HH+Rmd84jyJ58EGh+uX5WA/PTrcq7M5SLZPIAukD5QVrqrhJnpAE2H4M4d+SpJTB81
	lJyusoq3HNwLBAkAqepJOZFZLYcauXAyVrM9XsQKGvVlgEOuyz+X8jJaQwjptKO4v4hW8OipUYy
	dNmAW5wFmfrQ7lDWN7uBlW+t+yXZSJPbc4e4iE5RwY1it3C56tX+ylPst7IZiHSdVkNencmV3Zh
	qwRv+w==
X-Received: by 2002:aa7:888a:0:b0:8e1:6fcb:ebfc with SMTP id d2e1a72fcca58-8e16fcbeef2mr4809441b3a.60.1796695264570;
        Mon, 07 Dec 2026 18:01:04 -0800 (PST)
Received: from [127.0.0.2] ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e3b311ce4bsm451915b3a.50.2026.12.07.18.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:01:04 -0800 (PST)
From: Mingyou Chen <qby140326@gmail.com>
Date: Tue, 08 Dec 2026 10:00:51 +0800
Subject: [PATCH] gpiolib: acpi: Ignore wakeup on pin 4 for Lecoo Bellator
 N176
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
Message-Id: <20261208-fix-lecoo-n176-gpio-wake-v1-1-0925d86a2f5d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBCF4auQWTtJp0olXMWwKGXEEdKSFsSEc
 HcrLL/kvX+DxFE4QV1sEPkjSYLPoEsB7mV9zyhdNmilDWlV4VO+OLILAT3dDfaTBFztwNjdbEl
 WXalUBvJ9ipy3R/rRnE5L+2Y3/3uw7z/pXhyQfAAAAA==
X-Change-ID: 20261208-fix-lecoo-n176-gpio-wake-d4a51a031506
To: Mika Westerberg <westeri@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org, 
 Mingyou Chen <qby140326@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openssh-sha256; t=1796695261; l=1365;
 i=qby140326@gmail.com; h=from:subject:message-id;
 bh=J9HNZji/9x8Ef91G5b3FizkSKBYDQxdftB/0LCK5q9M=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgV+mSwXoWDlgTzUCkBVPk5rTnrkBxX
 AaXG/4MhUqjmGsAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QEZhihAGD8VMpvGPakLUkahYhkvK+5CK/HoSIRZvEwPI2UFMPOUbfs3C2qh9tyJBcPBIqc9PSQh
 EG5YrXbWyJwI=
X-Developer-Key: i=qby140326@gmail.com; a=openssh;
 fpr=SHA256:ZNUo4FBLp4jATUiJ6qXtz0NDITQMziedsNrIjosi+Bc

On the Lecoo Bellator N176, ACPI GPIO pin 4 (AMDI0030:00) triggers
spurious wakeups from S3 suspend when an HDMI/DP cable is plugged in.

Add a DMI quirk to ignore wakeup events on AMDI0030:00 pin 4 for this
model.

Signed-off-by: Mingyou Chen <qby140326@gmail.com>
---
 drivers/gpio/gpiolib-acpi-quirks.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpio/gpiolib-acpi-quirks.c b/drivers/gpio/gpiolib-acpi-quirks.c
index 3f89a87601c1..2954ee0b89a4 100644
--- a/drivers/gpio/gpiolib-acpi-quirks.c
+++ b/drivers/gpio/gpiolib-acpi-quirks.c
@@ -137,6 +137,19 @@ struct acpi_gpiolib_dmi_quirk {
 };
 
 static const struct dmi_system_id gpiolib_acpi_quirks[] __initconst = {
+	{
+		/*
+		 * On the Lecoo Bellator N176, ACPI GPIO pin 4 (AMDI0030:00) triggers
+		 * spurious wakeups from S3 suspend when an HDMI/DP cable is plugged in.
+		 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Lecoo"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Bellator N176"),
+		},
+		.driver_data = &(struct acpi_gpiolib_dmi_quirk) {
+			.ignore_wake = "AMDI0030:00@4",
+		},
+	},
 	{
 		/*
 		 * The Minix Neo Z83-4 has a micro-USB-B id-pin handler for

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261208-fix-lecoo-n176-gpio-wake-d4a51a031506

Best regards,
--  
Mingyou Chen <qby140326@gmail.com>

