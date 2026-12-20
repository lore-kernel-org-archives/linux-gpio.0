Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763610;
	b=XOyj9qqSQ6ssBvPwOwrYwstrD/aDe16iJyzRrN0QDAKur1dYbsTrL4cBROrfSzG06F8g
	 2ZbdAtEUt9Dq2uBYFk61scGAX7kaeKk5/GbgEAAzC3Z4o6/U6mvb0dGK63Vj9mJyZ44wt
	 dTLx2uHPVreQI6dzxahv1FcPJba5pSW9FTlWKpWEvQsRgsOJah/DiDfsNNf3CUwVpNl1d
	 +KuL1AOlBPLFVMxI2j0CKIhPKMdMqQNWlTf49/4t9JXbzsk0HID9flKC62GxV+JoXejL6
	 goHo7PHWa/K6gIwL9C2DfjhvXsjCIglqMN7S4L+6Lr5O5HkJV3MJDONHbLYfRQgp0/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KX1C2pKfcfgYOh7ES5ai3oruS7HEBC+AuWRENTbqLwM=;
	b=1awAnK57QvR6QC9zMNUwsv6uEv/1b/bVWaTzxf9oAybrPbtU+T5omWt+lSMODLMmkZ9B
	 qz3YKNd+i8Ixtfl0KZerlxhLijPAPQ2fZuHQhuFOgX8+S627cwLBbEKbnK8lGVD85r+D2
	 NgElpMOmPHuKHhPjMIlVK1M2i8GD7EkKuGdIaCVueFWzh3ZJ6B69kp/SFl8mded6pJc87
	 shih1KUa5gwehLiseSrsWyuEixAFK94oq6kKASELdlLBOMMO7GVq1pkDgz/typymHCJqS
	 nEB/+SADc4Dna2j6QO8HIv9TCuApDA8Yk6bXOzHGsBxAITU/a+x7AmT4HLTg6OpOZgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yyqgaGmO;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7600606A325
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 10:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7600606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yyqgaGmO
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f242854902so937391b3a.1
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 02:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797763609; x=1798368409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KX1C2pKfcfgYOh7ES5ai3oruS7HEBC+AuWRENTbqLwM=;
        b=yyqgaGmORyywWLi4RffAqO5h5UTTTP4bgmZVCzOhbbRamgejXuFO+zG2KtRCDqBiJL
         RWwNZM8EDvCgjGTY8iV6DtTn62CmeQx+/x0yLfkFzPZSoN83dNx3x3XWGqRjBi3zu3Pm
         Sy1o78hNWdmnZN50sM5v8PpNIJRS/ey0EQW1HNLza1R9MlAj8EJF7gUrtcQfwuNu70+x
         /GPV627giB4TOw9P/q/2soXyL58vb1JwcAGlP+4vwOkwDmrKp4BT0FyPk6ro4a9tHOpz
         GtDdTDaJWuaxemk1kGeezbSEShkm3VdAZzu5zadsfd2QfB1tVQsWx0uMs0sDIgNYq+18
         jozw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797763609; x=1798368409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KX1C2pKfcfgYOh7ES5ai3oruS7HEBC+AuWRENTbqLwM=;
        b=UkwPy1Kw+uvih9XbQCXxhGcLAupKORTmSHuzDinhJXZMeWJIH7ME8qcbQUGtLoLdNp
         eRdzjSn/W8qWfbpUce/Ujhi1zqL6gWlRmpRgOgre/ypF5q6GkIlMDy2vEPgtSKsciIzB
         4pS8wV1v4Mg4Sw4+L4FUM7QVcagGHC8maH0wa7M8LnRkxHfQRccMeuaiGS2QIM7dUyBq
         imdQoG5U4dlzrg5M4krmtDZ7yXB25ovaaLeOtGEy1uoGL6eGsPNTqsqxBvqdwrqEa2rN
         qQyokWWvBWd3eVk0st6chizi4c8k5vxlQX5bxCtbyFxuUPdwGn0gH8ZHGDpq69RJ/bdo
         8P4Q==
X-Forwarded-Encrypted: i=1; AL+hErH7WvOodu5WhUeLi0KZFW5aO1H1lTH2nTYA+6FLpmDhtXESzt1ehWM0AKNS3B97rwYFp4p6q5IZkCzv@vger.kernel.org
X-Gm-Message-State: AB4q+uGOyoGCuotfrL08kbRqrmLlfl27hkTO2uFE74XXTP2FQtvAVmFU
	OVsv2ENw56yRu84gfoqWN/+c8BjlU7u+x6g96zI69dcGp3q7MIGOuYs9Q8ScZdHjOYw=
X-Gm-Gg: AZFdTZcR4vrnDA3LPCLALIKNQ4ekM5lTCyhLyyXcI0NfBcVJWVv5lfI0kw3SXECPJ2W
	+jkpLa//9LqB209vxdxhfvqGCOsu7DLLOikOC9FAX03lSCdf6tXpV/kk89s+elV0hzrP/A72Z8Z
	rQB3l/LIbM8XSMmrvNI85TXTWBEK7KoXf2g+jib46oJAyqURXGCz15yZpFZvktPZP2dECwYtsmQ
	gwKA75nDgKzQ+lBDcGpgDw4pS8G4+wu6rK+9Tq56atiRqBCByvmZ5iR9IcgPXaikLzZEbrLE3nR
	lvAU/XGd+5HOEpyLzEaucIGGhrRhpXoisLGSWO1nHVEBepAerOODpJ6+NaFJ4MdDlDr64OXEfJR
	xqJmKUW/0ol4MO1k6owdoIKzvJ/RW7agbl4vrev+4QzlzA2d/NsF1+33hs6JXiYP/tts/zmt9ag
	87ZWeDbywgFXuiu1b8Hwty+OHPe9rc4Tus5acvidod85aGE2mtcEdgXpWpUuBH6qiJI30KeZCdH
	vM1nshVthev5za7vdxwkoGvA26RPM66xjc3Oc5735xkuLd+cghzUSUNgdvM6+G0xC7RbNGG1JQj
	GV7Kz9yvaetzVgW6w0YuSBPnygOtHoIdblLpYCiUo+Rln1W3pNyNfS1sgH37tZ9AUDvSsP27AU2
	BBMfZnfZ+AR0I2YSwq5nvH/SnDcLxk8TGV64=
X-Received: by 2002:a17:90b:39b0:b0:3b9:ba83:1545 with SMTP id 98e67ed59e1d1-3b9ba831b22mr2768948a91.22.1797763609198;
        Sun, 20 Dec 2026 02:46:49 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bad5sm2897962b3a.33.2026.12.20.02.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:46:48 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: npcm7xx: clear pending GPIO events during init
Date: Sun, 20 Dec 2026 10:46:47 +0000
Message-ID: <20261220104647.883975-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

A GPIO bank may retain pending event status and event enables across
warm resets or when the bootloader does not clear the GPIO event
registers. If probe leaves that state in place, the chained IRQ
handler can see spurious events as soon as the irqchip is registered.

Mirror commit cd39cce4cfd4 ("pinctrl: npcm8xx: clear pending GPIO
events during init") by disabling event generation and clearing EVST
for each NPCM7xx GPIO bank before registering it with gpiolib so the
driver starts from a known state.

Fixes: 3b588e43ee5c ("pinctrl: nuvoton: add NPCM7xx pinctrl and GPIO driver")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c b/drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c
index c5bdc8faa865c..15d6606afe732 100644
--- a/drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c
+++ b/drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c
@@ -1860,6 +1860,10 @@ static int npcm7xx_gpio_of(struct npcm7xx_pinctrl *pctrl)
 			dev_err(dev, "No IRQ for GPIO bank %u\n", id);
 			return -EINVAL;
 		}
+
+		iowrite32(0, pctrl->gpio_bank[id].base + NPCM7XX_GP_N_EVEN);
+		iowrite32(0xffffffff, pctrl->gpio_bank[id].base + NPCM7XX_GP_N_EVST);
+
 		pctrl->gpio_bank[id].irq = ret;
 		pctrl->gpio_bank[id].irqbase = id * NPCM7XX_GPIO_PER_BANK;
 		pctrl->gpio_bank[id].pinctrl_id = args.args[0];
-- 
2.98.0.rc2.307.g244b56dba8-goog

