Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440465;
	b=Dxf3yKMIec49qNm+KiRZj+yg02sW7fK9pwu0yfnkZpgbvT1hXjqF+vfLOogaO5N9KN31
	 YMGEaPCJ2xHkg3UqKxd8WdFrD2ak1BTlkVAvl2aZbwmb8SdyJUxbf8+mkFkPS1136lx72
	 68qzDFTE7ZJOO0qWj9HCONy1Cjbfs/KY6FNHyrEfyk2kAoqPFg4BJvCfk36ZKyn5X1woQ
	 HyrmeyYeMevymLm+8YoEaf02r05qwZyKYGTAOM7TDVlvRDZkjCmWicK2hDQD9heGdbwxF
	 Mn0O+ATFoGjIMv+Rt3BnFJPUk7Lji2tmmgCnO0hM7FtdK7Hc3nXsysi0XlAeZzSo6zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440465;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Z+BZH3aL2l1Bi5QEtdEuq4sTm9atPhgb1rgprkADDq0=;
	b=Cx7wE5WyGp4X2fg2SdCiJ1WlM6QMtUZkDe+oKy6Kmf4o2H6WFsf14sThY/ijfMHsI3wa
	 7ZJssviawuEx22OIDyPI169LFso99+OHREeYuVxOgHir2p/mM1aN8UmPbB3azfZxV9pgK
	 6huOA7TdZlXKD9s/9SJrZ1ze9ruWmJLk++1rnkKp7HPEtHHDUybcImq4hH0xTMbd9TY4L
	 +AKlt68MCoFmENQpYdYkQCbgAA0E1CciCw4BZFI6nlBtsptxBvPWQ2gJl1YanygIPYzK2
	 /HiFjRwIKDysVkLxTRbJM4Y/pgCrwhHaZ/m+CWIbe1HVzy7Av0hFN9ZYD88u6UMfP3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s1F1qXYd;
	arc=none smtp.remote-ip=95.215.58.109
Received: from mta1.migadu.com (out-109.mta1.migadu.com [95.215.58.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED675606A324
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 17:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED675606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s1F1qXYd
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9tLFtVQ3lm7of4ibPzI/YpCKXnKaZIkqeOU8L5RL9Io=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440462; v=1; x=1798045262;
 b=s1F1qXYdqaN6YPuXcb2za7UXVbuC6/IAx+i6VrCoD0QhflataJlZVWlNsivhFFMWglUgOLDh
 iofq3A+WwtBWLx7H85ATcktFJp04HcH35uBf/OzEbwaL5uzCQhkZ7Xr6UCq6KLPXmmeQuUD1THU
 DJDkLCAiqg4T4kFjVen03Kd8=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bfaa94573b1845af;
	Wed, 16 Dec 2026 17:01:02 +0000
X-Mizu-Trace-ID: bfaa94573b1845af
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:59:48 +0800
Subject: [PATCH v2 1/4] dt-bindings: pinctrl: canaan,k230: Require the APB
 clock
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
Message-Id: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev>
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Xukai Wang <kingxukai@zohomail.com>, 
 Troy Mitchell <TroyMitchell988@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440410; l=1380;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=9tLFtVQ3lm7of4ibPzI/YpCKXnKaZIkqeOU8L5RL9Io=;
 b=ywvngDmlIjCDPrIBk4r/tRqEj3Az9Dx6MsVUPzEOo8IzQIBeIa6zyhtdTzDVAWIT/JOpbfXls
 shotnWV2qWuB3cHzjOsnZ2sT9aMTmqYe8tt7J++DWThADasrKK1huMq
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

The K230 IOMUX registers cannot be accessed with the APB clock gated.
Require the clock in the binding so DTs describe the hardware
dependency.

Fixes: 561f3e9d21a1 ("dt-bindings: pinctrl: Add support for canaan,k230 SoC")
Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 .../devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml          | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
index 0b462eb6dfe1..ffc3a8e148b6 100644
--- a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
@@ -21,6 +21,10 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    description: APB clock for the IOMUX registers.
+    maxItems: 1
+
 patternProperties:
   '-pins$':
     type: object
@@ -103,14 +107,18 @@ patternProperties:
 required:
   - compatible
   - reg
+  - clocks
 
 additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/clock/canaan,k230-clk.h>
+
     pinctrl@91105000 {
         compatible = "canaan,k230-pinctrl";
         reg = <0x91105000 0x100>;
+        clocks = <&sysclk K230_SYSCTL_IOMUX_APB_GATE>;
 
         uart2-pins {
             uart2-pins-cfg {

-- 
2.56.1

