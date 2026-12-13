Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188229;
	b=GpOqwOg83C9cvjP6ptSOa0AmsQeiLoKtAvelmjy7V40TmKRxStyQfZx/dVWe1IA5Ycqc
	 7uUXquk+z2p2Z23enwznunMzdXxcF7ehFfodq50CdtSE4qtBgbbAZ8qUJ6lfyg0f3Gr+8
	 XpXsdcPnCNDrImwZIw/qbzZ2P38tOX8n+7LsX51r4pKefTh26n9tO80FzNKL6Y3AUkt4g
	 SbCHt59eAe8aO1DUcX0mbYoHrVgkd3cs2F5XaBnVdyCvZYubVSKKhL6NK56ot/7BnklEs
	 Ssje6/FPLqA6Vt7Sf/h6KOFm9xFzjEzmUofoXndUOBlP3+Fk3VOeF+vHoqMW8eOSTGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3DUIpGYctzAt67gHXW3phyV3qlvet5J4VTnm3idaC/o=;
	b=yStg3okhH56ZMgE/E+LV/ERUpEV+PxCcdVQvFfLNhT414pizQZpmvd3hcoSsmB3kNKns
	 upAoOmd4seRw24XnBT5HA5zEp6ExnMkvgk1XIhLKaLQS5q1aOicUNuDGJ+9LbDvO2T3AH
	 y2XfLV5QYZHCW93owqcUs7lKu6qyhLZ/m2evJF/IuhE1WCZzagj7VdMp+9ewbytmdD2MZ
	 Fz+kt+Th3izYMg1LMy25kAq1fi7OFLA/TcIGTNsCPQAw5B4LVuDowOc4U2YAIwNKwxf3z
	 oY9yv73uoLzWx5XE7gFFPzzNKZP3ZzsCJp94Adx4mlVVDo0+uHZ1H+PbreIoRwx9IhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HosFDOc+;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5E6606A680
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 18:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5E6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HosFDOc+
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57391a89682so1368314b6e.0
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 10:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188228; x=1797793028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DUIpGYctzAt67gHXW3phyV3qlvet5J4VTnm3idaC/o=;
        b=HosFDOc+5imH0YCi5heglG0Q72NhIot6YiLjB3324kc0U1YBlAf6UrIUvr6XUwRO17
         jrjn7oz99A15y+xcxHgep2uF+IfuQBmSQyiPXodfnY7mC6MnmMXPAF5b98Qx1a7d99ul
         G5mqj0DniF9+lDx54lLuduYqD3I2+dgCXcyxEFKeRWiOm33PojvkyVc7eP/kBdKAdOxi
         T1V9qNE9lo6wjBHVTJHyzQ5CPnWVorAL8OwtW4apic5ZHlnSVU6KvrBm+BETHrKD6JiF
         gxOV/f+DRQwdQvqjBTqjstnUJzIMA7FfLFc1dehe0siVGGm81WOKlRT4tALccOk1Ulqo
         mqQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188228; x=1797793028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3DUIpGYctzAt67gHXW3phyV3qlvet5J4VTnm3idaC/o=;
        b=fEvvBRvC2giXBjcTlGERKtAyqb2th7m9ZKWYbNU8hLD0DqhfDQX0EP5MxBiMNtafik
         /ZQ0gvuL/ZJ2Zfgdr5+B9jDJA12/hz1+JMEQ7vE3X6kAYqOACKmVC3wp0qC/7L2oNf3K
         pHDgTmb2H+BQQ7hciXMiI7IAZ7c+i1yOOKUoCmylXuYai1qeWnXC0NstA1apH2RTYj1J
         fh8wTk+Uo0imEjEAzRpUbqBc/j330XzNimA+8iofP1L1sFaEzxoxBTYLnDp0DifJSeru
         V5drRgFl4eGl/oVco5uV+6SFaYRqSZmP6cYp9U1GbldxLkea45phSciX8NyrfEEWCO6g
         1hcA==
X-Forwarded-Encrypted: i=1; AL+hErH4mgYQlsWsg67tmSZrTcsXeeyJGhTvPuVqZKqTjII5vEdCSmHk9tXPFWvOMYCcw1zqYc5EuaX99CGp@vger.kernel.org
X-Gm-Message-State: APuU4Z8hGi4cEhw9yIqx3594CN+nZ0QiV83gzVRUTb0YfP9jKwvbIMAN
	cC5BOvL8W5U2UgdosgI9yuA9njGkI70HRXvbv/d2QCFhKUFNTcmPHOkS
X-Gm-Gg: AZFdTZfI9NIMYwLQeEPmRUrVA6o3CG6AkQfaEMLCbp3YpbqYYvgRsXjCexTQT8UpNuT
	ULv3JdIFe1sBqTLHRJuh6tfg4G/rxjd9yyM1ZLC4HJiKpOotYjsunjXK4iMNNSKect3m5FVAvrq
	XAQkgFmxWYwfef7LiEbfiDThOOp9rOK603hXmWaOVTpoV+QxAt2g/0zp2tFi2+xszRe5rh2iuX1
	5p0S/unH6pi/xcsUCHqTq27uA4qnVuGIzrsONipdTuSmC/tAJXw36cHNDzZ+e+r3wrinT/90jJd
	vAVPMy4Equg9RmoHnsBEpbqzTS3dAy7yvk7Cb5h1cg/5wmrGKM4p47cMJW4XO9zC/EZHC+thZcl
	ChUog4SQplUJL/RFVMFvra3OFQuB78s+kZguqa9aSfETr8/1NpBSzOO2k7fEVEBsUnrDcEcaaX+
	y1fJfGR8VoinBrvdfFd4FsYmYn6WX1P9BezXzKoUP8FAY4NX1+SzjM/h9KZrJ29zMktKUsnUfNz
	6DsWw1tBz1oTJ7grrrK4i/pRNdr7HZsit2Gr1K/U1S23zK1VDIHlm/nbiQaCrsfXm2IY5UjqNFt
	rNH1MXqhmqR+QhmTfbLBq9Q68w==
X-Received: by 2002:a05:6808:e85:b0:4b9:e65b:8c2c with SMTP id 5614622812f47-57fedbea288mr5475714b6e.26.1797188227542;
        Sun, 13 Dec 2026 10:57:07 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236f8fsm4356287b6e.17.2026.12.13.10.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:57:07 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/6] gpiolib: add gpio_device_find_by_reference()
Date: Mon, 14 Dec 2026 02:56:51 +0800
Message-ID: <20261213185656.204894-2-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213185656.204894-1-cyan2254650260@gmail.com>
References: <20261213185656.204894-1-cyan2254650260@gmail.com>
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
  of_gpio_flags_quirks() and of_convert_gpio_flags().
- For software nodes, read the reference via swnode_gpio_get_reference(),
  resolve the target gpio_device via swnode_get_gpio_device(), validate
  the offset against gdev->ngpio, and return the native lookup flags.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-of.c     | 79 +++++++++++++++++++++++++++++++++--
 drivers/gpio/gpiolib-of.h     | 14 +++++++
 drivers/gpio/gpiolib-swnode.c | 41 ++++++++++++++++++
 drivers/gpio/gpiolib-swnode.h |  8 ++++
 drivers/gpio/gpiolib.c        | 66 +++++++++++++++++++++++++++++
 include/linux/gpio/driver.h   | 15 +++++++
 6 files changed, 219 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
index 8bc4562608..d4c32574fa 100644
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
+	of_gpio_flags_quirks(np, propname, &of_flags, 0);
+
+	if (offset)
+		*offset = ret;
+	if (lflags)
+		*lflags = of_convert_gpio_flags(of_flags);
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
index 9ca540d93f..c343ec1176 100644
--- a/drivers/gpio/gpiolib-of.h
+++ b/drivers/gpio/gpiolib-of.h
@@ -28,6 +28,11 @@ int of_gpio_count(const struct fwnode_handle *fwnode, const char *con_id);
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
@@ -54,6 +59,15 @@ static inline int of_gpiochip_get_lflags(struct gpio_chip *chip,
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
index 304994c5c7..eca25b954f 100644
--- a/drivers/gpio/gpiolib-swnode.c
+++ b/drivers/gpio/gpiolib-swnode.c
@@ -135,6 +135,47 @@ int swnode_gpio_count(const struct fwnode_handle *fwnode, const char *con_id)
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
+		swnode_get_gpio_device(ref_args.fwnode);
+	if (IS_ERR(gdev))
+		return ERR_CAST(gdev);
+
+	if (ref_args.args[0] >= gdev->ngpio)
+		return ERR_PTR(-EINVAL);
+
+	if (offset)
+		*offset = ref_args.args[0];
+	if (lflags)
+		*lflags = ref_args.args[1];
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
index e41289ff19..879dbee95c 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -1568,6 +1568,72 @@ struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode_handle *fwnod
 }
 EXPORT_SYMBOL_GPL(gpio_device_find_by_fwnode);
 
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
index 37e552bab3..7562abf650 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -836,6 +836,11 @@ const char *gpio_device_get_label(struct gpio_device *gdev);
 
 struct gpio_device *gpio_device_find_by_label(const char *label);
 struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode_handle *fwnode);
+struct gpio_device *
+gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
+			      const char *propname,
+			      struct fwnode_reference_args *args,
+			      unsigned int *offset, unsigned long *lflags);
 
 #else /* CONFIG_GPIOLIB */
 
@@ -888,6 +893,16 @@ static inline struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode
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
 
 #define for_each_gpiochip_node(dev, child)					\
-- 
2.56.1

