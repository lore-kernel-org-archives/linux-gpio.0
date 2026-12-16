Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429333;
	b=2C5r9Z8UQVMZWC6KO12cWPUbONauGUfb/407bQuQvrUnaJI6Pcxf8aA2TDJxkf8HTwr+
	 DOToPUKQzjncI5x3GhXNL3bza9QrQRqZerAx3lwB0VqR4ijBozUlBzCSKvdACd1PsMtvi
	 0BhfCV4os8JjvcOPPh4wbNaR4g/gEpkol4BCViJsCf2c6Lza/jzqaEEqIiuDZF+YxEtW/
	 Yl/UOwzebxphu32P+4YbjSR41KahD0X4YsudB7cOzmU+T5exYr/sJGeeuTA+qJ1T6dmU5
	 A1SBBu7ymfE8IdOONPzPc1JkwKJhQruZehWD9RLoaSZaRiIwx4Vo1IsaM269Xo8Ugxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429333;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=p7wARQGPmKkq4bF4ZIKXETbW6Alut2s3QuWOVIwf3mY=;
	b=jCap7kShd0xS7VxAHxq3+10NlGp7Ef4p5Vthv76byUe7+UTHW7DhCDO8g/lsfVzo4kFt
	 Ebs4ioKs3pwvZIBBbD961O2Yr1ESHj6dA7KRfa5ExGLXbq8m+5y9Q5DpAP5uzDu/J0q6q
	 R/1FofDRtKXZVtM0qg9flPwrI9Bl9xYAPCYsUB1HOiDdEMLaWj3lOQmyBW9/hMCdbCFdb
	 CN50LX4PmeU23wisTBxVCMJN0jdDGdk3k3Mkrm+SxFN7rPuZ1XhV8zmFqCetYbhbFL4J1
	 boJkBR1yur7ObDV9dxrU4YVgzd1VRDMcFHDAv5pWrXq+fIxlpjNPTNUtRDJONkjUQ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=u3jfbdbsmrdudpbod6pbyvqcqy.protonmail2 header.b="BBUM/J5r";
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B10C606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 13:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B10C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=u3jfbdbsmrdudpbod6pbyvqcqy.protonmail2 header.b=BBUM/J5r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=u3jfbdbsmrdudpbod6pbyvqcqy.protonmail2; t=1797429331;
	x=1797688531; bh=p7wARQGPmKkq4bF4ZIKXETbW6Alut2s3QuWOVIwf3mY=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=BBUM/J5rie9Lc5lsVv3xAlA8Vol07Hmc6F0LLnVnCwvlGe4OdAL+U2VHcKI8QbjVR
	 kpIc51j9+UvSlvEylXVVmzP7DhZr+n4eyVFPznDpMsQz6ux6Tp/3cAWUN2Rl6/WAc/
	 i8j8m/pSSm1XgolDqX5W3bWdixP7US3FX3/6TJbK79/691q1ym6VpHdBF4QezRclFx
	 4UK2O76Z3fPj4O4AEgzjLoWlBG5s4j06NLq49wApfvy4uXUzXme+RSfSr1hbopEXFw
	 r3lfV62zTnu8QjYARnHIeTYuBZuLTVif1Mq/fSU/CRRjMGOBOQ/npTKhVizKyr3XEX
	 LMUcJZRKpLztg==
Date: Wed, 16 Dec 2026 13:45:22 +0000
To: Linus Walleij <linusw@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: "linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH] pinctrl: pistachio: release bank nodes when GPIO registration fails
Message-ID: <eQqVDhNKWHprcNylXNkN5ZXJT5dCwMfiQlewDgB6gYJjBkAuQjZH-TiTOYU8PbTsmsBUSaEFcmRZo1HGZ0c2L4nRBtThr05IZh1nBGQAvcs=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 7ec8b0b93e11f6c42f4f802e32168d85379930f8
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

device_get_named_child_node() gives each GPIO bank an owned firmware
node reference. The early validation errors release it, but failures
after assigning it to gpio_chip.fwnode leave the current bank's
reference behind. Error unwinding also removes earlier GPIO chips
without releasing their bank references.

Route all errors after acquiring a child through one put, and release
the earlier banks' references after removing their GPIO chips. A
KUnit reproducer makes gpiochip_add_data() reject a zero-line bank:
the child node reference count rises from 3 to 4 before this change
and stays at 3 afterward.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 1074e1d23a5c ("pinctrl: pistachio: Switch to use fwnode instead of")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/pinctrl/pinctrl-pistachio.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-pistachio.c b/drivers/pinctrl/pinctrl-=
pistachio.c
index e2f30b48beb54e6f6e0202e20a7926016f650286..a69abbdbef41d28d27438f06305=
ef6f70491c4db 100644
--- a/drivers/pinctrl/pinctrl-pistachio.c
+++ b/drivers/pinctrl/pinctrl-pistachio.c
@@ -1367,12 +1367,12 @@ static const struct irq_chip pistachio_gpio_irq_chi=
p =3D {
 static int pistachio_gpio_register(struct pistachio_pinctrl *pctl)
 {
 =09struct pistachio_gpio_bank *bank;
+=09struct fwnode_handle *child;
 =09unsigned int i;
 =09int irq, ret =3D 0;
=20
 =09for (i =3D 0; i < pctl->nbanks; i++) {
 =09=09char child_name[sizeof("gpioXX")];
-=09=09struct fwnode_handle *child;
 =09=09struct gpio_irq_chip *girq;
=20
 =09=09snprintf(child_name, sizeof(child_name), "gpio%d", i);
@@ -1384,18 +1384,16 @@ static int pistachio_gpio_register(struct pistachio=
_pinctrl *pctl)
 =09=09}
=20
 =09=09if (!fwnode_property_present(child, "gpio-controller")) {
-=09=09=09fwnode_handle_put(child);
 =09=09=09dev_err(pctl->dev,
 =09=09=09=09"No gpio-controller property for bank %u\n", i);
 =09=09=09ret =3D -ENODEV;
-=09=09=09goto err;
+=09=09=09goto err_put_child;
 =09=09}
=20
 =09=09ret =3D fwnode_irq_get(child, 0);
 =09=09if (ret < 0) {
-=09=09=09fwnode_handle_put(child);
 =09=09=09dev_err(pctl->dev, "Failed to retrieve IRQ for bank %u\n", i);
-=09=09=09goto err;
+=09=09=09goto err_put_child;
 =09=09}
 =09=09irq =3D ret;
=20
@@ -1413,7 +1411,7 @@ static int pistachio_gpio_register(struct pistachio_p=
inctrl *pctl)
 =09=09girq->parents =3D devm_kzalloc_objs(pctl->dev, *girq->parents, 1);
 =09=09if (!girq->parents) {
 =09=09=09ret =3D -ENOMEM;
-=09=09=09goto err;
+=09=09=09goto err_put_child;
 =09=09}
 =09=09girq->parents[0] =3D irq;
 =09=09girq->default_type =3D IRQ_TYPE_NONE;
@@ -1423,7 +1421,7 @@ static int pistachio_gpio_register(struct pistachio_p=
inctrl *pctl)
 =09=09if (ret < 0) {
 =09=09=09dev_err(pctl->dev, "Failed to add GPIO chip %u: %d\n",
 =09=09=09=09i, ret);
-=09=09=09goto err;
+=09=09=09goto err_put_child;
 =09=09}
=20
 =09=09ret =3D gpiochip_add_pin_range(&bank->gpio_chip,
@@ -1433,15 +1431,18 @@ static int pistachio_gpio_register(struct pistachio=
_pinctrl *pctl)
 =09=09=09dev_err(pctl->dev, "Failed to add GPIO range %u: %d\n",
 =09=09=09=09i, ret);
 =09=09=09gpiochip_remove(&bank->gpio_chip);
-=09=09=09goto err;
+=09=09=09goto err_put_child;
 =09=09}
 =09}
=20
 =09return 0;
+err_put_child:
+=09fwnode_handle_put(child);
 err:
 =09for (; i > 0; i--) {
 =09=09bank =3D &pctl->gpio_banks[i - 1];
 =09=09gpiochip_remove(&bank->gpio_chip);
+=09=09fwnode_handle_put(bank->gpio_chip.fwnode);
 =09}
 =09return ret;
 }

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
--=20
2.54.0 (Apple Git-157)


