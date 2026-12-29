Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575993;
	b=0l+SJQIGhbJxGQo9kgF0YPYldWiH6IMV9958tCq9eb2k5gNVFcDfdU9qlspOmA3I5m+T
	 G8SICm3A2avItr84Rgef5CTRFo28UJoXGcxjR0EoC8YUUsmqBfI7htsS4eRemdF+auRF2
	 AZ56ZDiaMV7X4112u0XURYuh5BOfZCt7FkCI56n0QUS2/5QXd8hJCN/jXJaZvYcTQohGm
	 VUDjAnJVJL95YVKPGRAAHUGKARJ7C3OiSvPGCdISkdskPh88dcu/d6RerS1YIwgjkTC58
	 K7wcrXoIo8WSimW70Rcf/1Pky1LK3RfLcbe8Jpc5uPDfIWv4dvgXRU8x4UVdqwSgegA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
	b=cGK+3my74rdKx8nPlODF8GLLmo7Dmmn2IBbOYcFukzFgA4B1jove/LUQ2sVIJkaoZbin
	 dn3CJHBGf5GgXVih4H/6p0ZhZvze5KrIIWJ+XFfBicXbESWnBs8EbZTO/E0e45gX130OC
	 V3YaUJW3bMhMEpOlitNs0zEx6GVD7YmypJZxuJ1/wOFJZFklSyNODtNzyGLK6/uyuEq8s
	 Qo4Hr/82XeuUZK6F9brdTGus2y+4vNCa7SDFEriLNYdgZyHUgvqQrbADN/pHELp1FwSIZ
	 VP0+LWd0EEGfk0H6Ft3ZrOsAx8bjo1HU7Ar2Dsr0iEJFe6zzCPBPvNFbH7ywwDJwIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIneRKNr;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA32606A692
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 20:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA32606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIneRKNr
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-926854129c9so16591626d6.0
        for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 12:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575992; x=1799180792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
        b=dIneRKNrMDeDCYBpFf0zNNrFXA5hDggMDCQZUmPXQfQ/17km1p+e/rnsDaipa7eepn
         2koHEVYy3ZTzIWg6uGqBnXIu4PwR/u9cYpuI9NanKIHCIXdXlwU5CGCryoWygyBd0v/9
         d2oq/N+uOaIqCa4Ency3rnPJtWcjkcTk0FDC/9e26fY4pu+L3HrRqBjrsLruUlxMd4kZ
         Q9Z+RlnaOYAQW6I+CNRgpzmPbyOa+DmWlYmM0d3LDYbl9RszRSvx452Ql60WML2Zj2Nc
         au1bVZAGwinyquwjW8XSpNT71dzUL5S0w+tGUzpQvClYln+nIbOhW4iiTKj61iaBOvS9
         fQ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575992; x=1799180792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
        b=R6VkTgAr+z454TtR8zRdPI9OjJdWQyoRG/9dEwkBp0J6HVwhivHSGp3mW2BgOU+NsO
         45pNKtRn3bwgaxdeq2R8bBpk+1xEFdisN/l8YKX3o0Em8MTeAH5oY1yR8Q2cFnyU/9Y4
         NdzPvZkTSLQOrRFsD7mye1VTcuTbUa2cUTVPJpj7Sk8RTmaFPDAJWHTMbR3OYGiWA64y
         ZrUEe8hgYBKC3TIvviY+jqtf9XkWSSAQ2wUNfVyQEI01mrqtugjOwv7snQHy9rNo17mq
         J66wVZlSkElmlSEpkRvzXyKEp5aU/EKqESsiYCC3UNTB2jYhPuOvKgHWwImSZRfEBsDW
         idWg==
X-Forwarded-Encrypted: i=1; AL+hErFuCie/ihmp28zmbnUt9hhaho2j6BznKJ8ZH8AK4QcU/E9jbeTmAt10dSMdJT5gZx8wnkj0FrKLOaWb@vger.kernel.org
X-Gm-Message-State: AB4q+uHLTmKOQYL4L601WYrhRvmHxhjeE+NfbeetvmJVU7XqK6VToWEC
	6LOYplOv7O7ZKScP0GdvsIxdpEJ1G5mscUSIU+EltKRIa/NwulcB3MGO
X-Gm-Gg: AZFdTZeBgmyIm0x/kNZFQFkI46E/TqlW7pCUpDDaBwYQ5Q+n05ASzSSACRZzQOkm7I+
	IuwhGNSlF2JItYmZ+OzCrPlmghZ3XmznFw6JYw5M77vRGORcqx5CHkTjFdCOP8m328CWdYun4Jq
	Sj+yVko65Tf9htF1xxF4emmpFCQbxhhw9rBKrS0MoCzME4aHlhCZr9W7sz/ywXVPj/yV6KU2I1D
	CrSFvgojeUFMPH5OgL+T+C0PrgPxOzikB3qL188TsFHDWXgZBT0kzGjBUmwXwRMeFgNUxxjelTq
	B4yWlm6bKKAsv7ITki6bL5LU7iWRl8QqktbB4U6SBx8ecKEoSPwHWMKtcjWwSobMv3vHumXfUKb
	S2TB4EF/FW41wvLZqLyeOLwWwe07ifs7WHx72Wm92uzj+tFhjZDsfnEalnX+zGSlUGWbWwn/3Fj
	XZKeuNhXODVigHtcW69CFhs+/+avkMWigzJvXASz+B7yfl5zS6SJUmmXC64rUJLoLm8FMEwklOj
	PRN0e3h0J7NhiC/9jxkFXN8t97FizbUQfDQytlCobEcT4d6RVeTBQ2dPgbQECc5sDYSthWyI9Lh
	QmS2qSeZlVHdQfUXtYlHZTsS00WXzO1IQJucA7SjO1kMOZxZDwrFgt9Eh2NicT8hnfai0rQkNeQ
	Dy8dyo+MdzX1tab0a8wfMxGmJP8LPXdiwV2ceP5CCFbGKVkAPXsWJ3jIBZ8Fw
X-Received: by 2002:a05:6214:234f:b0:926:6023:3350 with SMTP id 6a1803df08f44-926602336e3mr275722616d6.43.1798575992122;
        Tue, 29 Dec 2026 12:26:32 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:31 -0800 (PST)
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
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/6] dt-bindings: pinctrl: samsung: Add gs301 and gs401 pinctrl compatibles
Date: Tue, 29 Dec 2026 15:26:22 -0500
Message-ID: <20261229202627.735341-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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

Add the "google,gs301-pinctrl" compatible for Google Tensor G3 (GS301) to
the dt-schema bindings documentation. Like on gs101, the registers are only
accessible while the bus clock runs, so the clock is required.

The pin controllers of Google Tensor G4 (GS401) have the same banks, so add
"google,gs401-pinctrl" with "google,gs301-pinctrl" as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl.yaml     | 64 ++++++++++---------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
index 7e49ca7b560a..af82bdeea5d3 100644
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
+          - google,gs301-pinctrl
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
+          - const: google,gs401-pinctrl
+          - const: google,gs301-pinctrl
 
   interrupts:
     description:
@@ -140,6 +145,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pinctrl
+              - google,gs301-pinctrl
               - samsung,exynos8890-pinctrl
     then:
       required:
-- 
2.98.0

