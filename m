Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262748;
	b=M6Fq7ce/U/S6KjAZ0UMLUA08+frHi4WhqlV3F1iJTyVdrCqMd2ReKsFNJCi5uZshLldJ
	 Zt0wCtG2z9TtIz4P5AQgwms/L2pu/uUifA/ftxR1fnTOLSc/jMoFRjDgKGpCBhM1MQ0LY
	 HP26FKaIwRPdxI20YfhnpoS6yVT2EGgpf0A4NjL9lppO9iYBxkTJeEFdjQ/nOuw/U3bRf
	 5MRaL7Ig3VfocqMLH+GrzuasHcuZ8NZMfzJTRpu3dsLk09gT17IgThLBvAo8ra7negNZa
	 QuRKPp0+YsMSsQeckDYmQOVaqER2y/pqMqDXnoLULjx+jLjE7H6UlxnV38lT/YrOwIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UWt5jKxah7FLUgiZU/mO1qd8dWvKMUf+S5XwiqiCTTs=;
	b=omNNZ7WR9RKO34TQyI8KHoeNlqCbR7QH/ixQI7Tgq/ybXlpjDySL8QMkU54ThoRVrdE+
	 4YxASlY4zYUsLjaM6f0cxd+clRo6YshfPDLonmt8nbO96l3b2VXkp6eQ/253UrRXrOATl
	 QRwxgfJsEd1rfkFYzQElDguuUOvu1gekQvanogn8P1wpKGsV81orjCAjmS0jSBVzZu+aY
	 cko58ow4yAWOdgD05pxwO3ty44Na3KJUQ0NYzHWhFgld4PaQL915b/cMkluVXcarVWjZh
	 9VxyT165Z91znA2PWJzvnld/uPIhlonlo1HoJhgu2exlRpGvQiAVJFESFBSRiobx2kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyiL6ure;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936AE606A31D;
	Mon, 14 Dec 2026 15:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyiL6ure
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705AD1F01570;
	Mon, 14 Dec 2026 15:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262748;
	bh=UWt5jKxah7FLUgiZU/mO1qd8dWvKMUf+S5XwiqiCTTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YyiL6ureZFlR28kTL4wJY/oN0++6DlY8l8kgUpy4mEtqGw9y0MoYU7lLU3CgveUen
	 MBOt02zjA+J0O1mRsVn47NwBQ65yyEYP85RMF6oeQFilSWbUvDisBK+wSUsfbVIT45
	 nrDbIxLhtJAJY492f+OD5k8pvjBa22auC1Y5xv/ojKiIcGF68HCVqlpDnFVWUveviE
	 aPBRuG75Qg3SZeHHfPLusMCqaNTn6DDGI9e8bZbvIMV+K6+xzRmDdIUrMG2u7D+gkx
	 RIwE9wi2J9fZl+O5IWaSLb4dkJshvIiYsyelnqL6FCGFbYuFqGQ3BFPWgf9ZZxDN3j
	 r2QieAKaWJgEA==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>
Subject: [PATCH v3 1/4] pinctrl: berlin: enable module build support
Date: Mon, 14 Dec 2026 23:18:35 +0800
Message-ID: <20261214151840.16672-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214151840.16672-1-jszhang@kernel.org>
References: <20261214151840.16672-1-jszhang@kernel.org>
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

