Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006544;
	b=MKJa4Xd6QcMpAlduCK48ZyjTijBMbUjDXBwpo/CtPR6dWGqgeQJGzh34UWWGeCkeNVp9
	 c5nNs7dGHmIj1hpiSXvJAhwoasjEaj4cUp32oPOH4FuOp3b/7VyGNmY+uHhmdUs31QhvY
	 LyzY6fhw44GF4XTTStFgS2TnZDw9C3JMUcKK+OIDN/+SIm5qz2QRrq9ZBmPGz1L3/K/xp
	 KAhbijUYj6la8QadnnwpExWwwVeZg7/yPleAOH0ozlL2nGn2LZ8EElZ9Zgqzg4UgLSKW0
	 5LLX6IJ3owe9je4VEI3edvEDYTUfry5jLTsHrd3YkuqVLSv81FCxZ456Hv5/3iS3pLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UWt5jKxah7FLUgiZU/mO1qd8dWvKMUf+S5XwiqiCTTs=;
	b=XseeD1bBrHNzYrxkQxeg3Civr4IocsGkqVyP8oil3Fc7gUjYKfX/IxZG8kxOkkvuoOpS
	 dS6nX/0gfwHdxxLl91Zl3jP/BqlHprzv1IqIe6w/amK4YHXl3OUhCUTmZfuUm/KDDtKdg
	 Vmne+3uE9tarYfE3AMlv1ioBMW8bso9CQilTU4Q2vhvuvZw2cakSb1HGqNqbkJqkYjHYf
	 iRXek9SnB+0AWutVFQWXJenEaL6ZCG1RbTpp/fYz2kpoTzrouwf+G1bphufXwPRvDFG+R
	 vmoWaAB3iOtLw5CmOa4QYMVhi9eN7AxSPNlt3R67FNYZQw95sZFcQzQGEpSNTK0slYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByZ+8PrW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A65E606A6A4;
	Fri, 11 Dec 2026 16:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByZ+8PrW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE4601F01566;
	Fri, 11 Dec 2026 16:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006543;
	bh=UWt5jKxah7FLUgiZU/mO1qd8dWvKMUf+S5XwiqiCTTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ByZ+8PrWMdjvx8fz3a8+chYGcw4HbkzYe0hpAhDu4u4tOvCJhmiwZUWKkKcKbah85
	 vvs0XZ23ovuGd3TSKaZoIdp8e8yH5Xg7LkFnpxv8q+Fdjq8ZGKz96lX2i0mA16OWft
	 uWM6JYs/focmlqND07ifNBtNVUkYNJpq8PjvEdHZg9fmgDFSM/8OVlGISVSN3lrk+D
	 eVgthFVGR0+bsmBSG56aM0W3HbrdA7kXlfD6Qgmr09TCbcd41M6S9RM+2j23ATQaqC
	 Lb/7dsPcS0hEyL0mPYam+pixLAEQ+Orrf6nq+CvpRtARl0L+IpZtw72kpTEzoMY6wT
	 3ghbh/grxCEew==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 1/4] pinctrl: berlin: enable module build support
Date: Sat, 12 Dec 2026 00:08:33 +0800
Message-ID: <20261211160837.9052-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211160837.9052-1-jszhang@kernel.org>
References: <20261211160837.9052-1-jszhang@kernel.org>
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

For Android GKI + vendor_dlkm deployments, where vendor-specific
drivers must be kept separate from the GKI vmlinux and loaded as
modules from the vendor partition, we need to enable module build
support for berlin pinctrl drivers.

To acchive this goal:

1.Use devm_* APIs to alloc memory, so that we don't need to care free when
unloading.

2.Export two symbols which will be used by SoC pinctrl drivers.

3.Add MODULE_LICENSE and MODULE_DESCRIPTION

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 drivers/pinctrl/berlin/Kconfig  |  2 +-
 drivers/pinctrl/berlin/Makefile |  2 +-
 drivers/pinctrl/berlin/berlin.c | 27 ++++++++++++++-------------
 3 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/pinctrl/berlin/Kconfig b/drivers/pinctrl/berlin/Kconfig
index 9b1644d1d4ea..548b9005d3cc 100644
--- a/drivers/pinctrl/berlin/Kconfig
+++ b/drivers/pinctrl/berlin/Kconfig
@@ -2,7 +2,7 @@
 if (ARCH_BERLIN || COMPILE_TEST)
 
 config PINCTRL_BERLIN
-	bool
+	tristate
 	select PINMUX
 	select REGMAP_MMIO
 
diff --git a/drivers/pinctrl/berlin/Makefile b/drivers/pinctrl/berlin/Makefile
index 7b4aa5444a4a..e459eab2a1f9 100644
--- a/drivers/pinctrl/berlin/Makefile
+++ b/drivers/pinctrl/berlin/Makefile
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
-obj-y					+= berlin.o
+obj-$(CONFIG_PINCTRL_BERLIN)		+= berlin.o
 obj-$(CONFIG_PINCTRL_BERLIN_BG2)	+= berlin-bg2.o
 obj-$(CONFIG_PINCTRL_BERLIN_BG2CD)	+= berlin-bg2cd.o
 obj-$(CONFIG_PINCTRL_BERLIN_BG2Q)	+= berlin-bg2q.o
diff --git a/drivers/pinctrl/berlin/berlin.c b/drivers/pinctrl/berlin/berlin.c
index 8a612ce2d1d3..9337de1973af 100644
--- a/drivers/pinctrl/berlin/berlin.c
+++ b/drivers/pinctrl/berlin/berlin.c
@@ -215,7 +215,8 @@ static int berlin_pinctrl_build_state(struct platform_device *pdev)
 	}
 
 	/* we will reallocate later */
-	pctrl->functions = kzalloc_objs(*pctrl->functions, max_functions);
+	pctrl->functions = devm_kcalloc(&pdev->dev, max_functions,
+					sizeof(*pctrl->functions), GFP_KERNEL);
 	if (!pctrl->functions)
 		return -ENOMEM;
 
@@ -230,13 +231,11 @@ static int berlin_pinctrl_build_state(struct platform_device *pdev)
 		}
 	}
 
-	new_functions = krealloc(pctrl->functions,
-				    pctrl->nfunctions * sizeof(*pctrl->functions),
-				    GFP_KERNEL);
-	if (!new_functions) {
-		kfree(pctrl->functions);
+	new_functions = devm_krealloc(&pdev->dev, pctrl->functions,
+				      pctrl->nfunctions * sizeof(*pctrl->functions),
+				      GFP_KERNEL);
+	if (!new_functions)
 		return -ENOMEM;
-	}
 
 	pctrl->functions = new_functions;
 	/* map functions to theirs groups */
@@ -257,20 +256,17 @@ static int berlin_pinctrl_build_state(struct platform_device *pdev)
 				function++;
 			}
 
-			if (!found) {
-				kfree(pctrl->functions);
+			if (!found)
 				return -EINVAL;
-			}
 
 			if (!function->groups) {
 				function->groups =
 					devm_kzalloc_objs(&pdev->dev,
 							  *function->groups,
 							  function->ngroups);
-				if (!function->groups) {
-					kfree(pctrl->functions);
+
+				if (!function->groups)
 					return -ENOMEM;
-				}
 			}
 
 			groups = (const char **)function->groups;
@@ -326,6 +322,7 @@ int berlin_pinctrl_probe_regmap(struct platform_device *pdev,
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(berlin_pinctrl_probe_regmap);
 
 int berlin_pinctrl_probe(struct platform_device *pdev,
 			 const struct berlin_pinctrl_desc *desc)
@@ -340,3 +337,7 @@ int berlin_pinctrl_probe(struct platform_device *pdev,
 
 	return berlin_pinctrl_probe_regmap(pdev, desc, regmap);
 }
+EXPORT_SYMBOL_GPL(berlin_pinctrl_probe);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("pinctrl library for Synaptics SoCs");
-- 
2.55.0

