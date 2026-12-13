Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190294;
	b=iqM79VE8txsU1Iepd27yRIXuSsu0H19F6r8Uf1QOvX8hDUDIf0hksZGfWWJDtHi/Vv7H
	 QRWphCUmhZlKSdGpgWV6h31cyJztYiST2BxzTrjnNfA331+bZieMi97EeN0CQuhd6WIw4
	 LfnOA+AhSXsl10DJQWhkLexOiDBGoHGKRfJGZvcpozsJWtxpJ+cDGSR1Gp5/qF9UlFyg1
	 71VOk3Jytm1aTtz4soa9aRnOboK6wTe4Xh9fYnpTWOVcs/os+8mNU7oTCcIn8nVXyQtrH
	 nYjm6H2ppgIy0uRJH+biP6fw/ObByJE61yUnZFSmCcbqMudqgtg9G+RBQmPvTKzEcIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g5F4R2vHNrn4ETa/RfSs7Zp3CY4kYUz8TuBu4FqSrBQ=;
	b=N3DoucchIuC93/OWL+yVGO2VOm/sB2XKn8LQh54H97BbjMz+JW51K99XUHdoUPuKkZMK
	 Cgeaw8aO+BAZr9Bw7MY/fkbbdZDlvPtC7zbVeIUCOB9K5fYP1E12ZtxoEjKCHlK2PrIa4
	 GcJGSomJVyaDW3zFkH2MIJHyj5+ld8Mhtjm6+Odb0wzg/F2jtbnmYNC8piAuwdTWA8FBO
	 aVNcBSJD1bLMZzPuFnmTLfpeoIg3W4TTpyTUjCI7FLvC12/cSLfuLKEcGQYtEvLvzBhUp
	 TNHa9uir4915Zsa4EJ+Ry3cfyXukmC2HkRiiR0wVx+KsHopJHI7gWFeEaymCdyQjz+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpSjTJWD;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B32606A327
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B32606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpSjTJWD
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso18569755e9.2
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 11:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190292; x=1797795092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g5F4R2vHNrn4ETa/RfSs7Zp3CY4kYUz8TuBu4FqSrBQ=;
        b=GpSjTJWDYW1XLKX534dphibWvkZE5A8aZOqQImvppbc1Ud9hKTYZtQ7nhVqlQp8IgA
         NpWDLStzDzcodBnM9bjKxw+QS1rKkqPNHKI/Aw06mLhVOX5oxEFTusvxO122MLo0FTEW
         fWwo3D/3b19xj90zcvytGmyFHFRj9Ao+xf+g64soJC/IYK1f67bhR2rV5Tijeg8cRhAm
         i7h9EjXYs0rg/otb9N3OWV3GB2EkoygFpvPLr+dnGPjrHvHU+iHSJHsNwHugU6w04PBk
         JFJOH18ruZiFIhaM5ewkh9HLPPN5zcxKaMN57u8Ef1Fj9QhzDj7cJWQmm0uCh31IGPqB
         kMOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190292; x=1797795092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g5F4R2vHNrn4ETa/RfSs7Zp3CY4kYUz8TuBu4FqSrBQ=;
        b=skFOx5rbVAdkpToGXTb6ONToU2mkZCjeGY+1DKdHl8O+1Qq2AOm0MyB4UCH+kwlQtM
         9s5R8ckHfG1zzFWfEPF1PHZKr/K1xRn+bb8SfwRCr7KwioPXRotMAO1q8HYC/KyxtnKW
         1ukKYN3ly/tRLFSGi4dReb8J78RsEj2nJjpFP0j+tQdRxtWRjFn9eNfa33wmxLIIhAST
         tdXXSB6k1K4eI/qsrYULvAf+K7qHeUmCrXBOKfS6KbVGlVD1TjqfnbsdFWIXx+3wqzQR
         Amf23NoVPwLMtXVG818ZHqa+XS6ah2SywsAPyTwxKq6F0srSnRE1/SMKY242X7/JQmqc
         bryw==
X-Forwarded-Encrypted: i=1; AL+hErFdUZ4NN5II3JWq48bcm5h5/gLsleAQ0topuLLCIjWAtj1hZgNCTvfr4rT+b0uljIi1z9ZwHW3Tx1Hp@vger.kernel.org
X-Gm-Message-State: APuU4Z8RbLH38R3aNT6BAWrWPca6MLuPeScQ18oE9jWojLfK2UPIlKiz
	rYzT5fvzf+bT+h/qLIq7V+qYKoywiWZqSZ0IipRJWndvm7XAbPz0oJym
X-Gm-Gg: AZFdTZcImohIp/jMueKcYO6ONTwJZrorl4OBrO+v8f9yjaK8wcaIaNC2z0or0f68KvF
	laxKtvFIXrrNjvaSkxt689TUA8nNlneq0Mit42fPTqNnjjgNSd7U3J1kOtP+AssZ4c/j6nBFK1Q
	+00z0VwrAJHtU2bffHNEiqPn98r1kh9UaN8ca9JDKmKs6VFuvR3XLkXPI24M0RvM4baR5Vn2uTi
	/nAjizs0ToiJS1Wxk/Tpv4PvOSCYx9qIsY+Wk4ujjzJ+usg69PRjC/OaLcW30mbiOKgRFzGKY52
	TEOi5o4MhUZ+5xCoi4FbDzEDIjmyVgxLH4WqF3PVmutReFKMr5+FDDyuRe3CwmKslhHqrqM65Q5
	0i16am7A/3RqIWqmTL3BzKPlGpKWf0Iu2FehcOPbqBrePC6cD6WQai3rpXXjeEJAjC9ptHt11Jw
	M4JHokfL++hXfK8q3ZPNc2QQ8R3gyh31zxQ2Z7nJl52uJkGslGkrtqXtiO18todWFFbTGgpIRsc
	OQVYWZyPvVc+hRfinFgQqwqhyWGStrmQoQ7pw2zrYYPYqt36RhOeTbCsLzLxHLru4pgu/diJIkk
	dJrJXPpCEH/QXF6fKvoDIktS7GDQU7vzk5fDBcJYXWDD5RqD2PeDlO22sVwLMjf9lKp3aOFattW
	8ov/XQw==
X-Received: by 2002:a05:600c:1396:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bc34d5ff0dmr92075665e9.31.1797190292356;
        Sun, 13 Dec 2026 11:31:32 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:31 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH v2 1/4] hte: rename edge_flags to flags
Date: Sun, 13 Dec 2026 21:31:24 +0200
Message-ID: <20261213193127.2934478-2-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213193127.2934478-1-eli.gavril@gmail.com>
References: <20261213193127.2934478-1-eli.gavril@gmail.com>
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

The line attribute flags hold only edge flags today. Rename them, and
enum hte_edge, so that flags which are not about edges can be added.

No functional change.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c |  4 ++--
 drivers/hte/hte.c          |  6 +++---
 include/linux/hte.h        | 12 ++++++------
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index 8d5a803075f9..a2d17590400f 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -671,12 +671,12 @@ static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 			return -EINVAL;
 
 		ret = gpiod_enable_hw_timestamp_ns(attr->line_data,
-						   attr->edge_flags);
+						   attr->flags);
 		if (ret)
 			return ret;
 
 		gs->line_data[line_id].data = attr->line_data;
-		gs->line_data[line_id].flags = attr->edge_flags;
+		gs->line_data[line_id].flags = attr->flags;
 	}
 
 	return tegra_hte_en_dis_common(chip, line_id, true);
diff --git a/drivers/hte/hte.c b/drivers/hte/hte.c
index 91ad2492d8c8..0a11feaa7b8d 100644
--- a/drivers/hte/hte.c
+++ b/drivers/hte/hte.c
@@ -726,7 +726,7 @@ EXPORT_SYMBOL_GPL(devm_hte_request_ts_ns);
  *
  * @desc: Pre-allocated timestamp descriptor.
  * @line_id: line id.
- * @edge_flags: edge flags related to line_id.
+ * @flags: line flags related to line_id, &enum hte_flag.
  * @name: name of the line.
  * @data: line data related to line_id.
  *
@@ -734,14 +734,14 @@ EXPORT_SYMBOL_GPL(devm_hte_request_ts_ns);
  * Returns: 0 on success or negative error code for the failure.
  */
 int hte_init_line_attr(struct hte_ts_desc *desc, u32 line_id,
-		       unsigned long edge_flags, const char *name, void *data)
+		       unsigned long flags, const char *name, void *data)
 {
 	if (!desc)
 		return -EINVAL;
 
 	memset(&desc->attr, 0, sizeof(desc->attr));
 
-	desc->attr.edge_flags = edge_flags;
+	desc->attr.flags = flags;
 	desc->attr.line_id = line_id;
 	desc->attr.line_data = data;
 	if (name) {
diff --git a/include/linux/hte.h b/include/linux/hte.h
index 8289055061ab..1fcc293fb054 100644
--- a/include/linux/hte.h
+++ b/include/linux/hte.h
@@ -10,7 +10,7 @@ struct hte_device;
 struct of_phandle_args;
 
 /**
- * enum hte_edge - HTE line edge flags.
+ * enum hte_flag - HTE line flags.
  *
  * @HTE_EDGE_NO_SETUP: No edge setup. In this case consumer will setup edges,
  * for example during request irq call.
@@ -18,7 +18,7 @@ struct of_phandle_args;
  * @HTE_FALLING_EDGE_TS: Falling edge.
  *
  */
-enum hte_edge {
+enum hte_flag {
 	HTE_EDGE_NO_SETUP = 1U << 0,
 	HTE_RISING_EDGE_TS = 1U << 1,
 	HTE_FALLING_EDGE_TS = 1U << 2,
@@ -89,7 +89,7 @@ typedef enum hte_return (*hte_ts_sec_cb_t)(void *data);
  *
  * @line_id: The logical ID understood by the consumers and providers.
  * @line_data: Line data related to line_id.
- * @edge_flags: Edge setup flags.
+ * @flags: Line flags, &enum hte_flag.
  * @name: Descriptive name of the entity that is being monitored for the
  * hardware timestamping. If null, HTE core will construct the name.
  *
@@ -97,7 +97,7 @@ typedef enum hte_return (*hte_ts_sec_cb_t)(void *data);
 struct hte_line_attr {
 	u32 line_id;
 	void *line_data;
-	unsigned long edge_flags;
+	unsigned long flags;
 	const char *name;
 };
 
@@ -186,7 +186,7 @@ int hte_push_ts_ns(const struct hte_chip *chip, u32 xlated_id,
 
 /* HTE APIs for the consumers */
 int hte_init_line_attr(struct hte_ts_desc *desc, u32 line_id,
-		       unsigned long edge_flags, const char *name,
+		       unsigned long flags, const char *name,
 		       void *data);
 int hte_ts_get(struct device *dev, struct hte_ts_desc *desc, int index);
 int hte_ts_put(struct hte_ts_desc *desc);
@@ -214,7 +214,7 @@ static inline int hte_push_ts_ns(const struct hte_chip *chip,
 }
 
 static inline int hte_init_line_attr(struct hte_ts_desc *desc, u32 line_id,
-				     unsigned long edge_flags,
+				     unsigned long flags,
 				     const char *name, void *data)
 {
 	return -EOPNOTSUPP;
-- 
2.43.0

