Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761704;
	b=gVQoKkTNBERcXml6/wFt1fBTM4KdPkrZ30mQ4FWqMynH1vKai97Xd1vAwYir5Rr9ZJPp
	 VfAuCYgHKhoXd9iCmA1qURzRtcPINepso0iNBmykXAliXKyFOWhlOwAUdzg7qB4huuY3U
	 phij+t7B1U9VJTR2wIXfmJYl4qOShjXgAlmlqLImWkL/W/ql5c5Y82aC8azU/AFEU69Ei
	 rYFqxNQnStV97u7toTDT+uKeEWlqVvPNsZV3ZCU8Rzig7z4XcOTooH0hfDARIOFLgdHJD
	 j11/WAGwdatQtgunaqv3KYJnTW5v+Q4LG8gKNFAE+O+M1pFDtRy0f+VjQEKJxHlU4rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rrySHu11H6YEuiAj6ylT672J3NtEQBxm+WSnyNGDd/E=;
	b=gZVbU/zvzmRmR2/I3kiRGlMVGIuafyP3EaNpzn/CSCymA78XQE2C2WG9muHssI9NPxCo
	 c/kkMtG+TQbbr+ZS1wz7ZDiP5VpN3KUfviFRMW6WQVmgvLQ3usGb/ppaWkkm9P90QEa10
	 PD4BfFoBLMXBjo6wrTkxVPCQ8pVPU2OqYYNs5kfqDEamtITR77vVWqZumj7On53y49xU7
	 7+IgMA+He0K/IpLo81RqFIjJ037MswpCswhkC9c0hAwFiVrUofidFU6VQ6JW/mzgwkR/r
	 rPq1TIgleemVIU5EgpQ5rYXmRLVsEXpahg+/0ax30UdWC/EpkxGCLnrnLPf0F4oPL9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1ev94yk;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0483F606A32F
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 10:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0483F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1ev94yk
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f59d7671deso6699255ad.1
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 02:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761703; x=1798366503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrySHu11H6YEuiAj6ylT672J3NtEQBxm+WSnyNGDd/E=;
        b=w1ev94ykiiiFMONJuw34uDCFVKtpiqqtiicjS4wv+8x2yzr/f7HqDD5z9z5gwZaA5m
         KhfWoZlb/eeFk9r6lJCd8Y36SDR/gvXSn0NkwG+y2g15Tap2e3Hg80dXu1omEfbW2yDU
         A9cXiHu2haaQAZX00goYI6pGyQu1Mmo0r273LH/SIFFPnswQK6iEaiK7ZN8RepqpwPQp
         A2e1llngnDGjqpeX3jZeA6/P40wgXLI3C/dlDd56B7UJM4Cz0QMWaZpHl8AfOajK0cQC
         Q8WLDCH/xquZ7qoSPxwoBjmInL6pCb/U4IZTU1oyAI+DwN9p2uk8vHK+TThI8AjxZUVX
         q2og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761703; x=1798366503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rrySHu11H6YEuiAj6ylT672J3NtEQBxm+WSnyNGDd/E=;
        b=WSTzNz9ObvuDjan9bZLEKqqhohByLns0E+NWxZWC+rfbAM9pM8530jhYLTaX/tKCm8
         xLyUvtR3T2acfr3DDh46ix7KNZ2I1Xk5ODZciMdH8V5MV2LmrbixqAKd6kpRD07PdmTZ
         pNQFl8Gmu7IdVOIsTl+NbjjnjrvA6EoYmxgaQWmUKKaGq20ijvdbTd2qXA1pnWhKXvDo
         iUCMS8SaKRpuxdI6NXB7OuXH2/8hI2EtLy8PqILLVOZ0ulpc9QkEoSb9Cfi3T/2/l8TF
         uZpNIOKL/83ElhA/vg3vxJIRngdzpd1idgXHKGFeR4zqA09BM8CdYpKQvLGxht+7VKyJ
         ZZdQ==
X-Forwarded-Encrypted: i=1; AL+hErGqZdOu3VczhFXsb52ZBKkG5YUbuHnsJJFWriMfzEKR1vUKda4eIJLLvrHfTThcBUDEtWALC4R7nURG@vger.kernel.org
X-Gm-Message-State: AB4q+uFXrRXWQn5qFKqRsTRPcAkQvuuKG1O41eSfEYxkpfyE8UiRw60L
	19lrkQpDvThl9QulCjYtY6CC447jEHMbVcryJsJfx3nbcGsSKPiUxPoS
X-Gm-Gg: AZFdTZesyMHF9JQAizakuwi2WWBC0PS/avikSKOY/G8vGvDGerHr2CFqEaovUjE6vL+
	qLZfWxkOnYAKaUXKc4zpPNpJL7X1R3w+q2mEBjaJVLJ9aXzwIVk66eJ2hUmZffd4ERu3Oyajz9b
	sLp3nBxo42CZucpqNkx1YZ59JIkDORhYpjENGh/S5+3H9HlXWNs30qK9Tp3R9Axt68xHxfKF2Ms
	JbUPt/N3eLfzy5dMKepOLwcIUZXQR9cFayjK0XpVc8ea0YD4NrvB+NjnYYG8giELBElz/gxB0+b
	xRwvG4OwZuBmu2OIVg2kmamaneEiiKC5PdiCrJAVoZdnSsiGf2wFOFjKz/DaXDnknYHx/yTX3xx
	49NqZZnOKg+tS9TF7CtlQqlspAivJS7dVz/qd/S7/lPcemPlB3IkypnemfbjBE06Nd5CzeakPkM
	y6aLltVbaZnwcFv4pYFdYAyGCcOxM4hQQKyDXiDinI4aODuqAEEhx/6+FfbY1DK+DGRSWB3PaWg
	CmkXi9AAwUyDduCxhOKUCRYcf60ZLI2iHxIpYbcP/1Zv0qKhoPdbJJ2irJSctJBY0BCuWBuEMuW
	p8wPBKXwftMptSwLRFtqWfXVDemZt8RMchISlQrjpO8YdzaKjuQJ9Q==
X-Received: by 2002:a17:902:cf4c:b0:2ef:e9df:2422 with SMTP id d9443c01a7336-2f58cfcc01cmr32799125ad.16.1797761703159;
        Sun, 20 Dec 2026 02:15:03 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:15:02 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 5/9] gpiolib: add gpio_device_find_by_reference()
Date: Sun, 20 Dec 2026 18:14:06 +0800
Message-ID: <20261220101410.70485-6-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220101410.70485-1-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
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

Consumers outside gpiolib such as the reset subsystem parse firmware
GPIO reference properties and need the target gpio_device, chip-relative
hardware offset, and Linux lookup flags. Doing this outside gpiolib
cannot run a controller's of_xlate() callback or apply OF flag quirks
and translation.

Add gpio_device_find_by_reference(), which parses the first GPIO
reference in a named property on a consumer fwnode, falls back to
fwnode->secondary on -ENOENT, resolves the target gpio_device, and
translates the firmware arguments into a chip-relative hardware offset
and Linux enum gpio_lookup_flags bitmask.

Dispatch on the consumer fwnode type:
- For OF nodes, parse the property with of_parse_phandle_with_args_map(),
  match the gpio_device with of_find_gpio_device_by_xlate(), translate
  the specifier via of_xlate() under gdev->srcu, and apply
  of_gpio_flags_quirks() and of_convert_gpio_flags() when lflags is
  requested.
- For software nodes, read the reference via swnode_gpio_get_reference(),
  resolve the target gpio_device (supporting 2-cell and 3-cell bank
  references) via swnode_get_gpio_device(), validate the offset against
  gdev->ngpio, and return the native lookup flags.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-of.c     | 79 +++++++++++++++++++++++++++++++++--
 drivers/gpio/gpiolib-of.h     | 14 +++++++
 drivers/gpio/gpiolib-swnode.c | 42 +++++++++++++++++++
 drivers/gpio/gpiolib-swnode.h |  8 ++++
 drivers/gpio/gpiolib.c        | 66 +++++++++++++++++++++++++++++
 include/linux/gpio/driver.h   | 15 +++++++
 6 files changed, 220 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
index 979397d2a4..da92013ecf 100644
--- a/drivers/gpio/gpiolib-of.c
+++ b/drivers/gpio/gpiolib-of.c
@@ -134,16 +134,35 @@ of_find_gpio_device_by_xlate(const struct of_phandle_args *gpiospec)
 	return gpio_device_find(gpiospec, of_gpiochip_match_node_and_xlate);
 }
 
-static struct gpio_desc *of_xlate_and_get_gpiod_flags(struct gpio_chip *chip,
-						      struct of_phandle_args *gpiospec,
-						      enum of_gpio_flags *flags)
+static int of_xlate_offset_flags(struct gpio_chip *chip,
+				 struct of_phandle_args *gpiospec,
+				 enum of_gpio_flags *flags)
 {
 	int ret;
 
 	if (chip->of_gpio_n_cells != gpiospec->args_count)
-		return ERR_PTR(-EINVAL);
+		return -EINVAL;
+
+	if (!chip->of_xlate)
+		return -EINVAL;
 
 	ret = chip->of_xlate(chip, gpiospec, flags);
+	if (ret < 0)
+		return ret;
+
+	if (ret >= chip->ngpio)
+		return -EINVAL;
+
+	return ret;
+}
+
+static struct gpio_desc *of_xlate_and_get_gpiod_flags(struct gpio_chip *chip,
+						      struct of_phandle_args *gpiospec,
+						      enum of_gpio_flags *flags)
+{
+	int ret;
+
+	ret = of_xlate_offset_flags(chip, gpiospec, flags);
 	if (ret < 0)
 		return ERR_PTR(ret);
 
@@ -772,6 +791,58 @@ int of_gpiochip_get_lflags(struct gpio_chip *chip,
 	return 0;
 }
 
+struct gpio_device *
+of_gpio_device_find_by_reference(const struct device_node *np,
+				 const char *propname,
+				 struct fwnode_reference_args *args,
+				 unsigned int *offset, unsigned long *lflags)
+{
+	enum of_gpio_flags of_flags = 0;
+	struct of_phandle_args gpiospec;
+	struct gpio_chip *gc;
+	int ret, i;
+
+	ret = of_parse_phandle_with_args_map(np, propname, "gpio", 0, &gpiospec);
+	if (ret)
+		return ERR_PTR(ret);
+
+	struct device_node *chip_np __free(device_node) = gpiospec.np;
+
+	if (args && (unsigned int)gpiospec.args_count > NR_FWNODE_REFERENCE_ARGS)
+		return ERR_PTR(-EINVAL);
+
+	struct gpio_device *gdev __free(gpio_device_put) =
+		of_find_gpio_device_by_xlate(&gpiospec);
+	if (!gdev)
+		return ERR_PTR(-EPROBE_DEFER);
+
+	scoped_guard(srcu, &gdev->srcu) {
+		gc = srcu_dereference(gdev->chip, &gdev->srcu);
+		if (!gc)
+			return ERR_PTR(-ENODEV);
+
+		ret = of_xlate_offset_flags(gc, &gpiospec, &of_flags);
+		if (ret < 0)
+			return ERR_PTR(ret);
+	}
+
+	if (offset)
+		*offset = ret;
+	if (lflags) {
+		of_gpio_flags_quirks(np, propname, &of_flags, 0);
+		*lflags = of_convert_gpio_flags(of_flags);
+	}
+	if (args) {
+		args->fwnode = of_fwnode_handle(no_free_ptr(chip_np));
+		args->nargs = gpiospec.args_count;
+		for (i = 0; i < NR_FWNODE_REFERENCE_ARGS; i++)
+			args->args[i] = i < gpiospec.args_count ?
+					gpiospec.args[i] : 0;
+	}
+
+	return no_free_ptr(gdev);
+}
+
 #ifdef CONFIG_OF_DYNAMIC
 /**
  * of_gpiochip_remove_hog - Remove all hogs in a hog device node
diff --git a/drivers/gpio/gpiolib-of.h b/drivers/gpio/gpiolib-of.h
index 461b91a53a..4dc5962e4f 100644
--- a/drivers/gpio/gpiolib-of.h
+++ b/drivers/gpio/gpiolib-of.h
@@ -27,6 +27,11 @@ int of_gpio_count(const struct fwnode_handle *fwnode, const char *con_id);
 int of_gpiochip_get_lflags(struct gpio_chip *chip,
 			   struct fwnode_reference_args *gpiospec,
 			   unsigned long *lflags);
+struct gpio_device *
+of_gpio_device_find_by_reference(const struct device_node *np,
+				 const char *propname,
+				 struct fwnode_reference_args *args,
+				 unsigned int *offset, unsigned long *lflags);
 #else
 static inline struct gpio_desc *of_find_gpio(struct device_node *np,
 					     const char *con_id,
@@ -48,6 +53,15 @@ static inline int of_gpiochip_get_lflags(struct gpio_chip *chip,
 {
 	return -ENOENT;
 }
+
+static inline struct gpio_device *
+of_gpio_device_find_by_reference(const struct device_node *np,
+				 const char *propname,
+				 struct fwnode_reference_args *args,
+				 unsigned int *offset, unsigned long *lflags)
+{
+	return ERR_PTR(-ENOENT);
+}
 #endif /* CONFIG_OF_GPIO */
 
 extern struct notifier_block gpio_of_notifier;
diff --git a/drivers/gpio/gpiolib-swnode.c b/drivers/gpio/gpiolib-swnode.c
index dc49bf54bf..f2593494ac 100644
--- a/drivers/gpio/gpiolib-swnode.c
+++ b/drivers/gpio/gpiolib-swnode.c
@@ -160,6 +160,48 @@ int swnode_gpio_count(const struct fwnode_handle *fwnode, const char *con_id)
 	return -ENOENT;
 }
 
+struct gpio_device *
+swnode_gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
+				     const char *propname,
+				     struct fwnode_reference_args *args,
+				     unsigned int *offset,
+				     unsigned long *lflags)
+{
+	struct fwnode_reference_args ref_args = { };
+	u64 hwnum, flags;
+	int ret;
+
+	if (!is_software_node(fwnode))
+		return ERR_PTR(-EINVAL);
+
+	ret = swnode_gpio_get_reference(fwnode, propname, 0, &ref_args);
+	if (ret == -ENOTCONN)
+		return ERR_PTR(-EPROBE_DEFER);
+	if (ret)
+		return ERR_PTR(ret);
+
+	struct fwnode_handle *provider __free(fwnode_handle) = ref_args.fwnode;
+
+	struct gpio_device *gdev __free(gpio_device_put) =
+		swnode_get_gpio_device(&ref_args, &hwnum, &flags);
+	if (IS_ERR(gdev))
+		return ERR_CAST(gdev);
+
+	if (hwnum >= gdev->ngpio)
+		return ERR_PTR(-EINVAL);
+
+	if (offset)
+		*offset = hwnum;
+	if (lflags)
+		*lflags = flags;
+	if (args) {
+		*args = ref_args;
+		args->fwnode = no_free_ptr(provider);
+	}
+
+	return no_free_ptr(gdev);
+}
+
 #if IS_ENABLED(CONFIG_GPIO_SWNODE_UNDEFINED)
 /*
  * A special node that identifies undefined GPIOs, this is primarily used as
diff --git a/drivers/gpio/gpiolib-swnode.h b/drivers/gpio/gpiolib-swnode.h
index af849e56f6..08c18e58a5 100644
--- a/drivers/gpio/gpiolib-swnode.h
+++ b/drivers/gpio/gpiolib-swnode.h
@@ -4,11 +4,19 @@
 #define GPIOLIB_SWNODE_H
 
 struct fwnode_handle;
+struct fwnode_reference_args;
 struct gpio_desc;
+struct gpio_device;
 
 struct gpio_desc *swnode_find_gpio(struct fwnode_handle *fwnode,
 				   const char *con_id, unsigned int idx,
 				   unsigned long *flags);
 int swnode_gpio_count(const struct fwnode_handle *fwnode, const char *con_id);
+struct gpio_device *
+swnode_gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
+				     const char *propname,
+				     struct fwnode_reference_args *args,
+				     unsigned int *offset,
+				     unsigned long *lflags);
 
 #endif /* GPIOLIB_SWNODE_H */
diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index f679e406d7..638a302208 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -1627,6 +1627,72 @@ gpio_device_find_by_fwnode_and_bank(const struct fwnode_handle *fwnode,
 	return gpio_device_find(&match, gpio_chip_match_by_fwnode_and_bank);
 }
 
+static struct gpio_device *
+gpio_device_find_by_fwnode_reference(const struct fwnode_handle *fwnode,
+				     const char *propname,
+				     struct fwnode_reference_args *args,
+				     unsigned int *offset,
+				     unsigned long *lflags)
+{
+	if (is_of_node(fwnode))
+		return of_gpio_device_find_by_reference(to_of_node(fwnode),
+							propname, args,
+							offset, lflags);
+
+	if (is_software_node(fwnode))
+		return swnode_gpio_device_find_by_reference(fwnode, propname,
+							    args, offset,
+							    lflags);
+
+	return ERR_PTR(-ENOENT);
+}
+
+/**
+ * gpio_device_find_by_reference() - find a GPIO device and translate a
+ *                                   fwnode GPIO reference property
+ * @fwnode: Firmware node holding the GPIO reference property
+ * @propname: Name of the reference property
+ * @args: Optional output for the parsed reference arguments
+ * @offset: Optional output for the chip-relative GPIO hardware offset
+ * @lflags: Optional output for the Linux enum gpio_lookup_flags bitmask
+ *
+ * Parses the first GPIO reference in @propname on @fwnode, falling back to
+ * @fwnode->secondary when @propname is not present on @fwnode, resolves the
+ * target GPIO device, and translates the firmware arguments into a
+ * chip-relative hardware offset and Linux lookup flags.
+ *
+ * This function may sleep and must not be called from atomic context.
+ *
+ * Returns:
+ * Reference to the GPIO device on success, or an ERR_PTR() encoded error code
+ * such as -ENOENT when @propname is missing, -EPROBE_DEFER when no matching
+ * GPIO controller device is registered yet, or -EINVAL on invalid arguments.
+ * On success, the caller must release the returned GPIO device with
+ * gpio_device_put(), and if @args is non-NULL, release @args->fwnode with
+ * fwnode_handle_put().
+ */
+struct gpio_device *
+gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
+			      const char *propname,
+			      struct fwnode_reference_args *args,
+			      unsigned int *offset, unsigned long *lflags)
+{
+	struct gpio_device *gdev;
+
+	if (IS_ERR_OR_NULL(fwnode) || !propname)
+		return ERR_PTR(-EINVAL);
+
+	gdev = gpio_device_find_by_fwnode_reference(fwnode, propname, args,
+						    offset, lflags);
+	if (PTR_ERR(gdev) == -ENOENT && !IS_ERR_OR_NULL(fwnode->secondary))
+		gdev = gpio_device_find_by_fwnode_reference(fwnode->secondary,
+							    propname, args,
+							    offset, lflags);
+
+	return gdev;
+}
+EXPORT_SYMBOL_GPL(gpio_device_find_by_reference);
+
 /**
  * gpio_device_get() - Increase the reference count of this GPIO device
  * @gdev: GPIO device to increase the refcount for
diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index deeed209a4..341d6497e3 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -839,6 +839,11 @@ const char *gpio_device_get_label(struct gpio_device *gdev);
 
 struct gpio_device *gpio_device_find_by_label(const char *label);
 struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode_handle *fwnode);
+struct gpio_device *
+gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
+			      const char *propname,
+			      struct fwnode_reference_args *args,
+			      unsigned int *offset, unsigned long *lflags);
 
 #else /* CONFIG_GPIOLIB */
 
@@ -897,6 +902,16 @@ static inline struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode
 	WARN_ON(1);
 	return NULL;
 }
+
+static inline struct gpio_device *
+gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
+			      const char *propname,
+			      struct fwnode_reference_args *args,
+			      unsigned int *offset, unsigned long *lflags)
+{
+	WARN_ON(1);
+	return ERR_PTR(-ENODEV);
+}
 #endif /* CONFIG_GPIOLIB */
 
 static inline bool fwnode_is_gpiochip(const struct fwnode_handle *fwnode)
-- 
2.56.1

