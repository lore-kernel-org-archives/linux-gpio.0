Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112491;
	b=UxpUhPfuPmwymR4YlmDhBolyT8lcyUTz3Qd+U0a1Pv6VAglzd0dc9xnobpD/U8+UjXRh
	 JEyco5KRvuCjvfpieR9yCgbLrsRa2BvYsqL+Okg9OwU+aezT83TL2USCwLQjlf2YUP/X/
	 5rymyfYTuxDwhdp3J7uSpDm3KEgpgqp2m2ZJo4ilRhVLI+u3mocsQs9nPqoFicxGSNfoE
	 t7bs6poc1iyi2xSo9Y2BhjXip7gBNL6NtmmZ1C6x1cUCFFeNQGsij4Afg0beW5kMZu6Ng
	 KT9R5tkXbV4P3BCwdwehkBw3gN1i9iOeQH2fo60HFV3+GsYPRQLNRNO66MsMM7jKTMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
	b=fYtFugxBDLPfHj2xpZc95d04sJS2G3EeVzrDxdFNe+p1TSdgqn/q84Uxuov1a8mB2OjH
	 TBdm6/rc+k8jzAd/iR6P3sMd6XhISEepWYymgZIfYIARBQ0G9CGy8XnGa0zpR1C+WNFHR
	 XHlnsQfx1B31zVbrHxs0AyAPkp2b5tBdC1urg3JGHJRKQ2GeUddqpvaPDxIF4221RDBZG
	 n/oXe9ZXFTNboQPKYBhhoucARDMyZlYQqOw/Oub31/WKgDrxw8olxW/vIw5RirOa+HU+W
	 FiUKHYlIkzxJMg729GPEZIv6yLyTbnzPbOi/v96si9WPVJ64zkGfd2muQK4wMe2EsAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfdgjzbX;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC931606A31F
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 11:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC931606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfdgjzbX
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1454585a12.2
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 03:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112490; x=1798717290; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
        b=HfdgjzbXGkkn6Vd+4CiZyaALgyAHApI6MQFMw9Ky/sMSsyho3isxJvgYdY7kyPPiya
         5P3j5IwBlm5pq4dWK9VFY19SzyA9GcrJWFfonQe6PbqwSNzFJYlJ7PLEaaOLp/vguaee
         nGhdvX07Rh35rNw7yEiilD2PlwK4gTa2rsXJ/Sur5k/vbiah0YWtQ9DLTqoCUs2+rxkT
         4jRvk5ZkHI5EE4G50wZGtBMqFa0croEaZ+vT6H8Z/5/UxH+iBYbajxX2rG5BRFS+FM/H
         dtJOLx36wSok/WmxJUHRQ49/kFHejxZPjE6nlBoZHimRuvmLuSNq/V0F0vlg76GQJRCo
         ksow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112490; x=1798717290;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
        b=UbN+o0QMCCXAkNPjpXk+jD25K2Z0FSbGaPr/kTq5EyBH5akYk/ld1MidrL/LBjnlmG
         kXQv0xbKhyckol6YqMGYBEEXN8uEeyoJGS+1FwVCXOSZcYDnkGHRM2aWrlpvYdcD4ASV
         gJZ1EyRpNd7e2RoDHzlpER5da1yGyt02tgSxPnZtktjouClRIsbXqb39WoRJ0eXQ0UK1
         A3aYntWiM1Lte7ZDo+q/4N8e8kIejGpat23HhkrDJ8IRKqyPeg1Bu10dgJoWo+6cOnuB
         ycqUdgxhfL8q1PP5LG9N/jKNWG7WPBkjLZx4PxfadUI7RqH9QpuNFdgzOSkYgGaEVcCG
         KlSQ==
X-Forwarded-Encrypted: i=1; AL+hErGdpMfThFTrp4/W6iWPJ8fYSqdbopNV2c+fb0icfpMdFEZeTH3YidWtvS+GJYoNTPV0xV9pFUkoJaeH@vger.kernel.org
X-Gm-Message-State: AB4q+uHxbB4a37JSLoZEkJnVF59cn/Kn95bDfo2t25EoVoUWiCx2ukiD
	ozTAeQE7j2ZtJI5L9oUA3skDwyse/A7pBbq+OH3mBwBsd3KFh/fMYgPf
X-Gm-Gg: AZFdTZfB5cpQZqAv8Fz7+9UU+GAMLSmejM49ee6ILbjwvbZClBdIftoLPd6Suiz+Xtu
	rlaYtIdTIFkIIP8qw7ugP2Ma5Qi0/ylLSzqs2CUsFY4//Qz7AyLzt1JoXRL1nST6Miq513BkaQE
	l/gR4gWue4KDccExJfpFwVsfyy3rNSgcrQXncR64SNTcVvRc3SOal4PWzDx0YlC4DhkarJjQDX8
	1ROmZ3//qDUR26QirUHKmPXHhaNGavZfntHJVmaiJZa1/MXDC0L0y04E172O3UWknL3Z4FeAXlN
	xsVO3pTGjSxoGYXt/d9NaWUON/5N8Ks0pfSe67M1Q5Ccwbs8uO8+wrf4dTLB6RVYjg61n25NEBB
	c312npc/DA4MsrBP87Qtgr88haOxoJgnRTVwGA5YboY5ISP107f5FrLpjnxKk+bPC1Sha3DpnPw
	4Qm/08rYtnje1FJ3K/iuvvarGmiCQ2j09c/EKT9+BpTOZDBFU4kNDkbC2FDoy4og74co1EoIF9/
	/eZuK2ROelpUndXuBiX4kPLnbN2A0Ak9oIHN25JhzYbaPHleNZhaNOunkoG1s+o2oQEses/LVGn
	mXxPeP1hnMwy755nKxo/iBUxzNHxemW4X1GVImXj1oxbJp8aHVOjaC5mpndRzA==
X-Received: by 2002:a17:90b:1a8b:b0:3b9:bf5e:470 with SMTP id 98e67ed59e1d1-3bbbb48d10fmr7318212a91.27.1798112489946;
        Thu, 24 Dec 2026 03:41:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm10151791a91.2.2026.12.24.03.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:41:29 -0800 (PST)
Subject: [PATCH] pinctrl: aspeed: g5: Fix device node leak in
 aspeed_g5_acquire_regmap()
From: Alex Guo <alexguo1023@gmail.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
 Linus Walleij <linusw@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-aspeed@lists.ozlabs.org, openbmc@lists.ozlabs.org,
 linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:41:24 +0000
Message-ID: <179811248406.3895808.14618665885184965502@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

In the ASPEED_IP_LPC branch of aspeed_g5_acquire_regmap(), np is obtained
with of_parse_phandle(), which takes a reference on the node. When the
parent of np is not compatible with "aspeed,ast2500-lpc-v2", the function
returns -ENODEV without dropping that reference. The of_node_put() further
down is only reached when the check passes.

This happens when the device tree places the LPC host controller node
under a parent that is not an AST2500 LPC v2 node, for example an old or
wrong device tree. Every attempt to acquire the LPC regmap then leaks one
node reference.

Drop the reference before returning on the mismatch, as the GFX branch of
the same function already does for its node.

Fixes: eaffd32bea0c ("pinctrl: aspeed-g5: Adapt to new LPC device tree layout")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
      353353309b0f pinctrl: single: fix refcount leak in pcs_add_gpio_func()  (of_node_put() added on an early-return path after of_parse_phandle())
      e825c79ef914 pinctrl: renesas: rzt2h: Fix device node leak in rzt2h_gpio_register()  (same missing of_node_put() after a phandle lookup)
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c b/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
index b0cba0f3e17e..9fe328c2e121 100644
--- a/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
+++ b/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
@@ -2652,8 +2652,10 @@ static struct regmap *aspeed_g5_acquire_regmap(struct aspeed_pinmux_data *ctx,
 		np = of_parse_phandle(ctx->dev->of_node,
 					"aspeed,external-nodes", 1);
 		if (np) {
-			if (!of_device_is_compatible(np->parent, "aspeed,ast2500-lpc-v2"))
+			if (!of_device_is_compatible(np->parent, "aspeed,ast2500-lpc-v2")) {
+				of_node_put(np);
 				return ERR_PTR(-ENODEV);
+			}
 
 			map = syscon_node_to_regmap(np->parent);
 			of_node_put(np);
-- 
2.43.0

