Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453064;
	b=rRk+Lgz9SyU+J56DyQI7+ZiCxzmAX4wmSdnViYeRDiMshlSoi9bHeY1x+OV8xmEgMFdZ
	 er3n1A6wp0VPQoH5wqWnWzxENOir48lbvfhr5/f2lbr6gkgh0JWo07rioUb+8Q2OGHEWz
	 bWGviVKvfswnHjaZ+lYufFMBjFkrRYhBJ08iZhdifDB/H5Im1xDbi97N/Yj14eY7pfxUZ
	 Fd7t/Nz9mC3SEY5Ja6qJgQmuxXru0CB1h5BWW8EQgRuch9B4ifYe1b8JCdby7r5b3iUrE
	 ecfhM1MhhJFr+gtPnbK/kZrqjf8cncN58WaQ+8lAoggjgrOI7Pwk6jHWs7rwXW2i8Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DgNN7ABhDTwNcOFZoFqtPDRaAES6H78QdSw7h57mMQw=;
	b=JcMCqpSEA8YD3ko/RLZ1PHPSS7jJem6T7KlCHMqB2QBe8sIkLYyYvLe7kds1H5Zj1KOC
	 6deSFQD5J2JEE88RcHZuB8/dTPPEZjLhOEklw4LM9oIxSmAei8Qeq8YWMai34Eks+6K8p
	 0uxaHACc/ZNFyzXa6sYfkFxUBuAQgaKFnTpRXqP8qPWUisNGPzHpROKrUtO7Fwq9N56xo
	 CZcI0xkc1h6IkrTx8QrtSBCl+gXZq20NqSRsOIryaePY1xz/hdhtsrA9es0Gl79aaezhU
	 nMYN87T7LkAjSSg0stf8x8GH8wM9C7upq4QM6yD2JBz19n2nQcSRO05gS+29FqyDMSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyU0pZoa;
	arc=none smtp.remote-ip=209.85.214.196
Received: from mail-pl1-f196.google.com (mail-pl1-f196.google.com [209.85.214.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385C3606A322
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyU0pZoa
Received: by mail-pl1-f196.google.com with SMTP id d9443c01a7336-2e9ae391a05so12201025ad.1
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453062; x=1797057862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgNN7ABhDTwNcOFZoFqtPDRaAES6H78QdSw7h57mMQw=;
        b=uyU0pZoa3i5cqoVVfTMko007bRVWE3mAuwJYPi8n7wbL366Gem1OI9PuevUAoNwnsn
         A5FugFcceGY4BNEMc87lUBFiJHDLNrDtZLVCanrllApcIEYvgW6AM2VDkDIuk1nmjafE
         RyZWmrEnD35jJRXxeqEqcIDRbOyRkp4d1NxkUrJEEO1gCTwQVtyOO1zWcrmD51AIzb4z
         ++dwBSIG6k14By1MVcOGJZLArb3xMvI5X8uShhjbYR8j8xaClqOwocslrRQsvshdmmoW
         D/EFubi15G/IFGlu7L6x9rQwNCMdgXQ1M+Hi2PKuZmOsGNuxJlgXZ8zKK/zCgF32v1mY
         LJfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453062; x=1797057862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgNN7ABhDTwNcOFZoFqtPDRaAES6H78QdSw7h57mMQw=;
        b=Q2HuElhyfzWXI3SLynL4IMn9mdx1V8089KaJQ0MfQeAE3L4PcXm5ZFLZ8nfbP83JnY
         vH28NOBEH1nF0izEvcnyWGSc1YVndtEO3u2RAhyxypv7xbYG7+X/Vrr7KwAg9xkDWFLc
         JYCpNTue4rLdH0buPcqD1l7GHJIjDhxLTR3J/cwYXAaSq4dusoaB5YRQST338NkxWDhb
         3hxT5KK0dtZtW4pxSG7jTYGwFRZ+5IumIDmsNGu6cs0u7Xt+dG6fcM7M37sIYRN2SUA4
         PurTkFz/46I8THSa9ZR15TDeTRmvmBRC2MZVFy8rC8u7bggAl3jDrmJML78fsE2EgPPg
         1Bsw==
X-Forwarded-Encrypted: i=1; AL+hErEpX8pRE+Gick2wJvvhmmfxv4V7XtuBpKbKvXwuKD/dXFM1EizsI131PKrq1TaV34+BcDCfPOJIDM7b@vger.kernel.org
X-Gm-Message-State: APuU4Z9HANHP8WzvU4EZcALxI7EkfE9vVw94iL1hYnxfL9wW2D/GUfVN
	njGUoKHdD3cQLiRQBWsAhdYHHlA9M1aRYaE6i9MOfxsTOB6ENT96X2CS
X-Gm-Gg: AZFdTZfbsJGxTgexRnGWAuqNTkin/rrsDjqYJoVK2jKalfjvrOa3P6v2nqKfbLjjh9P
	TNK1uBMQNtydxAW2R+uMwMo0oKVgesPAZTVaHad3Sq4hSN/p7YX9U+iJ8rukGykTAAmymhXt7S+
	3mKrJchJIcaGW3dSSjlFkzW77FRquQULB22Hs/+ENfvursdcqnTr8xwKLpoIjD+qBooeWPZ5u8e
	4syXBXAyCUMR20RqmAmSZvz97v9p00lSSRGRoa+QqYJNUs+jVL26Kr+XItXX5v9o5X5s9Dl8WZH
	fjwNksX9Qvw1LPjP/OcZkIPNmV9V1iy2+oSwBMrgeCZ++r4asIm63P6M3mYR8HGUhQa3IvykJW3
	Wnb/wp1qJYz0+0YQ8FiSdOCro14MI888mcLbe7+GBfSG6t6DJrtgoMRMjo/UjmjwAshAByd0GvO
	tucPQR0rEWWdSn5uP1AWZzoDS384NaG/hZi4Lz0TEE11FQTZETfJCouZkPF72NChEmSqHlPXh+x
	X1mA4mq2VuIEQwKE8gMLKaJnBMiTk3Zrc14MWntr+TSEozsO5KmFT1nPtEaT4IFF6CPE4/HZdLi
	0ep9lCCQfBepkYE/Q+iPs1RZ9Xr8yiw697V7I4Z3DqFIFOgHrqc=
X-Received: by 2002:a17:903:4b30:b0:2f0:eea8:bc05 with SMTP id d9443c01a7336-2f1971ba255mr46734705ad.41.1796453062412;
        Fri, 04 Dec 2026 22:44:22 -0800 (PST)
Received: from AERO17.orionisli.com ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9d99sm23235125ad.16.2026.12.04.22.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:44:22 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/5] reset: core: translate GPIO specifier via gpio_device_find_by_fwnode_args()
Date: Sat,  5 Dec 2026 14:43:55 +0800
Message-ID: <20261205064355.137581-6-cyan2254650260@gmail.com>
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

__reset_add_reset_gpio_device() reads the GPIO offset and flags from
args->args[0] and args->args[1], rejecting args->nargs != 2 and
flags > GPIO_ACTIVE_LOW.

This fails on devicetree GPIO controllers with a custom of_xlate()
callback such as tegra186-gpio. It also rejects devicetree controllers
with #gpio-cells != 2 and does not translate other devicetree GPIO
flags such as open-drain or transitory.

Use gpio_device_find_by_fwnode_args() to resolve the gpio_device,
hardware offset, and lookup flags. This removes the #gpio-cells == 2
restriction for devicetree providers and the flag check in
drivers/reset/core.c. Software node references remain 2-cell per
swnode_gpio_get_reference() and return -EINVAL instead of -ENOENT when
nargs != 2.

Fixes: c721f189e89c ("reset: Instantiate reset GPIO controller for shared reset-gpios")
Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/core.c | 37 +++++--------------------------------
 1 file changed, 5 insertions(+), 32 deletions(-)

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 1ae7ca1e85..35e0050f7e 100644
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
@@ -1048,20 +1047,12 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 					 const struct fwnode_reference_args *args)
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
@@ -1069,27 +1060,10 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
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
+		gpio_device_find_by_fwnode_args(args, &offset, &lflags);
+	if (IS_ERR(gdev))
+		return PTR_ERR(gdev);
 
 	guard(mutex)(&reset_gpio_lookup_mutex);
 
@@ -1104,7 +1078,6 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 		}
 	}
 
-	lflags = GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
 	parent = gpio_device_to_device(gdev);
 	properties[prop++] = PROPERTY_ENTRY_STRING("compatible", "reset-gpio");
 	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnode, offset, lflags);
-- 
2.56.1

