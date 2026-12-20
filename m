Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761696;
	b=wRpdwO4FrmWqnJqEqrsrZhJnJuw5C+BhpnEX09nOB5CeOQWP1AMZquZOZtFIoxY7PHl8
	 Zgs3wtWuv5Y5JhMghmY8gX64KgfkS20uFrjraX2DLNKaI4q2YMMYvr/7loAd/BG5xwqCe
	 K0HRSJNTKD04LnYnX3+m3kZf7eHMLFN3k+jy7Yef5+QQ5NfSWkO3B202KjR1zADKMvnoU
	 ncDEGpgR7yMOZyISshdwMmHzsp6ZIdWwxYBouqeUBDWC1KF8oBQIv91OVFoUglXjJ9A9S
	 Tk2uZSALY0qBEzRzwjiIcyADrl5aCgMRgPYGVmJF2SxzYZ82bBefobXNxRFJfKR1QxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bcv2U+pQGpLRvYvT0RQPH4akSZf7+kuylTqD1v/JGx8=;
	b=nc1Rzn+WrmMIRrzU28Q0CLTHa1C0j3s/8AUKxBNH3XMFB7pNjVzaxxioJsHYWlu1iLu9
	 PxqDqWQdQjIgMKsqx6bF/XPkH327cXNV6lEXSe6G9Gh+qLH+BN5UTXTVRqEKDyelj23mM
	 ev3kd4L6MmFk5gHvz1WL0ctwhFcCInidK424LEYKwmjJpNd1KtKEAAbzg1Ax033MVuYNg
	 QQGGbl6ZOtsAFm3NAXndaEZS7K+Ru8+8ZzJWhxJsr/F0gqq/ILXkNtGRi0lb71G0lQ8G4
	 0CvzX+D/hT0czu/q/EcOuQSQolkHt7Ry+kYmvUBSSL1oeHTJ60tQ6/u4shiB1mYhaTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vr4KYnJM;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983DD606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 10:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vr4KYnJM
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso11785265ad.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 02:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761695; x=1798366495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bcv2U+pQGpLRvYvT0RQPH4akSZf7+kuylTqD1v/JGx8=;
        b=Vr4KYnJMvSXgjNIQNOTV1meBtgjvZdJUh2Ozfp7Js4tB3/QSXGPhJrwBuH3COah4KW
         wG0Q/qMlrJfVnGtXiyI0LDEgLyxQShGN0ElhowwEumUhwH/Rdy7CNINFHNH2xrzat9AS
         JbG6oKf6BVCL/Gt6exWoMtdLd9hIaRa9GMQyBvGPpMp8WSfxfbo/VkHdgrroERu2FeMm
         th0e80UXF1sqjQps/CdhcgjUx6O8YVueknnV34P+HX5bvt/eVEbub0RjH8Bem8Kf6+st
         2P2XznxXkZCEHdGycY8EuviKiMaUjLS8PduHamnA7/rxfIkRMWJSFZ9vB5B9fTnmtLWX
         eQGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761695; x=1798366495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bcv2U+pQGpLRvYvT0RQPH4akSZf7+kuylTqD1v/JGx8=;
        b=lOTeBd53tT59md8HhU973GoYPGH/UKx4gFZhTNpAUj1Dr/w61/W8ikvF5lgP1PrBL9
         4nteju5Tplpe4heJmAY1Wan3n9FJ7zp8chil2Gcdsl/rDVc84hgiJ5uk3KnRMdDqy4bZ
         F2u4ARKNHRiv9XbG123K3V6hxjjixWxdHHETRJBGwrtInU8n6hYFctElG8W+RxQuE8Eg
         Q5agL5YdJeCyB/uOS/72/EAL0ihIF6z52G+BpIajaLhk9DLLPQwz1PMuAJGKMUg1+S9Y
         QLRgnuGevHPNSMxO18rzX65imzP+Jh5SMjnZgoCvQtepDyxFvEgjOVfARfoYihOenNCg
         Zn6g==
X-Forwarded-Encrypted: i=1; AL+hErHUfjhfe9rtWsNaSA4iJRWJLGghXnc8DUXlgPYTELoFOtFVGIB4Sr/QsNXgt4HCQD47cFXOrweFklA7@vger.kernel.org
X-Gm-Message-State: AB4q+uH9lcW6TOxTFz0LmCUc+Ssz9AAI2x8dGKyz3e3PDQCDCl+HBlX6
	OA6si1Jxrv0ecNk5w30MYnLqzWgjYnn6T0zEvIE8pKxdGptD1h6Qps8b
X-Gm-Gg: AZFdTZfsnXk4FNoQRzVhmAFnELpuCMEOBkTWwjzMNThObiNdxe5mvdOi/d2xUfKFnDb
	GLwHwL4Bps4fqW4ihfnIAEGSDYDvZJFaUST6ojVGbjdzi+IUjy9HS2F9MYtjpgg+1n2iVSsDR2o
	6luWKo8+LA3w06Fd5mXclJY0ut2jbR4MzLuSxt1yFlqO0VQ+fZLyzx+sKVMopWZ98dVfzE76RG+
	RFh/HuPsyLm280b0HDikNdLXpMUqPxge0I1TBCUzEaz5j4yIsd4Zf0hKpiGyvD/teA3yEp3aoCo
	zFJPO4DMIJgqd82BCWF38R6CYfJsqwQepyczP1cl+WdshU7TKtcV8YididF+clvMI9nCawIODLQ
	WpJ9NnOl5dx57ywwm/znuljEG25sDBh318IOzzlaGbDYJ3hWrQjwcJfOIgWrNvVU8R93VYQHTdZ
	BQqab9zbQ9nnS0S8pjAl3CZrAD5lj2QqoFPjHzYcyX+hshkvhUVc/G8XwVrWo/Fn0Bnue5k1oPf
	jbEx9/tAQrTK28ayuaoqaZf4sRqNvMc0ov0XNCiRN9O0wlP2PgGABneWnX8CT1qGCRJXJIZxz0R
	RPiIh4ySwXZOEhuYNhhcMATI7+wgI+Xf
X-Received: by 2002:a17:903:3d05:b0:2f1:73d2:801 with SMTP id d9443c01a7336-2f58ccac9f2mr32463615ad.29.1797761695039;
        Sun, 20 Dec 2026 02:14:55 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:14:54 -0800 (PST)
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
Subject: [PATCH v4 4/9] gpiolib: swnode: support 3-cell bank references
Date: Sun, 20 Dec 2026 18:14:05 +0800
Message-ID: <20261220101410.70485-5-cyan2254650260@gmail.com>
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

Software-node GPIO lookups currently assume 2-cell (offset, flags)
references and look up the provider solely by fwnode, which always
matches the first registered bank on multi-bank controllers sharing one
fwnode.

Add PROPERTY_ENTRY_GPIO_BANK() for 3-cell (bank, offset, flags)
references. Update swnode_gpio_get_reference() to invoke the fwnode's
get_reference_args operation directly with nargs = 0 so software nodes
return their stored argument count without prematurely falling back to
fwnode->secondary.

In swnode_get_gpio_device(), check swnode_gpio_undefined before
validating args->nargs (preserving 0-arg undefined references), then
resolve 2-cell references via gpio_device_find_by_fwnode() and 3-cell
references via gpio_device_find_by_fwnode_and_bank().

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-swnode.c | 53 ++++++++++++++++++++++++++---------
 include/linux/gpio/property.h |  3 ++
 2 files changed, 42 insertions(+), 14 deletions(-)

diff --git a/drivers/gpio/gpiolib-swnode.c b/drivers/gpio/gpiolib-swnode.c
index 304994c5c7..dc49bf54bf 100644
--- a/drivers/gpio/gpiolib-swnode.c
+++ b/drivers/gpio/gpiolib-swnode.c
@@ -10,8 +10,10 @@
 #include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/export.h>
+#include <linux/fwnode.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
 #include <linux/printk.h>
 #include <linux/property.h>
 #include <linux/string.h>
@@ -23,14 +25,14 @@
 #include "gpiolib.h"
 #include "gpiolib-swnode.h"
 
-static struct gpio_device *swnode_get_gpio_device(struct fwnode_handle *fwnode)
+static struct gpio_device *
+swnode_get_gpio_device(const struct fwnode_reference_args *args,
+		       u64 *offset, u64 *flags)
 {
 	const struct software_node *gdev_node;
+	struct gpio_device *gdev;
 
-	gdev_node = to_software_node(fwnode);
-	if (!gdev_node)
-		goto fwnode_lookup;
-
+	gdev_node = to_software_node(args->fwnode);
 	/*
 	 * Check for a special node that identifies undefined GPIOs, this is
 	 * primarily used as a key for internal chip selects in SPI bindings.
@@ -39,8 +41,25 @@ static struct gpio_device *swnode_get_gpio_device(struct fwnode_handle *fwnode)
 	    gdev_node == &swnode_gpio_undefined)
 		return ERR_PTR(-ENOENT);
 
-fwnode_lookup:
-	return gpio_device_find_by_fwnode(fwnode) ?: ERR_PTR(-EPROBE_DEFER);
+	switch (args->nargs) {
+	case 2:
+		gdev = gpio_device_find_by_fwnode(args->fwnode);
+		*offset = args->args[0];
+		*flags = args->args[1];
+		break;
+	case 3:
+		if (args->args[0] > U16_MAX)
+			return ERR_PTR(-EINVAL);
+		gdev = gpio_device_find_by_fwnode_and_bank(args->fwnode,
+							   args->args[0]);
+		*offset = args->args[1];
+		*flags = args->args[2];
+		break;
+	default:
+		return ERR_PTR(-EINVAL);
+	}
+
+	return gdev ?: ERR_PTR(-EPROBE_DEFER);
 }
 
 static int swnode_gpio_get_reference(const struct fwnode_handle *fwnode,
@@ -48,19 +67,22 @@ static int swnode_gpio_get_reference(const struct fwnode_handle *fwnode,
 				     struct fwnode_reference_args *args)
 {
 	/*
-	 * We expect all swnode-described GPIOs have GPIO number and
-	 * polarity arguments, hence nargs is set to 2.
+	 * Pass 0 so software_node_get_reference_args() returns the stored
+	 * argument count (2 cells for offset/flags or 3 cells for
+	 * bank/offset/flags) without falling back to fwnode->secondary.
 	 */
-	return fwnode_property_get_reference_args(fwnode, propname, NULL, 2, idx, args);
+	return fwnode_call_int_op(fwnode, get_reference_args, propname,
+				  NULL, 0, idx, args);
 }
 
 struct gpio_desc *swnode_find_gpio(struct fwnode_handle *fwnode,
 				   const char *con_id, unsigned int idx,
 				   unsigned long *flags)
 {
+	struct fwnode_reference_args args = { };
 	const struct software_node *swnode;
-	struct fwnode_reference_args args;
 	struct gpio_desc *desc;
+	u64 offset, lflags;
 	char propname[32]; /* 32 is max size of property name */
 	int ret = 0;
 
@@ -88,13 +110,16 @@ struct gpio_desc *swnode_find_gpio(struct fwnode_handle *fwnode,
 	}
 
 	struct gpio_device *gdev __free(gpio_device_put) =
-					swnode_get_gpio_device(args.fwnode);
+				swnode_get_gpio_device(&args, &offset, &lflags);
 	fwnode_handle_put(args.fwnode);
 	if (IS_ERR(gdev))
 		return ERR_CAST(gdev);
 
-	desc = gpio_device_get_desc(gdev, args.args[0]);
-	*flags = args.args[1]; /* We expect native GPIO flags */
+	if (offset >= gdev->ngpio)
+		return ERR_PTR(-EINVAL);
+
+	desc = gpio_device_get_desc(gdev, offset);
+	*flags = lflags; /* We expect native GPIO flags */
 
 	pr_debug("%s: parsed '%s' property of node '%pfwP[%d]' - status (%d)\n",
 		 __func__, propname, fwnode, idx, PTR_ERR_OR_ZERO(desc));
diff --git a/include/linux/gpio/property.h b/include/linux/gpio/property.h
index 0d22093080..54068be5aa 100644
--- a/include/linux/gpio/property.h
+++ b/include/linux/gpio/property.h
@@ -9,6 +9,9 @@ struct software_node;
 #define PROPERTY_ENTRY_GPIO(_name_, _chip_node_, _idx_, _flags_) \
 	PROPERTY_ENTRY_REF(_name_, _chip_node_, _idx_, _flags_)
 
+#define PROPERTY_ENTRY_GPIO_BANK(_name_, _chip_node_, _bank_, _idx_, _flags_) \
+	PROPERTY_ENTRY_REF(_name_, _chip_node_, _bank_, _idx_, _flags_)
+
 extern const struct software_node swnode_gpio_undefined;
 
 #endif /* __LINUX_GPIO_PROPERTY_H */
-- 
2.56.1

