Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797190931;
	b=g8ozgPH/V3OhcjqtKx2I2jb5b4h6MzXR0Se42yZ15ZQ5HsAL1lFq3BWwuFWBtXfVCvix
	 nyafG5Df3DZeorFzUwY48XhqFHyl+7pBFo+TjRY1M1jeQd1X0cOB3K6ONgVWNfdUjDXev
	 TUSzQ9POAjEu05svkP3BbAPvaOm64hG8ucXu8PlgMhSQFfFy6xfcvVnB4qDRay2MoOuBr
	 6S7+tVSHA49E5S153PpKZPR9ZdJ+0jb8XKlI9H9sZ5PUnNbwLUbIcO4f4a8qmjWzDQnRh
	 SGOcPoYSdORs1/R62dgLE2ddhZbIWZXQO5CUB95E61H2be2D4ubgnEB27Ri4pNaNyAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190931;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Hm830XbyfgbyTUxeFgCThmpzHbHDJz2L9Lqrx52i0is=;
	b=BI1dw9sNQDSBRX+IWqbczh8/4NW5Z4rtr3qg2AyIeb0aAyZnfywbUAKt2kDKRJ9zrnD6
	 CYoK2bbGleEjNbsEXnZgVytrAyMtmLxcxuJzwAkgf3n5FxYvqZxyBFptNkLupNfxLD9tN
	 6WQGZ/mMjlAEMu30yKGd5edOFFTVGN5qzEIomaJ8+W3Oe9fnd2DY4dMF8rlBEWtUZY/kd
	 hMbUohEEGZe3TMFzrdmvit8LpeQ3YIZ6YDIdn8zGOCBWRsOI6/QzdyRwhUl2KcZj5Zn08
	 s0T+xICD6eNpdwcGM4eV8Is4/ksI32zOLjsEs4t0KYgkpofSGw1pDxXD24MuCLfkGmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ItMx/T+d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA63A606A31D;
	Sun, 13 Dec 2026 19:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItMx/T+d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797190930;
	b=xFeH+dqQTHKyPjcJW+9WakGAyPvbPzUWEZezxn5M+SwGNOgzBSqR56yf0kE3jRbuxVhA
	 JoxS8r+sR96zX50OS37Ik8X28HdAPW0zhxmqMW0Jp1W0awwtstH0jvjze8q+bg6wBgtK+
	 pEvzWdK8SkuaongKZW7nOtLuaSMIKaSnpx8NkCUxJcZIu0606yYrCQJ/urgjtAFo0MVJ3
	 fkAG9wsmKOpX8rVB+vYvG3OAttziK8IixlVKR/Id1Lu4HM2CchN3JeVq0brLW/CMo/ZuC
	 BxbqiSFXetVs1Pp1yxQU15/L7XLXDUQtFV2hnssFmlfN+sZ216ySz6kPGVef5u7uEcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797190930;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Hm830XbyfgbyTUxeFgCThmpzHbHDJz2L9Lqrx52i0is=;
	b=k9FQ7HnsDzNIQCFcElEFqwnkFXcf2V3TV1EKcFXVqAbcNFCf7sSFWFRfIqapyrL2BSJR
	 2T06608sjtQJSQXHld1T4+eEtDpghZWknqbB/qJq0qZOLKhpksughE8T73jyBmdjPR+7v
	 BVV4YhxMa7Y8yvAC8onoCLiKbV8dmxD5dtES4+ffmzDArIgti0PWiYzVsI4cxOOu//m9T
	 RLWquQteCdOht76nD0HHJcn7iJqgH0JlqQ6nUyFG3XPg95dKfCHvq+ewxkqQgQTlTk39i
	 HpN6uiB3Io9Xdmg9iAxQecXRlPWJRpH0SgFOB0Gd/s1IAsAHaCg+ywpZxWd14JJJNDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0740E1F01562;
	Sun, 13 Dec 2026 19:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797190930;
	bh=Hm830XbyfgbyTUxeFgCThmpzHbHDJz2L9Lqrx52i0is=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ItMx/T+dJF0gHjlJu0kMI7WQ2dtGFQxHgO6FzMnuRrpzBz5LT/9Dgj7bMwRn1J0GZ
	 7ylrASGAE6XnwOyhPV7XsILTzpOnTUDXh968ZM2sRVBeNAfnfb2u8b0bvr8ne3lAOy
	 Ijh1+f1N5EPyDM5TOtmNaagiS2lpg8MNPlbv+BTnPlrbPTgv5ZppCC2lqOiWyZg+aQ
	 dXOIXSP3csGBZ2h7cF+sHiwDkporkrZkv33MT/Wgg2h6IeKvmAGINzWgKPx2JJ137q
	 jgLpLFdaNFbILjr9OSbmYgwrlsvhO2oaYdaw9pDszs6s0HnJEUdamkv6uhJGSBQgFz
	 XdMYZCZl/soWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5537453676;
	Sun, 13 Dec 2026 19:42:09 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH RFC 0/2] gpio: Request dedicated parent IRQs in gpiolib
Date: Sun, 13 Dec 2026 22:42:08 +0300
Message-Id: <20261213-cs75xx-gpio-parent-irq-v1-0-3df4e9476594@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBAAv0L27Ca0KBivJj7Aq/GA7YLroZRdN
 E0If7fAcSaZmUFJmBQuxQxCP1YeQgZzKMC929ATss8MtrS1saZCp80pJewjDxhboTAhy4h09GV
 1bjzVxkGOo1DHaRs/4H67wnOX+n19yE3rEpblDzrz1ct/AAAA
X-Change-ID: 20261213-cs75xx-gpio-parent-irq-e4d0387de61c
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797190928; l=3057;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=7X0Qa9IfugErySO+udwgmmRZMPzvtPXVPZi8DO8h0bo=;
 b=bRvyKlrH6UBTXcEIJHzbAGTfYZAPuGdxkhC/aH4kF2F0CUptHgl9f1VjEounl7sfwVMD0SEo6
 e7ShvppsLRLAsTYou2jire6VBJRxEJg4J5X9c1AIeicAJkyGFfAAsp1
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

Hi,

The CS75xx GPIO driver uses a chained interrupt handler for each
removable bank. Detaching a chained handler does not wait for an
invocation already dispatching interrupts from that bank. The child
IRQ mappings can then disappear while the handler is still using
them.

There is also a setup ordering issue. The simple domain becomes
visible before gpiolib installs the chained handler, and the handler
can run before gpiolib has stored gc->irq.domain.

This RFC lets gpiolib request a dedicated parent IRQ from the domain
init callback. The handler gets the domain itself as dev_id, so it
can run as soon as request_irq() installs it. If the parent is busy,
domain creation fails before publication. On removal, gpiolib calls
free_irq() before disposing of any child mappings. Waiting until the
domain exit callback would be too late for that ordering.

The first user has one parent, an immutable IRQ chip and a simple
domain with dynamic IRQ allocation. Would this opt-in be useful for
other removable GPIO controllers, or would you prefer to keep the
parent action in the individual driver?

The series is based on gpio/for-next at 7da9712c2b3c. I built the
ARM objects with GPIO_CS75XX both built in and set to a module. I also
compiled the affected objects together with the irqdomain init_data
change from tip/irq/drivers and Thomas's five patches [1]. The GPIO
patches can be applied on their own.

On an Almond+ I tested the same GPIO changes in a local board
kernel. I used the reset key input as a high-level interrupt and
observed one parent IRQ on each of four runs. For the other four
trigger modes (low level, rising edge, falling edge and both edges),
I checked the configuration and dispatched the child IRQ in software.
The input stayed high.
In three unbind and rebind cycles, claiming the parent IRQ prevented
probe with -EBUSY without leaving a GPIO device or domain behind.
Releasing it allowed probe to succeed again.

In a two-CPU ARM QEMU test with a synthetic GPIO chip, one CPU ran
the parent handler while the other removed the chip. I kept the
handler active for 2 ms after the parent shutdown callback. The
child mapping remained valid in the handler and the descriptor was
gone when removal completed. All 24 iterations passed with the CPU
roles alternating.

[1] https://lore.kernel.org/all/20261211162752.390735087@kernel.org/

---
Fil Dunsky (2):
      gpio: Allow gpiolib to request a dedicated cascade IRQ
      gpio: cs75xx: Request the bank interrupt through gpiolib

 Documentation/driver-api/gpio/driver.rst | 12 ++++++++++
 drivers/gpio/gpio-cs75xx.c               | 15 ++++++------
 drivers/gpio/gpiolib.c                   | 41 ++++++++++++++++++++++++++++++--
 include/linux/gpio/driver.h              | 14 +++++++++++
 4 files changed, 72 insertions(+), 10 deletions(-)
---
base-commit: 7da9712c2b3ccf28eb0775bb21370fd9cee6d243
change-id: 20261213-cs75xx-gpio-parent-irq-e4d0387de61c

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


