Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756912;
	b=QVQ1XISC9ofoLvUvZ7MeNDT8Y1Er9/pI2Je/D77OXbmcsd9/QsV4xKG8tkbyI27zrWQX
	 jj8/H+U04Drm1Yefn3Vjs3hJ03TzBl5hdfltZFS0Fn6arcaM7LCBao3NrzHndoVQ4RxN9
	 mXslsy7WnbqGe0h5rUSz9J26vva7KB+AYY539HpkqmGn6u5Pfd0vcz3+9tyvFVs0oz55y
	 tbgrOoC4Hk3Trj2qlXIlILv1DTVdKLNmTu/hdpl1mw0/Vzd5ZVHX/0RFV3LWjSREfqji5
	 c+QUoaXezggP2uipwWCGXIlTo0dbKcwLk44VRuKrdAnfG+os1S6e2Bg9F0Du558A0BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756912;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BQjb8YTcwsFj7B/7rQR8k0zyblaAo4E36JVhJspEk+0=;
	b=SwrTIrYLuVh/zWJTP4ViWvk3qkN4hm3dDNxv3XCmJNAM0Pf0n6ncZuVd77X0Y2pFMhYN
	 uE8rX6WOlLWQTj1JLu5EN6hn3IIQvnZzV5UAlMxzWmYz7A6G4kp58y13TvDFbKpXwIUnA
	 PuS4D6nczR2E3Q1bzyEFmW8KQRY11Em1M9dbYDawynNouXwtFgDAuCzNzxIHHQHEd7ZzL
	 DKGsoY+2zUGrlNpFTPNJ/BuaFOU8T8J2dGlj1znqzpPQ3AYVrTrGbmFYBwzgy/3MOon7w
	 RroncM9DnuEMg9y9zeVlrBqhKdjwNAvv/13qh/CaocZN05ScagltYdzO48ugGIzO/uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="jzPw1Uw/";
	arc=none smtp.remote-ip=91.218.175.63
Received: from mta0.migadu.com (out-63.mta0.migadu.com [91.218.175.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD131606A682
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 19:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD131606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jzPw1Uw/
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5NBIRYmfeyXyy2ODJ+nEEww8VPcG+wt2jg8GzKoERzY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756909; v=1; x=1797361709;
 b=jzPw1Uw/5PlIXcVheKZVR+roAvzUZNNys5jHa47lSDJo3It2gtWliRHjwUsUgp/UJSAVKRgB
 JMGFtY81gbkbFL2wtZMcty8CKa19UMj7eIld0hBj563R6IoUkh5dPINJn0mDKznN9SQZQ0R8T8D
 JT7vCnpIJoQ/9/lxWSW3rllg=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a7e157c5342e111b;
	Tue, 08 Dec 2026 19:08:29 +0000
X-Mizu-Trace-ID: a7e157c5342e111b
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:07:39 +0800
Subject: [PATCH 2/3] riscv: dts: canaan: add GPIO controllers for K230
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
Message-Id: <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
In-Reply-To: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756879; l=4579;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=5NBIRYmfeyXyy2ODJ+nEEww8VPcG+wt2jg8GzKoERzY=;
 b=vBvJhMLZl17Pmf/1gMCAPUjvSMf/TUj2Fq3vyz8A+M8xOcmG8h/dv3DHKudhginMZaZtxhP7F
 AMSmKaKIhs5DyVUJXYRRRYMa6AHphAhr3gZPYb93YQ/SA9W9/R42ocB
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

The K230 SoC contains two Synopsys DesignWare APB GPIO controllers,
GPIO0 at 0x9140b000 and GPIO1 at 0x9140c000, with 32 lines each.

Map the lines to the pinctrl pins with gpio-ranges, so that requesting a
GPIO switches the pad to its GPIO function through the pinctrl driver.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/boot/dts/canaan/k230.dtsi | 110 +++++++++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)

diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/canaan/k230.dtsi
index 6dcb628a960b..d797f3a90921 100644
--- a/arch/riscv/boot/dts/canaan/k230.dtsi
+++ b/arch/riscv/boot/dts/canaan/k230.dtsi
@@ -109,6 +109,116 @@ sysclk: clock-controller@91102000 {
 			#clock-cells = <1>;
 		};
 
+		gpio0: gpio@9140b000 {
+			compatible = "snps,dw-apb-gpio";
+			reg = <0x0 0x9140b000 0x0 0x1000>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			clocks = <&sysclk K230_LS_GPIO_APB_GATE>,
+				 <&sysclk K230_LS_GPIO_DEBOUNCE_GATE>;
+			clock-names = "bus", "db";
+			resets = <&rst RST_GPIO_APB>;
+			status = "disabled";
+
+			gpio0_porta: gpio-port@0 {
+				compatible = "snps,dw-apb-gpio-port";
+				gpio-controller;
+				#gpio-cells = <2>;
+				ngpios = <32>;
+				reg = <0>;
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
+			compatible = "snps,dw-apb-gpio";
+			reg = <0x0 0x9140c000 0x0 0x1000>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			clocks = <&sysclk K230_LS_GPIO_APB_GATE>,
+				 <&sysclk K230_LS_GPIO_DEBOUNCE_GATE>;
+			clock-names = "bus", "db";
+			resets = <&rst RST_GPIO_APB>;
+			status = "disabled";
+
+			gpio1_porta: gpio-port@0 {
+				compatible = "snps,dw-apb-gpio-port";
+				gpio-controller;
+				#gpio-cells = <2>;
+				ngpios = <32>;
+				reg = <0>;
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

