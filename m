Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756801;
	b=RU57fQBmqXWNBFRn9Ea7i1hj/4pkMgBe9oc9hdXTqFUTCKOvdUuSxCC8l1k00WqzA7tw
	 +Dh8/dozmh44XZpkA7gKUddX0OyQ/osCVSBihEvjaWZMehHXRXH+HHKtEk5z4hFy4vlXd
	 meLvQgqShJf+iCkt1FQ0gJGqd9jgmdaP+cXioiMCJ0h8SQCf+Hfp4h9tzky10PUr54Vcz
	 yyxXNsl6+CgNxYCDQo1fCdnPdCPR3qfej2RRrFCsHgeoldIF3/0JiHS2a9IjG1PIx7bQE
	 GZiNwIT4YDhgvAbJfjjQ1B0G1QD6aNmzhsjBTYL8bwPAOnPc99mf5LqqjM4nbh3Qiqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756801;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=deggF6pm/HYArDc3Y9jex7ZG1vBfTs5v1G0ypdMsfkQ=;
	b=xkUtusFKSc6QxH8N5siqz6kcay36X/rnl8LTalhnnWhYBzRS2/J1Uz1pXm6S9vOyHoad
	 FVYwDdySD2UOlpBi8Qu9Rmtb07SmlEE+KF75dY16yhAioRc/E59ENXd9ML5kDCMhTJEGc
	 BEpc1IjnV22SZUxnoUtYiBysi51o4Px+zZ4IUN+wYoALKeM/QNi0MMzf0xUi2yaZej6yA
	 fsCvHYK3m8UWbsY1Rc6WZTyjg6FPRzsGTKnoUYGSigwNVuH2dBwDLH47XGKDvnybV37ef
	 PHUzHU3d059zoeS6xfmrxufZYkrv317xA9ihqNND2TZVWpiH3KwMFLf+AzsphiexHvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kjd6gb4i;
	arc=none smtp.remote-ip=91.218.175.16
Received: from mta0.migadu.com (out-16.mta0.migadu.com [91.218.175.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CDC606A689
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 19:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78CDC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kjd6gb4i
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YxXneqRiySvsV3nzO4ZeWiNuUNlt5Tvrc/yWU6JMBjc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756798; v=1; x=1797361598;
 b=Kjd6gb4iLusw59aHGmbN8S20qBkQ3QDZtbAJG/Y0q19+JqLHNHXrZsx35+z0DFa3HSgWy9wH
 JFuz+/I8RXO6No9CZbbJxwUPdpqkLyz2bIvEW934i6KCDgtvFajNMRW4G/5m56DQYHCXIU+uPGB
 NvZF2Fy8WQmG+/7+fx0gjm+I=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c5b3e2e5d5134946;
	Tue, 08 Dec 2026 19:06:38 +0000
X-Mizu-Trace-ID: c5b3e2e5d5134946
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:05:37 +0800
Subject: [PATCH 3/4] riscv: dts: canaan: Supply the K230 IOMUX APB clock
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
Message-Id: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-3-1412e6c93649@linux.dev>
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
In-Reply-To: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756753; l=749;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=YxXneqRiySvsV3nzO4ZeWiNuUNlt5Tvrc/yWU6JMBjc=;
 b=BT9xVLow4WxUnM6SbJ5Zhxjp8Aj/O6cz8TxQkR9E9WMWR7lTioOruxwSEVf6PCndHBK19uqw7
 FDKT3O1hU3jBM3SCdxhqM84l58JWNSF/c+lE7+/TSVHqpTDUiRU1u0y
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

Connect the IOMUX to its APB gate so the pinctrl driver can keep
registers accessible after unused-clock cleanup.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/boot/dts/canaan/k230.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/canaan/k230.dtsi
index 6dcb628a960b..1eb1e3936051 100644
--- a/arch/riscv/boot/dts/canaan/k230.dtsi
+++ b/arch/riscv/boot/dts/canaan/k230.dtsi
@@ -98,6 +98,7 @@ rst: reset-controller@91101000 {
 		pinctrl: pinctrl@91105000 {
 			compatible = "canaan,k230-pinctrl";
 			reg = <0x0 0x91105000 0x0 0x100>;
+			clocks = <&sysclk K230_SYSCTL_IOMUX_APB_GATE>;
 		};
 
 		sysclk: clock-controller@91102000 {

-- 
2.56.1

