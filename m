Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452761;
	b=vxEaAnhYntDLTdd1s/xzFxgeOiOJbhZlCRWC//nOs4/nDfUJg/KNy6BQajSc75AaXNsm
	 xBbruO8owdwRLkjbLPv/syjVS/ReCJ3jST5CSfDr7BsCtcPs7YdvBpJWVV85F51XTgltP
	 pH8XvjVFtc0bRXJ7g04ygUgapp6U94bOIOQaDbcrntLn9t3gbofow/il70LGcD2FYxR1c
	 AkXOEUFeT1NVwP125Sm5KHdL6gy5g8RY2AH1we05lsULiGog+LG/8OdI7Cnt0qEjadDh1
	 K4ZA3xN3BormLS8ytzzo2vrvSy5I7R3g0udNcXaOFhUkvJg8iTKa0DOzWkrN2I9ihag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1uy2ljWc4Lr2aHNlMvBfvCJduEUf1TQmHvvwtiRfdrY=;
	b=lg36hX8fW1jF4sfF0+Kp5CpWYicDpkAlcmwLoqaqqEnLvZa+sNp/NKuT6vr1H/VQELXZ
	 8ViZo8oX7MeNTIzUvzZKVRQKcoq0QsBDvE2Ga9k7T0qLNjbVNxXFpwaC9ZaetHxe5DDRe
	 0hEYM2r4RdkgdyGvUu0zhQb5Nb9BZZi+wAXpu/pVYvIK8SqpB6Q9OsslQH8hEFAr4F25v
	 G3InDYvsTbxD/MziXMiAgE0GoFGCXxOxYu6PdShwC+qe8TCWosXJK8Y8SFCpVmzViHeKD
	 bdxvoeIq0yeKS7Ep/XEsoNv6APAOKVBpUmKmL9F9L1yoCouWb/pHFJQ983Xkn8dZJJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiidPuab;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2F0606A690
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF2F0606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiidPuab
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so2015099eec.1
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452760; x=1797057560; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1uy2ljWc4Lr2aHNlMvBfvCJduEUf1TQmHvvwtiRfdrY=;
        b=UiidPuabGFYBwCEsDVP+tVP4J25uLgDEhIgnKmfgTFtWR0Xkp8MvAQ+I5xX31Z8dWk
         54rCsNJq5xXsdmhPMXsvGHlI09dAUxzrl2nAH/Bhv+lzhFtRCVNN7s62y/qJvp34eMw7
         lrAQiXxnuJen9Lvxvpq5o1TYTAUrp5BWb/qLrXhjuVcnbNqyOWY2YsRbk5pQMkL0sbky
         eJSBGgUS28nRCQYo+bitr+ntXwVFmd2Kbv7oxgqnPbHPpmLH2LdOf3DeToRfeg5ZgST6
         VgY8LxeX3ztV+OAGc2YlbDOxWWhJtsjgqoCHrD+SkVoHaQr8Dhs7A4AdDqIgI9mcQ64x
         EK/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452760; x=1797057560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1uy2ljWc4Lr2aHNlMvBfvCJduEUf1TQmHvvwtiRfdrY=;
        b=tn8+RztgjKFawSs6dX+c+Ird/DbfvfsY8DViwklEcsLI93242CizNoIA/4amjNX8rL
         d5XyCvAMORFNP2s+J8HjwNDQwzhE8J3oWh3clPkFC4C7hw5xkxt/F1wf2f49Y1xp5Snu
         nydBXthYg2O5PRtvu1PBb1SiOycQJyDAYh6Ga6+xOsP3LFJe6bpwUOrKfeXyZ+e+CXWN
         1amXOEifRL/Sxu38wmhiJ/W6CBtZTb3rnW8oqpRNMHio1uuy2tYBBpAspiBGYZbXJSMK
         Bzoksyg8HJNmPQWBRIe+6e05vyBpn6+3OBu79FAytav+BBmDHnIVhWcHbBO2oz1ocOy4
         X4VQ==
X-Forwarded-Encrypted: i=1; AL+hErHlXKlJSh69DkNpTz6eJd4pF5CqyC+4oDzd0wtBIKvnt5UxLn4lVmbXGXzJ5VO4Dv2d92xCeE0CwIm/@vger.kernel.org
X-Gm-Message-State: AB4q+uF7kU8ykH3JCqtiTve8vZdddq3EZFY8mlIUqoh/J7zdKIgoIIkZ
	mPZpJNXrOiFVeRuxrYBymPTSYtH8K2pgBWkBcNaqafqewXI3EvZTZaEN
X-Gm-Gg: AZFdTZcDTLZfJFoxEa3JN2ayLdFVspadA6yx+r69EOy2TaSiYsvZ8pE+LYJLEScnlZs
	23gGBbTwwVMvdAe0u2mdRHvmsiQsHJtwLyYYQHOLoW62JAsKZgsGYhF6JkgbrzNfnshh+KfqDGi
	11uY9SFApMiDaHlGOVnHdiw7dW0HxyTKQUixPv4FwsK9ZAARbyEIlUQFQXhP3gl4I0M/Q3mosAD
	fvvSGQf2vLbFxnLbpLAoIc26G9AejVZ3pzMsMVzJITwzTmJWYHUtIANYepyStMbcLPiDVgYi+dQ
	9U0KEjaHCmJrLtF5omg4vyAuCkKUP9aHwgFWdptZXzGAErzg54XdZeG5I1ZADLhLOPuF4+Frmw8
	e4gMfsEGx9ZTRvcgSzQdKvS9XC0rvkbgRMrTgQ5AxeD2VNhRtTxt4qB1lHAnd1AsX5DfQ5+JS6D
	kmgBwFpmGMvn+d8FAdJYzuHi3Lv1VxaHdul9GvvT9NbuVzrGequguJxxRLD1IT8ZO8bRzeGj8Uy
	KvFMEValdtBRXIGhqlI+r5VCKGKW8VShrn1ZtkRQ5Pq1QaqP7apSa3H2oAaEs0o34GJKJfu1HwA
	gL2VqQ8YYOC0PwNT92m3FfTD6qQo22ov9I/+oZgGM16LGSjgGWXe9C8fE9QlXYV6A4dthm4fAsK
	4ysH/H384cIgMAzacbQ==
X-Received: by 2002:a05:7300:1899:b0:372:14fb:2573 with SMTP id 5a478bee46e88-387521946bfmr5657367eec.20.1796452759993;
        Fri, 04 Dec 2026 22:39:19 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:19 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:30 -0800
Subject: [PATCH 02/12] pinctrl: devicetree: Do not re-claim hogs for
 sibling devices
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-2-8589cbd35fb2@gmail.com>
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

Self-referenced pin configurations on a pin controller's DT node are
hogs claimed by pinctrl_claim_hogs() when the controller is enabled.
During non-hog lookups for a sibling device sharing that DT node (such
as a gpio_device registered on the same node), dt_find_controller()
previously called get_pinctrl_dev_from_of_node() before checking whether
np_pctldev matches the device's own node, causing it to find the already
registered controller and fail with -EINVAL when trying to re-claim the
hogs.

Lift hog policy out of dt_find_controller() by having it stop and
return NULL at the caller's own node before consulting
get_pinctrl_dev_from_of_node(). In dt_to_map_one_config(), consumer
lookups skip self-referenced configs, while hog claiming maps only
configs belonging to hog_pctldev instead of registering dead external
maps into pinctrl_maps.

Fixes: b2083062a3b4 ("pinctrl: do not defer device tree hogs")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/devicetree.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/pinctrl/devicetree.c b/drivers/pinctrl/devicetree.c
index 69e701cb9c1f..f61a8c75e9e2 100644
--- a/drivers/pinctrl/devicetree.c
+++ b/drivers/pinctrl/devicetree.c
@@ -111,9 +111,8 @@ struct pinctrl_dev *of_pinctrl_get(struct device_node *np)
 }
 EXPORT_SYMBOL_GPL(of_pinctrl_get);
 
-static struct pinctrl_dev *dt_find_controller(struct pinctrl *p,
-					      struct pinctrl_dev *hog_pctldev,
-					      struct device_node *np_config)
+static struct pinctrl_dev *dt_find_controller(struct device_node *np_config,
+					      const struct device_node *stop_node)
 {
 	struct device_node *np_pctldev __free(device_node) = of_node_get(np_config);
 	struct pinctrl_dev *pctldev;
@@ -130,19 +129,11 @@ static struct pinctrl_dev *dt_find_controller(struct pinctrl *p,
 				return ERR_PTR(-EPROBE_DEFER);
 			return ERR_PTR(-ENODEV);
 		}
-		/* If we're creating a hog we can use the passed pctldev */
-		if (hog_pctldev && np_pctldev == p->dev->of_node)
-			return hog_pctldev;
+		if (np_pctldev == stop_node)
+			return NULL;
 		pctldev = get_pinctrl_dev_from_of_node(np_pctldev);
 		if (pctldev)
 			return pctldev;
-		/*
-		 * Do not defer probing of hogs (circular loop).
-		 *
-		 * Return NULL to let the caller skip self-referenced configs.
-		 */
-		if (np_pctldev == p->dev->of_node)
-			return NULL;
 	}
 }
 
@@ -157,11 +148,23 @@ static int dt_to_map_one_config(struct pinctrl *p,
 	struct pinctrl_map *map;
 	unsigned int num_maps;
 
-	pctldev = dt_find_controller(p, hog_pctldev, np_config);
+	pctldev = dt_find_controller(np_config, p->dev->of_node);
 	if (IS_ERR(pctldev))
 		return PTR_ERR(pctldev);
-	if (!pctldev)
+	if (!pctldev) {
+		/*
+		 * Self-referenced configs are hogs (or belong to an unregistered
+		 * child controller). Use hog_pctldev during hog claiming
+		 * (not on pinctrldev_list yet), or skip on normal lookups to
+		 * avoid circular deferral and sibling re-claiming of hogs.
+		 */
+		if (!hog_pctldev)
+			return 0;
+		pctldev = hog_pctldev;
+	} else if (hog_pctldev) {
+		/* Skip external controller configs while claiming hogs */
 		return 0;
+	}
 
 	/*
 	 * Call pinctrl driver to parse device tree node, and

-- 
2.56.1.987.g2ec0ab4260-goog

