Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440416;
	b=JDUt+dF/uPlBlxjOi090w7y6YD2PCHQy/FD4PdGJBguTV2fMnc806uV+UQlmzGzCYZIb
	 3w6WcjhSFKYgiXjc5uoomADbvTM1LBj2l21vtTR1f2JOP+aMRtEC0KQ2fREu/WzAWpSOk
	 2AzHO9Cj1Ncxlq+FaueJDBo4mqCSULKErMTnstN0DKbv4YZKLlvD7Mjxg7srKBfU9lKPL
	 zUlvtHGRR4ALJ9xqeEyLH6LLjhZwpINyjxGQZU9iuVNYEuBiDJ6uwImWYdOWlMVo7dsz5
	 sugpWFGTTTcoGRTY2H6moOGjuFXdef7HV8OJfdypqEl3eCctYVepv155bXyqStqDG9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440416;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PTlivMxowdjnLbw+/wpKil5wnMGatzONiubA/b+TMpo=;
	b=RIWo8rBkYnMTYJbs4BPH3F0shdogFrx0qN1eIextFlJpxkYQL4PIQQRmFOq1BKevgvNF
	 PVVg/vp1DAm7K+Rg9F7hMYsLg8HswXoL6hBHspGwEPGMingzaP1auKaNdI+iTUkShxYQ2
	 GEySXJRBZGgfB7BEOe+auid/c3eX5Gthq0imaIGXYAX/knUe85i++4fXD3WZqlIj6qurH
	 3Ck0X/AFIW6kiMZwCTKrWoEdtvf3LxDbtCEsm+JGVqoYlpD7ceDT1Jq10zkRSqHvwttoH
	 Oc4yOYhQUwoUkmZhyboNpghZ+LWD9BO/Gv7eVxclX/zu0CIddyAm+eEmQexsGB9A4Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=edPdbm1W;
	arc=none smtp.remote-ip=91.218.175.28
Received: from mta0.migadu.com (out-28.mta0.migadu.com [91.218.175.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB92A606A32C
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 17:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB92A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=edPdbm1W
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7F6m0wqSUfeATbCUzzPaNLbcKO/VCHY5Ia+ayb1IeHo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440413; v=1; x=1798045213;
 b=edPdbm1WptzmD9TsggH3+rTAdKq6FPLbRGmq8GgxrCWKIK5kRhT4fKbiktztl2Tfcl4KHDRc
 jaB5zmLZ1Hxr/B34kMrRy8TZkbZvCNI5l2VAeVzNeSmJkTuPtuFkPh05kttTTy+U7VuqujG+hl5
 EdTU0XVz89wRZxTejlTUg6BQ=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b7653b129c3ef27b;
	Wed, 16 Dec 2026 17:00:11 +0000
X-Mizu-Trace-ID: b7653b129c3ef27b
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:58:46 +0800
Subject: [PATCH v2 4/4] riscv: dts: canaan: Enable gpio for CanMV-K230
 board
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
Message-Id: <20261217-zehuang-k230-b4-gpio-v2-4-e12d4ad43fe9@linux.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440336; l=633;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=7F6m0wqSUfeATbCUzzPaNLbcKO/VCHY5Ia+ayb1IeHo=;
 b=RvWlYNP8fviadQaMhkcrs4LGCvrcdQ0y+EBqnH7L/vL4Ds2axGHpsNo4aFwa9ZQKi3BINR2MN
 cwdAv6n3tDkBucz8TRuCew4zY7k37nn5c+Yy8zxHXaX1yyiD3QsA2nf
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

