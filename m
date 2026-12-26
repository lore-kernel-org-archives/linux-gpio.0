Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278322;
	b=3V3l1l6sjaBCBBPCj517rPZrF2t8uxIn77nQjft5wxRLWwQkR8lR941kBJm81NkevEbG
	 IjFwtms0IuKJrT0YMU9YFOohIvbtS1v+CF4iZArlBEijucLv13SDShG+uOEIU3/ijrNm6
	 dBDNuxGjvUrpNvDv+Xrtebch1xwKeTxeaJ4l+JMEyzuPGOyJd3YyujXgme6/UirTmWlpd
	 IlkSji5UpE+d4UvZjUHkUufKwk01wXi9Jmyza//JbnpaiOT64Ig63/UKHwSgKBzfe6MjV
	 18UQ6N8mTJMveTa8kqpFLvp1waYTCOVqljPHz3dbpqY/XNajh0dHNH1gVMuXpj0DiJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vR/po20TeZlfwZlXKJo+cEzOwEowIl3GBihPN1rmG5c=;
	b=MpRuI+i23iYLoHh+3vfj+jLaYKq14PxRQy06EoQE1djpjy7ZglqSwb1By5VGe5hoVwV8
	 FwyngJyXeQjw/CK7HNAgzC+DEAbx5T5GfucRBN8jC1OQJfS8wbazxBZCnjOHw15kub4Gh
	 lqlXMhQaSnHrupqPosKfCvRlSXlNbHy6z+PNykH05gSL+8RR0zyFN9Q9j/VzgGBOMdmmX
	 f3XFAsJMGV04gUhaacB2XViveBro22dPsikWncXgkiAtHwuqs8ygF/UXXdqbDEKjg+74d
	 A5a9KCXMnxuR74J+SdnOA2c+r8LggDCSQJeewCQcjt9R+wQRNheiqf7clpedJZ8DOBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJGpMm8P;
	arc=none smtp.remote-ip=74.125.225.133
Received: from mail-wm2-f5.google.com (mail-wm2-f5.google.com [74.125.225.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2DD606A322
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 09:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A2DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJGpMm8P
Received: by mail-wm2-f5.google.com with SMTP id 5b1f17b1804b1-4bc1e2f10b9so12866345e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 01:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278319; x=1798883119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vR/po20TeZlfwZlXKJo+cEzOwEowIl3GBihPN1rmG5c=;
        b=SJGpMm8Pi+cqF8FGn5vvvPOkNgomaxeqVPCNAaaA6g7XekNC8bKPBXZUuUzYcbnYh8
         XC4VOj49ZIjG7Yf0JmzAJ6EAFj95RzsYmU47epsWwogPAhwg2yEF5m8hjrCyF9kTcJc1
         mPf6h1t8v1y3dzSidUFZ4uOx3X4mNECkKpr10iYz6l0CZSVX3kFXVtNI9Ck79TU2GE+H
         4CUgoe8pLlgM8FLEzA+iyznTRcOIYLj9GFUqBybbYSJGZ9SI6LtHRM3b8x4eVie0e+wW
         unCkP+C+SZQ1B3bdK+2u2y/LyW/YSWs/vOSkBkxjHLDjqjGgpdiD1zil0lYYZttzfQVn
         KkPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278319; x=1798883119;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vR/po20TeZlfwZlXKJo+cEzOwEowIl3GBihPN1rmG5c=;
        b=ezCpBRQ3Ymn6h+gDNDUjYOl6l0K4wOFiGUAshM8T5B1GC7DTCShQdW8sC+V3T7FiPZ
         8FezeC3Zr3S8JO+i44bknSbMxtJufuX6dfddeqUW/W3zroewnzjE60xb2Xm3640xEzSi
         oyMJ8/ei2Xy2K/kGxg5cySlu4878tjggwHsDj5xshsVcBJv2HIlOfW+BesPJtwTH2+8c
         Xb0iRvfj0Y5mbBTpGDgWxoe3fAHya0mYtmA8fdZ6Q/svpsG9VAuh2slgrYd6wuupcjRi
         WTOFgXfY1qlN9KNRqw1Rz6hKuDxH20Qmbs9DOtHLxguzfURGwA0c68p3mQ4qlcMPm3y4
         voGQ==
X-Forwarded-Encrypted: i=1; AL+hErGD07iO/cbjDO0k6DEB97c6AD3Y5zW/jHXqq9xdYUOWzcjcWCVKsM+Q9mXqpAv46+byRGBD7dUmZq4P@vger.kernel.org
X-Gm-Message-State: AB4q+uHoy1cHnBAMGj60dQvSL2L2EPdG7+Qt9H6y5y7xenhD8BM1hNcP
	CNln72Ku54ONqNEKZR9u/3p/xgFOF3ODj4FB3VdjSi97SbJgT5vVmYvN
X-Gm-Gg: AZFdTZeHDTvjyR+c5K5L+F/ndzsj65zXF3bwLOvx5fLfqBJC4/1GCBX5wTlSCfs5Paj
	KVYVIVvhbwddM/G/SPrHrsSdfLclCpWK75Obwm+VZVNRuPzW9v+c7B5037yW3ZI0CdCDPvJZmD5
	VznsvODzQdqVoA95FTRCJK4XEY6fqNIkswYQl+jntBZt+7SFpAUd3dIkybEwsSb7uR9IqxHUQSi
	ftzqjEE7HOXjj6Lv/myinkGbFCNq0QQUStAp8SdVnHsBjaBGw469qV8B8P1POS+ZvBGZyRKBWGt
	yMqFk1TlBgebXnRHN+kufEi62QkEKAVvXuchKZ6VTtyYsLI8o09WMzqQwVDRxgXTzWnyJ0cCxqe
	od2jPw/8EmQFju3/fms7FXBRj4ihq2OFMqc8gei/7mFGQvnd2uCHCoVJimd2s7UeTUDsvwKqhzQ
	6Xi+at1DCcgi87eoQNok1WJ2GGUdZHCVPJ6bLtWBzxkUJBGRhbqzJB92ehUKwRR/TlAlZ2b8/fx
	lVhCwBF/ypxJnMK4kg6pXkvg64wMD5j03oOK1Gr/gTurZCzm8bRwlBka4XSBj+jHWYHfHDtlBii
	XwMago6wEIZ3ddYLfMqRUqYuK8dd7lITVUdlBaRZeIcZ2wW9IUOJkbhuqTcl7VHAxQvqN37XARM
	x26sIib4OvkuQcF3td10r9yXM4Qoosd84wx/pZJBgbg==
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr244336285e9.8.1798278319358;
        Sat, 26 Dec 2026 01:45:19 -0800 (PST)
Received: from bullo-XPS.. ([154.73.242.114])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm542675825e9.14.2026.12.26.01.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:45:19 -0800 (PST)
From: Matteo Bulloni <matteo.bulloni.27@gmail.com>
To: Mika Westerberg <westeri@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	linux-gpio@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Matteo Bulloni <matteo.bulloni.27@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Nitin Joshi <nitjoshi@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gpiolib: acpi: Ignore GPIO 68 interrupt on ThinkPad T14s Gen 2a
Date: Sat, 26 Dec 2026 11:45:09 +0200
Message-ID: <20261226094509.278691-1-matteo.bulloni.27@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The ThinkPad T14s Gen 2a firmware declares GPIO 68 as an edge-triggered
interrupt in _AEI, but it uses the same pin as an output to switch the
PrivacyGuard display filter: the HKEY SSSS method writes the output
value bit of pin 68 (field PLEN in the DSDT, bit 22 at 0xFED81610).
The _EVT handler for the pin only sends a Bus Check to a PCIe root
port.

When gpiolib registers the ACPI event, the pin is configured as an
input and firmware writes can no longer control the filter. On machines
with a PrivacyGuard panel the filter is then stuck on: Fn+D and
/proc/acpi/ibm/lcdshadow change the state that the firmware reports,
but not the panel.

Booting with gpiolib_acpi.ignore_interrupt=AMDI0030:00@68 fixes it on a
20XGS08D00 with BIOS R1NET68W (1.38): the filter is off after boot and
Fn+D toggles it. Add a DMI quirk for the two machine types of this
model, 20XG and 20XF, which use the same BIOS.

Cc: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: Nitin Joshi <nitjoshi@gmail.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/platform-driver-x86/CAH1PsxNGVup1STj4+ZNSOP-2pruTTmQv7PwhM-i7oabpF50bgQ@mail.gmail.com/
Link: https://bugs.launchpad.net/bugs/2044377
Assisted-by: Claude Code (claude-fable-5-2)
Signed-off-by: Matteo Bulloni <matteo.bulloni.27@gmail.com>
---

Notes:
    Testing and limits:
    - Tested on a 20XGS08D00 running Ubuntu's 6.8 kernel with the equivalent
      gpiolib_acpi.ignore_interrupt=AMDI0030:00@68 parameter. I have not
      built or booted a kernel with these quirk entries; the modified table
      was only syntax-checked.
    - 20XF is untested. Lenovo ships one BIOS image (R1NET) for 20XF and
      20XG.
    - The same BIOS image also covers the ThinkPad X13 Gen 2a (20XH, 20XJ),
      and the same symptom is reported for it in the Launchpad bug. I left
      it out until someone confirms the parameter on that model.
    - Nitin Joshi has opened a Lenovo-internal ticket for a BIOS fix (see
      the linked thread).
    
    Use of AI: the ACPI table analysis, this patch and its changelog were
    prepared with an AI assistant (Claude Code) from an acpidump of my
    machine. I reviewed the result and ran the tests on the hardware myself.

 drivers/gpio/gpiolib-acpi-quirks.c | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/gpio/gpiolib-acpi-quirks.c b/drivers/gpio/gpiolib-acpi-quirks.c
index 53bc3150a4bb..af0bb95d4d0d 100644
--- a/drivers/gpio/gpiolib-acpi-quirks.c
+++ b/drivers/gpio/gpiolib-acpi-quirks.c
@@ -403,6 +403,38 @@ static const struct dmi_system_id gpiolib_acpi_quirks[] __initconst = {
 			.ignore_interrupt = "AMDI0030:00@11",
 		},
 	},
+	{
+		/*
+		 * ACPI incorrectly declares GPIO 68 as an interrupt in _AEI,
+		 * although the firmware uses the pin as an output to switch
+		 * the PrivacyGuard display filter. Requesting the interrupt
+		 * configures the pin as an input and leaves the filter stuck
+		 * on.
+		 * Found in BIOS R1NET68W (1.38).
+		 * https://lore.kernel.org/platform-driver-x86/CAH1PsxNGVup1STj4+ZNSOP-2pruTTmQv7PwhM-i7oabpF50bgQ@mail.gmail.com/
+		 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "20XG"),
+		},
+		.driver_data = &(struct acpi_gpiolib_dmi_quirk) {
+			.ignore_interrupt = "AMDI0030:00@68",
+		},
+	},
+	{
+		/*
+		 * Same PrivacyGuard control pin on GPIO 68 as the 20XG above.
+		 * 20XF is the other machine type of the ThinkPad T14s Gen 2a
+		 * and uses the same BIOS.
+		 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "20XF"),
+		},
+		.driver_data = &(struct acpi_gpiolib_dmi_quirk) {
+			.ignore_interrupt = "AMDI0030:00@68",
+		},
+	},
 	{
 		/*
 		 * Spurious wakeups from TP_ATTN# pin
-- 
2.43.0

