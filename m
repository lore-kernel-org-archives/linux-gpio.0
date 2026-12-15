Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336319;
	b=kDsLdijctBQNC+qyaeE4T4a+EqXwjGrqEYMEZW60Wz/UrDEgoYycWJOUNslAbKiIwrvj
	 ytt1g1AUFzwfOEyXPKSuGSHY2NlwOV04muzA/BW8jK2IOoP4XYtePnjb5grCkjDAgPTGJ
	 sGdO9//homXczMS9pq5Xr5IA3BoDhexqIUWLiypiGSHt3JCqvfEODTXlwyumdOC6onk9y
	 u3uG2DUXz1OzUSjbyCnXI9R+CqOs3DDO0aDcaKSS4sV0D1Sfd/wAL+PnGu6wn1p+mIGo9
	 9PkqtdrIMfHTqRvUfYyuobE4wtKxIuy4zblRLGr3ZqWO6KEitcFpLMi3Kz7RQxmOoUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jJEW9Wyw8jCY96KPt6LSrXghUBVaW7T65h7YE0YnjHM=;
	b=rpOBdzF6vTn7UzSjGve+Fd58LfoVjnnDfCY+JR7DyDgmkFF81ZWzXdep0ll9sT3mkB+0
	 l6WIPo9it3BRBKBSYUDoBAViDlsXNrWfp3shocBtEpmkY99jM8pd5+qYxSHrBrk3lZUqp
	 yujkpPdYwLkOROCQozXKG9Tfnqi1GCD6R7FcaAeeppxZGj0FSTy3VdcxS37lPMD247yU+
	 3VCUk6Ue0wD7Q0Ik8htFL2dy7Ceg6oFbVuMyKQGmL7D3mToyp+pYlR2qtAoi/sFA4yM58
	 /JFtoeCI5CvFjf6wghoOznvVFWxZFQ4LgW5WA/1KHhVIxUlLCanJxFG5mR/VeBFLp4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNvEtw36;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87370606A31F
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 12:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87370606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNvEtw36
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so1070632c88.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 04:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336318; x=1797941118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jJEW9Wyw8jCY96KPt6LSrXghUBVaW7T65h7YE0YnjHM=;
        b=ZNvEtw36Fp+IABaQJIIDLa/dMRRVEVT+5O2dzXX95Y6QuX7vHt5jt6jMStFw5dlEBy
         BxxD3+TX5FbcFj/+r5LlUvvi+gWvzs1ci3Sw0JwnKdvVLjuTz1mq1o4s2oNZM+13nJBR
         j3wTVw1vEaFoKao5PCO7rTioNiwpei0r9e0H2cqPkyL8VlwuGlF4DKtRejuz1H8qVyK8
         OnjZa0HR6xiOUmuoppgH3HOwhiCagQ0aPliEVea0iOtpaCSl07X2udjHpAfOqoDvyheI
         za4sJQKJmfgG0v5ro3fpnFGo7jdQ9pgBNx0Y7MbJbSnXhPA4dST2IBjuoER6DhPxnGno
         efCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336318; x=1797941118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jJEW9Wyw8jCY96KPt6LSrXghUBVaW7T65h7YE0YnjHM=;
        b=W/Yy6uCiO3Va9MYzTsCS2KhXHskeZFggI5rxg3xAcdr9Npo+6+OHZhHjf8jxsh5mRW
         YS3QCU8DsFHU4o/+vFoufQ3pW8hCo52D2WtK2qIpQ1hlggCP0SdO4As3Y5ZFkuxq6s3c
         PVov0FSWC0SBuyfF6CxVvTX2Bcr/k0I0bliibERhYoZlS9271/RdiUzvUxx882fyXwiX
         kpRAyEEpaRHkqdd7BWuRmVc2K7+is98jCWTNMq4weHyx+S1CQIwnIaOLITcat9yx9Ee7
         mZo6BsZAeVl32c6LPL+bum1PLc6n4ZHnP636ruKQ5Ubk7XsrVn5fPvNh5udyjS3k6gKO
         7Opg==
X-Forwarded-Encrypted: i=1; AL+hErEIt2lgAOmvlnbQPj/JktH14Fj73yJXAV3tULegsaeEhbetbTb/4cnPSxOhNBUjA+aZKpGZMg2in5NO@vger.kernel.org
X-Gm-Message-State: AB4q+uHWyIYVONUHJuAeLOrsqmXwxo0j7IOl1Zw9lCc2S4KURymW+SiL
	49S6oJ37K4Otd8Nzp9MoNNAOl/OK3Wftpju4ycxRW5YniEXtn9hkDTf1
X-Gm-Gg: AZFdTZfPBWtFQoMZNX/WzSFfTAOtkxF79u5aPXrotc1EK5pqJddR8sSht+Eh4tzy3hF
	6dnjYa/bSSQOA7DyYflDY135lMmkXDn9jbFOImXnMXePDmZHMioMBfefxavQBpUZ7IGTtrKOMfR
	Mb8FWo/pim3a/uXLksEFf9f/qlTVG8eLo4wK2ALOFiVWefycmYW42oucd4GHDaK0j0j3EPh/fEF
	GhOV+IOFxZeVRg9WnxkcPJe4hPkvgrH7Hx4Jl6PzkiYIintVMjrZGGTe3807gvRdfWuhtRnm1tY
	WCGMUN02lwgRwT0ikE3lgAcwaMYWzGaJrTLccoEAOTB25/SU0I46m25q7xu9aGnuh+PsiyG5vGh
	BqF0/NLcPMVK9XeZTx66hbvr9ejZF7blj+AQXugJ6ACxTbAPDnBuxmJ/7RLK6AwEr/9J9C+TCS8
	o+FA2rxh42IwO2DTM6Gi9lybyD9WFmu4xKJUh6P1zMp5FD3TldcupqYDRavvxJ7rrwRpPA4SxZT
	Ax7yu/63Ra65uaF8p0oJDlAY7eGQZQikgk/g759neMKlxZo47lrMXicHG5PCn1/YZWxHtaJkTDc
	fOoUabxqevS6PL3rP47tkPNlqkvlD4EEvc6Ln9tzt0594h0=
X-Received: by 2002:a05:701a:ccd7:10b0:1b2:32e1:3bb4 with SMTP id a92af1059eb24-1b783bea15cmr1538917c88.18.1797336318383;
        Tue, 15 Dec 2026 04:05:18 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm3715356c88.11.2026.12.15.04.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:05:17 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume
Date: Tue, 15 Dec 2026 08:05:11 -0400
Message-ID: <20261215120511.776619-1-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On some laptops the touchpad stops working after resume from S3. An
example is the ASUS E402NA (Apollo Lake) with an ELAN1200 04F3:3045 I2C
HID touchpad, whose interrupt is an ACPI GpioInt() on a pin of
INT3452:00 (pinctrl-broxton). After resume the touchpad is dead until
the I2C device is unbound and bound again.

During S3 the firmware hands such pads back to ACPI, so after resume
HOSTSW_OWN reads 0 for them. The host controller then no longer updates
GPI_IS for the pad and the interrupt never reaches the kernel.

Commit a0a5f7661e1c ("pinctrl: intel: Retain HOSTSW_OWN for requested
gpio pin") saves HOSTSW_OWN on suspend and writes it back on resume,
but intel_restore_hostown() only touches the lines found by
for_each_requested_gpio_in_range(), which relies on
GPIOD_FLAG_REQUESTED. A line that a driver takes through the interrupt
path, like the GpioInt() of an I2C HID device, only gets
GPIOD_FLAG_USED_AS_IRQ and is therefore skipped, so its ownership is
never restored.

intel_pinctrl_should_save() already treats such lines as in use through
gpiochip_line_is_irq(). Use the same test in intel_restore_hostown() and
restore HOSTSW_OWN for the lines locked as interrupts as well as for the
requested ones.

Fixes: a0a5f7661e1c ("pinctrl: intel: Retain HOSTSW_OWN for requested gpio pin")
Cc: stable@vger.kernel.org
Reported-by: ryslavy <82129251+ryslavy@users.noreply.github.com>
Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/301
Tested-by: ryslavy <82129251+ryslavy@users.noreply.github.com>
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---
 drivers/pinctrl/intel/pinctrl-intel.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pinctrl/intel/pinctrl-intel.c b/drivers/pinctrl/intel/pinctrl-intel.c
index 136330109..ed148d042 100644
--- a/drivers/pinctrl/intel/pinctrl-intel.c
+++ b/drivers/pinctrl/intel/pinctrl-intel.c
@@ -1896,6 +1896,12 @@ static void intel_restore_hostown(struct intel_pinctrl *pctrl, unsigned int c,
 	for_each_requested_gpio_in_range(&pctrl->chip, i, padgrp->gpio_base, padgrp->size, dummy)
 		requested |= BIT(i);
 
+	/* Lines used as interrupts are not requested, but are saved and restored too */
+	for (i = 0; i < padgrp->size; i++) {
+		if (gpiochip_line_is_irq(&pctrl->chip, padgrp->gpio_base + i))
+			requested |= BIT(i);
+	}
+
 	if (!intel_gpio_update_reg(base + gpp * 4, requested, saved))
 		return;
 
-- 
2.56.0

