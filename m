Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216947;
	b=J6a7mvpC9iIgWcdgiCME/D6MY5boDtuO1yij9UZ1e/zBnUTWVi8cBtZTkNZSOiDSCIOK
	 tcrxmzw2F9u2yMbnR93bC+9lMXoXkDoT7hIEPVbJT4T+gWrfYDnit2o3JtS99nxMVPhra
	 k03Vm2BgjRi00UIy3myeA/G8rpaNC71yRjp14YcdsElAiRM3PVEayatNZbCHbFj7vVakc
	 eNVf5QiEs9SQVdVmRS5XbzM87gnB2w3bBHNKE7AQ9uWxC/yjIFLK+F4VKzlYAWAAvbMwa
	 e0ktbp94YgGi2+lE8hAMCQXQlX+jFhhXu3mTwa4/wSYP86Sp+1R0LNddV4NZvFfS1aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DN+zyf/OKbFJJhbohiiGhkpCqXepOO6CMF3UTWvyqV4=;
	b=fa+u4vnPJpfjw2GHXEh799fg03m0Y/wkkxNsrjQih8Y2ke/rx0vf6oXqptMRmrQFo5xv
	 Wu0UGKM6xyKV25oCEreKXXpFFI3+Ki1JLKO87uMLj1nW0Wy+/UKpxfUpX5k4T02PbFxpm
	 yFUknHRQj7P0i1umLw3umvgaOmeMo9D2tFi723hJwiyGhM0IT/O/72+oCpIDDRGQFHEfC
	 u/InV+GO5hwCNcBB8SiU/dNFE6gSqvPznoYb86UD+WzgTQhl2pddHX92Thyd5k3keO+Ef
	 LFXPrrkIO04qCTl2tI13yzdU56fELe4SsJD2jCSND4U86Z/3uGc7RvZQAoehRL6m8yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEBAiXkt;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1001B606A31A
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 13:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1001B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEBAiXkt
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04fab527eso97423325ad.0
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 05:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216946; x=1796821746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DN+zyf/OKbFJJhbohiiGhkpCqXepOO6CMF3UTWvyqV4=;
        b=hEBAiXktMXD3ESqJfTB0Xu2a2V7ZC9yVDbLBtSybs+RrszmC+AVjrgNh96X9a98AN3
         04lLrsJd3SRfbcXgSp0V6t5Q3rFzlHFoLOqKw6QlcBLaxPBQbjhHRHGU2CwUZuSjZ8E5
         nXy8ArK4ASyVhPgva2gTjlaqtWmyjDOe7CtdQeog2+LlLepVhspzxO4wW2zlYilLDSc4
         5ZUwXsRbaKDyXdZXA0kbe6bK6471lXzRslkrv7m2WptsjJBLT2PUs2o7FJT0JQcNWODI
         1iaSo2Ps/ZfoUV9BiK4/EuP9DZDrIa7nqPzumsdrkJDdtkue4JyoZpV4MTjJA+7vMFPu
         BexQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216946; x=1796821746;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DN+zyf/OKbFJJhbohiiGhkpCqXepOO6CMF3UTWvyqV4=;
        b=jHOKpEEoPLELTs/I2jOqz7aDaQv6ErJP6PBHSSdUFefJdD60/psu1SSdGUUclkM5Y+
         VOFN1l9xTDx/2PH6B8KVnQWjKZaSrUvfjFhGg2xC5ZAMAk2eFSE2L4gmmZIEzmtwZC4I
         3f2gzBnMe/8Oy0TllIDzebxlJaZYwpNahmGsQrcAAh9OAGBrEqNHr1dW0J8egIjuq2mO
         3IZ4pb583Xkbg5rrwCJo2lLoUsJhJgAa6jL14N6+yyJiKCobeq4uJJ+eG7m7OzM8dvuz
         Hn4O4jtIJYzh8oFth+m6JZ+HxYtlWKMI5Ody5lQsJFRTpxOp42jt6IK7xpVtpCO8ywMi
         ftxw==
X-Forwarded-Encrypted: i=1; AL+hErEDDUZ72M3LrLH9O7mgilSHS+sJVDSx5a23sRfX+r1wTI4K7is7sMyrGbSaUypW1LMtffWsCdgy3UNz@vger.kernel.org
X-Gm-Message-State: APuU4Z+5K/N5v9uoNqm38AX50GPdirKv2YeRgcmv9yX8zrGqNFtrAjTQ
	yaqRm8eg9F8B0UJitLODnd1JvWRGF1UZfU9MvhE83VjyxbpNlJdbrcW8
X-Gm-Gg: AZFdTZdHTzbW8mHA6uMxTGCu/zh1euHpsSJoqTnO25QZKtVIWtJx7082fq69oNbLLxf
	c2ZwpOUdR/VXhgcPJ2YhnG6ioINU59CgpQPyiadXhHJ7ZMfkhSkWbVqqhAlCxwSF9kJHQNzFD8d
	Ld7EegG1wt1LR7aCjNfyL9/sv9USoBY3M4lk5kldL0JrH+C1pMYFub+PcJwp4EO8VEnpLK6CTXV
	J2M1fsSEJZNkINDRRMMKeAivJvxzmGXm6xGATgCniZo9iY8NVTMhrMy4nc8YRS1ioFAQgCANJ8Z
	5u1w/p119V5ohTBJIdiFtgejnCHC9eU9C3pJ6vnZksXYAw10eFYnn81wZO6Q0ZKQzlTCvQj6Z9R
	9lntdIEF6Qma1ng4cGe16AdtthnmXowY+29gKFMvbXd3ZOlNuD7me8dFh/SfbMiT4dk5XYOPTwv
	YjPQ31AN+dxbmnkH/rqJKIMuBCPdwdnSY7XIz8szez1vnP68PUeyNK2fGAp4GyUb752LWhpJuKN
	77c1ay0p50NkAu85gPZ6QqdvkuKC3ublL4MO1uKNIcjyDKWUsuE20lTDC35uy3QFDIDRaF+Ztm4
	3CQ/gmacETD5VGBvoWWO5lGjvagi0bsNsIhbHfNakwhEliFXaDem
X-Received: by 2002:a17:903:b4f:b0:2ed:3c61:bb83 with SMTP id d9443c01a7336-2f03f1cee2amr448935045ad.16.1796216946238;
        Wed, 02 Dec 2026 05:09:06 -0800 (PST)
Received: from localhost.localdomain ([103.214.60.171])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84364sm204988585ad.5.2026.12.02.05.09.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:09:05 -0800 (PST)
From: Vikrant Yadav <vikrantyadav4802@gmail.com>
To: lorenzo@kernel.org,
	john@phrozen.org,
	linusw@kernel.org
Cc: angelogioacchino.delregno@collabora.com,
	benjamin.larsson@genexis.eu,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	Vikrant Yadav <vikrantyadav4802@gmail.com>
Subject: [PATCH v2] pinctrl: airoha: fix parent IRQ vs gpiochip registration order
Date: Wed,  2 Dec 2026 18:38:45 +0530
Message-Id: <20261202130845.30868-1-vikrantyadav4802@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The parent IRQ is requested before devm_gpiochip_add_data(), so the
handler is live while the gpiochip and its IRQ domain do not exist.

On unbind, devm releases resources in reverse order: gpiochip_remove()
runs first and frees the IRQ domain, while the shared parent IRQ is
still registered. gpiolib does not clear gc->irq.domain, so a late
interrupt makes generic_handle_domain_irq() use a stale pointer.

On probe, the handler can run before the gpiochip is added, while
gc->irq.domain is still NULL.

Register the gpiochip first and request the parent IRQ afterwards.
The IRQ is then requested only once the domain exists, and freed
before the domain is removed.

Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>
Reviewed-by: John Crispin <john@phrozen.org>
---
Changes in v2:
- Fix description: domain pointer is stale (not NULL) after
  gpiochip_remove(); NULL case is on probe side (John Crispin)
- Collect Reviewed-by from John Crispin

Link to v1: https://lore.kernel.org/linux-gpio/20261201145624.30092-1-vikrantyadav4802@gmail.com/

 drivers/pinctrl/airoha/pinctrl-airoha.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/airoha/pinctrl-airoha.c b/drivers/pinctrl/airoha/pinctrl-airoha.c
index 32d4af044ae1..4a0d31a6e08c 100644
--- a/drivers/pinctrl/airoha/pinctrl-airoha.c
+++ b/drivers/pinctrl/airoha/pinctrl-airoha.c
@@ -390,12 +390,17 @@ static int airoha_pinctrl_add_gpiochip(struct airoha_pinctrl *pinctrl,
 	if (irq < 0)
 		return irq;
 
-	err = devm_request_irq(dev, irq, airoha_irq_handler, IRQF_SHARED,
-				dev_name(dev), pinctrl);
+	/*
+	 * Register the gpiochip (and thus the IRQ domain) before requesting
+	 * the parent IRQ. devm unwinds in reverse order, so free_irq() runs
+	 * before gpiochip_remove() and the handler never sees a missing domain.
+	 */
+	err = devm_gpiochip_add_data(dev, gc, pinctrl);
 	if (err)
 		return err;
 
-	return devm_gpiochip_add_data(dev, gc, pinctrl);
+	return devm_request_irq(dev, irq, airoha_irq_handler, IRQF_SHARED,
+				dev_name(dev), pinctrl);
 }
 
 /* pinmux callbacks */
-- 
2.34.1

