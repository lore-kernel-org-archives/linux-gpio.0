Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188244;
	b=eNHIm3Ep7cl589rkwC9XuXBuN3wEecj3+/yiiNBbM5pAhhBsJ8IscVv9fzjNuOxfEiSe
	 2ikPeP31vlJnHU3rzFBl0d0UqsCLOcZEsn6Bx1nP7UM7PKvFLR0zhYm/tya48OvA3V/iL
	 cuiaS4QNqsxPxKsa0lN44KTkLxSeeU3e7IEPN+vElcst0uGMx2BI0j5U6UcmInkkFsBZ5
	 0CFBcldigAYxy18tYeMcajf89SUnE7By3bmwA7XlOajR9z53PE4QzFFuQfnCTa6iwI8pK
	 +sYXvponYILh22akDjmrqvFn5WHXE2XW8rdYwwji4AyRElSjEDxyarqYTKxokguSRcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gm6TOrzqCyvOXa0PgdRCSkJ4XZWymA2FMmjGvBepa7A=;
	b=wImyCkt05C6fW8qBTg+xRwiITgPYovkGc7Q3ehs+5aZ6+hAWlJ/1YdH9aXfiQpLYiDZA
	 7VKX3SKYkt6Xx75eAsmO0drKV0RWZyi8kAcnLuKekaATNbjPj2odquSXi+5oaUzwoj416
	 sN1WktO21LQGz1YAzTJSEucTHPboQPCkE6CuKSmaw8R7QGhtnx8KbZSklGmzbO+rqFAij
	 5FrISS5kxHV7FyHNKpP3kuAxk4eA09m/QnhwKd9/wN3/WHYwFBSqDaifd7HGv6lpQjGEs
	 WJ3PvTnaGgMOHWmI4ZcqcnFbmaSHEV+pOuNRQS/d3TLJuVBR1JoceVsyUHQoukjaqBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Pf/NOjcH";
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3E9606A32D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 18:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E3E9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pf/NOjcH
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-5725b4210ffso1251263b6e.1
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 10:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188243; x=1797793043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gm6TOrzqCyvOXa0PgdRCSkJ4XZWymA2FMmjGvBepa7A=;
        b=Pf/NOjcHDzd+z9T5GjreZ5qx0MH/59ZGfRELipdXhobi5D81PEJowX/nU8x0End9/C
         BZJep4o44+pU4kZnnWIZY5KLpOog0fiBCiV+/k1UgEavFqOIkXZIc7yNvjTGH0fr/0sA
         cKyhsNNPg/bJwiWXcnB7wY1GOxO/WYn3Jjw4Ar4b6ecQkX8ZcIJeoAarb6TTOQ18JIZi
         vIfJil5CPDO/0q2mb862uIjSsx4LBoq+1eHhoMZqGgzGOKw1+9RYnXNoiaAD6tcwoNJY
         nhDjoU9jj/GeBXP0ArXPLfBJLkV7wQlliIZVcGElM+WNF2OJlkepq+A2zGBCRJ4TMol3
         64VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188243; x=1797793043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gm6TOrzqCyvOXa0PgdRCSkJ4XZWymA2FMmjGvBepa7A=;
        b=w1AQE1yRxoVFMk9qXJS7fTBqsm3g6L2TDhFDyOfbLRJzl+jOEMItLA+Ghc48MInEUM
         5SsB9jKTM9N0lY2NPqkCSziMtewRKZcIs+TwHgVS7VmAgAB9/R5J5emaf/soM2XfKcVw
         1pDFZwMHzPblN1ym5+iQxEN9aTJ3xWuD8BUJZt4ErEI/q0m1JQJJYxWawM7JOWCTsuEq
         RUKi+zLdJME6v5fXREgEQccPtQw9hye+QrIUSWTluhLvxiLh4zPM5ptMa8aDRrbEETMC
         bZmgvwD2zol8uHlCfmgeoJvPaNqd71ZepEXS9TeCaIsQP55NiGRo4vascdtUeIDdfhd9
         GXvA==
X-Forwarded-Encrypted: i=1; AL+hErHf58cJy/WyPUnkQRQrd3W1f1v+UCZdEdUE+6itX/UjkDIvu+xG6dgezcvSycSbpaoTKzLiMtsspngY@vger.kernel.org
X-Gm-Message-State: APuU4Z/QZdJRuQa41GdIUMgpjNDNFFMDkG1pNu+T8uTZVZyILys0qLRo
	MH5QNRtY44Wn66pEt4LwhP7riR5gCJYb50TEEtzpbaw68HrGJwDQIstJ
X-Gm-Gg: AZFdTZdA8/F3p3VZtQ2oK5VV6YTYGe6Rr4YO24XOTU7sd6OF21fnlJVLl73JFwa52a2
	XXNk5opHPPxNCHHFyX/ZG9bvQfRcNPYxvnhshUFASiEbce7LFQlVEcLoNfdqJJJ5kwo4QUIYOzF
	3HtJhF1NeI4rNMDAWSGHRGhXjcy0RZHo2gf7tnbH0QMRxKTbPJDdmaEjEkpudyNEkKl4zvMSNNa
	MiqzS0M2KTrGlrxhAi64Rk+VjQ05Tz2QDoS+ewiI3FfGsWW95azbqQ8WEN4uSsOHraDP1d1f+yt
	a9lqK/7aAfp6jf7eMQj7Y9M8NPYlwKLQOAqD0mGVaBNgSaW58mQa3vEBG/3s3wk/10+M8bKx1DQ
	fIwnkB6JUT5JP8mvT23Vnobbip1XTMA5reDXzYAFtSOkcCbPs53EZRSr8qpJ3/pNWyCByGT8niM
	GZqO1DFcaOYkqcXDsSvEMhwm2qxOMO37GHxIxyc2Vgq+ZB6LP8W9AX9pvNsqqLXCAbav7GKxyyi
	O8P0OlMhBJy0Nf03b8/+Ci58lsnsy+rdS1kRIoNf+7Wg5WjLlBStfCA9qi4pHOwia3BesHv+zGh
	kQih1dbQzHpDsZXFo4oDlB5WqvdpdSK76D5kPfkBFxE8/idF
X-Received: by 2002:a05:6808:4498:b0:4d6:9283:1df2 with SMTP id 5614622812f47-57fe9bfc270mr6074688b6e.61.1797188242932;
        Sun, 13 Dec 2026 10:57:22 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236f8fsm4356287b6e.17.2026.12.13.10.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:57:22 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 5/6] reset: core: use gpio_device_find_by_reference() for reset-gpios
Date: Mon, 14 Dec 2026 02:56:55 +0800
Message-ID: <20261213185656.204894-6-cyan2254650260@gmail.com>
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

__fwnode_reset_control_get() parses the "reset-gpios" property via
fwnode_property_get_reference_args() and __reset_add_reset_gpio_device()
passes args->args[0] directly as the hardware GPIO offset and checks
args->args[1] <= GPIO_ACTIVE_LOW.

This fails on GPIO controllers with a custom of_xlate() callback such as
tegra186-gpio, where devicetree pin specifiers are encoded as port/pin
coordinates rather than raw hardware offsets. It also rejects
devicetree bindings whose #gpio-cells is not 2 and cannot translate OF
flags such as open-drain or transitory.

Use gpio_device_find_by_reference() in __reset_add_reset_gpio_device()
to parse "reset-gpios", resolve the target gpio_device, and translate
the firmware arguments into a chip-relative hardware offset and Linux
enum gpio_lookup_flags bitmask. This removes the #gpio-cells == 2 check
for devicetree providers and the manual flag check in reset core.
Software-node GPIO references remain 2-cell.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/core.c | 61 ++++++++++++--------------------------------
 1 file changed, 17 insertions(+), 44 deletions(-)

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 38e189d04d..b39ed8b9cd 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -14,7 +14,6 @@
 #include <linux/export.h>
 #include <linux/fwnode.h>
 #include <linux/gpio/driver.h>
-#include <linux/gpio/machine.h>
 #include <linux/gpio/property.h>
 #include <linux/idr.h>
 #include <linux/kernel.h>
@@ -1006,27 +1005,19 @@ static bool fwnode_reference_args_equal(const struct fwnode_reference_args *left
 }
 
 /*
- * @np: OF-node associated with the consumer
- * @args: Reference to the GPIO provider with all the args like GPIO number
+ * @fwnode: Firmware node associated with the consumer
+ * @args: Output for the parsed GPIO provider reference arguments
  */
 static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
-					 const struct fwnode_reference_args *args)
+					 struct fwnode_reference_args *args)
 {
 	struct property_entry properties[3] = { };
-	unsigned int offset, flags, lflags;
 	struct reset_gpio_lookup *rgpio_dev;
+	unsigned long lflags;
 	struct device *parent;
+	unsigned int offset;
 	int ret, prop = 0;
 
-	/*
-	 * Currently only #gpio-cells=2 is supported with the meaning of:
-	 * args[0]: GPIO number
-	 * args[1]: GPIO flags
-	 * TODO: Handle other cases.
-	 */
-	if (args->nargs != 2)
-		return -ENOENT;
-
 	/*
 	 * Registering reset-gpio device might cause immediate
 	 * bind, resulting in its probe() registering new reset controller thus
@@ -1034,27 +1025,13 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 	 */
 	lockdep_assert_not_held(&reset_list_mutex);
 
-	offset = args->args[0];
-	flags = args->args[1];
-
-	/*
-	 * Later we map GPIO flags between OF and Linux, however not all
-	 * constants from include/dt-bindings/gpio/gpio.h and
-	 * include/linux/gpio/machine.h match each other.
-	 *
-	 * FIXME: Find a better way of translating OF flags to GPIO lookup
-	 * flags.
-	 */
-	if (flags > GPIO_ACTIVE_LOW) {
-		pr_err("reset-gpio code does not support GPIO flags %u for GPIO %u\n",
-		       flags, offset);
-		return -EINVAL;
-	}
-
 	struct gpio_device *gdev __free(gpio_device_put) =
-			gpio_device_find_by_fwnode(args->fwnode);
-	if (!gdev)
-		return -EPROBE_DEFER;
+		gpio_device_find_by_reference(fwnode, "reset-gpios", args,
+					      &offset, &lflags);
+	if (IS_ERR(gdev))
+		return PTR_ERR(gdev);
+
+	struct fwnode_handle *provider __free(fwnode_handle) = args->fwnode;
 
 	guard(mutex)(&reset_gpio_lookup_mutex);
 
@@ -1065,11 +1042,11 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 			 * and stop here.
 			 */
 			reset_gpio_add_devlink(fwnode, rgpio_dev);
+			args->fwnode = no_free_ptr(provider);
 			return 0;
 		}
 	}
 
-	lflags = GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
 	parent = gpio_device_to_device(gdev);
 	properties[prop++] = PROPERTY_ENTRY_STRING("compatible", "reset-gpio");
 	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnode, offset, lflags);
@@ -1099,6 +1076,7 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 
 	reset_gpio_add_devlink(fwnode, rgpio_dev);
 	list_add(&rgpio_dev->list, &reset_gpio_lookup_list);
+	args->fwnode = no_free_ptr(provider);
 
 	return 0;
 
@@ -1171,18 +1149,13 @@ __fwnode_reset_control_get(struct fwnode_handle *fwnode, const char *id, int ind
 		 * There can be only one reset-gpio for regular devices, so
 		 * don't bother with the "reset-gpios" phandle index.
 		 */
-		ret = fwnode_property_get_reference_args(fwnode, "reset-gpios",
-							 "#gpio-cells", 0, 0, &args);
+		ret = __reset_add_reset_gpio_device(fwnode, &args);
+		if (ret == -ENOENT && optional)
+			return NULL;
 		if (ret)
-			return optional ? NULL : ERR_PTR(ret);
+			return ERR_PTR(ret);
 
 		gpio_fallback = true;
-
-		ret = __reset_add_reset_gpio_device(fwnode, &args);
-		if (ret) {
-			fwnode_handle_put(args.fwnode);
-			return ERR_PTR(ret);
-		}
 	}
 
 	guard(mutex)(&reset_list_mutex);
-- 
2.56.1

