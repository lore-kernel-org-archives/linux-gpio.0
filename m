Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501013;
	b=pIXFQ7C/bKA14tIZbXbQk9kME9k+ZFEr0Cj+AXjz/k6bF4JMsJSkHY69tblBhoIrIYym
	 jlnkLCrDdX+IaoL2NZzF9Uk1YpQrL68T72/HCgBTSy/8XpRUeOmNClIJ7F9T7ynr/nGVi
	 IoFN2jklLN2r8bHpkfrBKJeUA9Q29ooIC9iJcOHgmlirXl3RkU1JQQa7CYwvpyX6wTXN6
	 w3Zj8oFIRcoTcjcm9uOhXEyTerQR8SIpJFaB7Ll0ZfqLKj5xoZ2XeHUJTXHg5ZsL7fE3B
	 yks1imc+JGexmBeM/119gmGpcOsau/S4DvK0C/duBuoL8Tv+SFjQ2/TOXMJFTZYiQxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OWKzU7J3+1IQ0LLgfq5DDWnhAOT30hYE6rcdqeDtJJI=;
	b=JPClc0nxCsUps/oG6uHfVIRyOPYnRTm2ArHEDbjB8oJ2IWPKCQHgZ16TRT3Kj3W27UKj
	 rLYVoZtE1tUc5T6hpBNH6IPNb6F7tlIkmb63F1f7d83oTogR3+D4UhSYv5rE+taBK/MeD
	 FvrYl+EQ5W7Stll9i8UP0Kh/GSUaoE1SBus0tuyqE5SDWZmmZnL2dtEzCLr4rYA2JXGJH
	 XLFbzhrXWVUHtWbTfUokxMAEeC1e+v8BfGmeEpEUSwTQijM35QVqJcXO+ZiJMiDBEWJE5
	 ed3xKfPuNFtf+ly6DEcjIlQuwGebWpsKa7o71+XHndUYqry3FCmiitSphaDvtxdF0cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2t0ap39;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4B8606A31F
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 23:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2t0ap39
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so48759085e9.2
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 15:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798501011; x=1799105811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OWKzU7J3+1IQ0LLgfq5DDWnhAOT30hYE6rcdqeDtJJI=;
        b=Q2t0ap39oIs0ilNplGmJ7mP58yiqPkAPmEdnByiy/pLeadnEZ4g8fY5dqHt3mNPXmT
         mNqqUUDzUBqqZvvOp1pKVJDyoXDuO89OtiR9FJ976htCNSjY9NxLyBhke1qyHlBQqchF
         T3YHeMqlfx2vCHq/7ZItpQtYNbzycHCmkGf0PJNgZDR8zayzwvdnz2Ljx1paM15eWheX
         SFXSEwiRMaNs328VeGnEXkY2Ph0KInDXWqTsn6KA7nbaelsH3jb5t2nMwaSqPT2uSUHF
         uBuyRs0r0Zjvfrxtach/a/Ebjw03GscbEsjydzTOEsvIyqpija/uUS5OJaBFYwZPuvd4
         +Y9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798501011; x=1799105811;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OWKzU7J3+1IQ0LLgfq5DDWnhAOT30hYE6rcdqeDtJJI=;
        b=0rZZThRm43cwTAdYIpfbyLs7uPX1147kDlHdu2tsOZFPE3f/Z19U63Yx2HCb6riRKy
         gVU4aGqOEa1NryXJgY2dE5U3pVaFXYn/jJWUQp+63TiSdt5tuONtmmeqp30zmPeCe0yU
         HbpWZ9G7lMqIBdkFI002XAILXOU6wDoJc+cyIglABJZtJFBsbF13laPuILQxuxeZxp4H
         DPUgzu+aGyLKPJxo32B/AOTegvF8WyrrQPzHGWvHLsrjYUytI7yJqbGFFkO0FoYJAphi
         PVrajo3DApIbqH3GyA3X+DnW+lKo3n8BDtuwCx1IOfqHFjjEPG1EYqjhTUqfKzE5R3PJ
         np7A==
X-Forwarded-Encrypted: i=1; AL+hErHh6zxbhzwj1fZ1hM95Jfk/qjLf0cejtcD4Iwt7zPOLoWZCnFW20RVQnQsLmDB0NS7KWCxWvL5tzrAX@vger.kernel.org
X-Gm-Message-State: AB4q+uFAH8PGecj3gmP1aDgI9Rdrjcdkhd2pZiE6QGg04SaM1byfUTfA
	DnOLbgWM6mcUpGG3RXjx92JLsSSBGydCeDqrqJmqKmLO8OQPGTMXGgSJ
X-Gm-Gg: AZFdTZeq309pdoQrmgClMRW0FBEJAJvqQAIYTNym78BUE+RiPXhVggsX62YA3OJ4GvJ
	EY/Lt/ek+jYhjxemUkxXc0ypokdkIcRP2idE6YwvvOR5IbGxtp+KxEaU3PqvKWU5yUAFCUZeH4M
	6UQg0kcI0aJ6/NOITQzQxhU5grP7q/WOwyRWmcG9qCbqOg3dH+bacPsmJLNYu0Y9cnJZLrKa4ZJ
	07v3zqdnAY8Q+jJT9GCetNlDRVGtyZncDOWlbNd06y9Bxr5vLgcX51BI90q46Q9jvr6Uu8zGRQE
	ZM+je6T1h84W/jWvRFhwYeGysycAyndDymQ132vFYPkjEsTWhJI4yuhnZwvA1TI5Pn2h4dGh/Rr
	vUxYP7TWKHBfIt3zWP0PA7XvYtWqqaMGcMvWwm4b5l+cgNpKfr3D4Alwf6vnDK+Qx/mFg06qZFR
	ol5sAOzvE3sQShhuhi8XoeQdIy3wddIsA1GJj4r0w1XYU0cpZkjAurtA8eHIv2k/YvNIDp+KPVS
	YJYd9qUUuf8/GRYe51twAv4rBYP1RDE3oUMbPLX4nzOfLHGqxUDh4xSnVm1ZEa15/dyfIF4vXKy
	9qnFXSbBjHwR8U/vw0RuoFRO6KMulmj8ytK7uzZj+szlsz196rDCbu8BviFfRSWUQOKfIFNfyYS
	jXUT+0Xg5I4/lsdbhknFjS28zhTSbjRoUzXs12khCf89Sr35Ntl6NMtec9+/5qw==
X-Received: by 2002:a05:600c:1989:b0:4bd:9efd:c3c0 with SMTP id 5b1f17b1804b1-4bdcf80cfe1mr347946585e9.0.1798501010936;
        Mon, 28 Dec 2026 15:36:50 -0800 (PST)
Received: from Lenart-PC.local.wgn.si ([2a00:ee2:300:4d00::b27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm272584505e9.0.2026.12.28.15.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:36:49 -0800 (PST)
From: Lenart Kos <koslenart@gmail.com>
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Linus Walleij <linusw@kernel.org>
Cc: "Mario Limonciello (AMD)" <superm1@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2] pinctrl: amd: Don't lose INTERRUPT_ENABLE over suspend
Date: Tue, 29 Dec 2026 00:36:41 +0100
Message-ID: <20261228233641.171128-1-koslenart@gmail.com>
X-Mailer: git-send-email 2.98.0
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

amd_gpio_suspend_hibernate_common() saves each pin and clears its
debounce setting in the same loop. As described in
amd_gpio_irq_set_type(), changing the debounce of one GPIO can make
INTERRUPT_ENABLE read back as 0 for all GPIOs for a while. Pins that are
handled shortly after one with debounce enabled are then saved with
INTERRUPT_ENABLE cleared, and amd_gpio_resume() writes that value back.
The pin's interrupt stays off after resume.

On a Lenovo Legion Pro 5 16ARX8 this hits GPIO #4, whose _EVT handler
notifies the NVIDIA dGPU. After the first suspend, plugging in an HDMI
monitor is no longer noticed while the dGPU is runtime suspended. GPIO #2
is the pin with debounce that comes before it. Probes on
amd_gpio_set_debounce() during suspend show:

  before clearing debounce of #2:  #4 reads 0x51ce0
  after clearing debounce of #2:   #4 reads 0x514e0
  value saved for #4:              0x514e0

Clear debounce in a second loop, after all pins have been saved.

The bug was tracked down and the fix and this changelog were written with
the help of an AI assistant (Claude), using kprobe events and a livepatch
on the affected machine.

Fixes: 8ff4fb276e23 ("pinctrl: amd: Clear GPIO debounce for suspend")
Cc: stable@vger.kernel.org
Signed-off-by: Lenart Kos <koslenart@gmail.com>
---

Notes:
    Changes in v2, both for issues found by the Sashiko review of v1:
    - Mask non-wake interrupts in the first loop again, right after saving the
      pin and under the same lock, so no stale value is written back later
    - Decide whether to clear debounce from the current register value instead
      of saved_regs[], which may not be set if a pin is claimed in between
    
    Testing, on the machine above with S3:
    - v7.3.10 (Fedora) with the same change applied as a livepatch: GPIO #4 is
      saved as 0x51ce0 and its interrupt is still enabled after 2 of 2
      suspends. With the livepatch removed it is lost again on the next one.
    - This patch itself, on current mainline, is only build tested.
    - Hibernation uses the same function but was not tested.
    
    The machine runs with gpiolib_acpi.ignore_wake=AMDI0030:00@2,AMDI0030:00@4
    to avoid an unrelated spurious wakeup. Without that parameter #4 is also
    saved with INTERRUPT_ENABLE cleared, but the bit is set again some time
    after resume. I don't know what sets it.
    
    v1: https://lore.kernel.org/linux-gpio/20261228231309.58594-1-koslenart@gmail.com/

 drivers/pinctrl/pinctrl-amd.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-amd.c b/drivers/pinctrl/pinctrl-amd.c
index 7bc8505d6..5ce68b131 100644
--- a/drivers/pinctrl/pinctrl-amd.c
+++ b/drivers/pinctrl/pinctrl-amd.c
@@ -1069,12 +1069,23 @@ static int amd_gpio_suspend_hibernate_common(struct device *dev, bool is_suspend
 				  pin, is_suspend ? "suspend" : "hibernate");
 		}
 
+		raw_spin_unlock_irqrestore(&gpio_dev->lock, flags);
+	}
+
+	for (i = 0; i < desc->npins; i++) {
+		int pin = desc->pins[i].number;
+
+		if (!amd_gpio_should_save(gpio_dev, pin))
+			continue;
+
+		raw_spin_lock_irqsave(&gpio_dev->lock, flags);
+
 		/*
 		 * debounce enabled over suspend has shown issues with a GPIO
 		 * being unable to wake the system, as we're only interested in
 		 * the actual wakeup event, clear it.
 		 */
-		if (gpio_dev->saved_regs[i] & (DB_CNTRl_MASK << DB_CNTRL_OFF)) {
+		if (readl(amd_gpio_pin_reg(gpio_dev, pin)) & (DB_CNTRl_MASK << DB_CNTRL_OFF)) {
 			amd_gpio_set_debounce(gpio_dev, pin, 0);
 			pm_pr_dbg("Clearing debounce for GPIO #%d during %s.\n",
 				  pin, is_suspend ? "suspend" : "hibernate");

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0

