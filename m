Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429053;
	b=WgprDXhO0F2GsRAHl45kTacpPChfEGkLT72PohfKQ4alioSUmcuCSojwPWunGaYPmi6q
	 Kt+mJWicib3NVhjkqoq7kIZ3vb4TDXuthlXh16ZijPeHaNMUi/lBMz1S3R9GjYSyOTDwv
	 HBdkdwv8BaEDuAOY0CbKvDxr5PanlJWCF917GTQ3gQicPY4gqa4h0fNjuLbcnJLrpVMJl
	 NxMFVheIL2nwoSAkJ/wBKt/spb5iaE/ayYiqYgjixJZvyoBCfI12q83x9YIQFY45RFr96
	 juYDoX8UtO0S4yl3OFn2duEjif/mMnsTztIS9KRGDIfoC9p/jJew3iFIwZ6E1Au5bjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429053;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OAODCYRp86QGpWVp5tjM59hUTHS/ZDhn1Mjyhx98DkE=;
	b=vA7AqkoZ/ATltRF5MwUadE549aqV9jh2aV8dO95agF1nfF8shSEoEPxv/gnRNtJPwrXX
	 4gngNPFVOcd0qfOCslEZWAIhwCoDM2DAJU+CogYqwuyXlB0P7EaOncKgv80FRLk4lbZ9r
	 WVP64EKK8/+0tIL+ayIbOcwmqVWO+WlZfY8q2BHIdxzj8v/aLkdGdCIZCQ4iPJgHdtQIG
	 XhXlC97puJPFke2VxhnWVTJXHXxQYejKExTwVrmO1I5nLy40FLpiJjpbw/czfwqauYzQ5
	 z6NoCFRWhoGw6xX+n3hOgTERIg4Fe/teYspEUD2LgTi2M0ll2WI1JELUuZMHMA8jMkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=IwkgwPWF;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DAC606A326
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 13:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31DAC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=IwkgwPWF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429051; x=1797688251;
	bh=OAODCYRp86QGpWVp5tjM59hUTHS/ZDhn1Mjyhx98DkE=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=IwkgwPWFaBqspMT45BrySLrfIns3yN9PS8A9tX9Q1NZpl1lrCZiN9Tow5j4G1NXAo
	 xZaJhVp/xUpcxffHABPBcIYy4P7AuF+jm0tJpq+/xV0V7IsuwUIkdD9GpclSGTF4KC
	 4pWHJmZag50EXWUMRuRP7V2cGVNwywkE9uc86cI84GdWhJNBoL+w6RiT45jy9c2c6T
	 zYkxVxdSA4YP0/KmgFNJHsyCs4Q+T78+7soHkuQ9I9/70Z85L78l2XEoGvdvaeon9i
	 LXb2iToysY04i2FL20kX2HPomUyIPmMixdV7iPC3RL/OnqZMqYUGSP6JCTO5zYlPGH
	 j1JV/PD26WCvA==
Date: Wed, 16 Dec 2026 13:50:46 +0000
To: Viresh Kumar <vireshk@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Linus Walleij <linusw@kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "soc@lists.linux.dev" <soc@lists.linux.dev>, "linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>
Subject: [PATCH] pinctrl: spear: Unprepare PLGPIO clock on IRQ allocation failure
Message-ID: <a4Bb3WfUsCMfqR0P7elZci3TMEvFeeFPUo5xFha2LM4b_MiL3aNqQSl7ukf4wxUQEpS3l6mjNJYTKhcarvasRfLai_jBwTZ3rwyPgnrW55c=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: d98849c051b9c0b973a1167b05edabe10d510141
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

plgpio_probe() prepares the controller clock before setting up its GPIO
IRQ parent. If allocating the parent IRQ array fails, the direct
-ENOMEM return bypasses the existing unprepare_clk cleanup label.

Set the error code and use that cleanup path so the clock prepare and
unprepare calls remain balanced.

An x86_64 QEMU KUnit test forced this allocation failure in the real
probe function. The test clock prepare count was one before the change
and zero after it.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpioc=
hip")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/pinctrl/spear/pinctrl-plgpio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/spear=
/pinctrl-plgpio.c
index b5fc76e114be2506144d0f70e034dffa8807456d..fa33fecc7a813c5f848fb913fe0=
2bd49d6fa8f51 100644
--- a/drivers/pinctrl/spear/pinctrl-plgpio.c
+++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
@@ -602,8 +602,10 @@ static int plgpio_probe(struct platform_device *pdev)
 =09=09girq->parent_handler =3D plgpio_irq_handler;
 =09=09girq->num_parents =3D 1;
 =09=09girq->parents =3D devm_kzalloc_objs(&pdev->dev, *girq->parents, 1);
-=09=09if (!girq->parents)
-=09=09=09return -ENOMEM;
+=09=09if (!girq->parents) {
+=09=09=09ret =3D -ENOMEM;
+=09=09=09goto unprepare_clk;
+=09=09}
 =09=09girq->parents[0] =3D irq;
 =09=09girq->default_type =3D IRQ_TYPE_NONE;
 =09=09girq->handler =3D handle_simple_irq;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


