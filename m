Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484220;
	b=w+BL4ndBbUHpehEbruXxf3aI5pMB9Ao0WiyxTgu6vtHv0H5BYe19FR7eFjIEEh06KBYv
	 vNj1aPUJPKpYZdzTxybu6h7CQ6IvUdD0BAVCLOsMKDSlm+OOBSyLU8fgsXYjleKzJmOdg
	 OIbmsqCDnPfqklu6H3fSpCCJAJa22kYYRGEQM54aXR07EaK1wEJov2d0/oVgGee/BEfAs
	 9RFzK8TnlHwLx9tl+kD/TX7deqnKW0E+ciJAlpHoalLQJeg6zl7pt8C2Zz2dwbvJIjr5E
	 /cI8yD1W9YEh8gF/MXpaHLKkb6h6KwpsjjZZtiYWWFG4k1GhFEEh6BW1hglwHwkR8AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=F7o4Q4b2cG6k1pmnsBoBdk0p9Fp6jbeA4zPira2NUQQ=;
	b=bUuflzIZPicsHhwZnABbc7VmnNRN028pjCh6U3YZtbLZxdYYk3+6FUTRlSM1sVaEN3TS
	 hT8K1yW/pp5G4rSvH0kDsmSQUXipLZ3oJNYeFYGOl9qTG3XyPhVevuqKtFJtn020JEzXi
	 WF9OsVm0dOHTiKJZpcE9lgeVqvhJzlHBsUSIaOa6OdfpAkKQ5W5cReAE6UMsBgOcTdkDO
	 hBNZSmsF8A4Xpavn5NuGI3BuWZJKDbLkZjN54hByTv7TIK9+Lt5hz6UN2qvLCmQslBzc6
	 bU1bCdDGDZI5ogFzReYsHkysiCwa8G1xaBDPp4y+Opk0W+jLXtxyvZ0VdhR80E6CT2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ1QyJlC;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50B5606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 05:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ1QyJlC
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso241844a12.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 21:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797484219; x=1798089019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F7o4Q4b2cG6k1pmnsBoBdk0p9Fp6jbeA4zPira2NUQQ=;
        b=mQ1QyJlCzqZaqO7dQQZsKVJiYsnnX+UNzE0WlKzLx7SxCodw8XVwL8xKQJz9N8bpUE
         OEXAWFVgdblAwSZErS/N890BUA0afkB8BGscF6DHzWYUm6Mw4YwVIZRe0d76XQtQOzly
         ZX1umznSW4eNWSZMWDYo+yHAnJpTTBHpDMkMyolc8QOfsYpc5encNu92PlYEsJ8vA0BD
         wlg42IZ42jdZY3mNbtGR8xjsdhKHuCU6TPPQ+rfOSF+pmKngoucqTuluL+BJOkFrgGnD
         FK1voIuz3kYujGDKgrO5cuF8dZV8k2dRie+7zZA9o3wSKHdmZQbTQxxoWK8EwOn7nan6
         zLUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484219; x=1798089019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F7o4Q4b2cG6k1pmnsBoBdk0p9Fp6jbeA4zPira2NUQQ=;
        b=KbnwceFxKQLXm4hAXq4FdxRTu81T59UUCd1xgaTJ78dyNmvDt+7nFilN1STwRvQIzf
         LOeUI1D5Z3FGDRBIeuJdWJW8bT6SCOMRMCE+HcAart6ITo9epXV+XWYCtMsQYHGN7iq6
         OjNUuw5o1TjB08zXiJKK/w0b3swEG4r/8wasJfrDpW+JBwAVfL18mFYHtleVsIfr1a69
         Y/siFy8b+gctrAwCp2ATXH4bssFhNApG+XMujsUpz9VC9Ulaj6BQsJlcIT6q7iykxHIs
         rPvYu1o0o2JmPEKMa3HjyTkVE60/VhpOB8eYkGPwiszfJEsx+Yrpip1qtyO8FZ0HUvLV
         JzUQ==
X-Gm-Message-State: AB4q+uH7C7Ex+xm3nXCAvZ7g/P7PVcLq1U70DzbfkhbBw76Ft9h07x1W
	KA/TcLuIdwhwlC5U7R0b3NG105jtY8Q5O2XTgiAcy0OTpwbQRjV7x8bIXAeTHQ==
X-Gm-Gg: AZFdTZcq3vEwgJ6bktByY6g0b/lRjAd9r4A6Pz+HMNv7i6T7LCU2kHGaydr947/L661
	M4myy3xQT1H6crkUg7LnljvDnFHH0FdqoRNTbozBH102SbDC/NgsM5qIBu6TtucC4EEaYXyaKvu
	HD71J32wnvLG5MMyTaJ4Yn9pElTijacih6BZH0UNvx7ioFmr9x5ZWRp/4hQWO4cMtIk6NVEuIwA
	R2gNLRXmaPE7vUrx3ju6VJeWMyXQ7quXR1KDA88c61M6TaSU8SOyTDG7uQZCEso9gxf9fRbIdKG
	5B14e1vnJomcJRqOecLi1tk9q9umWr+STreL/gpA4Rj0jUs+XfNX7lxE89aQ/c1O9A2B/kC9MKI
	KdKyu9rqABTw2eWbzUprwGc2M0kTUr+H6SxU95/H5g3dsGIIYYRZQJGJguleGRvDwSHVDZh4Yk8
	dqaKixwuXze122q5+K80C7/Qr68V2yuCFAZyB2D28d4KuPNmqN9d1XF/UNWL8EnYIkJJZsaDTh/
	BzokCA2J/ucAamHRVGH1SsXENPOL32DLlOkyCUjcHzTu5SoikrKFigVca9UtNkf7XXQPYX6Z2bQ
	X/+/Nt9KS8/vGXM/oxqHj5yn41Sw9E4W3C2IjtbGZtFP54dKmhR5xZLPhnALu5HIDoBm8KzOHCr
	9ZZdvWEZEtg9iAjCuX/fViGAr1+LSEJt6kc0CDObsDwr7X6mh+r0slN3UTHv8/Q7Tl2sGP5maKj
	k9eNxoRkH5OOdi29K7syvdhVBT9qIdq6EUUapNldLOiQqqw9aNa2rZn1UZzCg=
X-Received: by 2002:a05:6a21:ed0d:b0:3e1:8890:8400 with SMTP id adf61e73a8af0-429e88a107fmr796851637.15.1797484219085;
        Wed, 16 Dec 2026 21:10:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7899dsm4537359a12.17.2026.12.16.21.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:10:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-gpio@vger.kernel.org
Cc: "Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	virtualization@lists.linux.dev (open list:VIRTIO GPIO DRIVER),
	linux-hardening@vger.kernel.org (open list:KERNEL HARDENING (not covered by other areas):Keyword:\b__counted_by(_le|_be|_ptr)?\b),
	Viresh Kumar <viresh.kumar@linaro.org>
Subject: [PATCH v4] gpio: virtio: remove one devm_kzalloc_objs() call
Date: Wed, 16 Dec 2026 21:10:17 -0800
Message-ID: <20261217051017.841424-1-rosenp@gmail.com>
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

A flexible array member can be used to combine allocations.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
---
 v4: use devm_kzalloc_flex()
 v3: add counting field for __counted_by.
 v2: add space in struct
 drivers/gpio/gpio-virtio.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
index ff4b694db9da..436a2049a727 100644
--- a/drivers/gpio/gpio-virtio.c
+++ b/drivers/gpio/gpio-virtio.c
@@ -54,7 +54,6 @@ struct virtio_gpio {
 	struct virtio_device *vdev;
 	struct mutex lock; /* Protects virtqueue operation */
 	struct gpio_chip gc;
-	struct virtio_gpio_line *lines;
 	struct virtqueue *request_vq;
 
 	/* irq support */
@@ -62,6 +61,8 @@ struct virtio_gpio {
 	struct mutex irq_lock; /* Protects irq operation */
 	raw_spinlock_t eventq_lock; /* Protects queuing of the buffer */
 	struct vgpio_irq_line *irq_lines;
+
+	struct virtio_gpio_line lines[];
 };
 
 static int _virtio_gpio_req(struct virtio_gpio *vgpio, u16 type, u16 gpio,
@@ -550,10 +551,6 @@ static int virtio_gpio_probe(struct virtio_device *vdev)
 	u16 ngpio;
 	int ret, i;
 
-	vgpio = devm_kzalloc_obj(dev, *vgpio);
-	if (!vgpio)
-		return -ENOMEM;
-
 	/* Read configuration */
 	gpio_names_size =
 		virtio_cread32(vdev, offsetof(struct virtio_gpio_config,
@@ -565,8 +562,8 @@ static int virtio_gpio_probe(struct virtio_device *vdev)
 		return -EINVAL;
 	}
 
-	vgpio->lines = devm_kzalloc_objs(dev, *vgpio->lines, ngpio);
-	if (!vgpio->lines)
+	vgpio = devm_kzalloc_flex(dev, *vgpio, lines, ngpio);
+	if (!vgpio)
 		return -ENOMEM;
 
 	for (i = 0; i < ngpio; i++) {
-- 
2.56.1

