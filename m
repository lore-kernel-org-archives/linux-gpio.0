Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798706919;
	b=xBfWUOTuGqrlGs25f4Qj/BE9nKp0drAGlXNGG21glE/J9vKTiiVJ+VGukOyA48x14PUS
	 mBcdDFYHHDY48wn32dE/SoV/299ixL0DWNUrj3xBtE41ZxEc5T08xIEqMvglzNZzWcjcU
	 ZHit4gf4v1wk0c/3HZBdY7iD3ooJ4MKUKhz2TZC2O/bnF8xR6rcJtMvc9PS01fHfefxV1
	 9e/coUjtsmW84f+BWin/7ZgVb+U+gqPNlfPvHai6K0srQC8xEmorRBdxvePTGjweujJoO
	 0c3sAyFnilJs+C8Ovh3bRX+LWDecAE6SI3cugpvkpXsmgtFxgiycTVtpzvW0M4jRXrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706919;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VpdO+PtgykqfpCjpbKps4mZwzODUOi2wALfaYJsaIP8=;
	b=pyf1SYltZnj5PnMbgV/muqk55dx8JGERW4l00Qh0jnZDdt/uQGLiDZxDbnP39gAk5g43
	 vP8WWcbZybp80M4KkBgWlUo9OJyZvzc13ONNyk10x0P6a8GxfqQuwMpLs3RCeigPvn7ts
	 TPDVrxgNcL8exhNovrgfkEK9L5E8KDvwkZhx5j3l0wRGr3YiNyGl8yz2iDIT8LP2wMZtm
	 vEAjoFafT5C7/A2rZXAXBzV183+MfjJ9nu6eb3jeU5IFT1EtmpDv3sWOAV6wiNcAFEpOK
	 Yi6CKQTZ3FI9tmO7PMqQO3Co0MFXEqXZti6poiWWvS2AVWZyPi5PCQ8tIHDxK+Sg9OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h228/k7W";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D877D606A685;
	Thu, 31 Dec 2026 08:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h228/k7W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798706919;
	b=TQmf4rQzmpcue7fRnZOw1a1WRSBZxoTQ6CEO0FYK6b1+FbGXx51Qo3hjDA3iX9wI2g5e
	 RhVf7aTzG4bLm/4ou6x76KKEU6d/oaVwXWYmBeXd8KhcQN5EkQ6IW4icOVGPfnvi7LBAO
	 VAsp2S+srYpOwETz0VDHh85bdKBkEQmU9yFJGp1o5SzXGgvF8sX3lFuizSsddjmyWm57o
	 o4bETb3lX8xBcOLrx2jf2hsnh2BUZXP75V3A31ojR9shmHYx6dTtPp4GPjKpNXQlNmxOC
	 qZjPZydhlEygU+3V5SBQEVkxM6i0tszGRHMYPusYldeNI430i6MKwxohhLLY+SrPQTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798706919;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VpdO+PtgykqfpCjpbKps4mZwzODUOi2wALfaYJsaIP8=;
	b=0rZ1/Afsk6UE3q5B7bTSo4UeosmyAAnN4XeZS1FaFFWNiYs68oTK6WF7HNQM7kuVwV7g
	 CYta/FBkai/6ReagtOVhV9dRV5p7K4f5LiUmfZkpBgtSvSI3GOzxi390a0MBUi3nsTtzX
	 Yek/w4++Tcl7i/h6A8h9D45h9am5wvu4ncl4Cc6ZXzOqLkiYlKkY0TROw9+iGyQ3nK60l
	 1/IypOR28+zxXXNgkiktiYYu+yTeYRZamNvW7hJw0SZQvebLtaGcx4iPS0iBQExJr+pcx
	 NX3jf4P26juF4kXhMxuAkWzjoXe2AkR3rDowjt2bg1bQAvxPVmdv1nEdmfX298+1WKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DDAC11F000DC;
	Thu, 31 Dec 2026 08:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706919;
	bh=VpdO+PtgykqfpCjpbKps4mZwzODUOi2wALfaYJsaIP8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h228/k7WvMBJWL0Zj//ztdXWyjO3mHDYfFmInNnjMU6b99DcmGfl2RJZpjvCnOE06
	 jh6PcGI63ZH8WLHeM8XXBM6XpCQA/bJ5k5mljGgNsYvVJ/THEzc14shSOdbsAwUPS2
	 CEcHztQCL07UpWUUmgK/Z9rxPKOb21dDw/cqYB7acBJr5x/n1LBIHDPKhtCDkRFH2f
	 I0ZHYRuJwiufq9pDTs6CsYcqpu557jFrDQSCBZB9BNLoePN3PtyWFHibI8ZsoVYvxx
	 Y+mVylXNnKUX/lkkTvQtn8uSWtKRpPEsDCQB30e9CTfdJeco4QdBOS8UeguELeAL0X
	 Sha3PheaX6ELw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 69A9858DEA;
	Thu, 31 Dec 2026 08:48:38 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Thu, 31 Dec 2026 16:48:28 +0800
Subject: [PATCH 1/3] dt-bindings: pinctrl: ambarella: add CV75 SDIO IOMUX
 registers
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
Message-Id: <20261231-b4-cv75-mmc-pinctrl-v1-1-0584847679f4@ambarella.com>
References: <20261231-b4-cv75-mmc-pinctrl-v1-0-0584847679f4@ambarella.com>
In-Reply-To: <20261231-b4-cv75-mmc-pinctrl-v1-0-0584847679f4@ambarella.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
 Long Zhao <longzhao@ambarella.com>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798706916; l=1741;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=AsWQeoiqDKPgvlpAC7zP4aBZOYNsCIUZ2G+kM2ZtJmo=;
 b=gtEIIpCiPC37UjR4qVNG0lJzvEoVvUFmcBNK8bl7MpGnLPSZ2vt2zl0HEWd1cKDLkwewEzcAc
 ntzzGsRLJN6CO5pnEkltSiNoRzlT//xpeGLN7Ajoxs/wIcPmt8TFjOD
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com
Content-Transfer-Encoding: 7bit

From: Long Zhao <longzhao@ambarella.com>

CV75 routes the SD/MMC pins through a separate SDIO IOMUX block at
0xe4011000. The block is write-only and only the SD pins are behind
it, so it is a second register window of the same pin controller.

Extend reg to two windows and add reg-names. The second window is
optional, so existing device trees keep validating and working.

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
 .../bindings/pinctrl/ambarella,cv75-pinctrl.yaml        | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/ambarella,cv75-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/ambarella,cv75-pinctrl.yaml
index ee464a0f80d9..6e8706cde100 100644
--- a/Documentation/devicetree/bindings/pinctrl/ambarella,cv75-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/ambarella,cv75-pinctrl.yaml
@@ -23,8 +23,18 @@ properties:
     const: ambarella,cv75-pinctrl
 
   reg:
-    maxItems: 1
-    description: IOMUX registers
+    minItems: 1
+    maxItems: 2
+    description: |
+      IOMUX registers, optionally followed by the SDIO IOMUX registers.
+
+  reg-names:
+    minItems: 1
+    maxItems: 2
+    items:
+      enum:
+        - iomux
+        - sdio-iomux
 
   ambarella,drive-strength-syscon:
     $ref: /schemas/types.yaml#/definitions/phandle
@@ -224,7 +234,8 @@ examples:
   - |
     pinctrl: pinctrl@e4010000 {
         compatible = "ambarella,cv75-pinctrl";
-        reg = <0xe4010000 0x1000>;
+        reg = <0xe4010000 0x1000>, <0xe4011000 0x1000>;
+        reg-names = "iomux", "sdio-iomux";
         ambarella,drive-strength-syscon = <&rct>;
         ambarella,pull-syscon = <&scratchpad>;
 

-- 
2.34.1


