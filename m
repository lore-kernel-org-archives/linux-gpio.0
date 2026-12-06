Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524251;
	b=eOpDucg8NX17hMeOKS534oPNANfvdBViI1Sq4e88y5ywbhUwAy8zUsRksdm2mFOQmjqB
	 o4GBcTBTmce+p1Y/PoZzsWox6MhydUGoZ5drczXsq6Seud9Y21RzYRoFsbJVl0SeiUxKf
	 HG1VZgzkR14mRl3GdKMF1jfMmqVj7OYATkQyvj2oc0m1Ztfo1k1RBoJ3NDEuoy8ovon2m
	 gfPaD2i2xrh2Z4mc7QIT6Fj9Tfrr1tYRX7U9gD8RP6Tju/raUsP5ZZsBjcj95Yl2WGfuG
	 Bwa9IO05JMuNHSQTC/LArILBXz7mA2HX63UYk4T07vhhAEs8s2NCi4RT6edonzsdL3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j4SIxs+yQqpYJnoEGQH2fDJsR22U0oy7VS3Lyi793Ck=;
	b=Vl8pfEyNpn3ZkYlRGnu+i4MXyFFrimH6uNWUhD6G773V1CIdPUeIIni0JjLEo6F8iYup
	 YHDX6YyzSy6xLAb2tisN59KtuqZVRPCr2WkjYC1qx3uhdoLFauCWZs70CYxlr4pBsqqg6
	 uSeX8GAYJkyvSKOMpxkbC73KaYjNIqPXA219mHQBNWgwk4jiKShow+H5bDG5LFHozG7X5
	 sQ34ZvJ0iFQ64vPZHi/D1CZiFJO7J0T1ahA2MYPxvM01jWmiU82Pw4CS5RqlktwRHSNLK
	 dFP5olELW203+7IMg5zXQx0c3qRKP4WWAmn8YysIyHW0GH9qFJOoaZD6vNuDTrckdjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sRmG/pzQ";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A57606A32F
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 02:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A57606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRmG/pzQ
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dfd7870927so399258b3a.1
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 18:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796524250; x=1797129050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4SIxs+yQqpYJnoEGQH2fDJsR22U0oy7VS3Lyi793Ck=;
        b=sRmG/pzQ1BAh5FNW9Blfx0F4pQ+Oe8HEhFDBoyN4CrSDH4ejVHLxSSOffNf9aI1Wkl
         RU7Yv53/BjfslT1ZIVX22An8uV6/dCamtsoBSXKCUUOtGxAKMTdp8UVCXBS19MIuxstF
         vNhL0C6UuQQ4ZGURAvgpZ83tEp1hGlWwniWoCXVgNnj/tZiEqcrnh8FUnBjEZnkvTiLx
         Dm5/MSKn+ABK7gZjBDtEw58hRi/iTPPphcc/36Uoppd2JitJuP+SnQ0Z5khuzfcuv+iK
         S7HvaTLxY+wMcMzh1G4aETBB4jGpiHgvTHuow2qZW3zUoLLDrAFS+plRtRqBHh2s23+z
         df+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524250; x=1797129050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4SIxs+yQqpYJnoEGQH2fDJsR22U0oy7VS3Lyi793Ck=;
        b=ac07ewC88dhr49/1QdlRkUj2lWsGwH5hZ9gMwEZT0eAXdeH0t9r/rydNbjrSCA7LHH
         zcnwwQJO9jlL1TIFaEjK0CDcq9iXWFp3uOkxkraH6NotuxqBd0/lovwIN4nVbAfl07VY
         agyaY3ezqFYjHcFWeJeclkZqcI3M8DF7roKEJupOW1Qb4KO8SwlmQoWJbEg58MXNyxoD
         7wcESiWAbFAx12JYKsHCTwdipuhpbGIf9THy4W4iOrjqIiW7AYXkNPcFKT40Yx2awrRZ
         LOKByX3Eara/tIAL6BD5dth4e1Ec7h+GEgxXS07ijnAK0zblQrOK6HtOZbNZ6zxaUWF7
         8r7g==
X-Forwarded-Encrypted: i=1; AL+hErGuZMMlPVfEX901nlj0zSo0pHPDsJATYLvM8DHfqfnAV5LXbNOGT6h5oDRjty+F3nFfLVHm1Dov5aOR@vger.kernel.org
X-Gm-Message-State: APuU4Z9mx+h5HlLzklQpy6OuS0rUEmwF5O5QhZui0KWyI/3HdZGOV+KZ
	3VXe9icX24BhjXqFoVAyXb9GePlB/VOfna8f0D1vxFn7J0UrRThXlg0k
X-Gm-Gg: AZFdTZcWtqi7NkVLmP+srY4wIG20wVIOiTOL63lZMuSApDqJV2P7PcxjeL8w8gFhvC+
	ciaiJnTeU7k6mUN3cmI5lGUHqek4nJpJWO+IVQy6I6WygFcsO9YcKiLoirKlrBAdXQtq4gf2UKo
	v7ZF3LyJ6n2Jlvq6vQK0cr2p4R1tiwRd4gLBG/EwxrApiakfQzwGPmU+BJYK9ku/OjOBIQ41QKS
	5dfFq8CzzPezIwJoKDiJksd4/0m1C/1ri/79hQZsDIQF8Vh13JLZmdO+oZ/x1rQ8i8/TbAR4qz2
	/ncOEAJR1tWEMlxPHT4N56wtPwuOuSmyyiL6kLfaCnWtV8Hoq5b+fx2zEOdRpk8DzBWC4UnUvMn
	AeIZts9/qdQV+vXNTowN6EVQwmFRGogst7HbjR4zALpqstGYmLARHIrekjR7s2EiWJOdXsaqaYI
	V+Qj3nKcifocHkcR4dJenexMzR/ToKsJdP0RPCUoUs5F00NH1YnbezPxvfLz/qqCNTIobi4yCut
	Zc0WrNkBwHv34NPX56EnA0DQN06ZFd2PvK4hphWcha8dKzTJjC3nQL+svDu/ggCPeRL0OZW3Jyy
	y9xQnIkWN2oEFokNUSVQ3aK5sjxbzJ4u5ghJ1Fi3kzJ9SR+bGxvIxfITMXMDlo1L1Ljr6n2bGvY
	HNA==
X-Received: by 2002:a05:6a00:1389:b0:8bb:1b05:dd39 with SMTP id d2e1a72fcca58-8de2c85ef51mr6479179b3a.11.1796524250341;
        Sat, 05 Dec 2026 18:30:50 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm3911247b3a.23.2026.12.05.18.30.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:30:48 -0800 (PST)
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
Subject: [PATCH v3 1/2] dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux
Date: Sun,  6 Dec 2026 10:30:34 +0800
Message-ID: <20261206023035.36598-2-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206023035.36598-1-zhiqizhangg@gmail.com>
References: <20261206023035.36598-1-zhiqizhangg@gmail.com>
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

Fixes: 7431b391df95 ("dt-bindings: pinctrl: Add StarFive JH7100 bindings")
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

