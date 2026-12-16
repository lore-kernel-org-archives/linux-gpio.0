Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440456;
	b=ZKZsZG8zahRaM2YD0O4r9a7iXfQ5EmKOOCwL15lF6E146kmnqh79cExHEgOCnUabGFEy
	 OIBDv3PSzaFJbmAIrMh3YRIy2/bH0+SrdUqsxmW27UAVA2eroLWCsAqQE8ogjf+uOeoL3
	 KAAgwx1xV8TscxPB0NrxhbwkzMa6a5Ns7Bw9NjqC80vG3BJbZZgbvz1IgAZ+QnuJtAOEQ
	 1xxSQsCf9sgDXaQbsBsudbO131Hjg/TxfiTPkQ4beLhIz2uqs7sOmZwOwuxLz/BgLHpPM
	 h39bcRyzIbXFyQCN2AaKu8l/FuAIlaopEhBW4jBl5VRkFif2y7EuZ3EsGqSJulrbJww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440456;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yE1v0/Pub7yV6QcLuJEYCuIgrQR98SiJD9WalhXDS+4=;
	b=LLJhvQlxGym6/56bdzgeqHMvCHchjbVeTsKpB3LVnJ5bUIqguGMJNs/O3X1iMTaNr8/a
	 h9JXWQgYZ7DHHCn8KIvDhbPfUYQcbTA/bUyaZVda6+QLvk2HNWkdyvG7SZkMTYQ8667Dw
	 381ZH9sNWJm/tSdPPe0SMfn7zDU8pqetoOuyOvWUR+qmabDmsGqR2UgrqjVYDHeLtR/nV
	 5CsdwKGmLtD1BtPL9etrV0qkr9OG0AQGBO10TnRqjU0WJ0ygtnPlXbFf5QoAtylznkZnX
	 8qDG7joFlJltelK+/zuE32QAN31LmxENwjEzT0zyxz7v7+AuLYIcKyh9+UGYeTW57+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kjRK1f84;
	arc=none smtp.remote-ip=91.218.175.46
Received: from mta0.migadu.com (out-46.mta0.migadu.com [91.218.175.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E93606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 17:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E93606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kjRK1f84
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=X4n+t1o9W9BQT6acMUykAYdUKWz6B5OJ7xd86cBPkoE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440454; v=1; x=1798045254;
 b=kjRK1f84F1dZhberLBjFogJKi2VKVRyfZg6+yKYtNUq2TVc8PeWoXo0e32O7QCfeRO+CSRIP
 0h11mTEeUeL3mswNLSUTLs/hXxTEznMRwGcLJZd8Vnq91bJ/OMYjOE8AFxhC78cMWOVkzhfGVpF
 fpjrQEbjsM+dGa1J5M1vU8b8=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e432183fc70db60f;
	Wed, 16 Dec 2026 17:00:54 +0000
X-Mizu-Trace-ID: e432183fc70db60f
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Subject: [PATCH v2 0/4] pinctrl: k230: Keep the IOMUX APB clock enabled
Date: Thu, 17 Dec 2026 00:59:47 +0800
Message-Id: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAIPDImsC/42OSw7CMAxEr1J5jVGShkK74h6IBQ2GGvqB/FRAv
 TuhcACWz3qemRc4skwOquwFliI7HvoEapGBaQ79mZCPiUEJVUglNvikJqQ7XlUusNZ449542yI
 PXRjRtFcshSStdL5eGYKUc7N04nHu2O2/7EJ9IeM/wT/D0j2kcv/VoD44QjN0Hfsqi+ulRmsUf
 L4bdn6wj3lwlLP821b+sS1KFCi1VFSYMi90uW25D+PySBH20zS9AZhWTlsQAQAA
X-Change-ID: 20261208-zehuang-k230-b4-pinctrl-iomux-clk-901e424375ce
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440410; l=2199;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=X4n+t1o9W9BQT6acMUykAYdUKWz6B5OJ7xd86cBPkoE=;
 b=S1+BlrSAA5epwC3SR+iUyTvvmw6Y5jAGx8WmwPrX77H0Sil1KtMkV3XLUqm8YMRDduSOOlRgc
 6s7rB2OMeTrBmb/d17W+ATqody1xUKxPINzt/NUYim8HfD89gbmcHvW
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

The K230 pin controller needs the IOMUX APB clock for register access.
Without a driver keeping it enabled, unused-clock cleanup can gate the
clock and leave the IOMUX registers inaccessible.

Describe the clock in the Devicetree binding and connect it to the
IOMUX APB gate in k230.dtsi. Enable the clock at probe when present,
while allowing older DTBs to omit it. Build both the K230 clock and
pinctrl drivers into the default RISC-V configuration.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
Changes in v2:
- Require the IOMUX APB clock in the DT binding
- Add the missing Fixes tag to the DTS patch and binding patch
- Link to v1: https://patch.msgid.link/20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev

To: Linus Walleij <linusw@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Ze Huang <18771902331@163.com>
To: Conor Dooley <conor@kernel.org>
To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
To: Alexandre Ghiti <alex@ghiti.fr>
To: Xukai Wang <kingxukai@zohomail.com>
To: Troy Mitchell <TroyMitchell988@gmail.com>
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: Conor Dooley <conor.dooley@microchip.com>
Cc: linux-riscv@lists.infradead.org

---
Ze Huang (4):
      dt-bindings: pinctrl: canaan,k230: Require the APB clock
      pinctrl: k230: Enable the IOMUX APB clock
      riscv: dts: canaan: Supply the K230 IOMUX APB clock
      riscv: defconfig: Enable K230 clock and pinctrl drivers

 .../devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml          | 8 ++++++++
 arch/riscv/boot/dts/canaan/k230.dtsi                              | 1 +
 arch/riscv/configs/defconfig                                      | 2 ++
 drivers/pinctrl/pinctrl-k230.c                                    | 8 ++++++++
 4 files changed, 19 insertions(+)
---
base-commit: fd9230005e85472b81c1c7c16afe93dd878996b1
change-id: 20261208-zehuang-k230-b4-pinctrl-iomux-clk-901e424375ce

Best regards,
--  
Ze Huang <huang.ze@linux.dev>

