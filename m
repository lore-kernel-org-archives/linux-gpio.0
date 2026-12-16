Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442655;
	b=oh272M/cckaWJD/cvW7Nt52OtCuH4BEsTNAB8MwGVXAdS/YMjy9cu5qwVo/jSUhy0hqC
	 4UdhZKIDid8crvzt5HI+ETZPiyGfTE3UoPFFVPBWjz0T27cMtpaXxY+caGrXxI7oAog5i
	 XFmcSqBggRHA3aH7Sa5GF99CRDmgfFp9yys50EhG8wLSRD8q7VAlUT6OboYgZPJZtsTNc
	 RJvNuZ2nHJge2qzi5rd/6qr+ZEAHm95UDJC6t5XFYEZxbO9MvnySK2aFnq/2hDrthbxx5
	 UrbTm67+CVzujmMYLGQip+Pmdi0EUku3z9SvbpH/xftTZNYQx3f2gkPsmgsroMEcvGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
	b=o+9hE0DMb/2xG0n6bE+K1KqDseiyAoRNVccL72RoSZ6jAW4Ml853qGZrT882l30o2/wW
	 jk66ctDmZY5tevFSEuJw1CxPCrbo6aLBofAHLQShDbUmwgbuCnrUK+OE3niMrL9Eas6/p
	 uIBJfjGEQniX7W+Fnw/mwQG0YnnhfB7vuD9Bs0yQfVAQXhghksqXqXjXqSfmhUAGfEVZm
	 Ped9QzyhEgdllPssWPXEKF12y83NgJqT9XnRP5cBzRJtktdhVTTY0e9tWq9PrHQF72YbD
	 M4P+RTwtV0nWujymvAuGxOlXNHtZed5FdusXqCGn+noGYSev6pFNSh1HsWBug9qlzag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7sCAwDr;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDE4606A324
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 17:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DDE4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7sCAwDr
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so5233913c88.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442653; x=1798047453; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
        b=p7sCAwDrvyTCR5m82NnYtjRpDl39h96nqqzBlqPaJtVTtOnH6WrfQb972YqIJ1LpzI
         Nj4itNGpKDqK90sB6/qX8QGwqo6ACiJkPY2o9wx5JrKYD9E6id3clq2m4+wP+thg6ywu
         2sysOvzYNRbcBTpxYjPF4axaPF6MO5mW3jk9eJMceXxO9kFA0wvlrqsFAzbYxbAMfTQ2
         N5jMMLc4LDpyBxNybOZAutZSBEWBw706Z0CJQpT1GeNU20LWpdjzcSUyTmB/qpamBXRZ
         8kXzGUi+PdXISfVV7PAtPNpfwN6Eju84jGR4XimLK+Ct3IcarlJeab1hr2Zhy9Mo4+8u
         Mdqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442653; x=1798047453;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
        b=iXjFj/6z3k2KhULyj0gpUmqTqg0bgVGgqLahI4PbKiZjzIvrhmdQc4viBqFQk073ip
         7zvmOfeuWwmfyI6keeL31fxdVBSdflwr18pKsBPgDfgzQ1+lAdngveFXOt+4SQNPTpis
         zBp9V+dwmMqezPMrmFUOdoBqxCc19dQ3QfBlWJWr1NEX5hS5li3+RMmWHbGvqs3DUm+1
         TL7yw4MMs+wO8FIqC8eRPSqkeCp4wG40uvYcgPO4t57WxlAJ85DsUUCLwybBEchYdd+v
         dube7q5qrle46JCTIoA+whJGqddlEbWKfP0wH2VFaOLEcchDBNcfROP2lOhBW5vrl4/Y
         6IOg==
X-Gm-Message-State: AB4q+uF21yOJnnRaIDpF2Apv7V0yO3XUkGwjurxb4PoWTJeL8C6YxYrH
	mmqDBmZjw4IT+l+ndyegZzsh/g91IhcUbMnd+ZkLY7MOM/PR3tDijN2P
X-Gm-Gg: AZFdTZcZJJM0EG2b24wO5WR7EF0A/hPuBs5hnRIPLYyH6MICH2Gd/ZPqtQE6rkhxYmK
	methlOTxZ6PnQJNImois5IaRKkF3PdAR8UUWKKepJIc4OxKdN6PLFPoRFqZXFcG09Jr1HIfd2Tu
	jAJqJRWacY2mA3PEGnbyOMPVoweHGAWbvUmPFBAlA7yI6mqpHK6tMTy/cIkwAwCrcEZxeFDoS+B
	SWrSiuAgJPBnQu3IXAxtllHdSAZFHHvSyTMciC4RWYBO+EAxKmtK1gwSTI/uxGkTAs6kwksAT8X
	g/8nUvFNY9bcYT2DnYvqblSteQJVaYmSZ+dvxJpyW4GBFs9ceGcIhnAZfn58PVWQbr/7Hb00Ujm
	RlS38fdw8Q8Lc7PAckexGa5a3uLv6VhmV5UpniRWlJrXmKf62D/dIdQlJwkeNh1/blnJG3NbWpP
	m5IeJCltbYD9BYEY+VrpJ3FZ/2ovbYYA3R6yae8WTYqtAzhHRcroawL5UCgGk2QnqK8sIz/BJFF
	NIpiOGJohXwfyZWEBtS045bh1jV9dnZw9FqPfTEcgjImMbE7aGyVuhU5Ewqzhn52K3PrdG4MQmw
	+cNW4aPJIq6KOJMGZPHo02oX6eZvHYuWfWjDvAZ8r/MvsKwSXVdLwspwYmUdf15G7nvir7RL6vU
	ArdBHk6yh1b0lu5xFi+xU53hDOTrROA==
X-Received: by 2002:a05:7023:d205:10b0:1b6:2d35:8630 with SMTP id a92af1059eb24-1b8e7ed86f0mr2731280c88.2.1797442653090;
        Wed, 16 Dec 2026 09:37:33 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:32 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:21 +0900
Subject: [PATCH 3/3] dt-bindings: pinctrl: mediatek,mt7981: Fix pins of
 wa_aice3 group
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
Message-Id: <20261217-mt7981-wm-aice-v1-3-f98ec6b99943@gmail.com>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
In-Reply-To: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1349;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=IHtZOmCcNvlCURy5TMPUka7H13f+dUtvianMhAEr0Ss=;
 b=Y92P9w5zrRelJkK7WO3z5RddOBldzxcD6J3DpCg18IrX5kGc1b3W5xA9EFi/PG29LL49peWaG
 5BugPNDDz1ID7eP625jPsQWVUfOU3zJRULbV2SLl4ubk5uyLpjVPX4d
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The table lists pins 28 and 20 for the wa_aice3 group, but the driver
uses pins 28 and 29. Pin 20 is a typo, fix it.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.

Fixes: d4059de43328 ("dt-bindings: pinctrl: add bindings for MT7981 SoC")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
index eddbd73f1..991136c02 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
@@ -128,7 +128,7 @@ patternProperties:
           "wm_aurt_2"            "uart"      30, 31
           "wm_jtag_1"            "jtag"      20, 21, 22, 23, 24
           "wo0_jtag_1"           "jtag"      25, 26, 27, 28, 29
-          "wa_aice3"             "wa_aice"   28, 20
+          "wa_aice3"             "wa_aice"   28, 29
           "wm_aice2"             "wa_aice"   30, 31
           "i2c0_1"               "i2c"       30, 31
           "u2_phy_i2c"           "i2c"       30, 31

-- 
2.53.0

