Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499613;
	b=OGb+RL5L9/nbt6cd1+sNoKKu3PdhAJfXMsfZITwbHLej800NpbAWSaiSQ2baXZwM66F2
	 pdg55/LRQRpB+U36EuzAusWfi9YUNEVr9aaba54FuAKKLB2U2dXZEc35JHLoCsC2E+jtC
	 9jnfO+GrjANtkvYaKy6TfiKni9ey3tNX7rGmCpBRuyQndGmWW573pqp9IwpWSJ0LH1sDF
	 TPmXKzo1qSIEkZV2TXlgk1kKmSBJw/lnkwn9rEywb3erQFLxwjyKljCKjjkssjxVy79Oh
	 KiLrM8zE20opulmd91CTyGWaPM/3keTHmDgGlhVG1R+s4nMkRCAwP1YVootQexF4Zqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A8Gx400IEvqfjsHHZxsoj3CTCtXTf4xxfyHEJ75zVQ8=;
	b=kAw2ihLoGsdLtZ5YsvUOttnFXGtsPF7VOFroeGTZ2kEAz028C18HYaZI/nO/dxBPXV4c
	 ni+aKiKtSmuVeWYUb8MyoMe8IL9aiC2ItUNAprtV3vqXuyIodqPcwS9sui6CRl6vrJ6zK
	 c3suTqqYbGi4XVvx+XmxfvQep1sspec4Vo29e3UhoOWsTyht9n+opoLA9trdOpebJ7T/s
	 r+1QJZYfW1LOhy40kOXyuDfuRwob4tnSsNu40/sSVVnKPgljZuq+CIWYC2A4Y8jxSGxNW
	 UABo+7aSEUGswt9RK/CnQ/yKjXMMF2OvO30RTBSt8kT8nDhkRvN0MXnGhtfs1JnwQeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrlNz3Vg;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CD0606A31F
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 23:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02CD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrlNz3Vg
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1507310a7so2074271f8f.0
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 15:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499611; x=1799104411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A8Gx400IEvqfjsHHZxsoj3CTCtXTf4xxfyHEJ75zVQ8=;
        b=hrlNz3VgRvSN48vQXNqtEUBt04qmLpGfNr2ET9BxzI1bLy/sHPF3jkYWmhUSVDfau5
         DtdlPBpQgjxPWUL/pXQ0s4Q6Ghxu7fuqfjeKxepa4LkBliy4xpxQUxRkV74ejodJyoPs
         z9MD0CVNlpVFLZ70WlSnZ9wSDAyGmBVf2obzXW1rj+lAjBkBZ6OgpPJ1hJNM9xdsfwi6
         3cQHvJJlElAeskTdXZHIRomeuMT2Ii/u+7oAbSdcli/J3sQZp/9ACNS0iJ5EgXts33ak
         jLfF6i+pPThwqb3bTNr8Kmg8/NOfkBzmIQ64Kyfk0JoyKfgFoIPtWt8D/xZQ8+R0LrX/
         zxCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499611; x=1799104411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A8Gx400IEvqfjsHHZxsoj3CTCtXTf4xxfyHEJ75zVQ8=;
        b=Zvdu47PBSGSRNIwTdts/idIyVlyhz7LTT7qHXt/7L9u3jUaFcQLFBK2f0NHxzJrJyN
         Z6TwCQIYCp4+7n2KX/kt6x6EitmeZDQlhVJRIOvm0A++CZRHFBYYp0BGA7FKeDffJVkQ
         ibx2xnTOoYmmixmduLoh2YOOuoiRclno/w3SIJpBUo0VYjThpyPn87Qq2HK5PrX9meBw
         HTfc03PSbmVi7fJviiFhrZpJYSHAsjhp4WjOjhm6QoJH1fsa3Ox5eICnN7QAKR+dFyGU
         DXbsCoytzNUrcb2meibGJy3OFa+AZC/hKjD9hrAs0gRINBSU/kV3lBxkNmNgPa1pgnmn
         9Ifg==
X-Forwarded-Encrypted: i=1; AL+hErEpZNvwiHzBTm/i7oq8923trBUIhf5syAEbnlka3p7KT8TjT6Y8t0JNgkEOLEK2i4wmjNUMvOw0yJ6b@vger.kernel.org
X-Gm-Message-State: AB4q+uHcstS36QPIEw8M0hlIEytdFKWTOC9CsMcUKnmQ70NPixQul5hU
	r1X0ChgXDBgJk3JWhMUpiu/+ekanR64dbczeU1bwUummeVlzAV09zey4
X-Gm-Gg: AZFdTZdasBRA5fTE24uMOOsY66vpaXhpZZspWu4xYmzfXRTLntwNC8075bebVsDoYa3
	HDaTQhdDBvFZb41bQ8E7r8P7I2lxVqSkB5vOcEhP8Br2YSFNSMbkCAT+703e7MaE+SEp0MzvAlx
	UTYrGjezdBT/TXTJP8xREozt/+rtCsFiRKs6GY2M3XjGaZWk9p4PaWZNNGMipVf+aYhtmupf/AX
	2kjHDvjUBUpRXAC22+PTZKECsG4YksNIYu/Gaf/5B7KO1ekP3vJgr7yUEC7zF8RFxrJ5TAFP6Z4
	6elFWA4LoktHtf/J3g95ZQwyXqmi0PgQGF5mOhvbA7dAclIaQfdxWTj9/k6UDTBwmTJOXU6a4KT
	CD8IynxOriD74WfXW93C/MWjWJLnlIw4/YLXCWhvoBQ1maAFkoWXjGot3blx7q8n8jFpsdC0pxm
	TSDZdIYYhpEOtdmwstqSAH+DfUjfdD1hR0R7szPe04Bti+yYArKR1wJOIRxi7ranW+V/HDwnzxE
	AM3Y3NEDg8ZZgPMYVSOnA0bEOuI1h75rpr9srXlu/aen7z8G4XLz86EbRLHfbN+htY+lj2pVWVo
	9q7p9UtDqnlKtDypufONRCs7uAJtHI4KuYDJjQrvdc0QH1yj6n8wZlu3951Oz6wjw+O1XxE0kHC
	KrkGiznSECQveD8pQspvzvi2fTKxpP0nxhiPbAApPKePd5SsTjVXq4RhvRc+6n5slr99SJYpb3K
	NAxaH7JBc=
X-Received: by 2002:a5d:59c4:0:b0:4f1:5180:5a04 with SMTP id ffacd0b85a97d-4f151805abdmr22409644f8f.24.1798499611181;
        Mon, 28 Dec 2026 15:13:31 -0800 (PST)
Received: from Lenart-PC.local.wgn.si ([2a00:ee2:300:4d00::b27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm7986241f8f.22.2026.12.28.15.13.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:13:29 -0800 (PST)
From: Lenart Kos <koslenart@gmail.com>
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Linus Walleij <linusw@kernel.org>
Cc: "Mario Limonciello (AMD)" <superm1@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org
Subject: [PATCH] pinctrl: amd: Don't lose INTERRUPT_ENABLE over suspend
Date: Tue, 29 Dec 2026 00:13:09 +0100
Message-ID: <20261228231309.58594-1-koslenart@gmail.com>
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

Save all pins first, and only then mask interrupts and clear debounce.

The bug was tracked down and the fix and this changelog were written with
the help of an AI assistant (Claude), using kprobe events and a livepatch
on the affected machine.

Fixes: 8ff4fb276e23 ("pinctrl: amd: Clear GPIO debounce for suspend")
Cc: stable@vger.kernel.org
Signed-off-by: Lenart Kos <koslenart@gmail.com>
---

Notes:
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

 drivers/pinctrl/pinctrl-amd.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-amd.c b/drivers/pinctrl/pinctrl-amd.c
index 7bc8505d6..36e05d13e 100644
--- a/drivers/pinctrl/pinctrl-amd.c
+++ b/drivers/pinctrl/pinctrl-amd.c
@@ -1060,6 +1060,16 @@ static int amd_gpio_suspend_hibernate_common(struct device *dev, bool is_suspend
 
 		raw_spin_lock_irqsave(&gpio_dev->lock, flags);
 		gpio_dev->saved_regs[i] = readl(amd_gpio_pin_reg(gpio_dev, pin)) & ~PIN_IRQ_PENDING;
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
 
 		/* mask any interrupts not intended to be a wake source */
 		if (!(gpio_dev->saved_regs[i] & wake_mask)) {

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.56.1

