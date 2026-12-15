Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341211;
	b=b9PHfHs4vHliw35L6F1ym+Ts1yy235mibwP8lPxN2Fnh2i35qj046/XMhCF746/NByl/
	 zsuqR/8OMk+kHAKJdxvtPrdbx5DZE9ajON5CgxTIjn/kKt/k+YNcYerCuj70L3qhtdurP
	 uOWrSQJsG03fuI2Jk8fRfazPZFsRXAcv9BOnUy0bu5qzLoHhhBwGzvWhIT9Y/JTFlGcjg
	 gSKN5baIxUc6teahhxKiB2BU949R8YBAsOfp4ZDxJtsRomQWsl3iZqXojC9/dFoXondxQ
	 DMYMTufh+0pEPev9lfkfSXoDXFgrGDu4+kupZm7aO2AIZajphKdtTtCNtUI29Sgn4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UWt5jKxah7FLUgiZU/mO1qd8dWvKMUf+S5XwiqiCTTs=;
	b=HyYcrQ/0vyW8M/XcYCkjOj12/uRksijG9VtN7JQ4eSRYvEEBoEG19uSRQdpWTqUjvZZ3
	 xc5MRwDdNaO/shUnl1b+UBb8J2owZVzv+dLPC8ppE7oI6VhpTUhdOdKaeTCgg4tRfN+E1
	 KQRIDU4LvcE96LRcQP6YR6RSKAmPqYYBcyuFKUObkEZNnmGDyLyzYqcnFPTYqgAR6zZQQ
	 sW31LszC17rbQuzDVlAUN2FGYJh9q7gZ7I5I+0lUxp742+nmpXEaWcO0GQksMNWZvVaNW
	 YRJK3dbHRvCySNLX+IkC2jOccYZ8UcpjlBEw2a+bO1fLBpN5xjDejpesNEqh9djoEFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="We6H1w/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969A1606A322;
	Tue, 15 Dec 2026 13:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=We6H1w/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02A1D1F01564;
	Tue, 15 Dec 2026 13:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341211;
	bh=UWt5jKxah7FLUgiZU/mO1qd8dWvKMUf+S5XwiqiCTTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=We6H1w/rIItN2kx2uiSjhd+c6pHgt56jES54ILKvrrQSHNA3QQbIo0EgIdWmOM9VU
	 3N39/PHT2tvib1cJQoYPXFqpNi1/vnQ7doMnrTx0I7/loYD1XM+scJOPLxGqe635CD
	 rW0rUgsXHOSyvzLte6Pz8yNlDhF7FDUJZDtXuV3cIvqdpjK0LRxjXEoCB1oLLfprvY
	 ueObSJ/UdyvzpImEpIhCjaOaE5+feE5f4fuRlhiTfPRUy13W4lsfsO2k74JG28YQje
	 y6MuC8MdAs2lz4Nxq19kFCpL4gr1JGiFWLJomb0aS4setl0GqVBJoCWb2sGG4kdAmZ
	 GhwPXFlK2pqOQ==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>
Subject: [PATCH v4 1/4] pinctrl: berlin: enable module build support
Date: Tue, 15 Dec 2026 21:06:18 +0800
Message-ID: <20261215130622.17101-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215130622.17101-1-jszhang@kernel.org>
References: <20261215130622.17101-1-jszhang@kernel.org>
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

