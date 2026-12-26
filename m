Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304333;
	b=WT38xE3Rds3pxjoSw622VAOFIs9IwE4lEuE2oFpLY6szenTNCZz1+Y/3pMrVZv1mC8ar
	 v4KG6hNINGtE5alWR1XI1avxa4DA4uwVkfLgKTEfaM3N4M/f0rupv9OZ0Gv3ypjKC0euX
	 05nX2gFSpUrGbo+NiXQD9cZhfVqBybnMLb1MeqKTatUuXfOaJNWAmD7yvVg2kcLRfC/hg
	 tmOLxe+zIeaV+8ZmNYHyvMth0RARP6torJpo8GN/91aMWCdLzkPpZ6HlGqFEQyiYY6Yoj
	 8yy7enZj78mDyzY1vvqMtH1+Rrd2eJ8kP8e6zL1yvyWdlWX0mRR9IjTCRuLToJHF0rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
	b=AAzquQW++UpA1TvVVwug8Qu+pIZhYptdJyMz7/0IOC8pJBlHIZGHtrIHdMTI7sbN84FQ
	 9q/uemKLug0sdfRihQfUu95otXinNBDVgpO6Su1Ot0QGzIz/BlquUWX2l+LhE1w8KO2iJ
	 nNFGFVtPpPKh4Wmmox9l2scAwoyXW7Hgke50PlFvNmr+4OHgharArlu3/Ey03zZzq/PWb
	 53+6ndti0PKk2AVLqhrEkUnganQMO9ZmDfYi/hykbktrlcjvZoOgec9GOj7zQYK9weycX
	 rU8d/B8zi7G9kkOcTXyv+ws/paI1JnaT9ZS0GGU23dJodxAAqfHCam9N0TUkii2tnxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ka2BS35B;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEB2606A337
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 16:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EEB2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ka2BS35B
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-95270c9b52eso468446185a.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 08:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304332; x=1798909132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
        b=Ka2BS35B+CKSiTybPMDP6xJpGpHj8tAHBkhiZ7fVGA/AHEXG9L0CNxZ505KDYshOaq
         4XbOFSS4IENyNMuvVOKpbaV4tH467mqu3mknwjoGi3vXJmvZJd37/u0O+pFfwGPcMp5C
         lHlZFuNag/ZEKpnVlgwAUCvu3lvZ5sqs1zBNHorQQO9SEz2yJuBrrG2L1JJOsd+nDraK
         +9xCxi3Iyo7VklUs6SgJnrCemnAJy4A+KvnCsynk6+p/V7NRo+SLl7bSFXZS3xicRhEy
         GSm5UWqQl7nWftlWe5NxfxJ79w1Rk25sjGZqEFMdvNNM3KLN30VYpVb96XQGHtAGr+tV
         GSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304332; x=1798909132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
        b=YO/KXBFfCNuSHfzQ30EeRa5hkP+DKf3WVGYirNF1/vc9D1OyuvRzmHE4BaSQMohf/X
         Hun7UyOL998a1hjE8Ur5JmLFShrljtVw9s7im1WRaB68FRWEX1uciFEh71E7BLoKyumz
         cNUTR1+drdFEdPU+cmNokbwj5qM26HKXLYfwYu5ZDUNwHqwvEctm1iVH6En5/AlslXnb
         rmfPAzg43J7g0TDB/5PiTAkjR8wg1X4HPNGRtbKUy3Pfn/C1U3tlt+RjN3S04in/Slv/
         AZwfax6mziMWADEtSa8bBTI0HbvGsG9TnOIONYVe0lK7rddFQQhd3Y4PRF1v4TYDQCJc
         3gUg==
X-Forwarded-Encrypted: i=1; AL+hErEj6BZrUbOSHavO51jnkYq9y37a43j3n8IQ1IPj7PNin/nHrQJxXuGDbebBLeERYan388VQhxpg4FG7@vger.kernel.org
X-Gm-Message-State: AB4q+uG+Sdq2LCraXfXP3XTRAHAh+F5lDSgYz8OpO2xvnDRPWS5u454o
	VRQNPIEZ2aZm3YG+Yuk/0alDI0m2nj5u58nzxdhS8PcuAmx+DfVTGNmW
X-Gm-Gg: AZFdTZcfBU1c8o8pN2K0X0AimgLWgrXP/eM7Lrle3FvpnigPQRq9XF2szqMd/yynq7X
	9hfhzoB14BOx5Yxo618G9fma74W0vVJL7LGPHM45F451Vhy79HVeVIL5pyOdOHzJourX6X4Quvt
	OGSpOE/58aL1cqmlxHXKwhwOG+fnLG2uCMpth2OK9gLPaDpVhHv5hTq0PqYLr2tFX63M4P0WEe4
	CiTREzX9E6rA/6WWajJu0xci81rb5Z5cbOe7q/X4cYkUw7G1mnxtCPTBh72BDWXFlsfC1DV3hk7
	vTUBzsSk6xaSE9vQXrUbfL381aQDGbrN1dwdW05ZV70XV6LO/bgVGsWmrd/0XQYIdsB64feZ5TW
	AJSp6ZtThv6OQ6fMkrpmR5AduNeXxbik1kp43b9zhyBkAbHwL9kAlFjKKQXGOxZxIggtVXNUi10
	GEdrBYExyihD3dML7hjWZ0VV9cCWg2lEdIuyCS//je7HxqoY9h1eBSlR8PhfOG3PFIh054vttPJ
	H4ZkU5EnWnz/s2Xx39/zDeycbBrlDg2XdsvL3jWT00ArdyXveLTtD2a4zTQb3tip0uWp+zxVg30
	TGDpkTvmLnuRwsASDKIh52WbvqMql+XE8Q/jqwujCudeJJzfyvXRBxOGe2d8zSe2uZmLAUZg2z7
	dW6/ImVvmlEvFfnbjE+BfUpqQGZxWNy9b5W1da8FD9y6lvjYkiQKi8vDPCCvJ8iPkEUeDEht1Ie
	ZZ/rsdpdnfOAuHldWBXgPM7kKnxP+9iVWHbU7ImOBDdVdtsWkNQBC+hmR7l8f8cZL+pwqim1YeU
	HY=
X-Received: by 2002:a05:620a:298d:b0:952:e017:382c with SMTP id af79cd13be357-9562a7bddd8mr2726463085a.26.1798304332597;
        Sat, 26 Dec 2026 08:58:52 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:52 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro pinctrl compatibles
Date: Sat, 26 Dec 2026 11:58:37 -0500
Message-ID: <20261226165841.95848-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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

Add the "google,zumapro-pinctrl" compatible to the dt-schema bindings
documentation. Like on gs101, the registers are only accessible while the
bus clock runs, so the clock is required.

The pin controllers of zuma (Google Tensor G3) have the same banks, so add
"google,zuma-pinctrl" with the one of zumapro as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl.yaml     | 64 ++++++++++---------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
index 7e49ca7b560a..b2c2587d5971 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
@@ -34,35 +34,40 @@ properties:
     pattern: "^pinctrl(@.*)?"
 
   compatible:
-    enum:
-      - axis,artpec8-pinctrl
-      - axis,artpec9-pinctrl
-      - google,gs101-pinctrl
-      - samsung,s3c64xx-pinctrl
-      - samsung,s5pv210-pinctrl
-      - samsung,exynos2200-pinctrl
-      - samsung,exynos3250-pinctrl
-      - samsung,exynos4210-pinctrl
-      - samsung,exynos4x12-pinctrl
-      - samsung,exynos5250-pinctrl
-      - samsung,exynos5260-pinctrl
-      - samsung,exynos5410-pinctrl
-      - samsung,exynos5420-pinctrl
-      - samsung,exynos5433-pinctrl
-      - samsung,exynos5515-pinctrl
-      - samsung,exynos7-pinctrl
-      - samsung,exynos7870-pinctrl
-      - samsung,exynos7885-pinctrl
-      - samsung,exynos850-pinctrl
-      - samsung,exynos8855-pinctrl
-      - samsung,exynos8890-pinctrl
-      - samsung,exynos8895-pinctrl
-      - samsung,exynos9610-pinctrl
-      - samsung,exynos9810-pinctrl
-      - samsung,exynos990-pinctrl
-      - samsung,exynosautov9-pinctrl
-      - samsung,exynosautov920-pinctrl
-      - tesla,fsd-pinctrl
+    oneOf:
+      - enum:
+          - axis,artpec8-pinctrl
+          - axis,artpec9-pinctrl
+          - google,gs101-pinctrl
+          - google,zumapro-pinctrl
+          - samsung,s3c64xx-pinctrl
+          - samsung,s5pv210-pinctrl
+          - samsung,exynos2200-pinctrl
+          - samsung,exynos3250-pinctrl
+          - samsung,exynos4210-pinctrl
+          - samsung,exynos4x12-pinctrl
+          - samsung,exynos5250-pinctrl
+          - samsung,exynos5260-pinctrl
+          - samsung,exynos5410-pinctrl
+          - samsung,exynos5420-pinctrl
+          - samsung,exynos5433-pinctrl
+          - samsung,exynos5515-pinctrl
+          - samsung,exynos7-pinctrl
+          - samsung,exynos7870-pinctrl
+          - samsung,exynos7885-pinctrl
+          - samsung,exynos850-pinctrl
+          - samsung,exynos8855-pinctrl
+          - samsung,exynos8890-pinctrl
+          - samsung,exynos8895-pinctrl
+          - samsung,exynos9610-pinctrl
+          - samsung,exynos9810-pinctrl
+          - samsung,exynos990-pinctrl
+          - samsung,exynosautov9-pinctrl
+          - samsung,exynosautov920-pinctrl
+          - tesla,fsd-pinctrl
+      - items:
+          - const: google,zuma-pinctrl
+          - const: google,zumapro-pinctrl
 
   interrupts:
     description:
@@ -140,6 +145,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pinctrl
+              - google,zumapro-pinctrl
               - samsung,exynos8890-pinctrl
     then:
       required:

base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0

