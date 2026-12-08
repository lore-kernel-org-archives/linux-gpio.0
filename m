Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721729;
	b=mNC56L+U7/xZxZgdoDNqn7k/erDYR5nGmOIW1TumWQs60gtqo4v2fm4493HyrxfIc9vA
	 yG3hY8dR5GGPBzrf7SFM4/J0RptvKgao8+MpD757/CbWj+02K7+lw+FNbZ1NKVvd2sB6C
	 1Dcmj4wXxFyO6VSgRfYrvGB7akSvqTJVLRBzkBn8gvJFRpUqCzQufQ9gr/tGvFHht9U36
	 o+lPUm6soOvKqd0Ih0XuoTTUv2oxwpTAXw2Esspms9MOzPVhWdMuY1hH0sp2M0JjVJ2q5
	 X9vgizivPMW37bRyk8yZmhsIWRZSQY5NR4skq7+RBNewpm61yrL6gfns+9RSYWAcgCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721729;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=4p670NnnXxAQRVSuuYhIVeUMCA43k15AbzQJoQwkA0c=;
	b=GzQafZaYIzckITpBjtSpY0HvU4MrEFwG3xMbKRyUk6KBKOuKYpTbD3/PsDg13ER21SYF
	 h+PsciFmjZB+kH0EEmyW7PR8yAKJbCVSRgrENb43dOiUcGdUUsHlolWRq02+FCuyqP6Zx
	 5AHFcZPkIv8kAzMKYDWlEPGu7tDDBxKGmUr+opnODnxVZU2e2AbfN4Ya3p44uEBM12Tia
	 XN26RVPQeQAvfsMc0lyDfMxKf/iFpsg8KAUheUXnZ8r3EeTIEN9NEApti6AFoNMb/H9PE
	 gjkcdT+vxyYfVtPfvfodHYKgo6jajLYkGhL0qT6/XixuDwYQ6m2lcqB/vNUvVQzFxug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b="q/aXSW4V";
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 730FC606A33A;
	Tue,  8 Dec 2026 09:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 730FC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=q/aXSW4V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=4p670NnnXxAQRVSuuYhIVeUMCA43k15AbzQJoQwkA0c=; b=q/aXSW4V4Y0OBC5IEbBomgsGWT
	iRZewSwCOyoTpP3ASxFsY1MVUyXxfRQyHrGWWJf0H4JFRQxJMpxP5AXYdoqIuHv9bPJ0kKRdLLc3Z
	W4BAylycjbrZntB7lC8WqsbdWA1QKJ1Zpz4+YAx4VHCUOOW6IBEI2EKk2REDMfNH3LR/5YVJzHdEE
	/+YWsIMnBjPxkL9T/XQMUiZljH6zUQDsuXUsyzooJ7f/GE4K74eg8Oy/92lZNFWcAxCcDJgKKbJOc
	FNgfeGYDOPMHihVPi6Ql7d1yaV0U37oBuqb28S58c/36wvyEpH/icSuE3iU9OXN9pMKOWkCLo3MrS
	Fe0pST0Q==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarOh-000FYA-38;
	Tue, 08 Dec 2026 10:22:08 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarOh-000Bkd-1l;
	Tue, 08 Dec 2026 10:22:07 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	Alexander Stein <alexander.stein@ew.tq-group.com>
Subject: [PATCH 3/4] dt-bindings: gpio: gpio-pca95xx: Add TI TCAL9539
Date: Tue,  8 Dec 2026 10:21:56 +0100
Message-ID: <20261208092158.1474516-4-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208092158.1474516-1-alexander.stein@ew.tq-group.com>
References: <20261208092158.1474516-1-alexander.stein@ew.tq-group.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

From: Markus Niebel <Markus.Niebel@ew.tq-group.com>

The TI TCAL9539 is a 16-bit I2C I/O expander and supports similar to other
NXP PCAL / TI TCAL latchable inputs and maskable interrupt.
This chip is pin compatible to TI TCA9539.
Document the  "ti,tcal9539" compatible string.

Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
 Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
index ea8aec989a8b5..af1411de8e085 100644
--- a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
+++ b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
@@ -83,6 +83,7 @@ properties:
               - ti,tca9554
               - ti,tcal6408
               - ti,tcal6416
+              - ti,tcal9539
 
   reg:
     maxItems: 1
-- 
2.55.0

