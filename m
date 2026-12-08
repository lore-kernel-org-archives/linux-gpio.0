Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721730;
	b=jCmtnrYqDk33x39Jx65EjRSBOsQ0MXN6ltLLpBNjcV2BrHGPRPgh8ug3P1B9vEttOzD5
	 UGRx9oUgQtWofrB15F3w5fF4AIbKRmz8dbqYSbI5ry/99fdbxikNkE8VHy94FUxAUMK4I
	 DL9JW/mEs8196hcq2nVyzszjs/HImlPTffg6VnQFyA7oL/D6DNBRPrOV6CZR93v+ljmZ/
	 tV5RM6DOta/THTGn8kL9xHiMI3TFsUMF/ZXCdE/wj0xPIm4YoisTWjZ6KfCmOvCmiwTKZ
	 Wv9ltL0sGTcVCRrHGxI8qUnSBPcnJNEbzKCA7quOKbOLkb9lbQF3QbndNnYKz8nroZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721730;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=KllGWmUKG18WhWPB+O+5NurY/O2a7FfZxKesmn1e+p4=;
	b=2Q3BxDF4BFMwPF5WJ+BzrDVmgXmEJfRhRd56cKUNzCZ5hYa5mIuGF0CDi+nkk8D+WqD6
	 iu26hGNDcWGiZcC8WZJuz6BtCnHAODVY2KQMixvgHU5yaO1ov237y/sQU5TbK0ZwgcHGD
	 ywbbh20rXifUiul8MtdXLoUobC3soxS7cD3BBWiRdw4y0wJFuFawLcVQIyjbC8fHQPMV9
	 Rf0hbJg28H2arwovMRwuCsHhGjcyZzlFemb4jDGGvDjFH88bhy9sQhCEg15U8YBwrZHtd
	 boB5fB1ada71T0Qv72ZfVW3aS8QnG6WBgbfm9dSxcoaF9LK9fQfJKKY2yXO8k0RgEiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b="JCYfAdO/";
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B811F606A684;
	Tue,  8 Dec 2026 09:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B811F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=JCYfAdO/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=KllGWmUKG18WhWPB+O+5NurY/O2a7FfZxKesmn1e+p4=; b=JCYfAdO/y+rM3GQoCedtxzFTN5
	z4g7hqe3u2ndIIPhoX06w5WPjmlRF6Yyq2N6ug8bYPZhAobEYAYeUkxP3Nc5KVWUezIvZjG+Wv750
	ifFAzV5X1Drz9XclekygIFnmVjx5JlnpfyJnusG6KWBetiSltwFPTQonnZe1Owg6MRlo7JXx+bFoy
	8+uIFEhZQ2v0462zsFbH/QzSf4BOwRDCVq7NHyz+BJ+FyXCU/OXiEVsXD65ZPPvNqUwrd/kpT0GXH
	jaC0XGixbK0a6vmfw/DipsKirG2/uIyUtxTitf/vWhxkR/bndmUwLYJa6BY+A29on/m3dJn98zouF
	qm65NYFA==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarOi-000FYO-11;
	Tue, 08 Dec 2026 10:22:08 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarOh-000Bkd-2m;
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
Subject: [PATCH 4/4] gpio: gpio-pca953x: support TI TCAL9539
Date: Tue,  8 Dec 2026 10:21:57 +0100
Message-ID: <20261208092158.1474516-5-alexander.stein@ew.tq-group.com>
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

This GPIO expander supports 16 IO lines, input latch,
interrupt and is pin compatible to TI TCA9539.
Add the chip to pca953x_dt_ids and pca953x_id tables.

Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
 drivers/gpio/gpio-pca953x.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 3cf3614ebc6f8..78a59aa368017 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -129,6 +129,7 @@ static const struct i2c_device_id pca953x_id[] = {
 
 	{ .name = "tcal6408", .driver_data = 8  | PCA953X_TYPE | PCA_LATCH_INT },
 	{ .name = "tcal6416", .driver_data = 16 | PCA953X_TYPE | PCA_LATCH_INT },
+	{ .name = "tcal9539", .driver_data = 16 | PCA953X_TYPE | PCA_LATCH_INT },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, pca953x_id);
@@ -1508,6 +1509,7 @@ static const struct of_device_id pca953x_dt_ids[] = {
 
 	{ .compatible = "ti,tcal6408", .data = OF_953X( 8, PCA_LATCH_INT), },
 	{ .compatible = "ti,tcal6416", .data = OF_953X(16, PCA_LATCH_INT), },
+	{ .compatible = "ti,tcal9539", .data = OF_953X(16, PCA_LATCH_INT), },
 
 	{ .compatible = "onnn,cat9554", .data = OF_953X( 8, PCA_INT), },
 	{ .compatible = "onnn,pca9654", .data = OF_953X( 8, PCA_INT), },
-- 
2.55.0

