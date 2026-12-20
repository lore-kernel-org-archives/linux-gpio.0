Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761721;
	b=IjXKWYTYIUKPDkEv6LVJl0m5fNAlyzHJ/dnFl03GPuwUf9wcKnXgmQEdv1s9QZFGeR6d
	 G5raNXeMKT1t7FUeXBh5PDH+EeT5AP5TsodpxeIbQunqUsshVfZQbKIunyLd1I2KAJz/T
	 VR4m/6I1MghI/BB98zaVpX17ZJy3niE3LZDLa7BDpvce91a+xyzhZSP8vk6rZMt7LO7+1
	 5rNV4unTAWA3iXj7OFrZYSPt3OpKroSdFv22jT1VrG3rD7nNUfS1OJDJAOwfm92wigQ25
	 JAVbgRDtb/PC83ifvHn9nIWBSXNzLWeOaJ+I1ddg+/7bYcLCm/z0wcYUnaLnHO2lYQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
	b=xerKC95Wbx+DBmR+sauzu4b/QTphs4q+Ed0yo7nElmGYhYVPPVtoG34BIiQg/rhnW3jV
	 5QZdEG/Xn0z+uB6s01mkTj0+gASXkwg6xqkKFW8451QZK64UwMloaHoS0bjNGrzuO8q74
	 c1mrqd6cl+qtP9AhrBwWCT3HaB+Zj27rHIDvtndQPYXLsyEEgV+U+pNDZHD6IeD1Ip1DZ
	 W7pgjBgGZ73827D7ZWuBKiC5MbNoZZYyldfaNzT2MTot0tihQTKJGjSryPbxeEO6GP3Uw
	 Inpv2RX8noCvqmvMIA0HdW9ZdoeEFSGv7JsVNjLEZOx1NbxkJEIaGpfRBQCPYBEL2tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPUPF7nI;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467C7606A334
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 10:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 467C7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPUPF7nI
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f547c20a19so28248285ad.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 02:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761720; x=1798366520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
        b=lPUPF7nIaB3Kly8Kq55WEZj0CQ3dZMbY4xZm1GgjFH0bJi9Yw+mHUCwWVGk34GXhPq
         YHu/UExRSf+64zmY1h8a7P1PpdXzLcPrE7idTKAG7P83iEkbDChxI+05JybcTPlB8HXK
         4f7KXTLmGvJZlJm8sgty16d4YFsdMLhjtH3GqZJBDj71PKA1R5eM1VE/y/WmReixRF3Q
         HJ2kiaAxTAK7gHaDxHYA6mtJ+fOlHcggsD6hLfY0CeZj6byvcmJR0FR7fDfHrIJZD1Nw
         uZ317JlPgfdnhMMMlz516hmYuYng4hw3zHW9ybu0GZtN3hUs92LoTTsAoyBB0lCz6MJb
         Tp/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761720; x=1798366520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
        b=gA/lPOi+uw/kpnaBCw7yhpb0aA7JoLiMqGf4XTXvBLaK9rVe7Ds3DKGvuiVHPH+CnH
         LHX6uKkT1mxZdtx6ZRMOXe9dSSVyt5YhZyuxfnvbN2NcE68LYu1AT7PyQ3dUnvNzr29t
         F0kfVQ7K2VJ6WLCJSU8sh9cV5PLRrf2VEIXZTF6MAh9jx1tIlIS3dKbpADdDjAQlEv3e
         dE7YD8iC8hf734O5DVZ9jSq04v/o1XHxRObX5P/dnOqkx5XajaAHxiEO0rgjthDnY/Af
         tFLEmijzxy43bQiZaeN6zv/UeBdlZsUm8fTJIjjSvzf5Hn2GIOxgaegLQ4QlGR80cKnQ
         zMYA==
X-Forwarded-Encrypted: i=1; AL+hErFCWiPCJrQKY4+bzSLPNGdJAhtAWVCku1laVJrk6EGd16wx8j4jXF/x1u3QH2gizP0sFfX++qIGPLnl@vger.kernel.org
X-Gm-Message-State: AB4q+uGWcKVv5PUTe+LB+cxCDivARJ14oX1mcFpYWJjl5Y6URbRjt02o
	GCP3IqU6vQSKxZ8wGUR2Bt38CHV38JIgAXDgXD8eH82zpvL2h4+WFioc
X-Gm-Gg: AZFdTZfwyVrnc9eFQCj3wBphsWgxI6ASzkdWRhH9bsrlOuRbxyn5JKHimT9K9+rX58A
	UZt0l56qjME5LMIgEw25QPR4qVoqK6Z0YJMUtoLHmkXL8UWBCzNvxVYOxwJD4T+pS2vNj86Idct
	JVGXYK7OVGuRSQ10gzg4GwhCA/ipEhCLdNiy9oNo+JZfvAs4smcpLzTYIS0/T+/Zc1zcQLuQE4K
	PKgPrtyoCmd+mCINHDVyAJxBKiyOOUb8n9VT3Rn/ZBYO4djlK5SricIukafsn/9K7+RNynU/ULR
	D3SViuVGbRBFJqlBMt5Q+qZ1pH6IycUdFXWx4oPR0Ord9lu/rJsNVsQ4vIW6jj+2ci0FD5n8jm+
	XLk+wSVLxXb/vhs4vMqkxUWm3nqbQGPUtMJS+egDtI62wqlfpOzCR2smq1qGrFUkWLax5xiO9I6
	Xqa/092Pk4PgJnJ+I2jburcxVy5S4rb3jCYTWF1yQKaE9DUeSFXo+QZ75HdQ4enqHL5FQqdJ18u
	hnvCy8mqEvEEX6GrNILBmb8bNu+MX78MOuOVrA3l+nETfUaYIXhGjXiixNc/EXs1O81kAWyzmWG
	pSd9DUA9N5uEkMJcjqRSphqjz7/7zVyg
X-Received: by 2002:a17:903:388e:b0:2f6:503f:9141 with SMTP id d9443c01a7336-2f6503f917fmr16086325ad.41.1797761719595;
        Sun, 20 Dec 2026 02:15:19 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:15:18 -0800 (PST)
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
Subject: [PATCH v4 7/9] reset: gpio: derive fwnode_reset_n_cells from platform data
Date: Sun, 20 Dec 2026 18:14:08 +0800
Message-ID: <20261220101410.70485-8-cyan2254650260@gmail.com>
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

reset_gpio_probe() hardcodes fwnode_reset_n_cells to 2, which triggers
WARN_ON(args.nargs != rcdev->fwnode_reset_n_cells) in
__fwnode_reset_control_get() for GPIO controllers whose #gpio-cells is
not 2.

Read fwnode_reset_n_cells from the struct fwnode_reference_args passed
via platform_data, falling back to 2 if absent. Return 0 directly from
reset_gpio_fwnode_xlate(), since each reset-gpio controller exposes a
single reset line and its ops ignore the id argument. This also avoids
narrowing reset_spec->args[0] from u64 to int or indexing args[0] when
nargs is 0.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/reset-gpio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/reset/reset-gpio.c b/drivers/reset/reset-gpio.c
index d11d1d6de4..34020b0f55 100644
--- a/drivers/reset/reset-gpio.c
+++ b/drivers/reset/reset-gpio.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <linux/auxiliary_bus.h>
+#include <linux/fwnode.h>
 #include <linux/gpio/consumer.h>
 #include <linux/module.h>
 #include <linux/property.h>
@@ -48,12 +49,13 @@ static const struct reset_control_ops reset_gpio_ops = {
 static int reset_gpio_fwnode_xlate(struct reset_controller_dev *rcdev,
 				   const struct fwnode_reference_args *reset_spec)
 {
-	return reset_spec->args[0];
+	return 0;
 }
 
 static int reset_gpio_probe(struct auxiliary_device *adev,
 			    const struct auxiliary_device_id *id)
 {
+	struct fwnode_reference_args *platdata = dev_get_platdata(&adev->dev);
 	struct device *dev = &adev->dev;
 	struct reset_gpio_priv *priv;
 
@@ -71,7 +73,7 @@ static int reset_gpio_probe(struct auxiliary_device *adev,
 	priv->rc.dev = dev;
 
 	/* Cells to match GPIO specifier, but it's not really used */
-	priv->rc.fwnode_reset_n_cells = 2;
+	priv->rc.fwnode_reset_n_cells = platdata ? platdata->nargs : 2;
 	priv->rc.fwnode_xlate = reset_gpio_fwnode_xlate;
 	priv->rc.nr_resets = 1;
 
-- 
2.56.1

