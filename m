Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452759;
	b=u5Jwlq/pbjTLl2BJY8EMuIxkOcw3oWgnZQhrKKk5AXWEikrjTAfSaY0pB2L4OzevtBNA
	 xVsjrJEfv6yj8aVvysFGBhnDK9/jVSKD5RnyqjumI0CjBLsA/eK7ZMXM/v16f/W3tJ5Iy
	 g+bWAsPNpYB3g3+fcUzcRiedUscc/kJ6JC5czLgBROd41zPVug1ezlM72S4E5XfMFEaMx
	 YqwoZs3QefZgCJ+g2dRNCMgMIurJ14YE8tXhyQGEc+d5q6EB8QC49IHm2N8+QsDa0k3CV
	 ZEUYU+UoPo8orDFOF5uPMMju6Xrlfb2ZlWH/GwVVEUiy22yPu7iHgp1oM1k1GqbbfCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hljdnPVSSxqeNOZrpCy+ky089Ut65+5UrKQAl2DAN9c=;
	b=j40RHCtSRRnGAnsopBHixTgaKp+KoTmsMs0ktU5O4iT5f9Rtvw9ngBTNO8JbyH6YI/2k
	 WdOQTXE5XZUa6MAzVK5yuHMWoEKhsO+aofCyEYsZW1Pg9GBGvR31HInFCnQRKuKMX6gWT
	 IbCzgvDTXRfeIKvXbSkpTBOJXT4kP++fCrw8QnEhGxU/jck4xuVlJ1gknmQUPWWIjru3w
	 Ovuuw2b9QPP42jswm00V+PvK8AhOeSDRTt+V47nve6hDQiccHdHsK5PIMFzbW1J8+jwYC
	 cVW7I1SD5KRSEUVmLQzTMmZ51i7t1BgBzUqBtLo5zx9E9lIDLm283QUJ4p/X192mmfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGLcLacp;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342F2606A33D
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342F2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGLcLacp
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so12530eec.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452758; x=1797057558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hljdnPVSSxqeNOZrpCy+ky089Ut65+5UrKQAl2DAN9c=;
        b=kGLcLacpsxJBpCkL9ZDUklu5YCAEeFRiexRdroWOdJ1faR7Ciu/6pDQ8u+4qEQ2z9f
         q+OnKKtCOzgkiCExYe6X7MMowXj8ceMiXf96CxQwLGFSz0bB2HSGOLo99eAehyPq+sPt
         +cBO4PpxJPPS2o5nVgq+mIKMR2bPQ0NAPzVKUxIAdbaGZWthNRunMFDks9tYlgDPYIBM
         +N36rtBA0EWLlNDllfJA1jIF3lO305aU0fpJ7moFbzeZgOFibXOxB1Fdq3xaxREdsGMD
         atavxtoTG/VJeeW2MmP1hpsGAy9pIeZwULEp/NH4Qoo5fYG5WluCW64ja/+PgtAinKXK
         4xhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452758; x=1797057558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hljdnPVSSxqeNOZrpCy+ky089Ut65+5UrKQAl2DAN9c=;
        b=IDHdx1eq3q3wQyIFr03D8rD6Xgj6r30WkYDctPQ36YBq2ReK3MOEloytRdPGlSWrVD
         zoKpBazJnEMj56XLwksJ8FNZLD764iqu5psqjBfbkB3Qr/aObtmTPyLL8gb6TFNBNzEg
         bYE2m5U2D1lnvN0azEX37VTxtzlPPFswZrkh75UoCLzTQ0h3i0a877p326c1BcSNxHFU
         4JTJEyXcvc35XSf1jm/NIcJF/B20cO+dYyJz3xGjAkohekTSeoxtw0O0l4X5lfXBOqHV
         pufQJXL5F5uzAlPmgZuZ9AZx4pfwQoUUrmGR7nRdS/5XXPQLXNcWFhNGunF0jFMucoJf
         TUzA==
X-Forwarded-Encrypted: i=1; AL+hErEM7pv8xmnqzEHGzcylIYwasIE4R3C2u2sKkRMCk0PujlS92/lCOZ5EpUDsBHVNjyaHHeCVc9kWnn33@vger.kernel.org
X-Gm-Message-State: AB4q+uFYIDMlEBn19cIqPXbfz0MbwWJxLUINoBEhnN6z/dj3yWXFRtTY
	riMIKt3b+C/gnM13zSG9O6EuH+CI2kNAfq0awGQUgdrZ+nJOEWsJNCpV
X-Gm-Gg: AZFdTZd7sJC1NMgAVkkmiyQmrAs/csVAmqkfQoWkj4QZamYoZ2dSXcHbfK4XVRDQ9Iz
	tB7y1+jahcNbUOP/8giq1T4o6oyJlHQicVv6fIvaNd8BnaZTt5Ub8BNeqXPxtcL/QqKkLJgfQe+
	H/CHY0fISvgmqvfPnF0zYQycf4OjMFL+MM835J6tBeOV6ahAHerwkMRPIbq2toQbr5PSfApnLER
	miQbwIGtJ9gkzvPmfbg0unogjlRM48mrv8uAXk1oHk3nbgLBUAJxBIr8H73VjlGjcsMXm7Xq16q
	DbnrG7VkzT6G9WoyrEAwkVUbnlezLWC6nzoIX5pX3i5zWt0QfOBuCeJO/R5iAG37pZ7tnPKx6aX
	x97rzjRZqSZpCy81+SngChcwfY6rvjVJbkFhFS0RHCt1HFImbFHh5gIQn3gMqSVFXPsjMUaZ48Y
	g7kpAosgkw4d6Ikt538wAY5smlttI75gxWnqhyDHAxVt3OA6dQmAhvtTlByptkaR69fkG4+rvjt
	lK82glpherN6bNgCDD9TAv11wWD9osFYOV1YyCHIhw+1I4a/uxAfZjMRmXQAu2grnuWGPI23KHL
	y52m2fCv6xhd6zHyngXHc2h2B0vbZ6zOBYM08To9YaVF2cf8LtQ8f/4grWIYu6Ykmr4rLKIfQ/n
	I6UkviTZZ3rYXeG8MdDIy/UPwvPoSLPfuv4ry+qc=
X-Received: by 2002:a05:693c:83ce:20b0:385:ce95:2e14 with SMTP id 5a478bee46e88-3875216af6amr4188236eec.30.1796452758413;
        Fri, 04 Dec 2026 22:39:18 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:17 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:29 -0800
Subject: [PATCH 01/12] pinctrl: devicetree: Factor out dt_find_controller()
 helper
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-1-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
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

Move the ancestor walk that locates the pin controller for a DT
configuration node out of dt_to_map_one_config() into a new
dt_find_controller() helper using __free(device_node) to manage the
device node reference across all exit paths. Return an ERR_PTR() on
lookup failure, NULL when skipping a self-referenced hog, or the matched
controller pointer, eliminating the magic return value of 1 between
dt_to_map_one_config() and pinctrl_dt_to_map().

No functional change intended.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/devicetree.c | 71 ++++++++++++++++++++++----------------------
 1 file changed, 36 insertions(+), 35 deletions(-)

diff --git a/drivers/pinctrl/devicetree.c b/drivers/pinctrl/devicetree.c
index 465b43092eb7..69e701cb9c1f 100644
--- a/drivers/pinctrl/devicetree.c
+++ b/drivers/pinctrl/devicetree.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/device.h>
+#include <linux/err.h>
 #include <linux/of.h>
 #include <linux/pinctrl/pinctrl.h>
 #include <linux/slab.h>
@@ -110,54 +111,57 @@ struct pinctrl_dev *of_pinctrl_get(struct device_node *np)
 }
 EXPORT_SYMBOL_GPL(of_pinctrl_get);
 
-static int dt_to_map_one_config(struct pinctrl *p,
-				struct pinctrl_dev *hog_pctldev,
-				const char *statename,
-				struct device_node *np_config)
+static struct pinctrl_dev *dt_find_controller(struct pinctrl *p,
+					      struct pinctrl_dev *hog_pctldev,
+					      struct device_node *np_config)
 {
-	struct pinctrl_dev *pctldev = NULL;
-	struct device_node *np_pctldev;
-	const struct pinctrl_ops *ops;
-	int ret;
-	struct pinctrl_map *map;
-	unsigned int num_maps;
+	struct device_node *np_pctldev __free(device_node) = of_node_get(np_config);
+	struct pinctrl_dev *pctldev;
 	bool allow_default = false;
 
-	/* Find the pin controller containing np_config */
-	np_pctldev = of_node_get(np_config);
 	for (;;) {
 		if (!allow_default)
-			allow_default = of_property_read_bool(np_pctldev,
-							      "pinctrl-use-default");
+			allow_default = of_property_read_bool(np_pctldev, "pinctrl-use-default");
 
 		np_pctldev = of_get_next_parent(np_pctldev);
 		if (!np_pctldev || of_node_is_root(np_pctldev)) {
-			of_node_put(np_pctldev);
-			ret = -ENODEV;
 			/* keep deferring if modules are enabled */
-			if (IS_ENABLED(CONFIG_MODULES) && !allow_default && ret < 0)
-				ret = -EPROBE_DEFER;
-			return ret;
+			if (IS_ENABLED(CONFIG_MODULES) && !allow_default)
+				return ERR_PTR(-EPROBE_DEFER);
+			return ERR_PTR(-ENODEV);
 		}
 		/* If we're creating a hog we can use the passed pctldev */
-		if (hog_pctldev && (np_pctldev == p->dev->of_node)) {
-			pctldev = hog_pctldev;
-			break;
-		}
+		if (hog_pctldev && np_pctldev == p->dev->of_node)
+			return hog_pctldev;
 		pctldev = get_pinctrl_dev_from_of_node(np_pctldev);
 		if (pctldev)
-			break;
+			return pctldev;
 		/*
-		 * Do not defer probing of hogs (circular loop)
+		 * Do not defer probing of hogs (circular loop).
 		 *
-		 * Return 1 to let the caller catch the case.
+		 * Return NULL to let the caller skip self-referenced configs.
 		 */
-		if (np_pctldev == p->dev->of_node) {
-			of_node_put(np_pctldev);
-			return 1;
-		}
+		if (np_pctldev == p->dev->of_node)
+			return NULL;
 	}
-	of_node_put(np_pctldev);
+}
+
+static int dt_to_map_one_config(struct pinctrl *p,
+				struct pinctrl_dev *hog_pctldev,
+				const char *statename,
+				struct device_node *np_config)
+{
+	struct pinctrl_dev *pctldev;
+	const struct pinctrl_ops *ops;
+	int ret;
+	struct pinctrl_map *map;
+	unsigned int num_maps;
+
+	pctldev = dt_find_controller(p, hog_pctldev, np_config);
+	if (IS_ERR(pctldev))
+		return PTR_ERR(pctldev);
+	if (!pctldev)
+		return 0;
 
 	/*
 	 * Call pinctrl driver to parse device tree node, and
@@ -270,11 +274,8 @@ int pinctrl_dt_to_map(struct pinctrl *p, struct pinctrl_dev *pctldev)
 			}
 
 			/* Parse the node */
-			ret = dt_to_map_one_config(p, pctldev, statename,
-						   np_config);
+			ret = dt_to_map_one_config(p, pctldev, statename, np_config);
 			of_node_put(np_config);
-			if (ret == 1)
-				continue;
 			if (ret < 0)
 				goto err;
 		}

-- 
2.56.1.987.g2ec0ab4260-goog

