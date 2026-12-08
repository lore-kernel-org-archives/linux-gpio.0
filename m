Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721729;
	b=AKHuD9yBhXEt08LN9kIponhGAdloZjutGmjHifK7AVIbWk1blpgLKA3v3X/BANUu0+hp
	 H90eJeyaNUYcu+YHdbGXGfFV5Rpqah1BpbcMXnj74kFP845hhkLaEMIcV2rkvk/TRXqIb
	 31oGxVlBW0p+7RbmuX6/nxLxOfNUKqVw16vL/dW7pSOkEfzb5xFHBufroSoDfKzcxE8gS
	 TYJZPdgvO2YXZ0VIBqqKq3Qca59hT8biLUlkZcoDSAgVFmc+ibW8quVYJsHQvz1HSIcGf
	 U7Bhc7RCelbZZcq1T1SsU9sqVGn8VTy7lcwSyidnVfDvEMxchYC1NkDy7/gwAzltSWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721729;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=FkY2RralOZ8q0MjWU3GMuPXAWq44Mb61oZk0y+XiBDo=;
	b=AaT2cD+s/eWYU6sFvyDQMWsDKoSOhcQDzJijRKE20St+GhOrg2+QwEmroNbvVPTI+lEz
	 oHjFR4VabCs+HfG+cRu0xDp7Lr1MjZWdAZ+L3tADr1Oj4rHQIT+JJvk+tGV2jagRUTO3M
	 9xVlDz0zmvnmfChuWkYyxLWfKVfATBlLnKxn6LOAOR2GHhouTePkIjx4GuGk8WXk/9kIb
	 IwoLgoIv3XoOFO/E78sGQCq214QXbN5S2Cpn/K7dgXd7houzyT/yWf7XvKkopVtwxud1x
	 aKpJZ4GErYKeIs4S6DgpRDE7eMLUy0pQVESPK1AAOEfUJoDx3+gVCtJp8fB8gmsot4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=qP+NXUIt;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE67606A334;
	Tue,  8 Dec 2026 09:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE67606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=qP+NXUIt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=FkY2RralOZ8q0MjWU3GMuPXAWq44Mb61oZk0y+XiBDo=; b=qP+NXUItz3IQ7RitFzDLptu00T
	HjKlhnfamfOW746HZy51UmlcK8s6dWPvjlAz0caWAbn/Es3pcokZkkDgCO1CT5k7DktFG1ggjovxB
	pH4kCBgQmPWOXeuDJClxkQ7jznJbNiO7JrP3vWoEo87WXPJ7SAeiUxjxR27kAv/1eBi/HV1aELX1z
	rOjvzMqpu0xLwEJdgYU4/C5S+8fwrS16xSkC8PJWjppMDvcxW20gFWWyS0kffUU1gjWjLx1+AVATq
	x7Ms3r42yekjaO3sxXNyYQOV2Pg2k0cJ4N6KEeYuQFrGATJBajQIGdb7Hd9+Fqw9IZtoTU2XMi7mk
	efIL7TDA==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarOh-000FY2-2B;
	Tue, 08 Dec 2026 10:22:07 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarOh-000Bkd-0p;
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
Subject: [PATCH 2/4] gpio: gpio-pca953x: support NXP PCAL9538
Date: Tue,  8 Dec 2026 10:21:55 +0100
Message-ID: <20261208092158.1474516-3-alexander.stein@ew.tq-group.com>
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

This GPIO expander supports 8 IO lines, input latch
and interrupt. Add the chip to pca953x_dt_ids and
pca953x_id.

Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
 drivers/gpio/gpio-pca953x.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 270cea8b4b492..3cf3614ebc6f8 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -108,6 +108,7 @@ static const struct i2c_device_id pca953x_id[] = {
 	{ .name = "pcal6524",  .driver_data = 24 | PCA953X_TYPE | PCA_LATCH_INT },
 	{ .name = "pcal6534",  .driver_data = 34 | PCAL653X_TYPE | PCA_LATCH_INT },
 	{ .name = "pcal9535",  .driver_data = 16 | PCA953X_TYPE | PCA_LATCH_INT },
+	{ .name = "pcal9538",  .driver_data = 8  | PCA953X_TYPE | PCA_LATCH_INT },
 	{ .name = "pcal9554b", .driver_data = 8  | PCA953X_TYPE | PCA_LATCH_INT },
 	{ .name = "pcal9555a", .driver_data = 16 | PCA953X_TYPE | PCA_LATCH_INT },
 
@@ -1485,6 +1486,7 @@ static const struct of_device_id pca953x_dt_ids[] = {
 	{ .compatible = "nxp,pcal6524", .data = OF_953X(24, PCA_LATCH_INT), },
 	{ .compatible = "nxp,pcal6534", .data = OF_653X(34, PCA_LATCH_INT), },
 	{ .compatible = "nxp,pcal9535", .data = OF_953X(16, PCA_LATCH_INT), },
+	{ .compatible = "nxp,pcal9538", .data = OF_953X(8, PCA_LATCH_INT), },
 	{ .compatible = "nxp,pcal9554b", .data = OF_953X( 8, PCA_LATCH_INT), },
 	{ .compatible = "nxp,pcal9555a", .data = OF_953X(16, PCA_LATCH_INT), },
 
-- 
2.55.0

