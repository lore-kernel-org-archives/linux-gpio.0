Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453056;
	b=SdGbyQ3VUFuyfmlWIjaIyNo6M1uvnpKVIRzaNEQvhcgP1tsiWxtuqqKPiVk2KwDT10ra
	 wecsK2c/ON4E2+0v29WFgOqRtEHFLXqFPpJ9vLooIp2LOUwRQ39mvYcJxJNIKwRfYTm1k
	 TuL8u+TX9SJliQfDmqe5wEGOh+69JSE82q9Pef3euEuoB52OKFIee0phFaNkCRlISt+q8
	 8+rzSB46kANntLUTpVFgwcQtmyM/ihmeck7DZfGCpDdhF25S4RZfLkzCNpDTPMHX/dIEf
	 yerHUhu962hd/QqXwoJbEQH9o/oWSCHtR6ZxuFphzLqZnQgKSPPI4acPctbSvNZUa1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E+4F9ROt/Zp1yBBJN1Kl8RoxhRQzyWivR6HVNROYkp0=;
	b=Lhz9cz8vbaQNQFSTv7CBYE3CONG2FmgmvLL451BdOTQF4VLYA4GFMkplx3kRQBptJYUD
	 aoEkhi5mGI5OiFXawRbdZrrdgUEBalmNMb+3RgF67g1X1zWqsUoykx3LO1ZRm8dhJP8X9
	 i7TNQWGuyrlB00HT3cdCE8TaP6V5y+uVdJEbBy+4quZyYE5XikQVbX0Umwd0GYn+inEqa
	 mZQafGOTb8TiDVysYuju3qiIIQ0afxuYD3JecID1WwTjFiNdf0jM1IkUzVKT9YH9Hn7cz
	 Tvf8Sd7OVvr+Y4ArRZ3l5V9gpg3gHzBzZVxg6r9gL9t0/8PetTFd/bTwKy2BWpnS94g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4EgCrRL;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE17D606A332
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE17D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4EgCrRL
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so12668185ad.1
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453055; x=1797057855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+4F9ROt/Zp1yBBJN1Kl8RoxhRQzyWivR6HVNROYkp0=;
        b=w4EgCrRLoaxued5zRxjWIKXlKwnNesXfLCzhbEZ1Q/K5QLzesaBxaOndfR2nL43bWA
         Uz9PqNUvcmZASNKBbBGVdpB2Mp9b/O5j+4MY7NVrDayNhnZpZ4eh1PaLGpX3yFt/jksx
         Uz3YmE2Rz+Z1K624hEErIM+TFEMQE7OduNFh0WrZw1EptHEH8KRZaCKcHQAlXNaQgyZo
         SBUaGvpOBiFXsp4eVLbiwbdUthhw04aGKP/2SrOzoLY1ox5MVsaXIvvv5y70eun4gT8m
         joVuhrvbIXycZlNPQlQug8F5VSiesW0nCWPyoU/eKv8sUs+B9RcpjKtk146oDXNodOJx
         ngcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453055; x=1797057855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+4F9ROt/Zp1yBBJN1Kl8RoxhRQzyWivR6HVNROYkp0=;
        b=isyH4+DlWYVrzJPabATbkghUR/1+kZv3kSqqLAc+pyzyCxQj2pKl/qjCrkvEXbRMIn
         hoc+U3pkhXCxhYtA+F5U7g05BSL54+fdHMuE+bllKAadBU5OpcitxirfInm6/IrBWW6t
         34LLkpOYwOKmdooQxptkCtDeWs62omxERwPraPgD1CB3qS8V1fH5MR0PZkTKKCzvY1BC
         pSGVSDJnb3Isd30vRpMG69M8e68gwJ6ASUJ3ulCZuF+y2GcKRxLSvaQEC6+BhiSk2w6W
         WGeXDMwHbe/xDlyfOlHqVjjarZ0dDIcDeKgtPdc+ESdCBbam2mYvh8Nl5Tdn14vBWk17
         0IDA==
X-Forwarded-Encrypted: i=1; AL+hErG9laf/+4I1a07n35wg5KZxKgydh8HcRA+2WKjntbA85tFK6LxqF7N9Zk/UcEcK2h5tJtkCO5hpdwUT@vger.kernel.org
X-Gm-Message-State: AB4q+uHwXMsHxljbkownK1ZAslu+QseHI4zHR5sHGkNSRxLCetsFEsRq
	DQb6HPKDyIftv2A6eRuY9BBkXig0TojQzO9OIVOWeCeQMy+iz48uWaeZ/Qv4a7vhRFaAXbKfKBE
	=
X-Gm-Gg: AZFdTZckTstv0v/F/aLGTaVWO/dsE92Mo0VVbFH5Mv1b8UTZLL7fS2qgk0Qoby6Z6i6
	N70ao83su6vQactNZD0WMvBa0dOzdFRsDfDOZd9v5YJ2mXPIitrtSkCIxnAv+izyjdaSqe/iI/0
	BBt934tleYrK5LvH8sdJCMSdyxVCFn5HcHaqhhUhXFbJPmcOVWvNxtJl47GQnJG0k09TbtWfOyy
	CiC9is+qLasVGA1jT6it62G5r5rmpT5oFVU6/wOabwiNGlBzXkeF7aAt998QVWtWnzxtJpPwLKF
	RjkAodzujn2aZanqIHBv1VR4ycs9mvcQedJzsT1n2rNZyha/lVZHd2fXMww1vmdWUjREP59TZaa
	t00ohPkLlJF9uau1Y/FOPv5q3zjqzoI3SrM5UYzP+sr6aVQTx+84cK/J/b8lkSNlaPyD6FpeKeE
	YnVgPUXZvOmn1KMnB9BfX60Ia5CwN7Z2sIHRonbXxA18JLnecs7WolE1RhoTiOcjxtM2BgU8Uwh
	2IEQRBK2H63or0sCDSDFgb4/uJzK1QVbIIdZuBtf9jkav9yW9mxZyqmvnQce4WPAFprnJierenH
	TcvY/bhTa6Okgwj/GCaDLqdt7o7BIQ==
X-Received: by 2002:a17:903:2286:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f1ba139d5fmr47733375ad.14.1796453055114;
        Fri, 04 Dec 2026 22:44:15 -0800 (PST)
Received: from AERO17.orionisli.com ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9d99sm23235125ad.16.2026.12.04.22.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:44:14 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/5] gpiolib: shared: match reset-gpio against translated entry offset
Date: Sat,  5 Dec 2026 14:43:53 +0800
Message-ID: <20261205064355.137581-4-cyan2254650260@gmail.com>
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

gpiochip_setup_shared() translates entry->offset via gc->of_xlate() when
an OF GPIO chip is registered.

gpio_shared_dev_is_reset_gpio() parses the consumer's devicetree
reset-gpios specifier and compares ref_args.args[0] with
aux_args.args[0] from the reset-gpio software node. When reset-gpio
stores the of_xlate()-translated hardware offset in its software node,
this comparison mismatches on controllers with custom of_xlate()
callbacks such as tegra186-gpio, and gpio_shared_add_proxy_lookup()
hits WARN_ON(1) and returns -ENOENT.

Check ref->is_reset_gpio and compare aux_args.args[0] against
entry->offset under entry->lock.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-shared.c | 70 ++++++++---------------------------
 1 file changed, 16 insertions(+), 54 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index f34315a205..1753524544 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -361,14 +361,16 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
 					  struct gpio_shared_ref *ref)
 {
 	struct fwnode_handle *reset_fwnode = dev_fwnode(consumer);
-	struct fwnode_reference_args ref_args, aux_args;
+	struct fwnode_reference_args aux_args;
 	struct device *parent = consumer->parent;
-	struct gpio_shared_ref *real_ref;
 	bool match;
 	int ret;
 
 	lockdep_assert_held(&ref->lock);
 
+	if (!ref->is_reset_gpio)
+		return false;
+
 	/* The reset-gpio device must have a parent AND a firmware node. */
 	if (!parent || !reset_fwnode)
 		return false;
@@ -380,62 +382,22 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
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
+	ret = fwnode_property_get_reference_args(reset_fwnode, "reset-gpios",
+						 NULL, 2, 0, &aux_args);
+	if (ret)
+		return false;
 
-		fwnode_handle_put(ref_args.fwnode);
-		fwnode_handle_put(aux_args.fwnode);
+	scoped_guard(mutex, &entry->lock)
+		match = (aux_args.fwnode == entry->fwnode) &&
+			(aux_args.args[0] == entry->offset);
 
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

