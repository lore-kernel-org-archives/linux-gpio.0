Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720634;
	b=sMXSMhvkhOhLqLoOECUoB56dqUSdW1Er1eUMLShJEq9wVOOWt19ao98G41ELRwZulUxa
	 bQmgPwzm8ol3hX1l8lxrBKKWWEBwwC8QZNQClu1ensJnEFLaZXf5HF/nR3F6vzjbsjZQ2
	 5yjqHbqk80QUD1LFzKXY4q9i3OFub3ApUbrA7UUCIJ325mkQCs9FmJZ7GSdTOsAiOrE0A
	 6TIjImKukTyV3ny4Y/wxXqmQ3/ulspX+zIvzaNFktWsXJCPogOP3naHez8VWO8O0YuRz0
	 OAUW00TlR7O6Hlfjot8ELPMI885b547G3F1wu5Pn6HW9iwGAbNAntZ5rkV8nH/riPDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720634;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=4p670NnnXxAQRVSuuYhIVeUMCA43k15AbzQJoQwkA0c=;
	b=cWUqzTqJ4sfXz/UT741bWhTW9eHjz0BGS1wejUPBOV18XAkhKdcoAUIUBU59cVi+NKxR
	 sn6ZuY1ZJjKTddL2dZTRZB3Ky1l8jzYHKRmvLFgtPoJjsiEe2mk4cmvGZriD4pLiDAhDV
	 AmItvMfXZCk7v397Ao8hoqNhZignFXk7qPJ/FeFvn8STp8e8RM2seVJMHve5ESL1+N1FX
	 1fglu7jl0CMtxnq+Yk69cCx4gbiLHqhVZReCB7mNLttvWv/9xQCv6/UXsU+0NLxSS+vrK
	 lwAIVOF/+rdCh8V+E6cRXCYu2t9WJ8UKcjeI9qKV8dfgVrcNy6JHsAXXJz7FBjWVNxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=YGxJUdwO;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48720606A31D;
	Tue,  8 Dec 2026 09:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48720606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=YGxJUdwO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=4p670NnnXxAQRVSuuYhIVeUMCA43k15AbzQJoQwkA0c=; b=YGxJUdwO/tSl+4L48/e10Y33lV
	NmI/I5NnK7pct79QJTnLpYGDRGOv7nTQ/WwEUrUXoRN0VZe317gmx5Zeb04Pbrq5qckBzFO8qxHs3
	5e23ZPxXrhn1IC1D8exDO2bJIANwmxEKq6V3p6iE3yKbkopyDaA5p4sMUwW4N+3GxYU9D5xOVuWPL
	t64iOGZzWnWnb8erppyMc80p2BIY7XJ3iZ9igUPyh0/RQ9bVdrbaO1ZY13Az8PWd4WPOJO3RzeKSr
	1bx/xtE9anT952L23HP/g+KE9jJmKO6bCjiYiUr/hvFQzf5NqbeO9ZPgWlJz29sGF4QPZRkdPF4qP
	SVAWvvSg==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xar72-000BYw-2R;
	Tue, 08 Dec 2026 10:03:52 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xar72-0005T4-0p;
	Tue, 08 Dec 2026 10:03:52 +0100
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
Subject: [PATCH 2/3] dt-bindings: gpio: gpio-pca95xx: Add TI TCAL9539
Date: Tue,  8 Dec 2026 10:03:40 +0100
Message-ID: <20261208090345.1441317-3-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208090345.1441317-1-alexander.stein@ew.tq-group.com>
References: <20261208090345.1441317-1-alexander.stein@ew.tq-group.com>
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

