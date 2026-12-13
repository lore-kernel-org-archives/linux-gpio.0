Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145173;
	b=2EJKDQ0j6xGSGYNA5QpVDQiRTH000VgvwNL3bKm9wIqu1HlLEbrpot258z3Ik19sT71u
	 U53G4szfqj2d3pIrtbJHCbhHytjCc45vvuHPL0KRbZkO6ZyJ9gN/+u6PmI97L7xH7BmCL
	 +eKI+nDdrpPoY4nADW/jbWUZf50cYW+Wf5ImF3wwVlkQ2doKis5hxsnQe38aKBw/liJZ0
	 nrQRpeiyfDSXabTndoPRRaPbhfTRDw0V911lbJ5eHzhxkKqLgovIIMEsWD9+jOMlITBu/
	 4s4ayM22j63smPTAZErSNhzSOST3umNlxm0Ptlw2ekJ5TU15lxbmh6jSZaWCJ8HZDBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
	b=SnwEmN9Wn7CMv0E7oaqaaJBfu0EBfSgYjBEohBQ2OKWHSlRloUUl+ViN8dT7vVa+ZL9e
	 9Wbt6KAdrOpy+Xn9qkm5EZAs0eFHtpaDvx4ba+QcPptSjmkhOxehi4WHFe0bOgUEgrI9g
	 rYPHoFx61OUeBHim9Sh4uicLF0mrBzQUXovF8Sm2ZlsHhv6c8Zw1fNQCjI8Ll/ehXQaoM
	 Vk0SReyNpS3NVyz3BXh1HFDs8oGDfqCtKPz9WL138bHS4zBYQWBF6log3MSESw2PgEiWg
	 VNcwSxFyk20Xi78jJrJiWI+ZX1NCqVxdp+rwQgMmvEIyJoB2naQTEeq92d6Xy20/rhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsWOPrq0;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75320606A69C
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75320606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsWOPrq0
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385d8a00598so3607567eec.1
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145172; x=1797749972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
        b=DsWOPrq0BWZTapvPMXfBzqOTufFRBrQSJa/wu0ur3vDOTeGzI+Sa2FY+WNwkTV30L8
         dnklgAQ1k78ONe/H3/PXhNVdE9wNQfYnkmXwGmK5LKIc/lOY4629sQ9YUjop3s32zcet
         NXX5JFi6RQiffW+MqDFz09B4MntlnPftI3BOUSf1QYsjjZT0spNY0wNzCTMPOpGFJ7Pe
         kkyJSR/nCSEloAU4nhEG1gQ8vmT7Q7O8OQmmyRfFx9CvblmwCi4pq6N3GTSiL6kED5Cg
         Hy5D9sAjqRScU/ya6C2WM4IlyaUShHFRNQXoNVrxtCucpzrZyxrhGYdXtQv8ZGITwjmC
         mWFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145172; x=1797749972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
        b=YNPLND+6LYZVhQcuj9F9zz6v1A4N7Svq3/AQpwA0Gp+spoG3QkubCoUXWlB3sHedxE
         rkOtMN7rKe151QZYYQ5y+0S9MM6XrB8WRm2Z//8IOLgUTXT9iRgmSJLd0EoZrnMShP+x
         KGoyeHQ1KLHVPBkUIkbEElQCTck0SVQKWuv9uVNnYfkaAcXnTP6NwzyEZVeS8NchSOtj
         w2Df82sKAp+KnaE2Qviff213jCsA2gsag+M8n3TzCiLipROI9kpGvTmz7MUPYAtOIBl5
         MgX/mTguKvu/CbVrcnvgoT8l4RqXQ+VqjsAZpqotJRt5VDfXBxhdhYYsqaDISz7J7uQZ
         XndA==
X-Forwarded-Encrypted: i=1; AL+hErHHurr+SCt6lTTM6BqHvhB33bHwnA44Ow9DqKvxMcIo1SGcKz2iI7zFmDEwv2YnUaKZsnH/oyd5s1eJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGfP3Wg488r/A7pftHv3yuhtjKcDQn/lyGAPbYEuFsSJVWYAQs8
	akdcbBbyhVI36zBQ/AtUYTmHXDI5eVeEMk7AzLShKIL3OVumrRPUZbkE
X-Gm-Gg: AZFdTZdxMmyRONa8taBloIMqSs8O8pYIGIrg98IYYSZNEvTPyUBWLPSmYcW5F4pOUVw
	p4Q15GNQjlphRik/BARfBH6jHmxdxUbEC0Le3MSPjmR1ccYk/CexOiy5HN1ukVeZ2DAjao7urBL
	xe7OCfyw/hukGkXiLlBFoOLRT+nNZ8Mo3uDgCkn2w5VuOqOoHFk3CV0JYoQp0VBSFlow/KeBg6i
	ATXxEXQj92WM29fAERkq00/0y43jXFMng2kKWsBgrTaoWjSRLzQewsceMiaxWFRg2XnJ26zXv24
	4MBq38atj7rZbrYFsMh1g/Fp5y2jogEcssNcj3M+8wfrq9rqH9v3ZzRSD4GWhbF+zHnHMBO8tTe
	kvNIbeT9JiHLM9vXIn0CpwN06mUxH1xEq8feoZBYKioskO4jJGe60o+eQY3Zdu0h0s9oori/fvS
	mneQqKoIwOwZNuc39JS6iv8llvXozOC8rLpdXEgiGT7uMNpudTPrC6jilYqlPhZ9H0cjamvvO7X
	wy4xET+dbDpjwzn0Dis/0lDoJdVGDb50HJ41x0//HXDXHeeARTxGwtn57oQZnQ8+h0uxGHDw/o7
	Wceea4O11s+w06r/4LkHL8hKPDJE6Vkl4KZ99nUyC3jhXw0tlExSHtIMEAGdZQPUDwzuXO7ybb+
	1L/dkVzGBMGnhBqulwI8=
X-Received: by 2002:a05:7300:6d2c:b0:389:b54f:f1d6 with SMTP id 5a478bee46e88-389fc9a0b7dmr3315192eec.39.1797145172413;
        Sat, 12 Dec 2026 22:59:32 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:31 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:13 -0800
Subject: [PATCH v3 7/9] pinctrl: cirrus: cs42l43: Fix firmware node
 reference count underflow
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-pinctrl-fwnode-fix-v3-7-17b2f02d030a@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

cs42l43_pin_probe() mishandles firmware node attachment and reference
counting across parent configurations. When an OF "pinctrl" child node
is present, commit 9b07cdf86a0b ("pinctrl: cirrus: Fix fwnode leak in
cs42l43_pin_probe()") drops the child reference via devres while the
platform device still holds it, causing platform_device_release() to
put it a second time (with a use-after-free in device_del() or
platform_device_release() if a dynamic OF node was freed early, while
unbinding without deleting the device leaves child->dev set). When an
OF parent lacks the optional "pinctrl" child node, that same commit
unintentionally falls back to attaching the parent codec node instead of
leaving the node unset as introduced by commit d5282a539297 ("pinctrl:
cs42l43: Add support for the cs42l43"). For non-OF parents,
device_set_node() attaches the parent MFD device's firmware node without
taking a reference, causing platform_device_release() to underflow its
reference count and prematurely tear down any attached software node.

Drop device_set_node() and supply the parent device's (or OF "pinctrl"
child's) firmware node via a per-instance pinctrl_desc.fwnode and
gpio_chip.fwnode instead. Look up only the "pinctrl" child node on OF
parents, leaving both fields NULL when it is absent, and release the
probe's firmware node reference when cs42l43_pin_probe() returns instead
of via devres, because pinctrl core and gpiolib (with the companion
gpiolib reference-counting fix) each hold their own reference. Because
pinctrl is registered before gpiochip, devres LIFO teardown also keeps
the node referenced through gpiochip_remove(). Also drop the manual
fwnode->dev assignment so gdev->dev (registered with gpio_chip.fwnode)
manages fw_devlink ownership and clears fwnode->dev on unbind without
violating fw_devlink invariants.

Fixes: d5282a539297 ("pinctrl: cs42l43: Add support for the cs42l43")
Fixes: 9b07cdf86a0b ("pinctrl: cirrus: Fix fwnode leak in cs42l43_pin_probe()")
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-cs42l43.c | 36 +++++++++++++-------------------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
index c54804262587..4d9bfcd1362b 100644
--- a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
+++ b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
@@ -20,6 +20,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/string_choices.h>
 
@@ -41,6 +42,7 @@ struct cs42l43_mute_led {
 
 struct cs42l43_pin {
 	struct gpio_chip gpio_chip;
+	struct pinctrl_desc pin_desc;
 
 	struct cs42l43_mute_led spk_mute_led;
 	struct cs42l43_mute_led mic_mute_led;
@@ -543,9 +545,14 @@ static int cs42l43_gpio_add_pin_ranges(struct gpio_chip *chip)
 	return ret;
 }
 
-static void cs42l43_fwnode_put(void *data)
+static struct fwnode_handle *cs42l43_pin_get_fwnode(struct device *parent)
 {
-	fwnode_handle_put(data);
+	struct fwnode_handle *fwnode = dev_fwnode(parent);
+
+	if (is_of_node(fwnode))
+		return fwnode_get_named_child_node(fwnode, "pinctrl");
+
+	return fwnode_handle_get(fwnode);
 }
 
 #if IS_REACHABLE(CONFIG_LEDS_CLASS)
@@ -696,7 +703,6 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 	struct cs42l43 *cs42l43 = dev_get_drvdata(pdev->dev.parent);
 	struct cs42l43_pin *priv;
 	struct pinctrl_dev *pctldev;
-	struct fwnode_handle *fwnode = dev_fwnode(cs42l43->dev);
 	int ret;
 
 	priv = devm_kzalloc(&pdev->dev, sizeof(*priv), GFP_KERNEL);
@@ -708,6 +714,8 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 
 	priv->shutters_locked = cs42l43->hw_lock;
 
+	priv->pin_desc = cs42l43_pin_desc;
+
 	priv->gpio_chip.request = gpiochip_generic_request;
 	priv->gpio_chip.free = gpiochip_generic_free;
 	priv->gpio_chip.direction_input = pinctrl_gpio_direction_input;
@@ -721,30 +729,16 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 	priv->gpio_chip.base = -1;
 	priv->gpio_chip.ngpio = CS42L43_NUM_GPIOS;
 
-	if (is_of_node(fwnode)) {
-		struct fwnode_handle *child;
-
-		child = fwnode_get_named_child_node(fwnode, "pinctrl");
-		if (child) {
-			ret = devm_add_action_or_reset(&pdev->dev,
-				cs42l43_fwnode_put, child);
-			if (ret)
-				return ret;
-
-			if (!child->dev)
-				child->dev = priv->dev;
-			fwnode = child;
-		}
-	}
+	struct fwnode_handle *fwnode __free(fwnode_handle) =
+		cs42l43_pin_get_fwnode(cs42l43->dev);
 
+	priv->pin_desc.fwnode = fwnode;
 	priv->gpio_chip.fwnode = fwnode;
 
-	device_set_node(priv->dev, fwnode);
-
 	devm_pm_runtime_enable(priv->dev);
 	pm_runtime_idle(priv->dev);
 
-	pctldev = devm_pinctrl_register(priv->dev, &cs42l43_pin_desc, priv);
+	pctldev = devm_pinctrl_register(priv->dev, &priv->pin_desc, priv);
 	if (IS_ERR(pctldev))
 		return dev_err_probe(priv->dev, PTR_ERR(pctldev),
 				     "Failed to register pinctrl\n");

-- 
2.56.1.987.g2ec0ab4260-goog

