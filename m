Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440391;
	b=Pvtd4Y+DE7ld7ZSbHcweUMNo0lJ6th1mEk3ldZVjV7j4hiY3ZF1U/we2SmAm6K9CjlQr
	 +MhOn3gSE8uL7/Jfjn2tdpLyBMcnmZGa+JptsUZBfLTBQz+AiAgsve1GOoak5HoFgjI33
	 MzZ87RtfRfhuUngM+GylbHJYNG8Y4OLYILkrHHlwhvAul9JcT5/SREtcXlw3tiY1mJelX
	 a6IcvHE/pUUlRQ0b8L7LRt5G0/8d85NVuV039dkBkNi+VTobYwhlPEHTBfJtzC8WfQdGD
	 OCsTpaT3iyK38qtbYmozAvQgLAPObCcHOB6YsPq9g9KtSfRy7cihNLR+1i6VI5xyAKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440391;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Kc7lbLg9ym5sgq/aQbp7sSr694u2hcTDbPGFKWK4LPI=;
	b=PBYrN2O4cecEXQx8X5Zb3sJjcsCshNeKsxd5ld2wcBLphDQAuPbXGTa9PTDEuM1Vj7sP
	 xG2oAF2jgVFjFkut7BrSRyr+EWile5bzk2OacXCWAfTvQuFadNxuZdz3PyBBAxBLtP7Xd
	 eQGxddmN1UwbpIMeRZZp7amstPdaRl30UZcKWuRDAYzS9vxV1FH/H1v62Gp3siNEiwYAj
	 Zi71UXwaMcXWBq/bRiQtorxy2G242/5CKNqIvq25mbGqALcEUQb61QYgktbl22raWfVPp
	 8NxMMnnI1G/jMo8W0driaXmnyCGYxsevbF7Ba2G/ZMsLz6s6VVtc0O2QumfL1+VAlhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EqVJZ6+J;
	arc=none smtp.remote-ip=95.215.58.55
Received: from mta1.migadu.com (out-55.mta1.migadu.com [95.215.58.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE81606A320
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 16:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE81606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EqVJZ6+J
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mh4iP8nlEkBVXTJj0O7qyxdM/XwySiu3Gcsq4ydGnvI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440388; v=1; x=1798045188;
 b=EqVJZ6+JIhGvGv5akJj0q0hxZqhPuKw8QCt7Z4Cfs7lY8BFwPjpozOdHAmefUfj5+8YaAtK5
 ZYIt6q2kj0KDLTyA6swKgAeA4co8MAkvnGvGkHgIO7DAD8rdSQtufwwwL9NQWCebzF22kJ4ksGN
 4QW23oT+QyCzn5+lRtU4B5x0=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b2033c9abaf9c963;
	Wed, 16 Dec 2026 16:59:48 +0000
X-Mizu-Trace-ID: b2033c9abaf9c963
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:58:43 +0800
Subject: [PATCH v2 1/4] dt-bindings: gpio: dw-apb: Add Canaan K230
 compatible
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
Message-Id: <20261217-zehuang-k230-b4-gpio-v2-1-e12d4ad43fe9@linux.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440336; l=951;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=mh4iP8nlEkBVXTJj0O7qyxdM/XwySiu3Gcsq4ydGnvI=;
 b=ttO72bVh8i1cn291gtjcp80vutyrXSoUfbxlClKkQSRlB7eFoQfIXcaEUqw5gDLiJSbjnGgcu
 HdEpWV76FbdAsP1JGpgNZFjeb5c2bwbRV93X43cWW5LRXCYS7Uw9Xwy
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

Identify the DesignWare APB GPIO integration on the Canaan K230.
Keep snps,dw-apb-gpio as the fallback for the existing driver.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml b/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml
index 55069533f6d9..a93d1b9ae1a6 100644
--- a/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml
+++ b/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml
@@ -20,7 +20,12 @@ properties:
     pattern: "^gpio@[0-9a-f]+$"
 
   compatible:
-    const: snps,dw-apb-gpio
+    oneOf:
+      - const: snps,dw-apb-gpio
+      - items:
+          - enum:
+              - canaan,k230-gpio
+          - const: snps,dw-apb-gpio
 
   "#address-cells":
     const: 1

-- 
2.56.1

