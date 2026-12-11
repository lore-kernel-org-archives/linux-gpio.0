Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006200;
	b=3Xun+AX3MvteYkjA5nYfullmLzA77JqO4iWW0Xs7HvkKn/+tdwZRWV4XT7va52qVwm3h
	 ecy8egv35s6DqqnGQuyWO1kBjlBwMELb5GCOHFULFskvOFiLdocFvu9ZD9nzd27i1cDZ0
	 SYFzzJX03XxXkgcmq70052Ll41egnSdL7eh4vhH9aTEsMZ3xR/NL1u9TxO8b14/bGRp3O
	 ltpp+ZOFQQ+6qfUQ1LI9pSGfkPUk/ztuntgeiauwx78KrBh+rSSMvRThlW788HtJN7CqV
	 N1bVLdk7AJG2tnes3wreb+G9xt+juM6rCDTkfo61RA0iHZzcsCNijDuC3ROgeZ1nwjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006200;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=GphsVCHM3Nx/YbFrc/aVd2lytiOscwLoyHMqbI8xiaM=;
	b=a3c/kyZmqjG4hSfg4o4M+7OPlcOMgcNhUuoLQa2EA3Zy55cJRM7q+mrm3gyf9FzH/LrH
	 H41+MwccqvRe/Xc6JjwJPBtVS+j326ZxqX5SAcNpomk4tMFIQyA+iIQstXAPgh+Z4KFz0
	 qqoVKSgA7Q1s/7mKhS+2NaH6YZ2OdjAC9FWhotFpge2LIkU6453CdB4V+e8QbPqRdMM6r
	 l5N1UvQvCokm2doy1/9RLfPaevrWLMxS9qryWcmqP4cOHPLD2TwNxX3EukJrt6qb2P5vS
	 ZZEkJdqtknjmex/LOadkBd6+RuLYAdaZbujeKkk+bLwbXBssIRfgRVaNeN+izPqIJqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=eTXPTnXe;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0916606A327;
	Fri, 11 Dec 2026 16:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0916606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=eTXPTnXe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=GphsVCHM3Nx/YbFrc/aVd2lytiOscwLoyHMqbI8xiaM=; b=eTXPTnXe9cUgr/Ne4UhFsngfMn
	QEvCUPMH5kxmELKZ4mNXZ7o1WtUvkYKAQJ8RCRT9QOPa3xixGZX2/WoXULSn0o6tJR0431Gi1W7P1
	8+bR+GW7mMmnncuj+gVb7eTo3zGT9YAfFycI62n4H0DV/Hay+SpKEN//7ShVd5MIH620Tis8PmhuL
	sJDeVqr9yg00UQCQxpBf+7am0ILuX+OtGRc4FppEt2EmbE74jZ4wwkOyjlAacZaseS2ex+xwwgqK0
	B8kRe91AyPqH1GPvT+pDe/mBK0SuzUPNsIIEnXzxRQy951CYviy8DViwXEh/jWY11Slv6gac7t5aB
	ylgo3DpQ==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc3Ov-000Dh8-2w;
	Fri, 11 Dec 2026 17:23:17 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc3Ov-000CG3-1a;
	Fri, 11 Dec 2026 17:23:17 +0100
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
Subject: [PATCH v2 2/2] dt-bindings: gpio: gpio-pca95xx: Add TI TCAL9539
Date: Fri, 11 Dec 2026 17:22:55 +0100
Message-ID: <20261211162312.972957-3-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211162312.972957-1-alexander.stein@ew.tq-group.com>
References: <20261211162312.972957-1-alexander.stein@ew.tq-group.com>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28208/Fri Dec 11 07:28:04 2026)

From: Markus Niebel <Markus.Niebel@ew.tq-group.com>

The TI TCAL9539 is a 16-bit I2C I/O expander and supports similar to other
NXP PCAL / TI TCAL latchable inputs and maskable interrupt.
This chip is pin compatible to TI TCA9539.
Document the "ti,tcal9539" compatible string.

Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
Changes in v2:
* Instead of adding a distinct compatible, mark it compatbiel to
  ti,tcal6416

 Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
index 0e15423f16ef7..146967b06a278 100644
--- a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
+++ b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
@@ -26,7 +26,9 @@ properties:
           - const: diodes,pi4ioe5v6534q
           - const: nxp,pcal6534
       - items:
-          - const: kinetic,kts1622
+          - enum:
+              - kinetic,kts1622
+              - ti,tcal9539
           - const: ti,tcal6416
       - items:
           - const: onnn,pca9655
-- 
2.55.0

