Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453052;
	b=H1Ob1eoBJtYrQveXLVnb0tHjCMOvN4XNj5Pc4jvmS2ibvwxxgNB61ymGsKwrBHyv/Unq
	 b7vKzSsJWRAWgg3wzyB71kog02xhhInWpFG5gD7pKs+pIqm/O5IYk8fzhFSdzIprB9zV2
	 Cx6p61ojOIvoiOY0gkLMe+0pohd0ar5fGe33kAd/xqINvWeiSQUKMYu2ZbIZmICjLptG5
	 71MtWP4oc4nYDfmlr9gdYn/YsMcJWdWRc1hXtLFDRkbe57+LfhvNXOqTacadMVNEJsz/R
	 G6TEiyUpFQlt/cpytDdKGWTL5wyHaL6shHGCLVW5gxGYfX5WoEGKPnqZ2jieJNiWu4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2apu8klDdUcN2r6dODYc1k9h9U2ofRTtoQaKrq1hv7I=;
	b=ZIhKreTki9pst8ZoAt/dO+dP7vDi37pGx18yjJy/4hGmolXO6ixxcG8OHZGqeL9YmL1Y
	 EVwCWSEltM8b6DANLam3dJGJqitjlYf1X7Fj07WEzSH7O4h0wYNkfS9kvCZw9lchU6brq
	 VzPARdf5bt/PObMg2cWAyq2yO4hvGE11V5uT3C72y0n4uXbjLHKAzJv+sf/sgQPNqBqM7
	 Qh7IuPAlzZlBcmj+jZkHrtckZhOujl5ozajX4IgAFAYmUza78Gh6KdLSR3MjvvspkACPT
	 9BohcQXiZ79DlUTZC4vMqH9gbMleqmV1970Xo36FjWUdwwLQq0VRZiYtU/eS1vW7j+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bf8foEnb;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D577606A32F
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D577606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bf8foEnb
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f03335ec43so5549285ad.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453051; x=1797057851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2apu8klDdUcN2r6dODYc1k9h9U2ofRTtoQaKrq1hv7I=;
        b=Bf8foEnbHalNuthy2fhN3AH6jgd9LCWo7udWlw4Hgi0mB0GHHjSgHNZn+7zGTW6e8R
         /DiOUJfvHQ779drfCp4EFoZadEEVCukrwIPxhJCVWgIifT+QB7LiSpXOUR1q5FUdiZUF
         JJbWZG/dROTbySa4Py14kaLVL2CpPRGztA41tNthIdwiuVL9Xhmze9tvllKPNEkq86xa
         Hap/o20hXIW/J6FKiwwVliLQiEzynUiKaQlAHuztH4dqjdZErcC9hSwB7oEyJVdk+/Lk
         ACwuHgfV3BNS+NTks89CWg/j2JfVFf7f8W1GSjGRj43eaE5J9P57uO1B3hE29UmM1Nbh
         eAFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453051; x=1797057851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2apu8klDdUcN2r6dODYc1k9h9U2ofRTtoQaKrq1hv7I=;
        b=nAOzqs0+FK1hsHIx8uSM281gFdvofbDnXYn7nQQt9Xd7WOB4K/iDqy9PvmzY+eF2if
         TUrWmBdxn+1E9w1Ue0/pKFl0SCAFdv0uDsbsriUM6m6bIurXFT60u9JTPGbsFx68wBw3
         lFkvK3BE2gnO0UzCRrLuEPo1vohk/+7gY8zGqkYajJ74giv5qw8TyUb70U6MzmhM+Q+g
         wX+F9xMg2G2AOpGo6jq5KUhrzjitNDKxw5NqhV8TLSf8LgeVQMhPEeQJHagId0Bid+h0
         OEmNa87ZCbeORnY/mhjS2GdmobMFDEVnIwVJf26VGq5twnzX9UvN/+fud/6ivAi6xUFe
         cAIw==
X-Forwarded-Encrypted: i=1; AL+hErFKlHp8c/QwIjitNR4ahafcNXrtm+WNzXrWLrvnvBbwr6MGrt777HoE3e1PP9SseR7PguVGQCU5QjLu@vger.kernel.org
X-Gm-Message-State: AB4q+uEA33h0Zt3wAQZLo4e02Nt3VAkflsG6DBvRseM5itvoPKAgC4zm
	o+OhJguB9EeJXl8UJ1wqF/JSJSo1oCEt2+7r5WLNOkVVA2wQfX8ezJpd
X-Gm-Gg: AZFdTZfV0ZTeD0BmiAuwgUGMYK4Q80CloX/v0FTQSqhS4RwWuyBVd16YknfBDVxpFvy
	IUhDOZEXHD1Tys61P8Ql4On6AxLZjk35VMymR4q2tvYXh3iZ2bQ70PTds1lz6KQVPP2CQF2os4i
	ZtUulV+BfuCc0nYaC4LW8tfjYZFWOgoDOAI7gOy1OzPZt5HWwF7z19jZ9Hg5aYRUoZXiXp4Yu/L
	sOzLvhVdMpJk7Zadgq8w//UIB182IwZ/xHJ6ntBMbBu1THAPngXFzMJGawM21zjlVVa+sRZFBK5
	borZbTahFY3+JHuY5GgFbBm4YAoVUpfnflNa19WG/FwUSPokqqm3jpapk0aZidWG5ssOCduPajk
	WyAFZWH9km7tWTwlGE4w33fwlryw1kAGDBxioWFxFaZy4bEo/aLDXOTc+Mw2SjCaZ79lWJ36M8p
	kFK1yX/GCEGSK+uG/rwm8aubmgYpnia5YggUiqZSE2oLY1+QEAP1s8Ohww0WU7ZzlNeQ7ZQ3Yg6
	1dnJhLfXWavxeawDwn+OuWx3Fj1fqTaOviHhEZVsZmhUMzwNN8yXvYH23oYC+T14ISVbIXRujc1
	NhIXnRUzR0vgclkeqJPJQvrhIZA0sA==
X-Received: by 2002:a17:903:3c2f:b0:2e9:9263:a6b with SMTP id d9443c01a7336-2f1ba1ded05mr41109015ad.40.1796453050783;
        Fri, 04 Dec 2026 22:44:10 -0800 (PST)
Received: from AERO17.orionisli.com ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9d99sm23235125ad.16.2026.12.04.22.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:44:10 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/5] gpiolib: swnode: prefer matching parent gpio_device
Date: Sat,  5 Dec 2026 14:43:52 +0800
Message-ID: <20261205064355.137581-3-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205064355.137581-1-cyan2254650260@gmail.com>
References: <20261205064355.137581-1-cyan2254650260@gmail.com>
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

Multi-bank GPIO controllers such as gpio-spacemit-k1 register multiple
gpio_device instances sharing one fwnode, distinguished by 3-cell
bindings and of_node_instance_match().

When a child device such as reset-gpio is parented to a resolved
gpio_device and references that fwnode via PROPERTY_ENTRY_GPIO,
swnode_find_gpio() calls gpio_device_find_by_fwnode() and matches the
first registered bank instead of the parent bank.

Pass the consumer device into swnode_find_gpio(). When its parent is a
gpio_device matching the referenced fwnode, look up that parent
gpio_device instance and return -ENODEV if it is no longer registered.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-swnode.c | 17 ++++++++++---
 drivers/gpio/gpiolib-swnode.h |  4 ++-
 drivers/gpio/gpiolib.c        | 48 ++++++++++++++++++++++++++++++-----
 drivers/gpio/gpiolib.h        |  5 ++++
 4 files changed, 62 insertions(+), 12 deletions(-)

diff --git a/drivers/gpio/gpiolib-swnode.c b/drivers/gpio/gpiolib-swnode.c
index c9b5b74fdd..80ac7d85e7 100644
--- a/drivers/gpio/gpiolib-swnode.c
+++ b/drivers/gpio/gpiolib-swnode.c
@@ -7,6 +7,7 @@
 
 #define pr_fmt(fmt) "gpiolib: swnode: " fmt
 
+#include <linux/device.h>
 #include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/export.h>
@@ -23,7 +24,9 @@
 #include "gpiolib.h"
 #include "gpiolib-swnode.h"
 
-static struct gpio_device *swnode_get_gpio_device(struct fwnode_handle *fwnode)
+static struct gpio_device *
+swnode_get_gpio_device(struct device *consumer,
+		       const struct fwnode_handle *fwnode)
 {
 	const struct software_node *gdev_node;
 
@@ -40,6 +43,11 @@ static struct gpio_device *swnode_get_gpio_device(struct fwnode_handle *fwnode)
 		return ERR_PTR(-ENOENT);
 
 fwnode_lookup:
+	/* Prefer the parent gpio_device if it matches fwnode. */
+	if (consumer && gpio_device_matches_fwnode(consumer->parent, fwnode))
+		return gpio_device_find_by_dev_and_fwnode(consumer->parent, fwnode) ?:
+		       ERR_PTR(-ENODEV);
+
 	return gpio_device_find_by_fwnode(fwnode) ?: ERR_PTR(-EPROBE_DEFER);
 }
 
@@ -54,7 +62,8 @@ static int swnode_gpio_get_reference(const struct fwnode_handle *fwnode,
 	return fwnode_property_get_reference_args(fwnode, propname, NULL, 2, idx, args);
 }
 
-struct gpio_desc *swnode_find_gpio(struct fwnode_handle *fwnode,
+struct gpio_desc *swnode_find_gpio(struct device *consumer,
+				   struct fwnode_handle *fwnode,
 				   const char *con_id, unsigned int idx,
 				   unsigned long *flags)
 {
@@ -88,7 +97,7 @@ struct gpio_desc *swnode_find_gpio(struct fwnode_handle *fwnode,
 	}
 
 	struct gpio_device *gdev __free(gpio_device_put) =
-					swnode_get_gpio_device(args.fwnode);
+					swnode_get_gpio_device(consumer, args.fwnode);
 	fwnode_handle_put(args.fwnode);
 	if (IS_ERR(gdev))
 		return ERR_CAST(gdev);
@@ -144,7 +153,7 @@ swnode_gpio_device_find_by_fwnode_args(const struct fwnode_reference_args *args,
 		return ERR_PTR(-EINVAL);
 
 	struct gpio_device *gdev __free(gpio_device_put) =
-		swnode_get_gpio_device(args->fwnode);
+		swnode_get_gpio_device(NULL, args->fwnode);
 	if (IS_ERR(gdev))
 		return ERR_CAST(gdev);
 
diff --git a/drivers/gpio/gpiolib-swnode.h b/drivers/gpio/gpiolib-swnode.h
index 0e0c5f6217..1167bc6ad5 100644
--- a/drivers/gpio/gpiolib-swnode.h
+++ b/drivers/gpio/gpiolib-swnode.h
@@ -3,12 +3,14 @@
 #ifndef GPIOLIB_SWNODE_H
 #define GPIOLIB_SWNODE_H
 
+struct device;
 struct fwnode_handle;
 struct fwnode_reference_args;
 struct gpio_desc;
 struct gpio_device;
 
-struct gpio_desc *swnode_find_gpio(struct fwnode_handle *fwnode,
+struct gpio_desc *swnode_find_gpio(struct device *consumer,
+				   struct fwnode_handle *fwnode,
 				   const char *con_id, unsigned int idx,
 				   unsigned long *flags);
 int swnode_gpio_count(const struct fwnode_handle *fwnode, const char *con_id);
diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index a1da937fab..eba1e2601f 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -1558,20 +1558,54 @@ struct gpio_device *gpio_device_find_by_label(const char *label)
 }
 EXPORT_SYMBOL_GPL(gpio_device_find_by_label);
 
-static int gpio_chip_match_by_fwnode(struct gpio_chip *gc, const void *fwnode)
+bool gpio_device_matches_fwnode(struct device *dev,
+				const struct fwnode_handle *fwnode)
 {
-	struct device *dev = &gc->gpiodev->dev;
-	struct fwnode_handle *node = dev_fwnode(dev);
+	struct fwnode_handle *node;
 
-	if (IS_ERR(fwnode))
-		return 0;
+	if (!dev || dev->type != &gpio_dev_type || IS_ERR_OR_NULL(fwnode))
+		return false;
 
 	if (device_match_fwnode(dev, fwnode))
-		return 1;
+		return true;
 
+	node = dev_fwnode(dev);
 	return node && node->secondary == fwnode;
 }
 
+static int gpio_chip_match_by_fwnode(struct gpio_chip *gc, const void *fwnode)
+{
+	return gpio_device_matches_fwnode(&gc->gpiodev->dev, fwnode);
+}
+
+struct gpio_dev_fwnode_match {
+	struct device *dev;
+	const struct fwnode_handle *fwnode;
+};
+
+static int gpio_chip_match_by_dev_and_fwnode(struct gpio_chip *gc,
+					     const void *data)
+{
+	const struct gpio_dev_fwnode_match *m = data;
+
+	if (&gc->gpiodev->dev != m->dev)
+		return 0;
+
+	return gpio_device_matches_fwnode(m->dev, m->fwnode);
+}
+
+struct gpio_device *
+gpio_device_find_by_dev_and_fwnode(struct device *dev,
+				   const struct fwnode_handle *fwnode)
+{
+	struct gpio_dev_fwnode_match match = {
+		.dev = dev,
+		.fwnode = fwnode,
+	};
+
+	return gpio_device_find(&match, gpio_chip_match_by_dev_and_fwnode);
+}
+
 /**
  * gpio_device_find_by_fwnode() - wrapper around gpio_device_find() finding
  *                                the GPIO device by its fwnode
@@ -4869,7 +4903,7 @@ static struct gpio_desc *gpiod_find_by_fwnode(struct fwnode_handle *fwnode,
 		desc = acpi_find_gpio(fwnode, con_id, idx, flags, lookupflags);
 	} else if (is_software_node(fwnode)) {
 		dev_dbg(consumer, "using swnode '%pfw' for '%s' GPIO lookup\n", fwnode, name);
-		desc = swnode_find_gpio(fwnode, con_id, idx, lookupflags);
+		desc = swnode_find_gpio(consumer, fwnode, con_id, idx, lookupflags);
 	}
 
 	return desc;
diff --git a/drivers/gpio/gpiolib.h b/drivers/gpio/gpiolib.h
index 8dd8ea747f..f001914f4b 100644
--- a/drivers/gpio/gpiolib.h
+++ b/drivers/gpio/gpiolib.h
@@ -282,6 +282,11 @@ int gpiochip_add_hog(struct gpio_chip *gc, struct fwnode_handle *fwnode);
 int gpiochip_get_ngpios(struct gpio_chip *gc, struct device *dev);
 struct gpio_desc *gpiochip_get_desc(struct gpio_chip *gc, unsigned int hwnum);
 const char *gpiod_get_label(struct gpio_desc *desc);
+bool gpio_device_matches_fwnode(struct device *dev,
+				const struct fwnode_handle *fwnode);
+struct gpio_device *
+gpio_device_find_by_dev_and_fwnode(struct device *dev,
+				   const struct fwnode_handle *fwnode);
 
 /* With descriptor prefix */
 
-- 
2.56.1

