Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388349;
	b=XSbWzwVW1LZBQqHfxtquMGnUIXr4rBWE+GjaJsYUxrSyVfIPtBgj9BUtDanrfFXX65+q
	 QHDm+fYnIONKONF6Vs8YUqTisZmKbuZfL84E4LlG2tttK1leEgOthntmz5lDUMA4jkwFl
	 34tca+4brM/NF88nUVIuXwdq8LyJ0EybQg8qTtTnAEjvR5LmnT9xweL69F0Otfcz6K1nP
	 68oeEOX3Gcll/gMpVlDJ9zll9vEBMP0PO5/p0hjqhO09T4DowsNk3qAYhG3Y9KnwT/1Hz
	 DxO8F3os/4wyr5+4gOlW5waIsmOlNSItUcH8IlqTbasd9egQbqDPl3zwv6bbTR22txA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZMXqptt6o4pdfbRU38J/jshvHsbuScYdOlkW2obDEgQ=;
	b=j8ybNtwpVqMCLBfFn4j2mrAZ59I8JYIphvPDCjCtikB6muwXCpJi8ZSa0iIuMLxl+/XB
	 u517YFrHYQUPy63ZiEsuMOIqPyu65Y6XURci+XvYujxnPkbj29TCif+Lbovlk9fxPU2L5
	 cWXCSA0RdC9HpVtcj+YWWEzjY4chuL4UxjXQnOUt0qAA2Ns0tU/8Ku/y2WtkJLLob0jG4
	 Ue+CMyhTF1MQX1uP4+VtQrXqOn+19yQ2STnsTI30RUncK6nxNJE9DvMqDH60EoxnAuUaQ
	 t99P+9afplGQ3NsED/fP8IL8uNQn10EAARYcAO4VPf4LhztRQT+IGd6cA1A8gc0ZHlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPnxlhQ8;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E25606A33E
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 12:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E25606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPnxlhQ8
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so637239a91.1
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 04:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388348; x=1796993148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMXqptt6o4pdfbRU38J/jshvHsbuScYdOlkW2obDEgQ=;
        b=wPnxlhQ8Bqb+NkZHDjouWe9NyR/w21qorfiM35mmmQKmgpOCAIaI6mfax1w+Or1dR5
         2NbXXt+RC8VfBvlUdpH7Ac/kpBURAVlQ8i0NYFaPhkteIN00GMsAHxtZ91ei8Xg6ZXSy
         EAc/WyMdC/Q31JwiXtcQQ4q8ohTVKClIrIMa117pdb9GSc/plApWlQIIrpAOwS7XHcCy
         yMlvP29H6oIKFqCWrQjhd4ITlny6dtouU3ZqYKvm+JTACN1QWsjtBe9yyaaCTmn97Nab
         jXJac6ehbKkCVlTJdUFXWoZ9SSKHzc7qY1xEo4nO+ScA7XC0HMWD2QCRJ5pUFhj6vVPT
         P59g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388348; x=1796993148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMXqptt6o4pdfbRU38J/jshvHsbuScYdOlkW2obDEgQ=;
        b=IxVt++UJhAGFvVmp+1J7seiZWXZO8m6Rr5sZzySzNh7EUXoQsM08omWA1Ot+/RX7R5
         G6kC34M73O777BQAJwhV4jDkB6342+5gpQQEkV0OIZCruMnoRvdvqxRKhBu4p2a7FPnJ
         ihnr1H/P39xxXIEMJOthuSaFshObhOc63CvJjTDprx85kK3hSU6H2tsybEtIaQR5dw5Z
         yXFNmVu083qoGAKVX6QK5Bp9VkpGPGJTlE65qYA72maKNkbHKFAV8Re274bkne0gSrCk
         YjLQGQ+VKfTIEzrzVnMttyNdrQELo6GQT7+Y+M8B4qQAM1vqtCXFbt8rymxiihGmiaxG
         iPFA==
X-Forwarded-Encrypted: i=1; AL+hErE0opgucBCmyHexdUFRiBWIhtOGCPVAxqrtQwFuUCCG9emRGpJceijgY/14bFd9wI2ToNez42lfSJOQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEqCZqvY0ExD7qkcLeJkYSgbXarYdK8Xt5vLrMXmczNXEryv/rt
	9B69zRCxo3eG3TiSPBc4uvLsJ3brq4XKRJNaPQxHxskE9ExOhQFlLPYd
X-Gm-Gg: AZFdTZdM81v9UBenba+EfroFKzo0lgkIY3J/wM3/aiyes+mYslCwEYmYZqcbVieqv+M
	CmgeFIc62ELCCSvJdyVUXJ/UM4BAQjY4hQLC++uTOwFlpK1YpWy58mWUsG7RYEqpsSs/NgzyXMt
	96K3jW4j7JkcQOiIgmL4k2qsvuUDmaDHm2Ub7bytUjux/eMTjFO8qIsEq/d4StTop+rBrHLPXMK
	mSX4u68h216uONWaA6tE/GHunj/lpXnDxMlqlxC9ONL6vH8QBJx0lgzBbTzVGu2v4biouPV6Ro2
	VZDtbXnqwMSijSsTKvOlL/ZeNiYmqxIIC88FjACjlZh1xcXO7D07p1JKtOHUkE8uG9qOVjCO5sj
	F4uoXM0OHQTaettXuJYYXxG7yrOEoFRbJYhivXhZuSjyHEqX+Hb8A2bDei6lQ0eZLbrUlmHtuoX
	J1TBdnGxEdPEy+uLEeh3iri714NX3TpOY458oY2GQ4TPDyD2tFCR3ogsH5BBLW/dOgoMM6fGzpv
	p6IEXax+6LzA+xaYp0guBwOjAJFefk3+oFeIs+NZxdsPQWXPj3lf/UzrvFBnoWSjYvqWZ5JEHVG
	0N5+O+a1cX2O2P5SDqqL+0nydETabqW0fXg3u5kZq7r/8C/i4FbTA0DWYI+1rnqfWYMsGKtSTs6
	5dw==
X-Received: by 2002:a17:90b:520e:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b5e064a0a2mr1014551a91.28.1796388347783;
        Fri, 04 Dec 2026 04:45:47 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfd04e53sm1684971a91.2.2026.12.04.04.45.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:45:47 -0800 (PST)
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
Subject: [PATCH v2 2/2] pinctrl: starfive: jh7100: Reject malformed pin properties
Date: Fri,  4 Dec 2026 20:45:31 +0800
Message-ID: <20261204124531.80365-3-zhiqizhangg@gmail.com>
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

The JH7100 binding allows each pin group to specify either "pinmux"
or "pins", but not both. starfive_dt_node_to_map() used
of_property_count_u32_elems() to decide which property is present, so a
negative parser error was handled the same way as an absent property.

A group that contains a malformed "pinmux" property and a valid "pins"
property is therefore accepted as a "pins" group. Similarly, a malformed
"pins" property can be ignored when a valid "pinmux" property is present.

Use a helper to check property presence separately from array length.
Reject groups that specify both or neither property, and require the
selected u32 array to contain at least one element before sizing and
filling the maps.

I found this issue. OpenAI Codex helped draft the fix, and I reviewed
the result.

Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive SoCs")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 .../starfive/pinctrl-starfive-jh7100.c        | 61 +++++++++++++------
 1 file changed, 43 insertions(+), 18 deletions(-)

diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c b/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
index d89f6a4722..eea9e8cad9 100644
--- a/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
@@ -472,6 +472,34 @@ static void starfive_pin_dbg_show(struct pinctrl_dev *pctldev,
 #define starfive_pin_dbg_show NULL
 #endif
 
+static int starfive_dt_count_pins(struct device *dev, struct device_node *np,
+				  struct device_node *child, bool *is_pinmux)
+{
+	bool has_pinmux = of_property_present(child, "pinmux");
+	bool has_pins = of_property_present(child, "pins");
+	const char *propname;
+	int npins;
+
+	if (has_pinmux && has_pins) {
+		dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: both pinmux and pins set\n",
+			np, child);
+		return -EINVAL;
+	}
+	if (!has_pinmux && !has_pins) {
+		dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: neither pinmux nor pins set\n",
+			np, child);
+		return -EINVAL;
+	}
+
+	*is_pinmux = has_pinmux;
+	propname = has_pinmux ? "pinmux" : "pins";
+	npins = of_property_count_u32_elems(child, propname);
+	if (npins < 1)
+		return npins ?: -EINVAL;
+
+	return npins;
+}
+
 static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 				   struct device_node *np,
 				   struct pinctrl_map **maps,
@@ -491,21 +519,14 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 	nmaps = 0;
 	ngroups = 0;
 	for_each_available_child_of_node_scoped(np, child) {
-		int npinmux = of_property_count_u32_elems(child, "pinmux");
-		int npins   = of_property_count_u32_elems(child, "pins");
+		bool is_pinmux;
+		int npins;
 
-		if (npinmux > 0 && npins > 0) {
-			dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: both pinmux and pins set\n",
-				np, child);
-			return -EINVAL;
-		}
-		if (npinmux == 0 && npins == 0) {
-			dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: neither pinmux nor pins set\n",
-				np, child);
-			return -EINVAL;
-		}
+		npins = starfive_dt_count_pins(dev, np, child, &is_pinmux);
+		if (npins < 0)
+			return npins;
 
-		if (npinmux > 0)
+		if (is_pinmux)
 			nmaps += 2;
 		else
 			nmaps += 1;
@@ -524,9 +545,16 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 	ngroups = 0;
 	mutex_lock(&sfp->mutex);
 	for_each_available_child_of_node_scoped(np, child) {
+		bool is_pinmux;
 		int npins;
 		int i;
 
+		npins = starfive_dt_count_pins(dev, np, child, &is_pinmux);
+		if (npins < 0) {
+			ret = npins;
+			goto free_map;
+		}
+
 		grpname = devm_kasprintf(dev, GFP_KERNEL, "%pOFn.%pOFn", np, child);
 		if (!grpname) {
 			ret = -ENOMEM;
@@ -535,7 +563,7 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 
 		pgnames[ngroups++] = grpname;
 
-		if ((npins = of_property_count_u32_elems(child, "pinmux")) > 0) {
+		if (is_pinmux) {
 			pins = devm_kzalloc_objs(dev, *pins, npins);
 			if (!pins) {
 				ret = -ENOMEM;
@@ -562,7 +590,7 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 			map[nmaps].data.mux.function = np->name;
 			map[nmaps].data.mux.group = grpname;
 			nmaps += 1;
-		} else if ((npins = of_property_count_u32_elems(child, "pins")) > 0) {
+		} else {
 			pins = devm_kzalloc_objs(dev, *pins, npins);
 			if (!pins) {
 				ret = -ENOMEM;
@@ -579,9 +607,6 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 					goto free_map;
 				pins[i] = v;
 			}
-		} else {
-			ret = -EINVAL;
-			goto free_map;
 		}
 
 		ret = pinctrl_generic_add_group(pctldev, grpname, pins, npins, pinmux);
-- 
2.54.0 (Apple Git-157)

