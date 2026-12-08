Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756919;
	b=vcmVcxABI3gK//Gy4sOZ9PQoutUWF1/PwtQzc7fW5vwKT/UjdtZMruyaPUVI67zzYcOv
	 fYbdbjrkjTw1N/Fo1Szq4O8Vhku43X9krt6Na4ozS4i/SHxZ1vfqR8ADzB1qt5NNybmwQ
	 u2BoDvIOBMIgwEBv/x2ih7KPB/sCcIrw23pdZO8AUONd+NAMjNUoUdHZAv9WOohCJBOVP
	 AHBbuV10le9jVYfHpQ2gHFhcofZWCo/Wkq134WWtBzzcMr+7034zyjzXHoUrMKSUpPsb0
	 cmmSOTcfbF8v20jAlLbRrRzyx9g7tKL4nBP0E1E7B4FICRDPMDBIcM/B0fN0A0PE+JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756919;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PTlivMxowdjnLbw+/wpKil5wnMGatzONiubA/b+TMpo=;
	b=m0yciiE0ClzIgL/nyMAMHq//pJTyGaSKKy8b+552ZC5D0a72Iv+Mjg79u7rp/iCPZ+zi
	 CLTg0MGDTwsAP7eDquN1a7/bH1wrSJifngY1GtsEaIuQjwZ/sCQehGCJ7WA6HFakqPJSO
	 38RORKpel8zjdUjSesW3CFFEVtZYFrlP4rQ5FMzMsgeihDeC9tUQY/eMeRv/2uJq9yFDZ
	 zEUaxX10yNktolCX7C0o6uQSBcCIzyKDaw/LgkNTrqd3IdnKM3LCyzTzfP1SEw2Hjg//S
	 RiUvOrWb5PvP1odiDWnn2XqR7DiDhPhl53BHszZfC/VCf88pQvHiix6QrZWOLVdA1pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HnLE7zkw;
	arc=none smtp.remote-ip=95.215.58.29
Received: from mta1.migadu.com (out-29.mta1.migadu.com [95.215.58.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB1D606A6A0
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 19:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB1D606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HnLE7zkw
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7F6m0wqSUfeATbCUzzPaNLbcKO/VCHY5Ia+ayb1IeHo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756916; v=1; x=1797361716;
 b=HnLE7zkwjxE6BS3E14snJHIiKzVpfMjAPYEawZlNnSQav2hXxn+2DrwlkWCmJi+gOZWwfU0n
 boLU+PaT/tgBNMNqriU4RqiKkDSDIxTXyf1203xKIs3WjTCrlBr8I7rQHW22KvoZH/qz3Ad2dl7
 upgIA8sBYyPM3mO0r0TmZuU8=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 62373a41448d70ff;
	Tue, 08 Dec 2026 19:08:36 +0000
X-Mizu-Trace-ID: 62373a41448d70ff
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:07:40 +0800
Subject: [PATCH 3/3] riscv: dts: canaan: Enable gpio for CanMV-K230 board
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
Message-Id: <20261209-zehuang-k230-b4-gpio-v1-3-f9689c56d2f2@linux.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756879; l=633;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=7F6m0wqSUfeATbCUzzPaNLbcKO/VCHY5Ia+ayb1IeHo=;
 b=IDK+8aFkvTWAIX+6ksjokv/sbM+k+SXPDfOW0qz7Fz1Mdlk/u1mz+YCN39XvWBy9VyRysuay+
 T8KXV46TzwLAIJek6WiWLrOseAH6uAujj50a6FCnW7U2rawHOkPEdzJ
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

Enable both GPIO controllers on CanMV K230 board.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/boot/dts/canaan/k230-canmv.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/riscv/boot/dts/canaan/k230-canmv.dts b/arch/riscv/boot/dts/canaan/k230-canmv.dts
index 2ba555f6de13..8b9c30ca2846 100644
--- a/arch/riscv/boot/dts/canaan/k230-canmv.dts
+++ b/arch/riscv/boot/dts/canaan/k230-canmv.dts
@@ -29,6 +29,14 @@ timerx_pulse_in: clock-50000000 {
 	};
 };
 
+&gpio0 {
+	status = "okay";
+};
+
+&gpio1 {
+	status = "okay";
+};
+
 &uart0 {
 	status = "okay";
 };

-- 
2.56.1

