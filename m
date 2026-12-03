Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265172;
	b=vlGHYJTVlLnl0GLTowmnMdunb+71ZZxzXstqMRCM5wgBzciyoZ124UUf67AluFxzwsLM
	 dnndOCqov9R4ZwdEewSSjdgcWIhfRu3kOBEH7FnFQ26zI0l8D4cN+7OOgGCxm00r0sUCd
	 Bm3szdvVCHpp64hMCDQbuTGeC9uHhH65doeCyOyKGASUn5WV18JQN52I5dXxL92uflKpc
	 DqoD7pOlxGm3HpRs181jONys8kp8+GbbgTe9qWadtEFj7lucXI8kRyLdLZITEoUNUNJGZ
	 Yf6Ka+doGA2prm52GqaG7s2dRCmMkpVJrkcwk3UYlSDXqNdJIO6b6CYUpQLhZqujUkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265172;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3CAsfFTNyUT2nHQmW2dscdLUQQu6JnyOUYwEjEiF2rk=;
	b=Li0k4bsaeVJyXIIHUq9/poZuhfruLLY2tY6KJC3wAVOdiun31KG5S9zSEBrMaLFuVybH
	 tj5Fc0V7XZ49fxHDKu+O3VGkyTI6YxPiXWct4DPyUDXnOJ7FOeh7qisvnBlmmd/eBlxUX
	 KS+AL41magWyvQOZWkBOl7ChKQR/yQkDamn/fhUp7R8nS+He3Hwyjti83W/0AcJDajEEF
	 wrW4zHB16tMoDQl9QyK4dW7Hm0TWyJ7/mSmWqAkLIrA5gJ8YNVt0ZbuZvIcIJ89rJggYj
	 imKXA/wCAFaEkDdXctYAGAQfTN2w4if+OEZaRWW0YyyGxcKAO9T2aXGLyd0U7N9C6Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cqdc3NrJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F4D606A322;
	Thu,  3 Dec 2026 02:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cqdc3NrJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796265171;
	b=i6pvq7uyAljlttNrxilNTbqkQOMdHTH3jkwTD2HYIcf/ysN1WC2SH5VxRInzukUP7ZUt
	 WBBp+qpaVUjjZZ69HKpnLkjo6yOI+cv89u7O9bQmMk+iWqjpbECjOWwJ2zHJdshT6SSRB
	 vs5JeF67yGBlH+/TeTlb3mOpTHP5S7LVBzpybM6zx+h0SOqmHhIH2jGk/C8XD81t82Wzp
	 MTYPyrppQeBIOwKIgFhRMTHURYRvTqHiaGJyueQaRK0/Yx1aUqhcTiUEjaas+H6awPyMW
	 8axD+ZCYGffgY7HEm0ftWhyhom2YODMayTjJzeIDeg0/j+Yk/nt/os9l+/tZl72KGjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796265171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3CAsfFTNyUT2nHQmW2dscdLUQQu6JnyOUYwEjEiF2rk=;
	b=p5C/CYlH+Ccf8s3iJB9jjyBZMApGH12L4MvHaWmOjFFEVI7Zmk9RZCHBSvk//p1Mu4Kd
	 t6kAwFr+MfCLP0gysTGu+4BustPIVft0fEpnd0zG0DiCIIwRhYe7sMeXpEM8m/8c+tRfd
	 PLPPJbnaKaAg5TS4JJNc/dPE25bbsiljYrb1+yJx3NoYnQHz3rMun+qaqCnxUctnXczZo
	 E70EG2+aB55+7tBszIljeYYRvIwRx2Bd62MBbsTNHAux4i7RA0oo/jDezKYQ5TqO8+IZw
	 9Bw7+xP5uXSiC1y5CTf6TrZRP2zHJmzlBYs39mF5Bns3xTLIEjqtxioFE6wztfgEfyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A8801F00893;
	Thu,  3 Dec 2026 02:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796265171;
	bh=3CAsfFTNyUT2nHQmW2dscdLUQQu6JnyOUYwEjEiF2rk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Cqdc3NrJRjBT6k9+C1EO0R6NTE9YoMxrMq8GsuWqyA/CpPmzI502wbra8c5vKwNkn
	 4eqbkCskmdP7wU2qUHHV0hecyetIOj5o/c34XT+RQ/hjy4TXmKX/WRzdVPpx2mkG+h
	 TAFLbzdV7kM6+l1GbiKayM5UrK9aMlgLqrGiLns9wWFGNQc8VlrBhWeByPYr5ArmDf
	 3fUrLgFg2yBmwDRJedNDWNurEx7vfd1838bbFjBhvpaLfN6xNbxv486wdyB2qC4is6
	 QkW09zjxbHyZ+tPoLBuUPkqzZtlm35OuK+D6dvXbs2a1IM14KPlRJKxjfZDXVdDHyl
	 AEXJJ+EYI6/Yw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA2BA4F728;
	Thu,  3 Dec 2026 02:32:50 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Thu, 03 Dec 2026 10:32:48 +0800
Subject: [PATCH v2] dt-bindings: gpio: rockchip: Add RK3572 GPIO banks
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
Message-Id: <20261203-add-board-ok3572-c-gpio-v2-1-8198accf4fe8@qq.com>
X-B4-Tracking: v=1; b=H4sIAM/UEGsC/22Nyw6CMBBFf4XM2jF9yENX/odhUdoBRiOFFomG8
 O+CbF2e5N5zZogUmCJckhkCTRzZdyuoQwK2NV1DyG5lUEJlUgmNxjmsvAkO/UOnuUKLTc8edVG
 bc2Gy3KYnWN99oJrfP/Ot3Dm+qjvZcdNti5bj6MPnl57kttsrQql/lUmiQFGJ2hWp0ZLoOgxH6
 59QLsvyBR6imfDIAAAA
X-Change-ID: 20261203-add-board-ok3572-c-gpio-38fa98a67c54
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796265169; l=2280;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=6midFJjSlceXCFehbqvssi4apJ/3PX8VD3BXe+emOhY=;
 b=I9ulbzh5sZUGPSyN+rSE9mBI6Alv+10i69OcMCtHK8/FI9QlQwrNLIK5MHhfgvvI5FKU2I8Fd
 6Pph6m67UgyAoRRm5wmOfFbuRTWpok1AoTth9uidmQtDOc9dbffzyWI
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

RK3572 GPIO banks have four parent interrupts and a separate debounce
clock.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
This is one of the subsystem submissions for RK3572 support.

The Rockchip pinctrl driver in linux-next already matches
rockchip,rk3572-gpio-bank, which is absent from the GPIO binding. This
patch documents the compatible and describes the four parent interrupts
and separate debounce clock.
---
Changes in v2:
- Split the original RK3572 support series.
- Link to v1:
  https://patch.msgid.link/20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com
---
 .../bindings/gpio/rockchip,gpio-bank.yaml          | 24 +++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/gpio/rockchip,gpio-bank.yaml b/Documentation/devicetree/bindings/gpio/rockchip,gpio-bank.yaml
index 774e9c7de606..8655854ac0a3 100644
--- a/Documentation/devicetree/bindings/gpio/rockchip,gpio-bank.yaml
+++ b/Documentation/devicetree/bindings/gpio/rockchip,gpio-bank.yaml
@@ -14,12 +14,14 @@ properties:
     enum:
       - rockchip,gpio-bank
       - rockchip,rk3188-gpio-bank0
+      - rockchip,rk3572-gpio-bank
 
   reg:
     maxItems: 1
 
   interrupts:
-    maxItems: 1
+    minItems: 1
+    maxItems: 4
 
   clocks:
     minItems: 1
@@ -51,6 +53,26 @@ properties:
       of this bank, on SoCs such as the RV1106 where each GPIO bank has
       its own IOC block.
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: rockchip,rk3572-gpio-bank
+    then:
+      properties:
+        interrupts:
+          items:
+            - description: GPIO group 0
+            - description: GPIO group 1
+            - description: GPIO group 2
+            - description: GPIO group 3
+        clocks:
+          minItems: 2
+    else:
+      properties:
+        interrupts:
+          maxItems: 1
+
 patternProperties:
   "^.+-hog(-[0-9]+)?$":
     type: object

---
base-commit: 0e320f0c98b38bcea61b4ccda1bb1d929342b8f7
change-id: 20261203-add-board-ok3572-c-gpio-38fa98a67c54

Best regards,
--  
Cunhao Lu <1579567540@qq.com>


