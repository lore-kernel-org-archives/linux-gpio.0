Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142513;
	b=ldKDFyNu0vCdfjnJx79Bn2Y/pZ6BdOrZEnfCoGzU+x5e44m2g3O9yOJog+Bzo2PSfclH
	 zzIIZyGjlf3L3QwcpFwcuYIcTjKxpJEzK5uLoTmVmaiAMolU0b+TUOFu54bI1IuFUewZ/
	 wPCYVUtbwIcWUBoMRQJxlJAJJA6Uy+U2yMN6o+6IZdfONMBjmQBTeHxQTdabgGKtUlYc/
	 dvnA0uKihLrF3edMsnkpDzKz+rxRoRZ4r07TfjaGiwuCpC9StNAJmkwYOXobnUcVUxZZr
	 hd+VyrGN4qFa890HEQgGnVQDEQT8ggSkIieNZkLCt1lmN+8NbCx/kIeT81+2VllaZjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142513;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mu5QR16aeSELcnenQZe6shnkGcVDXAtjUU+zZTU/kqQ=;
	b=p0D1lapU4qzOOqN1r1WvXVXyo6QFT6tIFXC3xBJfOQK9i7+7suQiujl6ETbflxRgT7Kd
	 ZqTbWJkPgMuT7xo8DIArArxmgLCkFJcXAgFpHWN/cf0RAwqbHUIZXLusNIAO5N/7p/Ykt
	 u/liFtSKsmLj6KvEO4KTrSj3q9HIjQA3HkteUJUAa2TlnXT4llTNVk0Rc9dYRRf9EvCj3
	 Dfs9cjuaDiJJtClQrTBUvv+JgbkmFkQyzvLLhDCw4/7OYIJkHQWz3GpeHbgmkWo6Nebnh
	 XAi52BMXCJrdmNLXDgr+bV9OERvRRMjpsCsUNiyJxFp+SXHzA2gRMYEZOUU6O0vfXcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+aHJIKJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2BF606A33E;
	Tue,  1 Dec 2026 16:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+aHJIKJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796142512;
	b=CjvRFzeEr7aAqkrSlrHkWkYn1K/rtr8ADjdVbyQ89yp+bzAYmab9y49oISjjFpRtLj2V
	 zDAHzCkjbZ/lu7m1Ji5AW6EHSSPp3bBCp/6QQem5oOrboRztQZk9VZ7W2FEStQjDUaHCq
	 j1pd3wNFMxMNWZva7QEi9Y8v3KkjYOFqKIFCu7DNv4Wm9AvvaxBYf4mQoHD8MeS0xo46B
	 FwZbzduQ4mZA6aMT7lJTrkCDQKpcc6OyuKQk6YR06TPcEA9xzS177m0nGm+tPicRGIFtV
	 y2SYYcJF7iw6j763GRk4388HIs5a+tge4I4e7Iif7XZra3cefPxTwlH9AjoMWg7CtBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796142512;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mu5QR16aeSELcnenQZe6shnkGcVDXAtjUU+zZTU/kqQ=;
	b=MthCfC/sBkYZI73bDZvcP8dizPFrNgTUtaIGRDEiwErKgOv39YHklJrOYjb/Hz+WioNg
	 pgQZ9pDPsTcIteSK/exFROwfxjts7X/McLSHK+k0OL74i2AK4dVK5BLWXS4w+hS5WHUwZ
	 bVarmTolxNwBuV1VhlUymPhXx/JGJqPwj/6G1UMZqoBywfj4ZtZTfWTtMGu/9SY/xH3LL
	 O03tXOL/gkqON3k3Tz+wMPuqzWO+XHudRNKIqLObEqMB5jwCAr3NnRrUuwDHT1U03ZySq
	 A+EB11O0jRfTM6kg0w9t332v5gmZV5DtgjGyCuEZEbrtD20JcmvoPspcg79YeJsewfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 928271F00931;
	Tue,  1 Dec 2026 16:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142512;
	bh=mu5QR16aeSELcnenQZe6shnkGcVDXAtjUU+zZTU/kqQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Z+aHJIKJ1YWF7fVO8yNlQKAL1Zxf34Ym+5osjm/RBw0p1q0WFXtmt0cPXyHLAm62T
	 m1SWdvDKwL7rLU7TlulRy2YWBZRtBsDP9h5CsMaPZnps3SJMn/u13wnsiJ5xBCMkZI
	 ekOF9ukvkPZRHVFGELEvPCbsZJ3xHb9xd+0DJEbnwWSlZ4VmelcvrH64QRY4zlIt15
	 UlFsDyJqZ38KULQ7MOjapG6aJsD9mOimMpHKAoPuZ8UBhpZ0rIKvmEYX3yAI+CM91t
	 kouTy2/DDqxRB9r44pj+hVXTXybZJGo+5/Vcof90HTTV1knqiYPsbxx/oYGZwG62SV
	 qP/9k08SrFB3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 191934EEA8;
	Tue,  1 Dec 2026 16:28:10 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Date: Tue, 01 Dec 2026 17:28:10 +0100
Subject: [PATCH] reset: gpio: Keep reset-gpio device under the GPIO
 controller device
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
Message-Id: <20261201-reset-gpio-parent-devlink-v1-1-5195e8b377c4@pm.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQCbGgVxEXafu3jkoaJrEIp
 Xc36vJbvLdRhikynZuNDKtmXWKFHBoabiHOYB2rybWuE9cKGzIKz0kXTsEQC49Ynxof7HsRf/L
 SheNEtU+GSd+/9+X6d371dwzlO6R9/wBJsEjFfQAAAA==
X-Change-ID: 20261201-reset-gpio-parent-devlink-4b1149416a5f
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142489; l=3944;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=Jy6Qj+Svj+2We+FjyYmBKbYbZonWWIMReoQ3bWKkhvs=;
 b=WOL9RDNOC3UAKzNBPBqXNaMpwFF9S0e626TH1HGGk2xSyx3+Qh3O9/cCnINbnJRZ9zHhR23UN
 EGsPRhQTsIPAsTWm1Lo2R8xKARP5jn2B/0Dv5tdT5mh8nLXi3WK4t7z
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me
Content-Transfer-Encoding: 7bit

From: Birk Skyum <birk.skyum@pm.me>

reset-gpio auxiliary devices are persistent subsystem devices that are
never removed, but they are created as children of the GPIO device
(gpiochipN). That GPIO device is unregistered whenever the GPIO
controller's driver unbinds and recreated when it binds again.

On a Lenovo Yoga Slim 7x (X1E80100), the WSA884x speaker amplifiers
share reset GPIOs on the LPASS LPI pin controller. Because that
controller depends on clocks supplied by the audio DSP, it unbinds and
rebinds whenever the ADSP restarts (such as after crash recovery,
driver reload, or resuming from hibernation). The reset-gpio auxiliary
devices are then left attached to the deleted GPIO device, subsequent
probes fail with "really_probe: driver_sysfs_add failed", the speakers
never acquire their reset line, and the sound card cannot return.

Parent the reset-gpio auxiliary device under the GPIO device's parent
(the GPIO controller device, which persists across driver unbind/rebind)
when available, and add a DL_FLAG_AUTOPROBE_CONSUMER device link to it
so the reset-gpio driver unbinds with the controller and probes again
once it returns. Tested on a Lenovo Yoga Slim 7x across ADSP reloads
and five consecutive hibernation cycles.

Fixes: 46dae84a90f9 ("reset: make the provider of reset-gpios the parent of the reset device")
Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
 drivers/reset/core.c | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 38e189d04..09bb7784c 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1015,7 +1015,7 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 	struct property_entry properties[3] = { };
 	unsigned int offset, flags, lflags;
 	struct reset_gpio_lookup *rgpio_dev;
-	struct device *parent;
+	struct device *gdev_dev, *parent;
 	int ret, prop = 0;
 
 	/*
@@ -1070,9 +1070,20 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 	}
 
 	lflags = GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
-	parent = gpio_device_to_device(gdev);
+	gdev_dev = gpio_device_to_device(gdev);
 	properties[prop++] = PROPERTY_ENTRY_STRING("compatible", "reset-gpio");
-	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnode, offset, lflags);
+	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", gdev_dev->fwnode, offset, lflags);
+
+	/*
+	 * The reset-gpio device is never removed, but the GPIO device goes
+	 * away whenever the GPIO controller's driver unbinds, for example the
+	 * LPASS pin controller when the audio DSP restarts. A reset-gpio
+	 * device left under the old GPIO device can never bind again
+	 * ("driver_sysfs_add failed"). Put it under the device that provides
+	 * the GPIO controller instead, which stays, and link it to that
+	 * device below so it follows the controller's driver.
+	 */
+	parent = gdev_dev->parent ?: gdev_dev;
 
 	/* Not freed on success, because it is persisent subsystem data. */
 	rgpio_dev = kzalloc_obj(*rgpio_dev);
@@ -1097,6 +1108,17 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 	if (ret)
 		goto err_del_swnode;
 
+	/*
+	 * Unbind when the GPIO controller's driver unbinds and probe again
+	 * when it is back, so the reset controller never holds GPIO
+	 * descriptors of a removed chip.
+	 */
+	if (parent != gdev_dev &&
+	    !device_link_add(&rgpio_dev->adev.dev, parent,
+			     DL_FLAG_AUTOPROBE_CONSUMER))
+		pr_warn("Failed to link reset-gpio device %s to its GPIO controller\n",
+			dev_name(&rgpio_dev->adev.dev));
+
 	reset_gpio_add_devlink(fwnode, rgpio_dev);
 	list_add(&rgpio_dev->list, &reset_gpio_lookup_list);
 

---
base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
change-id: 20261201-reset-gpio-parent-devlink-4b1149416a5f

Best regards,
--  
Birk Skyum <birk.skyum@pm.me>


