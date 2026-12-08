Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720635;
	b=1Elov5ld1wYU/0EWcjbaqxfjVftoBhlT+XfuEI//ntdbt1EmeHmSe4y8YxNCJbO4WSiI
	 G8bf5qmilLmchk/N621ebOR2WCskzxbj/VZDNDXJRQmIG6w6LtbSEoq90eS574AoctrND
	 PEfcWPZuhByipOzzCzHbGS4w50mMnQc8qp8lb8sAK04wFdTIkzqQr4qsqBk8NYbZU63mc
	 5rl0QoMcPo4jssrm1VzOb2jevcTb59lm/sSab9+1PRuOHczYP6xamgoCLiyJ7mP1oYr6Z
	 jMe073kiieVf4swhiEkAUnmLBkSMETj7ijToR7zT1HZM0b16eX/2YgYLH8BTgPFBw5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720635;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=KllGWmUKG18WhWPB+O+5NurY/O2a7FfZxKesmn1e+p4=;
	b=IInKQOLlVU3HnNiiRHXgHZzrZVGo4TNiLuc3Zt1hb4HdsAUgvfayYKH10/sSHhElv091
	 /70F7C4/VklLCMz74B47Q/CN5jjfTvHs5VMAMZGkvjzNlRVP/rz8rlcwwoHtrCznyxluy
	 gABsncUZASZ2pH6bzGzPSnC6XNF9QZ2s2OY3jL9jsuiEAYDsSnxPBkacQhcViVEoV0elF
	 Av1U31eXjNG1GOOjjzpLXos2t0x9jBiqdRY4S3cwuFBXiBhsu+Xt9OC9PufbYFpzjcHeA
	 DB2daWmMqv+d54S7qYjSKYrWyFkTPGqAO1Wn0hddXk8u4j/r7krHrIS5OkI2LxMg44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=oe8QY4bK;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E46606A32D;
	Tue,  8 Dec 2026 09:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E46606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=oe8QY4bK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=KllGWmUKG18WhWPB+O+5NurY/O2a7FfZxKesmn1e+p4=; b=oe8QY4bK94dP12tlLub6ISxSG6
	ru3het1lsrbuqx0VpyZaYKj9cRQQ0dmvI3KogX9qZ9Ah8t5jSGZjSEdMVFnaPviWkbujtLPqjX6l6
	r13soD7trvYF0V7YmEmO4kUXBcajYNce9Wf5qfdbJagnE5DBXc+AWexCOCCLE6gGL3uigEVN4dPKv
	n5YHbeKh8JNcv4/6PpAPDfvCBI9wRr+kw3X9knq0JJiL7xDBFp5sosc1UeOEPrKiRdQ7Ay6h94uQ2
	bhvO2kOMpXBuS4pM8OMPCLFLEZwBX/Ii3h06qgZ8tGnX7hbv5JjCf90vilOLQyoGDHToqA3oTVvJi
	LYkAfi+Q==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xar73-000BZ3-0Z;
	Tue, 08 Dec 2026 10:03:53 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xar72-0005T4-2H;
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
Subject: [PATCH 3/3] gpio: gpio-pca953x: support TI TCAL9539
Date: Tue,  8 Dec 2026 10:03:41 +0100
Message-ID: <20261208090345.1441317-4-alexander.stein@ew.tq-group.com>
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

