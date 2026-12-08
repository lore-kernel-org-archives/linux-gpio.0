Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739852;
	b=3uWj1AibzpIFvEHUnT4AK1gvpLPMtabuLau4mecim1YNP5URfZOBBCa5EulEApuMmcgh
	 zkBwfxaTzzF/UZiy2ShwjPg4vIdpK0MP7gmGUeF0av4xsWesU09SejqTSShu3brTptIt8
	 9Tm66ob7cEXd+BIepfKg33VvOec2/GtggUNMApFDwV/Y+dHKc6MHzJZiwmaQZnAgQxuOp
	 EQu12BWWBxMC0oivJheitvJ0DdoKAWoWmdN59KmVGx5HQmlqZsStg1P5nXMK67b95FEhS
	 FAZbCmnH9JXDf3XtJ76oRsrEmgMDbP4u4UEAn/EZkX0USZKGPhJ+pcx9VmC5+p1FTwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VRSo+pZ+5cFW9fdvZH05YQYHCcGO8wtCLAnQqPmhZAw=;
	b=kKvErAIZWi9BAikmt+v7ojtfXSpFOAXrSLL7+oNL9SgS0vZ4j8BptTaCwaw5aIYmxhwH
	 mK3O3ri+U9OQvUCHWrRjDdmSp2fW5ccaI5ZRHeo7irPzaom7uwfH2pj06XJUeHmxOVtUx
	 K8KvBp1TeDCwt5+jxx2IO4doQoyfJvA8JTehTcdpa0Rm07IuHE0N5HABUgPjr5b4KoNiv
	 R/yBqgCZRyJCpz1ua1R1pz5WVegKePpDMeC7WzD98/ZySF0y7AkVJ8kNlomLNDaodrX1i
	 M7ajvCQXgeVd7ZShHtR06g3iGG5+BTLNhfOAwfzAEN/1CaQmI76WWcuiyIYEBKWafZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=C5FqusA4;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1479606A338
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 14:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1479606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=C5FqusA4
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so546845f8f.2
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 06:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796739850; x=1797344650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRSo+pZ+5cFW9fdvZH05YQYHCcGO8wtCLAnQqPmhZAw=;
        b=C5FqusA49rbGzCFWxHT2SZHA1/82dPcCW5HHM03oXz+R76KHa2cjg2atM8vRzwFrzF
         n4J6MKr1hiMQxOYN9pCSa5eCK8pf4yrdCBwSfqi8Y8qXDTJBv0RNsCydvqJTsS3RVYdU
         3zLbAE0uA8FgGD4Rz/u09wbo2vyPgV2FP+6UY1J1X53mWst9Qsl21Xbm4kbJ/as1nSlP
         sGGp5Qv6gEmvrcqAR44qJhq/ymGHXHDfdWhzOY8iQZfHBgzE+yJl0ssbP145gdS0HK+X
         wevYylCEOlDx//XVquuNNuz+8c1zVqKoLjzGvWD10W/haZYu1sSGRZMp3GNOhrjFsTRt
         eaqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739850; x=1797344650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRSo+pZ+5cFW9fdvZH05YQYHCcGO8wtCLAnQqPmhZAw=;
        b=FHhP/ICJttVr1D6N0o5adipZR72O0eSaexv+WFXSJrUHEi9W/5Oe8ROy9B2hqYHneb
         q3D4Hd/RiByAxDZu1mWN6ltNQLkxFyO3eFZVg5qfMDZBUbLZq843b+kXLYyepKFlYIRH
         rJSLtfsjywKH/s14F30+f67cypeFYtq/HG6i1au2WNBdfZLz7ph68txvtV7gLUysacax
         bWeLiB8agAat/HhIA2Fie64H2KUbLAToWzsMC/WxrIx7fgJSfLZ5wgE4KY2PSRFH+HnW
         HrzD7NuJJfVUFJy731gek2HDORZgX/eRgJbm8LTtSr5zmrYGfYQmZLWjr+0l/iFqmw7+
         wWOQ==
X-Forwarded-Encrypted: i=1; AL+hErFpHmbz67y39YXvwIisL0X11wzd5avUOI2FrDClvfV4STNJOxwkr2V+qkdwoPkTuqpwIpXAdG0zZ3La@vger.kernel.org
X-Gm-Message-State: AB4q+uEr9GfCQeai0GGOEVeucD9p4SaXk16PlflDMrfsrRi0Y7FfZ8KZ
	fSdQsZIdla7NwTkEYmeDF9wfwMBk3R5zsQ9OEzJP5qTgeWhHGjoO2foL/r9HzWiaDxQ=
X-Gm-Gg: AZFdTZclu1NiVRcY2tcVwMSjSgHe3+MV7lAU+ORItaBWFDjKBA6o9uekQH/WQYd4+k9
	I932YfsLmFw1fHYqNPtc9+54SKFCY83SfeJckz0XKGgiYKAlBq84BtIywMYEGtAxcp5PTRo3VK6
	1WMo0UY/LUXgInCg7w4roLtErjhFeyVX/ATSAvzKUBYl33y8vpbuwv7dVhFyXNsq4/1LmZfwuNn
	5ZrOjZs6UHmPP9pR+jEZCbmZ8NkwB49aLsVR/y0EZZyCPCcf2Ta+37a7V/aRnPninNCqeC5cI8q
	1LvQocsSsuHbCxbWrUfj6IsSifmNRmsv7YWEnp/Pmmb/ryLqYRJ3wvytRK7XkPLsLUaO2G7V/vh
	hkf/JPq/IcfHnGN/ESgEdEfp7ypZ1WjqBZjN6cNy8eRgs1oIs4KSsTPaqH+oEb1X5OA6g0KQPDG
	xFx5ZlmTgPlDzLFqGcRwHmthfY8dGGBQn0iJthdj/K/mSksq1TeZ7RdDNUdyBdEnHRkberFPAW4
	yLOdMpxYhD1asTYLj7/pgdEjup2KaVh1Ht2+04DfX63XDsDE7gQ9cYcwepHhtpqZreKygxgn62b
	3XezOXzbpnHfofJaxUVPHrv9R1fmQtz4R/C6FhJAFY1AKRlpLg==
X-Received: by 2002:a05:6000:3c8:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4d1ea4b3ad2mr25912666f8f.41.1796739850071;
        Tue, 08 Dec 2026 06:24:10 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm32228167f8f.7.2026.12.08.06.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:24:09 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Tue, 08 Dec 2026 15:24:04 +0100
Subject: [PATCH v3 1/2] dt-bindings: pinctrl:
 qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domaines when
 ADSP is not used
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
Message-Id: <20261208-topic-sm8650-el2-pinctrl-v3-1-e48a2a7ac84a@linaro.org>
References: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
In-Reply-To: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2205;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=qLgHBAy5yVHY4y11rDRkNQ5dBUsZLYQo/Lfq39/mP/g=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGBMG/LyiQ4R7ab6r5hwTwADF5hZZjhlZVs0+GuVl
 vjyLbQmJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxgTBgAKCRB33NvayMhJ0b22EA
 CX3N822Y1AHsmTbL1PgL6ZZNTvrECdfC3f1sCQiRb1WKzWdKVtvvYoxdlkrsg3iuYBFKC1L8lcvqfz
 U85H30TJtLcOxJfzWDt6kx7U84WiRZ0VFqBtA275mOjOUsHT69uimF5igrK+b6tru5vALp1MEpWLIQ
 FMRhIAxTT3yGHo/2RKlQczq0UsNTy/w4CdX720KwdS/VXVMJUmz8VGkDotSHv8AsUaD/lbYwy9dBty
 Dgs6kV0XMdhxP1ObYe64POg7gsR18/W3r/cZoGWkohvFkpy2iStzDJm9H7+hXVN7Iy81BK3TAM6gA1
 8+oJ47p8CowwepupCXuUx/ruMEEz/QnMo0MODz0jZV1Pw0U1H5Hl/bf4gE5XQpOu1mo8llMATQkH88
 XyzHbLolZykUHz74SDOQj5NGM1Oim8eY8zHeTVRKMQjSTgFNfCtDacHEflfolJHxkkJSkSFFSZvOaN
 gg+/Db5gSVAz2ZkCqXp6d2QhWZ83IopBSgE8ETMGcNgqveeOBIrrwZB62uS3uaqgYcrS+5SvJr/0x5
 s/ZS6keAY0Lxde1HAnVkDcRZ+z3QX+8WhY4j1faybRqwm15reSe35WeoDLL92AwGyLIM/GEBJE1umO
 GjzaHm3laiy2Qgk+APNVweRu0OuYDgdUTQyDGEVr9Y5gROER4yGme1qkiANA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

On platforms where the ADSP is not used and the LPASS TLMM
is entirely handled by the OS, the LPASS TLMM block requires
a different set of clocks and power-domains to replace the
clocks exposed by the ADSP firmware interface.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     | 42 +++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
index 1bf08860a4ba..aca8e0735102 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
@@ -29,11 +29,23 @@ properties:
       - description: LPASS LPI TLMM Control and Status registers
 
   clocks:
+    minItems: 1
     items:
       - description: LPASS Core voting clock
-      - description: LPASS Audio voting clock
+      - description: LPASS Audio voting clock, only for ADSP based platforms
 
   clock-names:
+    minItems: 1
+    items:
+      - const: core
+      - const: audio
+
+  power-domains:
+    items:
+      - description: LPASS Core HM power domain
+      - description: LPASS Audio HM power domain
+
+  power-domain-names:
     items:
       - const: core
       - const: audio
@@ -79,6 +91,34 @@ $defs:
 
 allOf:
   - $ref: qcom,lpass-lpi-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,glymur-lpass-lpi-pinctrl
+              - qcom,sm8750-lpass-lpi-pinctrl
+    then:
+      properties:
+        power-domains: false
+        power-domain-names: false
+  - if:
+      required:
+        - power-domains
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+      required:
+        - power-domain-names
+    else:
+      properties:
+        clocks:
+          minItems: 2
+        clock-names:
+          minItems: 2
 
 required:
   - compatible

-- 
2.34.1

