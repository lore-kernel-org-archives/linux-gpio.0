Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761712;
	b=oFRkH6n7q3cdmARUPEeOVT3p2IKnG4oZa2K/YR4a9WmIC/rQQuBKPPEZtkuUM43JWu7k
	 Yc4zjumq0KNuLYUa4HZa3jLolIRmGR+91U9P3UjswIyn6jV338b0MfgGWNytsNKeYCGw9
	 w0cPoLP5WGguNTd+dRLRFBfr6KYYEKoy5T7D5h7+AVXLo8318DyzOElFrxSkXx9rfNHxb
	 Xo7MUE3fFNAF6J6cPr/HPOhVt0j9JvVi+dyyKysM+70esaL7z9JFaNTMEHDKA/8h+N31m
	 QVt7WWxyohYSGhfeilk5gS2H9ow9QIv1xcePcOhovf+efTFKPqgy2be3aU9ON2NEZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AN5Vi/LqMmIJu/3tdri+SfN7HtJhf/X1sG8JaD80Iyk=;
	b=XaPv/DDFm+q6mhksHFzQCKWTOGrsK86PcTCTxmtLcrm+bHY1v+160/8XrW/5GK+ocPfG
	 B2Urg2WVGm0Jab4s7NRpg5dYFAPx2tkuOIKBEo/mXf6TwNdIL/VJoL9AlVhCeA96bctjo
	 09aD+RLJ1eohuraezlTEXa3UCf0Z0MqN2Z9qe7R2oUnwZdECPMzXV8KBjhOXuHDjCKOSE
	 DNdp7LFksCrjckuqIFc1Pd72si6KN5/7ciZaeVZ/uWKWL/xAoeh9g5tL+x5zOaux5S3gt
	 /7dMxIDZ1JBVWnyQhCAJm8BxkX7B4oVQ2ANIYUqo2rAeBldmv7WXeK8qqPixpTI8dhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHF9IpjO;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A6A606A334
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 10:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A6A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHF9IpjO
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so15130325ad.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 02:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761711; x=1798366511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AN5Vi/LqMmIJu/3tdri+SfN7HtJhf/X1sG8JaD80Iyk=;
        b=bHF9IpjO7SqvyJNnRjjInwk9co/cwiLSpLTOAFPjLoqwoaJVoE+ztxww1AeeMlxnjz
         ehdKHx0DBC6V/Myuy6KMXSsG0OpO6TetfeuyxXXGpo0JDficlwVOd+20erPK+wOgFp1A
         SKyShStDW0/CRPIranQNYdjB3Tm+cRPgR1w/a9vkwI34Gm0RyQeLtF2hf6emTzOBMpG6
         UgM7jZqY0qsCxsYR1b4tBJfs04JjVNW+56/A7gu8vQmCuSujn7uBvupWlc5h4gLwjWLe
         iDdfWXRxRmM6qLf0brQqKCCHYwne6xgs5wm97/G15+zriImbbBTevVPl1l252vvVCnTP
         iqgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761711; x=1798366511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AN5Vi/LqMmIJu/3tdri+SfN7HtJhf/X1sG8JaD80Iyk=;
        b=ZDeCKcL3ccH+jQKDiZgEqb0sWsPQPIt6okA9odIuZ/EAqzVr9emJusymNJr3On06Gz
         Cb9LQ39FiiA6dKZOL7t5DOJcOHrsF6U10E0v2uWXoHOJiYyiuxEqUFlhpGTNcbl72ewg
         FPl10rrwZWcZPYMHAvq6Tns9YfMUZm+bjNbwwBM6udSc159gVcD8o9y5aTEPxcQAK3d/
         ScZkFnjUT8ho2kTJYTRHbnI6PlFFmIda6oOtNzH5dxndIJdOertgRFoTTgaREcq02AGi
         bD7c+bcvtcdydinDsfm8688eG5jvPszyEyfXwCA3MczRowqAA4KRSnnqb5vJfkpfbc8k
         sB8g==
X-Forwarded-Encrypted: i=1; AL+hErG32QuEfJdM3XCZFmjr9l5uJK2zFa/VyfUrhYE0DeqhfGKZbrZnGGkHsUwKmLx5bygrWBjKIdd7HCvj@vger.kernel.org
X-Gm-Message-State: AB4q+uGxAyVurY73bnoICzauOJwmJ3hYj34iVUj/gI9ETqAmJB3rw31c
	9P3u2jHB1f2Riw5ONkZb//AhsIQaq5H4luyrGhowtEKBsW0gqKT7YjSF
X-Gm-Gg: AZFdTZeV0jei9xmWyQLO21tA0LJAC1czDAFPfLE/gCG8u7kTCHQJXdtRRy0HgPw0z7V
	svUGkWUk3zMiUzN7XDajjI1d1CxyHejKRGGUN3IWdvSF11tvT8FInDA/sgLsOrUAHWSVxVU+pap
	UeXPE5+jQMA2zbX2tyE0bi9z/bK/RsBP02aUHwSoJs7cECERXR4J7kZjS35VhVNbw6qc1d9LBzw
	/Q167v2cYsRAJTx7aYDYvs1C2MMof2bLImzU9Qaah6NlOW4K1noeykaN6QWaK38vOm1zTpUdwbv
	dZAkNjTWbQiXXpfLfjxDAiV9h85Ww6X09WQ7rEAPoxejN+ghGfNg8O+QN1uifpMxA09j1zhKJy7
	mZkVos5T4576mG/8QvZWx5K2Vgcg8k5GeSdVKGoaVMkFv1he83gltBjjunmqpM0hCmukBNCwtJx
	GpoxuMueBp878bMCJ4AmOns1IOYm73Rr6DOB0X4CJVfy0wJdJsi+Jam0b8kRh2PAhNjzN4plRp9
	YPe21fIrsnvtIHmonmVD2tHrrzQKb3DzTWp6JIaSFy0aZMB4E5DGy+keUpgeytzifF4Vwe6HHTc
	2eTv3dltDJ9ufLzFu7kVJLjTX6RcbsQF
X-Received: by 2002:a17:902:db04:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f58cfdb429mr30932265ad.66.1797761711110;
        Sun, 20 Dec 2026 02:15:11 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:15:10 -0800 (PST)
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
Subject: [PATCH v4 6/9] gpiolib: shared: match reset-gpio against translated entry offset
Date: Sun, 20 Dec 2026 18:14:07 +0800
Message-ID: <20261220101410.70485-7-cyan2254650260@gmail.com>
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

gpiochip_setup_shared() translates entry->offset via gc->of_xlate() when
an OF GPIO chip is registered.

gpio_shared_dev_is_reset_gpio() parses the consumer's devicetree
reset-gpios specifier and compares ref_args.args[0] with
aux_args.args[0] from the reset-gpio software node. When reset-gpio
stores the of_xlate()-translated hardware offset (or a 3-cell bank
reference) in its software node, this comparison mismatches on
controllers with custom of_xlate() callbacks such as tegra186-gpio or
multi-bank controllers, and gpio_shared_get_proxy() hits WARN_ON(1) and
returns -ENOENT.

Check ref->is_reset_gpio, resolve the reset-gpio software node via
gpio_device_find_by_reference(), verify that the resolved gpio_device
matches consumer->parent and entry->fwnode, and compare the resolved
offset against entry->offset under entry->lock.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-shared.c | 74 +++++++++--------------------------
 1 file changed, 19 insertions(+), 55 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 8736045ef5..8c7562a3df 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -386,14 +386,16 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
 					  struct gpio_shared_ref *ref)
 {
 	struct fwnode_handle *reset_fwnode = dev_fwnode(consumer);
-	struct fwnode_reference_args ref_args, aux_args;
+	struct fwnode_reference_args aux_args;
 	struct device *parent = consumer->parent;
-	struct gpio_shared_ref *real_ref;
+	unsigned int offset;
 	bool match;
-	int ret;
 
 	lockdep_assert_held(&ref->lock);
 
+	if (!ref->is_reset_gpio)
+		return false;
+
 	/* The reset-gpio device must have a parent AND a firmware node. */
 	if (!parent || !reset_fwnode)
 		return false;
@@ -405,62 +407,24 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
 	if (!device_match_fwnode(parent, entry->fwnode))
 		return false;
 
-	/*
-	 * Now we need to find the actual pin we want to assign to this
-	 * reset-gpio device. To that end: iterate over the list of references
-	 * of this entry and see if there's one, whose reset-gpios property's
-	 * arguments match the ones from this consumer's node.
-	 */
-	list_for_each_entry(real_ref, &entry->refs, list) {
-		if (real_ref == ref)
-			continue;
-
-		guard(mutex)(&real_ref->lock);
-
-		if (!real_ref->fwnode)
-			continue;
-
-		/*
-		 * The device associated with the shared reference's firmware
-		 * node is the consumer of the reset control exposed by the
-		 * reset-gpio device. It must have a "reset-gpios" property
-		 * that's referencing the entry's firmware node.
-		 *
-		 * The reference args must agree between the real consumer and
-		 * the auxiliary reset-gpio device.
-		 */
-		ret = fwnode_property_get_reference_args(real_ref->fwnode,
-							 "reset-gpios",
-							 NULL, 2, 0, &ref_args);
-		if (ret)
-			continue;
-
-		ret = fwnode_property_get_reference_args(reset_fwnode, "reset-gpios",
-							 NULL, 2, 0, &aux_args);
-		if (ret) {
-			fwnode_handle_put(ref_args.fwnode);
-			continue;
-		}
-
-		match = ((ref_args.fwnode == entry->fwnode) &&
-			 (aux_args.fwnode == entry->fwnode) &&
-			 (ref_args.args[0] == aux_args.args[0]));
+	struct gpio_device *gdev __free(gpio_device_put) =
+		gpio_device_find_by_reference(reset_fwnode, "reset-gpios",
+					      &aux_args, &offset, NULL);
+	if (IS_ERR(gdev))
+		return false;
 
-		fwnode_handle_put(ref_args.fwnode);
-		fwnode_handle_put(aux_args.fwnode);
+	scoped_guard(mutex, &entry->lock)
+		match = (gpio_device_to_device(gdev) == parent) &&
+			(aux_args.fwnode == entry->fwnode) &&
+			(offset == entry->offset);
 
-		if (!match)
-			continue;
+	fwnode_handle_put(aux_args.fwnode);
 
-		/*
-		 * Reuse the fwnode of the real device, next time we'll use it
-		 * in the normal path.
-		 */
-		ref->fwnode = fwnode_handle_get(reset_fwnode);
-		return true;
-	}
+	if (!match)
+		return false;
 
-	return false;
+	ref->fwnode = fwnode_handle_get(reset_fwnode);
+	return true;
 }
 #else
 static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
-- 
2.56.1

