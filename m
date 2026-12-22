Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938935;
	b=1rSVoYlYfslGY1ZbY7fT+T6UMiAYdllGC2cq1e+niHYLaEwr1gzX6C5h13Rm+jxURmrI
	 cRpzmpfVLIEpey5snROqGCdqCBgtnTFc/cAUklfXHN2ZrjproRMHHe9Tr63twpka/g6wS
	 7DZZ+YqErMmcvxu7UEcAjpt3+YZoxdtKzfRqTrcJQsiRVAx34R5ENQv9RGZBCzV669gwb
	 gi++cuk4peVtq2J0vje9sRjJlqFbAvMHSHiKReJcNZC4cyW3nsaRc/Pbf/wjZrcNtcgI+
	 jTseeEyd6QnyuRQgRwkCeVETusD7bubJU9HAd8tcHv+Ygw5DCRTykpKXM37Ek0vzIlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7As/nlc2oyACPmCwQfXKEy0qt9p679p9jjWVR4A9aP0=;
	b=cNcrSqZ/Q2b7pMoDSHO/EaECWPd4Ffvm9QAGNs3GunJgHurGz6DG8nHhDWOxRCIN0z9c
	 icuF2R82yIqz3qixjgTMcdgufZ1NLl8AS6kKDMhcHj9Wunsq87ClPdRO7fbGx5NmQNeky
	 XqA+pQ22TOc1ygE57mfAZyi5rtBmu+dWUtiZH5hFtjzCDyGktQh9MjfIIoyAOfUL9YV6O
	 OT46HPGaXn/ngJHk7a5JpJ4/zZiIYBdt8Xhr3KhIVO6xdUpbYLF1nSTsqtax4f6hHh1Fq
	 Qpes1NdbXrZOrhmouDQLBSCzfR2HMZFDvQKEr5ePJmQ7M2DnD8NcBZbVfciqkcMC3Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzPmVtu3;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320AA606A33B
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 11:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320AA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzPmVtu3
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso4214595e9.3
        for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 03:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938933; x=1798543733; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7As/nlc2oyACPmCwQfXKEy0qt9p679p9jjWVR4A9aP0=;
        b=JzPmVtu3NSZYeWyS2DlO4+IXcXzz27spv9Hc/P7U2O12mE01kX8kumJoSVa8FlNYi7
         LWhH/Vj04qybyIscsAlLurDijz/3tMilqcD631L6rwxjmOLH7jB+9qjkqmBHD78ybBNY
         ptEq1M+TEO+fQ6RePhGJKDTmCbzMPVo5LnX0DojcmyU/tHwq8vysmSbAjHCoSET9aMa6
         BPBHS8G/Nnw+ZY2GxzPR5WkmNZSOUxVnrRY7d1UFJZfrsoBChzRpRn2lG2OC/5rqdSzv
         fAX7q7xQyPpnxt3ci6Y5ljNH8GM5X2svqeivd8QJePpKcmzzYhhrfBHD2uVNz/CGccZg
         KBRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938933; x=1798543733;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7As/nlc2oyACPmCwQfXKEy0qt9p679p9jjWVR4A9aP0=;
        b=wY0sCyefWcGshCVxtzafSiJAgP8ZjniSkmOWTDPtGmJ3COWh7viMJAkR3gQZ1rrsi0
         H4ZMMBKsmzb+5FMH2E7MY03QzpZ3UrJfLLsfih75qoVVAIrmfimN/zIsr9yBbipx6aww
         Z3VHRSmQtJNCrxgBbrYraAZB3UoCuvvXFLrhAwgWq0WvLrCEiZta/bdZDlqDVwCHiCfo
         xXc1h/ZyONNSlcTX89itHwBX7QObbzTXtgAPEny6LSg6/9M+paDcgg9nvdn0s0w3s6vX
         YkbB6gXhHI1N+KYt50TfbHPqTS9c0hiVtE3TbngZhn6jWY+vLtcH55R5Miy3/J02/iDC
         TnEA==
X-Forwarded-Encrypted: i=1; AL+hErEPXUITXcYGwSYN/k+W6T4Hvv2ePwb6oyJsA1wchYRIFpNJq3x7peAVHV1IAuDThYjN7EzqYIFhaIbF@vger.kernel.org
X-Gm-Message-State: AB4q+uECUJgx3zCq6Yh1Rm8Mfw9lufaE0JQ6m3TPNIc2+fxY9YcijtqB
	1VyxBC+9Ni7iu/8Ae4p107BnOg4FNe3eVHYsPJM5PvSwPhe+a3ueG7aT
X-Gm-Gg: AZFdTZf4cQJ/lQhHs/hcIMsBqBxI/q5wQSWuxTdBYdLYRULcua6ZOFpKOV2BYNiCFFa
	Rbj6fgBK5f74rJz73jbmzWgRS++1DwPBdKvkPcaABqjgSf3IgaJZHt/wOYnjOufDf/0wUhGjzAq
	P4PK+M895tYmifld6s2PKlrn4v3rNlVof7bqvayFGzcmxrSFF90YvAy3FDW3Bhgd3tQSshHQxfI
	qVCAjwAvWPKdAcwBOkpDrZB16vnE+IuFyavlICkqIn+sSDTD7Nm2mDJGqmYf1YZ/lhjrejUV466
	2Saflh0zhXbW4T9V6niGgpPFIm22139dfYdrE2RjIZ6uWw/LulpIar2s00eSCJ3RkCvbG7HBrKq
	GfHw2JbZ2oi6RTrGFs+sqax7exp7FZoc6t9ANmOJ8l3CvRfPp6ttcqq6YG1K0FQIlI0eaPBnABt
	TEnSfpbMapZsk5uRKAqWQZcc0g8PPz1jVmwnK7ASxwYCG+xQchdSQu3jpjzA0lN/5hVEd3ZS5mm
	ZxoglsI/GGfs/9Pxa0xHIIzpeRbuNHJ4zq2BZUwgc+gzxSBcKWIYE9qxD1pR2AB+cWKg3VXdDI5
	P0YkpnGaKmsduDzNFecbg5bxftfVPDjAH3rV+T7MYU1E/si67loG/iqHEAqwsfh1LVTSb+3DOp7
	GxiZ+WLXeHMAo
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdcf8916bfmr31365015e9.5.1797938933503;
        Tue, 22 Dec 2026 03:28:53 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:53 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 22 Dec 2026 11:28:51 +0000
Subject: [PATCH 1/6] dt-bindings: memory: renesas,rzg3e-xspi: Document
 RZ/G3L support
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
Message-Id: <20261222-xspi_rzg3l-v1-1-0dce0df2eb7d@bp.renesas.com>
References: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
In-Reply-To: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=3640;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=p1SplJ94XoO1K7S4N+bwKiYc/kJEUNIdsDBI7UDk3ng=;
 b=FLRiVJly7JImL8wUq1ly7mPSHs7CMhMj2yOpXKp68tTODBcPy2xxzpBi/zPlQ89hz++sbs7HM
 H9Mtdoih+/hBn+9AzUitpbOJLBfY7vdyQcCkubj9cr6goeStdbXhjtB
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the xSPI controller found on the Renesas RZ/G3L SoC. It is
identical to the one on the RZ/G3E SoC, except that its interrupts are
level-triggered rather than pulse (edge) signals. The trigger type is
described by the interrupt specifier, so keep the existing
interrupt-names and use RZ/G3E as the fallback compatible.

Drop "pulse" from the interrupt descriptions, as it does not apply to
all supported SoCs.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 .../memory-controllers/renesas,rzg3e-xspi.yaml     | 87 +++++++++++++---------
 1 file changed, 53 insertions(+), 34 deletions(-)

diff --git a/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml b/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml
index cdeca4c795f3..eaf5ee9a0fda 100644
--- a/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml
+++ b/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml
@@ -18,9 +18,6 @@ description: |
   subnode:
   -  "jedec,spi-nor";
 
-allOf:
-  - $ref: /schemas/spi/spi-controller.yaml#
-
 properties:
   compatible:
     oneOf:
@@ -28,6 +25,7 @@ properties:
 
       - items:
           - enum:
+              - renesas,r9a08g046-xspi  # RZ/G3L
               - renesas,r9a09g056-xspi  # RZ/V2N
               - renesas,r9a09g057-xspi  # RZ/V2H(P)
               - renesas,r9a09g077-xspi  # RZ/T2H
@@ -46,13 +44,13 @@ properties:
 
   interrupts:
     items:
-      - description: Interrupt pulse signal by factors excluding errors
-      - description: Interrupt pulse signal by error factors
+      - description: Interrupt signal by factors excluding errors
+      - description: Interrupt signal by error factors
 
   interrupt-names:
     items:
-      - const: pulse
-      - const: err_pulse
+      - enum: [pulse, level]
+      - enum: [err_pulse, err_level]
 
   clocks:
     oneOf:
@@ -121,33 +119,54 @@ required:
   - '#address-cells'
   - '#size-cells'
 
-if:
-  properties:
-    compatible:
-      contains:
-        enum:
-          - renesas,r9a09g077-xspi
-          - renesas,r9a09g087-xspi
-then:
-  properties:
-    clocks:
-      maxItems: 2
-    clock-names:
-      maxItems: 2
-    resets:
-      maxItems: 1
-    reset-names:
-      maxItems: 1
-else:
-  properties:
-    clocks:
-      minItems: 4
-    clock-names:
-      minItems: 4
-    resets:
-      minItems: 2
-    reset-names:
-      minItems: 2
+allOf:
+  - $ref: /schemas/spi/spi-controller.yaml#
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - renesas,r9a09g077-xspi
+              - renesas,r9a09g087-xspi
+    then:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+    else:
+      properties:
+        clocks:
+          minItems: 4
+        clock-names:
+          minItems: 4
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,r9a08g046-xspi
+    then:
+      properties:
+        interrupt-names:
+          items:
+            - const: level
+            - const: err_level
+    else:
+      properties:
+        interrupt-names:
+          items:
+            - const: pulse
+            - const: err_pulse
 
 unevaluatedProperties: false
 

-- 
2.43.0

