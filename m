Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830368;
	b=rnz8hpfNt8Rbk4crMg5u+Bc1Ut89jgzKOrI/SeWxpiwmeBU+mhV/35c4sGjQIQETpyZL
	 kmwbgBJ4zybSq9CPDPXmoLWgYBDm+rIC/d9Ei8Y0ttTZ1R1S4FrLKDa1qmgkW5l9GuSX1
	 Gs+fPvfaxZMhwvI6BZmvkd7L16orzTS0zGfzGgOjlFBRRikmFlXwpvxXj2KGIiDgRfr5x
	 VPrTnqHJsj1zd74xjSm5As9Ir6go0F13w6Q2Yih++5B21mGNHnecNu4QeX+pDjt4ZNfLB
	 eMx6gdjzQWeU637IqRS00YYprSujBWyscePCXvHeH3dBZMuIacZwHxIaaEgU/R3ESpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=L8R4FNqbvwSSGNxxUt3xI4f+V3wrofMxstTH9n+YQbw=;
	b=r+vOeDIC3/5SvHXYckyBt7A006GDPC9a3sq3HRjrJ/TvmkaRhkPKzcoN3d9cL5aSNHL+
	 hUpIc3M29O1wWEmnqgMSTaaQkuixeYVDZo8suDNneaWsFAp+KgkVqpJikRoEkwUWrQvck
	 mgt2QV/F/XeY51bt0QVyEA4FAlBv+5GSv08GZUE4DkDNt0DwpusqE9WTmKxXN+z03uNxs
	 9zElEL6ZS0PESxZ8qXQSywyn4uA3Va16FtcSnjckM4iMZQtCv455Vs1X8vHTLeKdRbR9p
	 p6WMn15MoS+oNQeEu4eigU7kML6BpWBaUof85QV+o32Idh8JWlsfJc6+Z2wB+wy30Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X6nNK1X+;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A53606A335
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A53606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X6nNK1X+
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492f0a1b685so968863f8f.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796830366; x=1797435166; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8R4FNqbvwSSGNxxUt3xI4f+V3wrofMxstTH9n+YQbw=;
        b=X6nNK1X+YkKdhmSHHMtkYPGwxvBYryAknwO/AYSXsu8hwIaSl1FPkOuvK70c0Ef85H
         S4i4FWskd00Bw1tf2qK4E+gOq9f1Q6t0mPmrwoZEcb2gP8e5BBLs0AcJoIw55IoScFw/
         27BwkGhLXn/UxBVwmKxfP19saj2964PGavu+RsiIo0ZhlvRnu72k1h4SZYuF9UbIMpQJ
         dVS2vpH6n9aHtpAU6BLahw2E9M00SYqLTRGZdX6iyaaVRl3AsMdq8h6mtwrREVW/s4uM
         iJPh75xC9B+anVy83OIv7Esr9egzQ7hfTCaHmGlNnY9gxb1sBvDAdsSdq+83vVVB4ldJ
         +Z8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830366; x=1797435166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L8R4FNqbvwSSGNxxUt3xI4f+V3wrofMxstTH9n+YQbw=;
        b=U80LlGiLZejKwF5fsiIhD5szBhu3bo284YdwcvD3PUUhJ89wvPc0W9UMyr3GCgKdrY
         0wTiVFBt/+X+CNh40fkCFUNzgK8vteFNVLvt8LrAW68NLA7/nCPS+4R1nFgyckYIGJAq
         5vDPhZ8YXg78nQEEPmJBUVJyBJ4Z8SO8oH8UNtCVh2Lh6BCMcBMXBpsDtDdsBbbUy36i
         GZUWuIa2AL30JijEpk2GIx0QQvZ0rZ8cBHNkBuIlw/r2zWMKNoWTO40HJp1w/Z7IG//i
         pZpn2pnekg6Af8N0AX88Ymx6ZuYRxoFimBqCZdondlg69rhEAN+Nwhcb7OjfIuLrUpm6
         63SQ==
X-Forwarded-Encrypted: i=1; AL+hErF1xzkyGd+PdKv2tOpsLnaoeRdrinTfTLLW/z+RtsVYg9iblyMh0ykzZrjcz6ZZIpPWw2uqIBeejpl0@vger.kernel.org
X-Gm-Message-State: AB4q+uEf1ky0GUhnUdk3zPu2C8VAOl6Ygd1cJ5F5/G7DjatmeafIsZH7
	RtVoQnZk97bbGpL40rcsLRwwsIXZpVOuC+8kW78SRVEpXaGAyI4nWwrEJ8/uLz48omVOLidYO8o
	aJbSp
X-Gm-Gg: AZFdTZf59Y/6tQGju0iodhl7X2qePiip9oeEJyxew6qJp8LV8AGapsMtJj3tt7HbKNs
	fna4NxoWlHCUkWo/CyMl/p5mIYvQjVdCJ6Dj9mNxDzEwwLxjfK1WxGn055EOJf5csa/lqly7zZC
	qhenw503RroNXMZcwY93Tyx2U0lGRIvDV86SJkiIADvHN4pkA15QDtePxIHkxK4kea+ZtPHh95A
	pK/aUSkebQPfHDagRw1dQEg3H+y1W8sH1jBuWCIML7uaE3dmD90vmUacc6jKIQ7D9m6+8fwi5t7
	Hvr8OPOG2QsbcjMWuLmM2+4UNSsLN3oKa7cGoAh2/PWdMHGSKlYIRsXyYj0gIgsIp1djFRTUbA/
	ohmWxiCD/G8rehUXL3XHVbvjgnx5olf1j2c4+IY1n0kjbdeia4EC0PmvJfknb3U+ucwNbptbY3o
	ijTRSkF0CFTt61A+IaPCio7zksOEmJJXdbGXKzGyEF91MrniC2I/iSxcsg/MskL1VAJcMEsXXdu
	bVmu1VoS6ic8ikbBYHjvFTRkilkPVkYSIIV5U79xXSnsJcEShq3v6l2zqU/YC/ZlEK5ExQGwTAN
	UPbfSPASTvakj/WjXFt4eZtAHxBpDP4S1PCuPNQ8xuHkmJ1MkOQ=
X-Received: by 2002:a05:6000:144b:b0:4b7:6d41:eba1 with SMTP id ffacd0b85a97d-4e04adec06cmr5004016f8f.18.1796830366005;
        Wed, 09 Dec 2026 07:32:46 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm7294179f8f.2.2026.12.09.07.32.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:32:45 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 09 Dec 2026 16:32:42 +0100
Subject: [PATCH v4 1/2] dt-bindings: pinctrl:
 qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domains when ADSP
 is not used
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
Message-Id: <20261209-topic-sm8650-el2-pinctrl-v4-1-5b55b500d0ed@linaro.org>
References: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
In-Reply-To: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2278;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=SzZmLVC+V1D0q4Ydu6kLllnhIcyh5z3RwQop/8W5zCM=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGXSbx62rV+Pr1tUJaWlr8tiuF+xcalP4lbHj3qGt
 v47eMt+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxl0mwAKCRB33NvayMhJ0TqrD/
 0f/XZYQNWJdIOu4HKCItZORx0/2JOz4WitaJUjJLz52eh9PQpuGgQH1d/cfn7zXxTxGF3r5axALru7
 mvNK4Z/rx0yvzwUqSy4BmqVADLgsP1+ciV9bOTLHlAfvsbROZPdWWhcXpJ3kFJ46zzBMqsmqureZPG
 mm11+ItsteFW54CZXwhsJa0DWuqXG2XvP9r3zj0r0rQJiPqsk8kCD6czl8ZEdSg8S2V6/eYTbTPKew
 Elh8W/vhNL940Tc/VzDUZI1ajycuxa1KlOvrKYoR3+4jJ2ct7WnaF2CfAageTQ7DX1T1ygEgkzdj/A
 AARIoJdH61axlnAaqGN5rq0CgpKKglBEEZ+GzVGoQOHe1agrs0byUY31K8eOfVytlcVy5EK2gfK9Dv
 s2X/verZHw6Pf7nT+uz9YXGSa0XkTcry0g8tvjMAkFNrWvyakHrxmzXn+dbOV1iSyvZGlTRfRUk82X
 w6hsUXXxBdVos6uwo0J6xviWxJ0xjvZtHuN606mXPCofnNy8ovCFtwkB1Ok5Ykw1Yn92Y4OsVAQSdl
 tdxRX6L7qaNr8/sFEsNciBVlIDVGOyeldqaTsFT4AMVRS3JWMu44aDTs9LvKlhY6kvul4cJ1hCg90f
 e4Svh6PXTgmq6R0jVR/o/v9JlTJ8eyIGMRVGX3MDYttzgRa2mrns9+DhyDlw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

On platforms where the ADSP is not used and the LPASS TLMM
is entirely handled by the OS, the LPASS TLMM block requires
a different set of clocks and power-domains to replace the
clocks exposed by the ADSP firmware interface.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

