Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560232;
	b=w+lIwSLb64GUe8AbPhxOGnDe3ltYFHqLnSyMLNKIx2fc54vJMrcwmErPCZ/AU7oAb6sQ
	 8uwWAh4mk3hZmcHp6TDmu0gwsmIIh2GJBcuS63F+m+7DMWfZ22lu8R6BXmYEo/3LgTPlG
	 r2m2v74vZpWNEg0ZPVctb1x42Ky7zzVDIQPVvbBgIePztDae4XOQUii07h6UGgwgnNjKZ
	 9q5hR8mnQXBORyRH4dzxsfqCYMq/k3cTSifMmxA2PZ52QAJeefCefX16oWwcnUiUifFh7
	 GB7ai16+hB1Zj+vQIMqX6A75MlxtZgPHnhnOPSvjAAgR87gH2WYiG67NJfet3Fh6vqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560232;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=FtrQJi0mNBJI8b3ULGpaisXnIdLaIiiH35OjqR/1I6g=;
	b=QciKbpAfseKH4XdWNTNRVGOs9KumSGjbwiFj1c211HIVVlWKKQBB8SWPGGGUyOiFOu82
	 xUooMvnFqh3F+oGKexB4Tf+w+BpyvP/cqdm/qASbZwaJOD8imzIp/ikXbJFK8LIsuBd1x
	 iohE82vB5lFwR3OUw/TuEKMVM70QLYMWq/gnwbvR6HbO3+eKm3M247/Q2LufjWEKVSTB2
	 UHGqbCrjo3P9zHPXsAc2hUg6bFffmj4NV8Ys0gRpybvIWC1I72tF6H/7KWUdwCuoTDSKf
	 HRspVVBNJ6CzB/I4ZRjwJEMV3dLW2t86md85PD33z2kV7WKh9dmam8CrnuuDgHMAdfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YZ51cdjp;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4B3606A31F
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 16:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE4B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YZ51cdjp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BC9DF1A1C9C
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 16:03:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9155860772;
	Tue, 29 Dec 2026 16:03:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3C4DB11550051;
	Tue, 29 Dec 2026 17:03:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798560224; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=FtrQJi0mNBJI8b3ULGpaisXnIdLaIiiH35OjqR/1I6g=;
	b=YZ51cdjpF5/yqr0WigdeYXoNEeI6istLEh8CX296+YrEqm+olemoMKi/liDxQ7nYtQe9YW
	EVWfoqxyVXypgUvsQPfvh9WeX3Rqu0VPZ4TIjKfzPzTA5ZzuRMWWx+E9rvAQieY2q98zmI
	ZLT+GvFcPK9bUiXObqsiJRTjEbFT5ItW0FiF7JlgDaVWFDg1rqmMuwL7/2z0Wv4J9WD/i/
	eOh8x3PMYnEo2NFOZhBrOKzxSGSG6nJK8aBUWKjeGW6IxRHzQzyMNwvsigYjpoJyH7Vu8T
	K3BQ+e3VYyLnlVM5SaL0HC+tFNuwBi5wS1jriCOEMpluoex9yocPqKpgev8kzw==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Tue, 29 Dec 2026 17:03:25 +0100
Subject: [PATCH] gpio: f7188x: simplify platform device registration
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
Message-Id: <20261229-gpio-f7188x-better-helper-v1-1-d200639c4dab@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMBCE4Vche3YTW0MtvorhYMsU1hho2mpIC
 O9O1dPkO8y/UUYSZLo1GyV8JMsyV6hTQ356zCNYhmrSZ22U1h2PURYOV2Xtyg6lIPGEV6wzhPb
 SGeOs8Y7qPyYEWX/te/93frsnfPkGad8PthuoEH0AAAA=
X-Change-ID: 20261229-gpio-f7188x-better-helper-df53966b86cb
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Paul Louvel <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798560222; l=2377;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=sh+VpIFLOlIlG/WIlUczwsr1NhPfkJRk6UH6jtAT2oo=;
 b=K3J8TPMO66WHvtl+GMFAuXzcwYx2UMV7puZxaR3Vo+r4uMjFNurIR2jb4l4z943t+i3t88n1t
 z5rYO0bf9vnDPX96dpOTaTCxYfsQ+5gwhJOVF0T8T8wpwTRot0ktGY4
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

The driver performs manual platform device allocation, platform data
copying, and registration in a private helper, duplicating what
platform_device_register_data() already does.

Use platform_device_register_data() and keep registration error handling
in f7188x_gpio_init().

Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
---
 drivers/gpio/gpio-f7188x.c | 44 +++++++++-----------------------------------
 1 file changed, 9 insertions(+), 35 deletions(-)

diff --git a/drivers/gpio/gpio-f7188x.c b/drivers/gpio/gpio-f7188x.c
index 8f0abec67943..096674e684de 100644
--- a/drivers/gpio/gpio-f7188x.c
+++ b/drivers/gpio/gpio-f7188x.c
@@ -678,36 +678,6 @@ static int __init f7188x_find(int addr, struct f7188x_sio *sio)
 
 static struct platform_device *f7188x_gpio_pdev;
 
-static int __init
-f7188x_gpio_device_add(const struct f7188x_sio *sio)
-{
-	int err;
-
-	f7188x_gpio_pdev = platform_device_alloc(DRVNAME, -1);
-	if (!f7188x_gpio_pdev)
-		return -ENOMEM;
-
-	err = platform_device_add_data(f7188x_gpio_pdev,
-				       sio, sizeof(*sio));
-	if (err) {
-		pr_err("Platform data allocation failed\n");
-		goto err;
-	}
-
-	err = platform_device_add(f7188x_gpio_pdev);
-	if (err) {
-		pr_err("Device addition failed\n");
-		goto err;
-	}
-
-	return 0;
-
-err:
-	platform_device_put(f7188x_gpio_pdev);
-
-	return err;
-}
-
 /*
  * Try to match a supported Fintek device by reading the (hard-wired)
  * configuration I/O ports. If available, then register both the platform
@@ -731,13 +701,17 @@ static int __init f7188x_gpio_init(void)
 		return -ENODEV;
 
 	err = platform_driver_register(&f7188x_gpio_driver);
-	if (!err) {
-		err = f7188x_gpio_device_add(&sio);
-		if (err)
-			platform_driver_unregister(&f7188x_gpio_driver);
+	if (err)
+		return err;
+
+	f7188x_gpio_pdev = platform_device_register_data(
+		NULL, DRVNAME, PLATFORM_DEVID_NONE, &sio, sizeof(sio));
+	if (IS_ERR(f7188x_gpio_pdev)) {
+		platform_driver_unregister(&f7188x_gpio_driver);
+		return PTR_ERR(f7188x_gpio_pdev);
 	}
 
-	return err;
+	return 0;
 }
 subsys_initcall(f7188x_gpio_init);
 

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261229-gpio-f7188x-better-helper-df53966b86cb

Best regards,
--  
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

