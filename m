Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720634;
	b=UCSVE6vjPG8vmFUd68C1fmjXzkY345Zan/wHDTTQw5CYJsNs6IUhb//aG1yyEBQkAikP
	 DWNV5eWPHVi5Leh5Wv228bFjRwwrz8Yo56hu0YQGZiSCDrnfT17+VNW3KpRwfxO/0Sj7Z
	 B8K6OE9XCRdQ1qVSYG84QaTK0oBKN8+JurSubGc89htZjoTF5H3mEMZlnsPqEUdArMQri
	 WYkv9DKbrj6CnGagvJuejvl0cdBvz86Cnny+joiye7eu4D0roVH4HLMKBPRJrHacOZCqP
	 rlWHBB9eF5FE3V12ZXHgjIGQLHOeOOQ3w5sPn1XYlLYyXhan/K+C2IZ8gFSx7SF0fSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720634;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=FkY2RralOZ8q0MjWU3GMuPXAWq44Mb61oZk0y+XiBDo=;
	b=NsCWUqYL9yiJCGCBL8KgBSewa9E2kH/Hw4C+2qMidzbQaLuykjZqKSS/KUtHxGothPVR
	 1oUldn9mMDh2KAztbDD+sfw99CllJJlZ3qN2MRlNBDyonRAvgNW980EbQEOTYxVc7XFfP
	 Dsaa65N13ArtFjfgUl/YeBM1seegdj6C/+1gaG1X+X3IQMXyHfUmsWEtVwt2I0RZNDdpd
	 h2hy6TchZOwE6Gq8uS53sCUu1zOEq32dU9f0KtBrbecHQmGPmCiNJiDuTaHavNghbeNAn
	 ey78+2SVJfndnWcZ+yCjltA5IJKddfC2NNKutnZ0w4QIDSAf3PzBstooN9LERLY23SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=Eh6UPCWF;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15287606A32F;
	Tue,  8 Dec 2026 09:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15287606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=Eh6UPCWF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=FkY2RralOZ8q0MjWU3GMuPXAWq44Mb61oZk0y+XiBDo=; b=Eh6UPCWF/kGlV9mhWi6vikFc1F
	hzqOfkkhnbFjhlwUozsR7+ff4cbIGQqrKaTSXnoO2AQkGXgPIFFhw4Yf8P/oIXO+G4GK7C/KxKYec
	Elzmq2qdpm/p+6NTG1guWljZlNvE5Zz58Ec+SYy3IafQFIcKoeCCrmC5WkoRAiJ+3l7dYMcxuoYqY
	bkbG3dM4TAI8e1LmqyavQsfmDfWU6eQFTyK9Ds0Vcv6RnuRwrcnZROGVorwh7GavHYMzHgnr41ijF
	bpvAOJFzOKblQh23JeSjbw3CN8sFrGEa7ZyF9+9RTkmX6X8jokVcG09es4++DDm+kLlkux9n7uQax
	fT06FOQg==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xar72-000BYk-0p;
	Tue, 08 Dec 2026 10:03:52 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xar71-0005T4-2k;
	Tue, 08 Dec 2026 10:03:51 +0100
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
Subject: [PATCH 1/3] gpio: gpio-pca953x: support NXP PCAL9538
Date: Tue,  8 Dec 2026 10:03:39 +0100
Message-ID: <20261208090345.1441317-2-alexander.stein@ew.tq-group.com>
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

