Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142525;
	b=pJ+HbEfSmAz44/MQxMyXpQaAT5IXjvvw1tWqba5P9fdGQrNavIyRu7mQOLeMUlR+rF0K
	 3FtOGT83AxBQL3GXv+FwLtQS3Q7p9xNGHNTNffm6xq5zueN+F6ULH1kjL8GKdCzX4Jsfq
	 iiVUtq1vY4Rc2rcA/pjbqJ0dVcWLkRECbXukOmQtzxm46btPGt5c3BvnM2Chz7iNlBKh1
	 u5nMapyDsnoARSO6ZBXhBatmg1PW++MisYOMarqnEyNWQ1l4x5kgH2WWnN/l91IQVatWN
	 CQnnDMVMLI8+HXS4uRxCmFl3Bde2jqnlzK4jkvJnOKZnVZTegZZfmX9Nra99yzJh1Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
	b=u6SCwu9k1ccwGWSK4UC7kEZ0t8mss9SLM2An9SKdwIyykqH10NpIxFCuiCu6SwMlRc4b
	 J3uXZ0pYBjzlBYoPcXN7S3rEPGU2RToOBbUkrsA0WiK7WVtlUIQmp0k4TlQVjXuoVGUhM
	 yhvob5HNHd4C+cgYALhll+APGuODPM4cPXgEUFPvMrLaMM0uvhNsScuwruHzQbnJTGV1u
	 XgctjHdte45l2XoyGKhUpObGQbHx5olydTyZZwNmBIvg9Hjlg1mmfjNMTWL5p+n3FCDfy
	 wHJv38DMfYrft2w07kaI6IxWup7BL3IyyzXw0fiyahyzdwzYz9924/t/XTt6hIBFoHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igkGUHaZ;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BED3606A327
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BED3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igkGUHaZ
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso4202768eec.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142524; x=1797747324; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
        b=igkGUHaZ1K63Iq2I90OyZY0K+Ejn3t3x+x9b0R4r+xL3SS/0GC2Yfz7zb+zJbdh72X
         Nb6oCfPpt/Tlqo6lQw5VAdQsB7rj5qyrPaTujh4F3azONMld3CAI/JJahbb/Q4/fbp+W
         O969Dyb7Sz7v1IJCANG6JjIDbPr3eSxevqdPUUjC8dBRTn1OuwYRN0nCyXe/TWM7ba8I
         sEDTrGBjbwgGQRGk8bbK7UMN87UCzKa81c0e++1MLGFD7LZOk3SqLc1SClVSUajKoWzQ
         yNLk58xjG9FixUKqYD83B6tEMl0Nud0qQyZO3KYwTJ4v6ukVOtXa7fjV28OXOkaS5s8D
         AxcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142524; x=1797747324;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
        b=I9ywFTKivsG4U0I0F8tQLRvwvA8vCItApRymAVqZPoH+HPwDgw9vfAXp4pOtAUIIM6
         iSntijZL5+PkBnJudbUNC+LXNxWtx1tn5iTjISMRRK+NwOqZnuMH78AIHEx4J59N2HPE
         TC5MJhul9Lwccqy1s3E8At0YdXTZIdpvIJieKvAl8jW7ZfgVG86fYlzgXDjjNWryHLBB
         RotYq40X8/If4RqyXAkJxTD16P9K59HvyvTB55FPJtFdc+4ycSSVStimFXaOZPZOLA78
         KI2P6xqFTMwwwCus4amVZRSFVk1KDSKBhFnWnQJNm+KcCSsoQLWn3VhqlvYsJEoAmh29
         HuUw==
X-Forwarded-Encrypted: i=1; AL+hErG2N+xqWPBSkHmPoUfnwatGZMCL5WCtktpuG3qtIGdgUWmxo2cQAiormqUOr61HH7VfgDF4Ae7LqA+c@vger.kernel.org
X-Gm-Message-State: AB4q+uGbogYvUts/G3emgOxUb5zJVSxpDduEOmPokoU8vYTGKd6l1ZEs
	cbvG696MSVfI4x5XMysDe1U1VGsm6TKa1jQxSpSPF6i0b9rFKpdzenTu
X-Gm-Gg: AZFdTZeAE5/trzF4J/L4KKm8VnQRRpdhuEcbFbCMY2SpfbokScx8jnUraVIJokcJBA+
	25m5RCMuQUKfnNv/P6Al2HXyNdLvqzuatsOWWjVB2D4RkffCTgzocPr6KATVMe/CaIRz0o4tLg2
	4ENS5PmhLBtExP7R9Apk0PaT/D+m5jEtO0hOP0RYFkGJx+LgwR6t28U6WFJCDtHsN2KED3mbT7E
	WmGV81AtU9gff95ZfSgxUsprUyM//01aT5BLMemD2tP+mnt6QZ5sCC1sQ0uAfS31NUj5RuN9JHb
	03agldqhayNgVaUhSm/eqCBvkUUBoJPsSkIz8FzE6u+iDwzSDe1XAP0Wvqkhu8S40HhlowpH2tL
	CH6355OfnRHbJwQYM93Uz023v5nYTrzYMRt3Y65IFrawNj1Pe2wftICA+eDh7C6dWScuS7Nlxrl
	a2Dx4WBnMrsm5//g1fMuzJXZ9K2A7x33+DPMqwaZSK8b1z7f5l34DoGnxCRxU89xolRc+zi78F0
	fRA9tXaHJKrC77OymXWM57mcjyJtg2m4MwuQBX4Gc7C61cMpJ9iAGdlN6kqEDB6cUTY+hyzbj6A
	ihVrcgQ1200MSKAbJEYWdTG4pfQqP9rFBWdr4I6M0TU++2tYumHp0bjQEpArPEqBa2h4wihCD8f
	hYoQwy5IItg0wdp7rew==
X-Received: by 2002:a05:7300:fb95:b0:386:b351:d5eb with SMTP id 5a478bee46e88-389f6393debmr4569160eec.7.1797142524264;
        Sat, 12 Dec 2026 22:15:24 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:23 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:56 -0800
Subject: [PATCH v2 7/9] pinctrl: cirrus: cs42l43: Fix firmware node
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-7-f5c24be62f67@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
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

