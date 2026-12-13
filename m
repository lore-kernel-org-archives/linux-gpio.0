Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180641;
	b=ibjCJKXw2pCT40rgtcGEmD+f9RFmq5V4KIHhdPWRPGcK4dKsnXnT041AhPb1vqGqph9J
	 m/p1lEbCy0H/OsXIOo+QJ1AFY1jgIy7zkfndZBQhYesYMlbQz8q/cH46Z1DPfLXmpIE0N
	 xGl9EebOZipjpwC/9Wcwkmpn+9ZGTB6fLtf4SrdD6wzZltzkTlwwqIDlJmwjML9QTiAd9
	 m3mC1MJZzY14zeoicEHq/CSnnNIk8rPCjAnsNpntva+qb/pmlx2jUN/1SJM5zwqYTQ/zy
	 kuGKG4I2I3PUiaquZLgJskOfUHIZ2ngo/2pR0rKqNzDeRfbjz3faP6aLKPQqzHq3xrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180641;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z75Mwf+MTayOHybseLnx2rnl/EJcv802ExVbk8RzVIY=;
	b=1c2MFo5dBYqOwTshhLAQ+DFExYD/SIHrpuQ6hdM6dAhjefqy7IuAH4nFduqVEoqfLB5t
	 DATqtlQbvyFyibWWEj7AUmXt1jSN4QmeuUdsc1SysZ3qYzcxPgp3hw8yLCo+ZVqA13ASO
	 studLxAOP3v95v7hSy03bRsAaa7AI8i02fR8B78Tpc2PDHcSMHX3gZ5gidMOAe70dozTV
	 yu4ll1rOUSCRTNm5dX/GuN31gmKWy5Or+o0vX9KLY472H/jIRXvSQ3biM6kGi7XSW1VBB
	 dWXn3GMkc81xnmQBKVTg2wloviIzL2TQw4DHSEoEnO7PpBJvPp8zVU9Rbgtmn2bRjng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpB15zds;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2A2606A689;
	Sun, 13 Dec 2026 16:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpB15zds
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180641;
	b=glZnSeE3pSw11FUuWH5VGFqOBPHRzXV0/mr+9VT1+a7h2/kyKMxZ5kbgbCH7kt4aByBY
	 IMn3eERKlX46AMc0qzN5y//IDftm1RC8vJKVypYEZUroy99uuFRteS/BvFeYt+piYTLbc
	 fg1erCb0AAkHZJF1B5xMr/r5XM9HLkZd7FHM9ZfGJhaHr09sz1HMZgBKrIf3zx2eR2z1S
	 LozGnidlHgvG+ds7lhkxLU7zLd0b3fBYDBHTEMX9fHRyf3UU/iljOAYe6q+6uPxDu91Lb
	 7XAQ5P95Bm2sdS6ySYZHjszPl6VLf6GfwkBNf6PunsyPF8zbGrBJzTLODYFwbUuGRAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180641;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z75Mwf+MTayOHybseLnx2rnl/EJcv802ExVbk8RzVIY=;
	b=IgQFBYl4OhhP21qc0q3MZuFge7lfS0ksvfx5TdI3ojnrxyPI5jJHE3A7eTQhL2mu8xBt
	 3CryXxMAex12dsHQa9TmHe3Uo+N4tISriBNMKiFA6FljvXr9wCCRg8PuK76vTxwNGjZK2
	 eLNFStra5ysMN98humuq5Aq1QNx0mzrl9K5oB4JIbrUOaW+wwTa66W1JBNgPgOH6nEOzt
	 hDwGcJFJX56q+i3VhpSqU8BS0DfyrtxSLm9BXGxP+tYYey/9pVvYYb+WmYpJcUI4uurXk
	 vG/DxlXcNQtWLw6mCtRSqsuFC20c2y+Cj+T4d5yUpICXjC7sgNhyPi0Wguf09LoAdfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1BCE91F00936;
	Sun, 13 Dec 2026 16:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180641;
	bh=z75Mwf+MTayOHybseLnx2rnl/EJcv802ExVbk8RzVIY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PpB15zds7N+AxDXZCzvEKaIPCV6+ooZNraYaaBSgI/LEJpdkLWL6uuptyLwjk1Fiv
	 MMeS124Qt6p/T86XZYwqFYpx72APKOg++JE5ioL6Ea456wdx9msz+pcoHG11Gf/wC/
	 PtQwq2kROq2sbkGwNybV+Mwu4nmR9CCZN+eWnUbv2lI2+FhR5xk6nCiXGeTevEZceo
	 t8SgB7mV/nTNAAmSQ+EUi433VyiTm/a73+8QcMLkp7CYxH0AMMmDbJJ8RjO4LuXJN3
	 qQGHX1jsVZ2XlARFfmDpJzvEAUHKI4qQdgg5vJtqxLq6r1cF6hBT8tgsKLS4PWGOyM
	 NvjPh2R0R0A/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A194353597;
	Sun, 13 Dec 2026 16:50:40 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:39 +0530
Subject: [PATCH v2 1/3] dt-bindings: pinctrl: mediatek,mt6895-pinctrl: Add
 MT6983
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
Message-Id: <20261213-aries-pinctrl-v2-1-73445c27e3f6@yahoo.com>
References: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com>
In-Reply-To: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexander Letuchiy <asalde.le1@gmail.com>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180638; l=2398;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=dLMpS197RHE2vWcaqg6CuUnvaMVg/1cLEAMgDDi8ifw=;
 b=T5BNqVFPdTQofK/cCLiON2Rd9jhUbLagYmKf7cqE2tpyLk8rxif8PVVSotl1gFjJYf7sMduO7
 G5VluRxrFaLCHL64Pa7eB2MzWdt28JbAivCbanvZ7q2ooj1z7MkZhJl
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) pin controller has the same register layout
as the MT6895 one: the same thirteen IO configuration groups and five
EINT blocks, with the same names, and the same pin configuration
properties.

Add its compatible to the MT6895 binding. The MT6983 has fewer GPIOs,
234 plus 11 virtual EINT pins, so limit its gpio-line-names to 245.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/pinctrl/mediatek,mt6895-pinctrl.yaml   | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml
index e3ecfffc084e..01bbb23ddc74 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml
@@ -4,17 +4,19 @@
 $id: http://devicetree.org/schemas/pinctrl/mediatek,mt6895-pinctrl.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: MediaTek MT6895 Pin Controller
+title: MediaTek MT6895 and MT6983 Pin Controller
 
 maintainers:
   - Alexander Letuchiy <asalde.le1@gmail.com>
 
 description:
-  The MediaTek MT6895 Pin controller is used to control SoC pins.
+  The MediaTek MT6895 and MT6983 Pin controllers are used to control SoC pins.
 
 properties:
   compatible:
-    const: mediatek,mt6895-pinctrl
+    enum:
+      - mediatek,mt6895-pinctrl
+      - mediatek,mt6983-pinctrl
 
   reg:
     items:
@@ -108,7 +110,8 @@ patternProperties:
             description:
               Integer array, represents gpio pin number and mux setting.
               Supported pin number and mux are defined as macros in
-              arch/arm64/boot/dts/mediatek/mt6895-pinfunc.h for this SoC.
+              arch/arm64/boot/dts/mediatek/mt6895-pinfunc.h and
+              arch/arm64/boot/dts/mediatek/mt6983-pinfunc.h.
 
           drive-strength:
             enum: [2, 4, 6, 8, 10, 12, 14, 16]
@@ -168,6 +171,16 @@ required:
   - '#gpio-cells'
   - gpio-ranges
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt6983-pinctrl
+    then:
+      properties:
+        gpio-line-names:
+          maxItems: 245
+
 additionalProperties: false
 
 examples:

-- 
2.56.1


