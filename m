Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388345;
	b=rvM0cIsxmTsy9r9VB2ypnsjVoVPWm8tu+6UbvQYWJAlRW+DLMnlmDB9AWAsjGgzSqev9
	 5+/J3CeTHmXw11gAZsU4MdTvPCwktlDRv/S137NccRDwPx8B1oB6CpzMCkfOYxEKOXJFg
	 dYt32jG+iqntoOIB1W/rRUNIz4+VotyJeYe44pG4fBn0IEKPkF2FFlWeQwCl64AIiuEVS
	 uySAG8/O0s8SC28eTgN+ppUgH+tr755OfP58Yf8bWE0inXk2N9SW4fpA4MQSi3NI4jT0f
	 7NlS8a79Y+SxmJZNm/H2JEKnfAXAbVCOTVf1qjio7yIqXt1sLbrLFNhQCP5+SMV22FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RvS+k6KCeaCdXvPIF2HMussHaR8nvI8YBNmUKTSLD1Q=;
	b=lmACvXNX1sMbRWY3GEJVYZKCaHtJOE16Ckzvpy30ZBh6ZQAhiNFRYaC0daWpeen9RR9l
	 QqcMnWpLGW3LeErGAilibjEIw5+l3nK6CDUF2HXMQSyhGcTC1dxvLDKbgP5TeWg0GCT+t
	 yoc+IGFVxxxZdNVsJ0jvswo7MOl3hBpAmR6e+eLBuAN+dxDleVkrd8lgyVoh4Yn5h+CQA
	 2f3sN1PdMBeIDObQSsY8pYrUbdMyYXdySi0m8QHN3WcU7rqEPjE0ot5cRf77sKa4Sxk77
	 M9uAWFwsDWK4yG5AkrynbEK7+W/qs0Dbp4QiRs/vOK/NIXBYyzwfPT93vbVtPCVfKZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9VNFeof;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00629606A336
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 12:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00629606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9VNFeof
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so472358a91.1
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 04:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388344; x=1796993144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RvS+k6KCeaCdXvPIF2HMussHaR8nvI8YBNmUKTSLD1Q=;
        b=M9VNFeof51ANd0g9t2iElZMqaAxJqiLzjOogikSdnGohheOui4+gSm5fouLilFwQPy
         0s+3OI2Vl0D0J6PFA8a8NeyU/PrY5DOjs6eb0oNMrL6OtAx7KQTFmhzzzNN7H+WZXkp/
         2+dfHljblCcuyKR/KjxMQPOTw0DHyKYGC1rPepqnjdVgHM0/YIPeKFjJ2747Sh9qyO/k
         qs3O7t3eSlJYnu0/BNqA8rDZLTJpS0/IRE+auuVTiOhGdwatFWAfJHhMINKHaCHjta3L
         1wOjw8mjnthYyR74pFF7s6kNFaaE/78QbXWM2AC08pRB8YVF4So2onbgiBQRRRIJBXx9
         /4EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388344; x=1796993144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RvS+k6KCeaCdXvPIF2HMussHaR8nvI8YBNmUKTSLD1Q=;
        b=z8hbC/aBV1BHHRUphdBHOepuJkgu+KxhT5DzaEg9+sZDkRiSSELKK9h8cVai6OCYzw
         kLpt0D6LcGXlyJn7Ce/NrWwLWcfTJeuY0qs5pnn2oz9TA7E6ZBEdz0CTbIPyhj7MTXCG
         guKWv8r68BKcR/2M29FX5C6oG2Dl1rkyU8QlnrxelDUowfYKrOFJxy+v36/jVmAaS5nT
         bMVYuJysF5irmvnxtKDTj0g7b1WrbybprM30XzS9yZPqovMuFmAGgHZeb+cbdW3CKqVX
         dG0qHnzr6vdxxkDk/+k3CJGYxlHuaSbiMfN7s0HhohJyCJgmFsqph7auaw2Nce+G6yt6
         +73A==
X-Forwarded-Encrypted: i=1; AL+hErHqo7BgMkW1onZJ3HEW96K0lrfwOqslOcMxJ4ZqrfbVyXoBfZiKc4gywnqb773ie8PDOc8QebeO1hJ6@vger.kernel.org
X-Gm-Message-State: AB4q+uE0cFAXat6xnl69Y6oSrLV5e7zZfPsZyEAw4jA6q2BNYjEWsHKR
	6bJnFk1++6L+X5IMgWXQWCFRvpdxpdoGZ6MxT4ACbGb0VzFn9PbFKcMa
X-Gm-Gg: AZFdTZcasH1JYMvzDhnq8TRCcDLp1w8Ps/jpstVZrscNBRoFlrkXMr6bf0Xd5k53Nz7
	JUNAdVSmnXMwAgEWFl2kJTX7xyAiLAdTXNt6I2uviZG1zh45YvV1rSRxjo95x2uzw2+CLLbkqoU
	o5lznb2STxi9sxd38AbgbyvoJGSabJDI9S4qO3xpBR7Ksgc3KznmSvDa/srlGFqyvQkmOsv/Hls
	+GHOGY3aB2o47mZC++sixV9/cA8gSdad0iBvbIMsHY6fVo68BwAk9Vt1BRXvvuIDujPASVUKLdT
	+olyTq22wJh6lWP5DsdaKr8FzMgoLQROC2oDTaADTNrTWKkuHjXztiPdbWrW3RmyXF7LlRNzp8o
	W2M7veMqR1SZzeLaOGJIHNQvvHm44Ek1vRa0o0/eXIIOn4kDJgxdsXl7eZVOvECBRz0vZgq27D7
	WxyGZRxSQhAtBcB4yd5awqIIWqgsiBKNsILjU1NEEPyHbpDwM1ulo6dqzFFmgS6pGC78Nkk/dXD
	ujcFNEtjUfftqQlUAC0Q9I6k83FersuMTrIh444oSzIR1oaF6uZ/3eMs6VlXBU7ppJrVMXS2M0m
	0AvR1DOncsngU5h84JZ52iAKB8sigHEnu7WsVuEfo1FLrZDyLiseMGjtAMgeW2O7UMCy5+afVXt
	Z+w==
X-Received: by 2002:a17:90b:3881:b0:3b3:fd13:683d with SMTP id 98e67ed59e1d1-3b5e064f71emr1351394a91.55.1796388344087;
        Fri, 04 Dec 2026 04:45:44 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfd04e53sm1684971a91.2.2026.12.04.04.45.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:45:43 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Drew Fustini <drew@beagleboard.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux
Date: Fri,  4 Dec 2026 20:45:30 +0800
Message-ID: <20261204124531.80365-2-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204124531.80365-1-zhiqizhangg@gmail.com>
References: <20261204124531.80365-1-zhiqizhangg@gmail.com>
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

Each JH7100 pin group is documented as using either "pins" or
"pinmux", but the schema only described that rule in prose.

Encode the rule with oneOf so binding validation rejects groups that
provide both properties or neither property.

Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive SoCs")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 .../bindings/pinctrl/starfive,jh7100-pinctrl.yaml           | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
index 3f14eab01c..f70e2e5fbd 100644
--- a/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
@@ -154,6 +154,12 @@ patternProperties:
             description: enable strong pull-up.
             type: boolean
 
+        oneOf:
+          - required:
+              - pins
+          - required:
+              - pinmux
+
         additionalProperties: false
 
     additionalProperties: false
-- 
2.54.0 (Apple Git-157)

