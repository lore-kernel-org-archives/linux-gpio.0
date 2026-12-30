Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645136;
	b=cuvOgLNUo2LWspuI72EoyWXT7gwwTMz9jR7feKzmNstt6u2/Eh5k7FaAIzj7J3bvkH5L
	 iteXs6Hpjufe2XvoAdJanGWdiCXpEnPc9amwdMV6AFYR8eIKr/kkPtwTPGhFy57MHj7eA
	 yA6JQwyTna5X3nc2yY2ktX7328woTDxBUqBzD0SI1fVX9E5pH7OjbrcsqyynnzNyApR+O
	 LlMrFb2VGKpTRtP4TA8v9u7gwQiPtZeB9T237rP5jmDS1BZJz6sDc7BxAVwYhJ/10Etmm
	 HJoMuyN82oALC+HuRTA6n1M8ZkHpCnoe7jrtvtj5W01g5hwTLaDBoDmgdwNTz2/XVLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645136;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kTm/QVeFPjsYOxUF9EZmoF2MY4vK6O64xBQg1J7Fxj4=;
	b=IBNMN9WDWOnQPcu09eQVL9DKr+C8DeK10iysXj8kerzR1cNdeB9u3qGf3f9mdELFOh98
	 4rweNvfMTgJFbqCGaCFafsCoUlIn0UNdolNY6UrOld5za/Z4/VYGdY68mH/497gSY3UZR
	 J7aXgCr8SbcYgzCETLwIc2Y/5XQXDIG6WIYzdZff64AK5aX2zbYU23z3mR08h9yDE0QDU
	 4QqC98q4PkgVMxl23V3FtQo7NCG3QRrWD/gSvMDsmTp/rB7CEUdudsRmVhWXFsYghNcxd
	 9fFsXk58emEWicTsWQksBFSLpoToeJ1X1cw4ByPG+2rz8N216EKBTX1ehWhZhqFRwCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=2trLSF4X;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=AlG+itom;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B554606A68A;
	Wed, 30 Dec 2026 15:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B554606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=2trLSF4X;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=AlG+itom
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645128; bh=kTm/QVeFPjsYOxUF9EZmoF2
	MY4vK6O64xBQg1J7Fxj4=; b=2trLSF4X88SHQk/AAUcpJalrSbj+yzLtLOgj/MH5ibXmizjoB0
	LvvETTm2cMZK8vs/t7bshsWQmunwvDQpRBBg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645128; bh=kTm/QVeFPjsYOxUF9EZmoF2
	MY4vK6O64xBQg1J7Fxj4=; b=AlG+itomv6G157JLOXVaKf9udBRdVfCrDtiX/lO4rs2lmEjeZa
	7e/Pe4wmrtkMeEquIGlh27CzhyHCCObmTVbKt+EoyYIUriKv9Jq5jyEQ5epQlpq7iD/cKDODBZj
	cw2UKHCgdTOlwl7H+KSrZ4GRbNcV93+hyk7W9F9q3XrBOrgPZ8F7b+8PC5uvCkwZ+ho1Gbi463L
	5m8oP2v9UWj87Dwtv2cI/oy+wJvwV7lpUqi4131rzGJ3Tc1c7INRHY2ukHzGhbxH5ZAe72umojH
	YaksFlg6+Z0p3wCZ/OAcFVcpNjZrQpCSbWlsqTso7NFarBdc2G8kgG7g7mzVGDr/vyg==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 3/6] regulator: adp5055: Return -EINVAL for a bad dvs-limit-lower value
Date: Thu, 31 Dec 2026 00:38:15 +0900
Message-ID: <20261230153818.1779-4-raum.jeong@ucgroup.io>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230153818.1779-1-raum.jeong@ucgroup.io>
References: <20261230153818.1779-1-raum.jeong@ucgroup.io>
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

When adi,dvs-limit-lower-microvolt is out of range,
adp5055_of_parse_cb() passes the value of the property to
dev_err_probe() as the error code and returns it. Return -EINVAL, as
the check of the upper limit does.

Fixes: 147b2a96f24e ("regulator: adp5055: Add driver for adp5055")
Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---
 drivers/regulator/adp5055-regulator.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/regulator/adp5055-regulator.c b/drivers/regulator/adp5055-regulator.c
index d73f534d9..7a51306fd 100644
--- a/drivers/regulator/adp5055-regulator.c
+++ b/drivers/regulator/adp5055-regulator.c
@@ -229,7 +229,7 @@ static int adp5055_of_parse_cb(struct device_node *np,
 		adp5055->dvs_limit_lower[id] = pval;
 
 	if (adp5055->dvs_limit_lower[id] > -10500 || adp5055->dvs_limit_lower[id] < -190500)
-		return dev_err_probe(config->dev, adp5055->dvs_limit_lower[id],
+		return dev_err_probe(config->dev, -EINVAL,
 			"Out of range - dvs-limit-lower-microvolt value.");
 
 	for (i = 0; i < 4; i++) {
-- 
2.43.0

