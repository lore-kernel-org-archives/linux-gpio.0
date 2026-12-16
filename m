Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440407;
	b=makEVl7bwi3gHr9duL9xbBx/vgAcc1oXrkJYrm1zlxPZTn9T+hDf/JlHI1baHFXSIuCD
	 2G7KkCp7MKXpov5VST7SmOHXg/QffF+8lZ5+22Rxvm1QtfINf8HsZpn2xhcfIesLTf2Uw
	 1g5NkOYVmKgHV8PdAorWlyDyqt2nKFTyE5LmNQ3tcwwGfuMHM7+SCec95LRUzoEQhk5Ag
	 i8aUP1lRjHRhg3LcfzyvCfzJL96QvlNO8m4UJt7+e3f+Ex3rkWE1PI1GN4jkLQFN7dO7s
	 jGURJj7/X1P3AUyATJItORbVK+ej7gDsg9/v9CZb8dyX1gxIceekkLsUXrINQO8HXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440407;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6wLqpkltLUUw93+jNKd72jluAVOWif2wu3DUQFoyP00=;
	b=ga8nOqknEvj5itbStr9hQ/wtzL0PNLZKHynakvVAci068jrAxtBE3kCpaljkpjm+yrne
	 vFeDt6UhZ9xn9FY+VQbX8EIgLsfGtSY5XUhSAxhvrtt7a/+Lk3g4xWxoLOg7DGobtRiPj
	 Xmt7RMvMly8+ko+XA4CYFIKM/tqnVCSRMWYldn+HrYZErG6bt6ubI4+gA6maubKgs/jDw
	 roJWiocEwkzRSypF7kGYeej5kbpWjZzyvY/jmzqOMEaUh63POdhq4fZMaFcn1GpQP9xrt
	 pbf2VALPUS0x6zqGYNkVdh7C/YMsA5qJbfqYHK027E9NqVjc/tkmHifFug/IQJtrizQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lfYMjdHs;
	arc=none smtp.remote-ip=95.215.58.75
Received: from mta1.migadu.com (out-75.mta1.migadu.com [95.215.58.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57BB606A320
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 17:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57BB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lfYMjdHs
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qe82oRclf/R2+F8JLrYsUznujOC6Uw9fRL+Ujr9yP1o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440404; v=1; x=1798045204;
 b=lfYMjdHsLWUuWqZf3WZCQQXCBI8Gjsi5bjINuQrL5D4Pge/bbuhGaSgZPVZTC314zMLkAXom
 sCBicuN/9SYLZdxk3Q1yl5epG+xk67uyNZaRZvTM3/EoKEZj/fk1O9A3HpJ9BEClI0oY98fEJDv
 3I2vHDi7KTCI3LR74sTD8ktw=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a599440933937736;
	Wed, 16 Dec 2026 17:00:03 +0000
X-Mizu-Trace-ID: a599440933937736
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:58:45 +0800
Subject: [PATCH v2 3/4] riscv: dts: canaan: Add GPIO controllers for K230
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
Message-Id: <20261217-zehuang-k230-b4-gpio-v2-3-e12d4ad43fe9@linux.dev>
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Hoan Tran <hoan@os.amperecomputing.com>, Conor Dooley <conor+dt@kernel.org>, 
 Serge Semin <fancer.lancer@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440336; l=4625;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=qe82oRclf/R2+F8JLrYsUznujOC6Uw9fRL+Ujr9yP1o=;
 b=DGkKsAzIjVC+8DgsUNwL7ywcmLKHbVfVE0P3Vk8NIyBtjenrjSqHh5wCPZdPl5n2/T6zNfDjf
 PijXMFlpvPCBHzewaVEgyI1sg6gDWGzlFjeTyu/HpRPf4Slq4CilZMj
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

The K230 SoC contains two Synopsys DesignWare APB GPIO controllers,
GPIO0 at 0x9140b000 and GPIO1 at 0x9140c000, with 32 lines each.

Map the lines to the pinctrl pins with gpio-ranges, so that requesting a
GPIO switches the pad to its GPIO function through the pinctrl driver.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/boot/dts/canaan/k230.dtsi | 112 +++++++++++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)

diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/canaan/k230.dtsi
index 6dcb628a960b..86929ad3c528 100644
--- a/arch/riscv/boot/dts/canaan/k230.dtsi
+++ b/arch/riscv/boot/dts/canaan/k230.dtsi
@@ -109,6 +109,118 @@ sysclk: clock-controller@91102000 {
 			#clock-cells = <1>;
 		};
 
+		gpio0: gpio@9140b000 {
+			compatible = "canaan,k230-gpio", "snps,dw-apb-gpio";
+			reg = <0x0 0x9140b000 0x0 0x1000>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			clocks = <&sysclk K230_LS_GPIO_APB_GATE>,
+				 <&sysclk K230_LS_GPIO_DEBOUNCE_RATE>;
+			clock-names = "bus", "db";
+			resets = <&rst RST_GPIO_APB>;
+
+			status = "disabled";
+
+			gpio0_porta: gpio-port@0 {
+				compatible = "snps,dw-apb-gpio-port";
+				reg = <0>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				ngpios = <32>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				interrupts = <32 IRQ_TYPE_LEVEL_HIGH>,
+					     <33 IRQ_TYPE_LEVEL_HIGH>,
+					     <34 IRQ_TYPE_LEVEL_HIGH>,
+					     <35 IRQ_TYPE_LEVEL_HIGH>,
+					     <36 IRQ_TYPE_LEVEL_HIGH>,
+					     <37 IRQ_TYPE_LEVEL_HIGH>,
+					     <38 IRQ_TYPE_LEVEL_HIGH>,
+					     <39 IRQ_TYPE_LEVEL_HIGH>,
+					     <40 IRQ_TYPE_LEVEL_HIGH>,
+					     <41 IRQ_TYPE_LEVEL_HIGH>,
+					     <42 IRQ_TYPE_LEVEL_HIGH>,
+					     <43 IRQ_TYPE_LEVEL_HIGH>,
+					     <44 IRQ_TYPE_LEVEL_HIGH>,
+					     <45 IRQ_TYPE_LEVEL_HIGH>,
+					     <46 IRQ_TYPE_LEVEL_HIGH>,
+					     <47 IRQ_TYPE_LEVEL_HIGH>,
+					     <48 IRQ_TYPE_LEVEL_HIGH>,
+					     <49 IRQ_TYPE_LEVEL_HIGH>,
+					     <50 IRQ_TYPE_LEVEL_HIGH>,
+					     <51 IRQ_TYPE_LEVEL_HIGH>,
+					     <52 IRQ_TYPE_LEVEL_HIGH>,
+					     <53 IRQ_TYPE_LEVEL_HIGH>,
+					     <54 IRQ_TYPE_LEVEL_HIGH>,
+					     <55 IRQ_TYPE_LEVEL_HIGH>,
+					     <56 IRQ_TYPE_LEVEL_HIGH>,
+					     <57 IRQ_TYPE_LEVEL_HIGH>,
+					     <58 IRQ_TYPE_LEVEL_HIGH>,
+					     <59 IRQ_TYPE_LEVEL_HIGH>,
+					     <60 IRQ_TYPE_LEVEL_HIGH>,
+					     <61 IRQ_TYPE_LEVEL_HIGH>,
+					     <62 IRQ_TYPE_LEVEL_HIGH>,
+					     <63 IRQ_TYPE_LEVEL_HIGH>;
+				gpio-ranges = <&pinctrl 0 0 32>;
+			};
+		};
+
+		gpio1: gpio@9140c000 {
+			compatible = "canaan,k230-gpio", "snps,dw-apb-gpio";
+			reg = <0x0 0x9140c000 0x0 0x1000>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			clocks = <&sysclk K230_LS_GPIO_APB_GATE>,
+				 <&sysclk K230_LS_GPIO_DEBOUNCE_RATE>;
+			clock-names = "bus", "db";
+			resets = <&rst RST_GPIO_APB>;
+
+			status = "disabled";
+
+			gpio1_porta: gpio-port@0 {
+				compatible = "snps,dw-apb-gpio-port";
+				reg = <0>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				ngpios = <32>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				interrupts = <64 IRQ_TYPE_LEVEL_HIGH>,
+					     <65 IRQ_TYPE_LEVEL_HIGH>,
+					     <66 IRQ_TYPE_LEVEL_HIGH>,
+					     <67 IRQ_TYPE_LEVEL_HIGH>,
+					     <68 IRQ_TYPE_LEVEL_HIGH>,
+					     <69 IRQ_TYPE_LEVEL_HIGH>,
+					     <70 IRQ_TYPE_LEVEL_HIGH>,
+					     <71 IRQ_TYPE_LEVEL_HIGH>,
+					     <72 IRQ_TYPE_LEVEL_HIGH>,
+					     <73 IRQ_TYPE_LEVEL_HIGH>,
+					     <74 IRQ_TYPE_LEVEL_HIGH>,
+					     <75 IRQ_TYPE_LEVEL_HIGH>,
+					     <76 IRQ_TYPE_LEVEL_HIGH>,
+					     <77 IRQ_TYPE_LEVEL_HIGH>,
+					     <78 IRQ_TYPE_LEVEL_HIGH>,
+					     <79 IRQ_TYPE_LEVEL_HIGH>,
+					     <80 IRQ_TYPE_LEVEL_HIGH>,
+					     <81 IRQ_TYPE_LEVEL_HIGH>,
+					     <82 IRQ_TYPE_LEVEL_HIGH>,
+					     <83 IRQ_TYPE_LEVEL_HIGH>,
+					     <84 IRQ_TYPE_LEVEL_HIGH>,
+					     <85 IRQ_TYPE_LEVEL_HIGH>,
+					     <86 IRQ_TYPE_LEVEL_HIGH>,
+					     <87 IRQ_TYPE_LEVEL_HIGH>,
+					     <88 IRQ_TYPE_LEVEL_HIGH>,
+					     <89 IRQ_TYPE_LEVEL_HIGH>,
+					     <90 IRQ_TYPE_LEVEL_HIGH>,
+					     <91 IRQ_TYPE_LEVEL_HIGH>,
+					     <92 IRQ_TYPE_LEVEL_HIGH>,
+					     <93 IRQ_TYPE_LEVEL_HIGH>,
+					     <94 IRQ_TYPE_LEVEL_HIGH>,
+					     <95 IRQ_TYPE_LEVEL_HIGH>;
+				gpio-ranges = <&pinctrl 0 32 32>;
+			};
+		};
+
 		uart0: serial@91400000 {
 			compatible = "snps,dw-apb-uart";
 			reg = <0x0 0x91400000 0x0 0x1000>;

-- 
2.56.1

