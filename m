Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486560;
	b=2DyhsDvGzRpNrHipWwdHSL6qf5j7mKb/ojOtXbNmBVt3sHLDlV9YBqUTsarsYu0DPH15
	 1YSZkokY0QkKc5/9jC+yOWmVSJb/qA9QxI3zKLIi6KmIN1IFlvd2YPV93z91wTohn3bpm
	 4ZGylzU2vcDvcvTMAEbo8FeYQAVQzdUi7ZlozrUg7SCQR9cPTlVVEyEH/CgcOqhAs8ltw
	 uvvMapxY31bV9bxu/XJJfBq2Z4A4Ggm9vQeynT9ugAKJKsE2wkfngf3j3BaeADEFqv5wT
	 l1Kn+bgSjf9HVcM+K+IB8OXAfVTjPJTFkeor1tMe1Z3cmYeHv5958+HzbEKHORcVBuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5KcEUJv9XYhRp4h3FZlely55KeWYSWIeKpcSJDd9lXs=;
	b=dQuygmpGAU8y0C/43Cl1fdh1lYRdJlE0vR6jk3Gt826ipUQ91vXjcLSzk/9/MmWVfBjC
	 6tKeUEKj0X/AxkvL4mF00WgJflB61R/AtPovhsADUmoN6lVD8tusIPGhClFJiL1uLM/O6
	 uUqFhwFS/AjxQicDj8rUDASTbjR2xnHJIXGD1M25kNMdjTZn1JCQwkXuZhGlIOO2IDMNR
	 ouWIPlItXqGqdkVG4OKBcroDlPRkJXQNjvKK9nc9HcCPuk2uZ1lFlGx4BXQfQxAzoLx8p
	 N2tSqLrJK3Xqaxy5oiFib2ZHem1HqflwykPY+pNvuTXhV36+eEaE7AfGUlCUxVEDsDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7knc7no;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46026606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 05:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46026606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7knc7no
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57ed36fe5eeso243604b6e.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 21:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797486558; x=1798091358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KcEUJv9XYhRp4h3FZlely55KeWYSWIeKpcSJDd9lXs=;
        b=y7knc7nolbgW6MH3r+mM0woP72wYecMxbwuvNIixqCyyn2BlFA4ChUfdJjhfnUb5Jr
         MopfhhKreQwxoAhSkjblsNcurckY75IjW6hsD0xB7gk7W0g6S1ew1S9ES0N0Vbi29pMD
         hrMyVoDvWl7UldLpqNcLxCLbazDFsUj3vQF95rrVDdmHeJ1RZZqfRrSHGMrwfPdjc50M
         mP0TbGZQDp0HonPFktropOyaBU7LXkbXreei0rRf+pbRWwMBkmP7nkzdWS9xh0a6gtJf
         20YwnkfqPX+EKLfeqhgWUl0QmNYAMjYhf+UIAHZEllMCxXsRWQB5tedxiP84EB+1e4CP
         AYgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486558; x=1798091358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KcEUJv9XYhRp4h3FZlely55KeWYSWIeKpcSJDd9lXs=;
        b=mJx9gEs53rgeGvN4xG41OqeGhe9Fh9rZYnv7w4tcajycomvh8oLc5RaM6usFu1WcGh
         MmqfLqRm+wn/HfXf0WhTwTJPsM1ZzkNBGdacQbXxLnzvn3eVwnEnD4s2ZeBKZbBLnFfI
         5/YXgiZpOAPcdNlnNZCLYP7ENrwegop59xYPzyzZFlR5IZkWytnsDnf+znnq8AZuAhp2
         GF6fosv9rpXO14+ZtfJ1Vd5/6qpl0QfQWAEUFCK+gsHNeCt0Qa0BYNJqOePgryyYV8I/
         Vji6kaQyj3RIpbZhB9DUjHy17TLZKuULB/0EPCyNOyslznxPnZp5PEZiAJ8jXY96Poiw
         oz8Q==
X-Forwarded-Encrypted: i=1; AL+hErGU4Nmko7NYuFx0sNmK8EhVtuCNQ3iHhIhcNQsayj92i6Z5+g3noFXuuD0p2aUi/lWtqecaxF6UK5qq@vger.kernel.org
X-Gm-Message-State: AB4q+uGW3aYf7PK3bLm0+7F0MrC95kd6WhvzYZSbJLhj775H7mW19oJd
	KRZ8O6MFn5N2eUdFsswOQ0i/Fuuno4aDYrjMT2Fq7/OT9vMOey5wo9Se
X-Gm-Gg: AZFdTZe65R+RqhtjL7HcW8LbvtPf8myxiPJxa2BPOef83SvUo7pJv24+8gefjKQKzGD
	l5otPzA88Sbo/79ILEI41+pYEi1NquRdrRcofz4u0+YxZ4wrPk6pmOMW5Fz75hSTbZJelHogp1l
	uuEa3LM+DYu3qcYEHy0Ij7edv/BwWBhJoiyH810qVsTd92fSpsHIL7QyCjIphpm9zCT+UolmRDY
	6Q8nIoM6UsO73drTyUPd1l3LiiDpUxnpRyfyDr+37j5nfRuyKvM3/RreqV1G9DiHmkGkrmo5P8d
	UOrZINIm0mi29mF3jnesU6K1BQl2XTEpEMsbQNsc883w01fRJ+SMGI17D4P2GcQneVaJygeUBkP
	HtyFJ9BP4hkwKWYKgSBsSgTbXQKrvJkpwNww5pT/F6JOwKDSjTf/WW0qEU9li6kBMPH+R92pJBB
	WtNJufyJu8BHo28BHqGSYMPEXE6459H4hT1AV0Pxc2X6or5ecPa3RH+fnFl/QOjR6JoN4CvNz9c
	MPoCJi0dd1y0XECjVmtdZvlabhxfK09N48F0jSQyXBVEBWVmUArmLUVhh6OKfx8XcaaC0OxEpuR
	1M9eO5761KnQ7aOEsLPGTWlC6R6p/eyIpae7a0XLLqHtSUahXQru/qXhWHQpZcbmOOPNHSB8s32
	yFxslBqhKNJ1icmWsQYw6a05TwPpQKIWefA3IBIEED0vMiq+p0SauBZPlpRomPz9uiD3RTfVPek
	wpzQh/3x9Y3riF
X-Received: by 2002:a05:6808:c1ca:b0:4d6:9283:1dec with SMTP id 5614622812f47-58273be783bmr480076b6e.58.1797486558164;
        Wed, 16 Dec 2026 21:49:18 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm5942577b6e.12.2026.12.16.21.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:49:17 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>,
	Viresh Kumar <viresh.kumar@linaro.org>
Subject: [PATCH v2] gpio: virtio: use the virtqueue passed to the event callback
Date: Thu, 17 Dec 2026 05:41:16 +0000
Message-ID: <20261217054913.550369-2-oss.patchbox@gmail.com>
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

virtio_gpio_event_vq() takes the virtqueue from vgpio->event_vq, which
virtio_gpio_alloc_vqs() sets only after virtio_find_vqs() returns, while
vdev->priv is already set.  A device that sends a used notification that
early (the spec forbids it before DRIVER_OK) makes the callback pass NULL
to virtqueue_get_buf() and crash the guest.

Use the virtqueue the callback is given, as virtio_gpio_request_vq() does.

Fixes: eff5cdd745a6 ("gpio: virtio: Add IRQ support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
---
I used an LLM to help write and run this reproduction test.

Changes since v1 [1]:
- Removed the stray prerequisite patch IDs after the base commit. The patch
  has no dependencies; they came from a local branch with unrelated fixes.
- Added Viresh's Acked-by.

Tested on db76e4b3b62c in a KVM guest: a vhost-user-gpio device served by a
small fake backend, and a test-only QEMU change that writes a used entry and
raises the interrupt of each queue as soon as it is enabled, before
DRIVER_OK.  Without the patch the guest oopses in the probe, 3 of 3 runs
(timestamps removed, trace shortened):

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000009: 0000 [#1] SMP KASAN PTI
  KASAN: null-ptr-deref in range [0x0000000000000048-0x000000000000004f]
  RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
  Call Trace:
   <IRQ>
   virtio_gpio_event_vq+0x12f/0x410
   vring_interrupt+0x204/0x560
   [...]
   </IRQ>
   [...]
   vp_modern_find_vqs+0x7f/0xd0
   virtio_gpio_probe+0xa09/0x12c0

With the patch it logs "eventq:id 0 is not a head!" and boots, 3 of 3.  A
boot without the early notification is the same on both.  W=1 is clean.

[1] https://lore.kernel.org/all/20261213063656.1523948-2-oss.patchbox@gmail.com/

 drivers/gpio/gpio-virtio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
index 759d5cd0f62a..7a6b8f89d78f 100644
--- a/drivers/gpio/gpio-virtio.c
+++ b/drivers/gpio/gpio-virtio.c
@@ -400,7 +400,7 @@ static void virtio_gpio_event_vq(struct virtqueue *vq)
 	unsigned int len;
 
 	while (true) {
-		irq_line = virtqueue_get_buf(vgpio->event_vq, &len);
+		irq_line = virtqueue_get_buf(vq, &len);
 		if (!irq_line)
 			break;
 

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.56.1

