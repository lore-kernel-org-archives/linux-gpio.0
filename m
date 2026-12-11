Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006200;
	b=B+8BBK7XIVIKj7T6RPsdlPympiDI1n2wpdcyL/9z4Cja8V2xRpYWkZ4LCgzEqV7KQLkc
	 EP073+4uZJqHQh3o+bZrwpZ0U/oXkHmUKJTXuCaPYJd+gBC/SqiXaPzemxwktM8HzUKoZ
	 QVNCrjreTXhNQeyD2go9T4V8pAS1L/GYYQBrDe/UCJpheSP8EE6gS4O/c39DsyVRHfT+p
	 x+21B7FWJ7+5uQgoZBV2ze/6UAE44kb7Mw3JGVrd5zUJa1iCwQPFGBWFhNvpjnVPLEmEr
	 7h6QbAHpm++x9GpxggNzR0E3ebbfTbICWm1tVry5cvZTHirR8UhOjQnOtKO5/FUEYEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006200;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=3rcz+D3cbHzILgzMkgFdHlYm6poaH4iuUzLYMsMnn8s=;
	b=IjgLUbzwsasIvMQC7wdVMTgCfaa9GhK1aPgjqIG0mLhSHgm3YyqAntHHNCi2pAhTPqh8
	 s5xSHZhZYPfAezWmG3+afBh+8v9ZCN3prdxwIpkOawURAg7JhGd64ga8uKjQT6tbl6Tdt
	 7IF9tvLvGMkP7QYWZrM1clpmT5PvL+lWIgxaNy59KbHlWpaxNBfs3Xma8idHBh95dC8fU
	 JV7UfX7WLkX2sMGyDcV3bm1TDUdmkrVK0KStAnf2BC8TbsHpa/5vFIkFsujiPxO9/cXKh
	 8Nuoh4Llp0cFJC7KPGBowJzLikkxeG7p+wIisxqDZZkpWNrko0mGqLb4lKofZFpHYVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=I5pXoIZx;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F45606A325;
	Fri, 11 Dec 2026 16:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F45606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=I5pXoIZx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=3rcz+D3cbHzILgzMkgFdHlYm6poaH4iuUzLYMsMnn8s=; b=I5pXoIZxMyQOvrbN4wlEZpM/Ix
	Iuuq8Wr9TI9xXxofRV4sNhQAh/977I6cT+OfWjMYFVYeLrUPWT3jro4VqA477WcPh0RADi7NIOXsP
	4CO6481AYeEGTGf6NgQUSWr7VpIfmkCTRXVsMbb/d0aANZvD9Ue9FCPPAsL6xaywmvAaveih5ThFl
	igms30EP4OUNIOsCReDja6vD0e+Uc1dF7+j0BPNcRNl3F4FMK8loFjG+QzxocY9QUqtbHosPWDgoF
	SbYsfat9mQFMrc+ArUysg5MOkDSOo+3QGBKRCKjk6z/rXf4FOJ9j90d9uefgokZpNJhe7emuFaW4T
	PBd1gHaA==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc3Ov-000Dh3-1x;
	Fri, 11 Dec 2026 17:23:17 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc3Ov-000CG3-0g;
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
Subject: [PATCH v2 1/2] dt-bindings: gpio: pca95xx: add NXP PCAL9538
Date: Fri, 11 Dec 2026 17:22:54 +0100
Message-ID: <20261211162312.972957-2-alexander.stein@ew.tq-group.com>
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

The NXP PCAL9538 is a 8-bit I2C I/O expander similar to the
PCAL9554B/C types. Document the "nxp,pcal9538" compatible string.

Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
Changes in v2:
* Instead of adding a new distinct compatible mark it as compatible to
  nxp,pcal9554b

 Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
index d671aaf83bb7b..0e15423f16ef7 100644
--- a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
+++ b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
@@ -16,6 +16,9 @@ description: |+
 properties:
   compatible:
     oneOf:
+      - items:
+          - const: nxp,pcal9538
+          - const: nxp,pcal9554b
       - items:
           - const: toradex,ecgpiol16
           - const: nxp,pcal6416
-- 
2.55.0

