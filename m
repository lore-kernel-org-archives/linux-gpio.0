Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654611;
	b=2p4aFKjsOjxPYcCT80CDhfdXwal+aXVrknwrP9tjSpS1HNqFTkHFgMSJCwWIVqPut5zW
	 pbDpEOAosCaNYtXtgdqlGGvyn46ZEYOfYpxqUdLdVsRDX/V761qFfV6Fc9nytQiUZx3BW
	 V55xR9rGaxROXvAEi60XyiGOuX68YfqVEnHMG/xv7c48b6JDojF+IN6Hc0wWszSAueO3P
	 578hOVMcY8cU42qG5i9GBjFSkXAukV37zBkn5KtxyXKU+weHbGFunjHqN0N0Az4DHt14o
	 fd98khiBR4JUaALjgBr8dmnTuO1v0aLuk1gljW/2rraCe4ToNofgezZ1aOMXSXe18QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654611;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kptvX166f60F7XV5+ZYsA6805EWcwQArH6X1tCap7Sg=;
	b=3A8a5sAJwMZhJrHMcBWGJDy6Jnd8By/Y39o8O3g5cjLz1dm2PgXLH9WbygswjU3HRpxh
	 2TXESedkxXkRykW27cyj0EW6wzWCYArOA3k43hsN1MhpZi01xwCtnuWQpRlC+FzCg964Z
	 8tTGByL89beWVJt4J+TjtvIK/hohPSwddTV7baeHtAPMqp8STpB5/Tltw7unxp45bBEAv
	 Z2xXgiMmWukdvjU1sibKuXExZEBO7FyDJ/thyfpX2loJv4trJh4u6YqTb7bDeFt+zG6T4
	 A6xW4pkpmF/9WHqq8x+pNiaBIHaHljWSPC7IV9t9Rx/IP9rc3Q+Z5+1ME5npVdLbI7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=04puoNsg;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=Y1ATLsMl;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D3C606A692;
	Wed, 30 Dec 2026 18:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D3C606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=04puoNsg;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=Y1ATLsMl
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654602; bh=kptvX166f60F7XV5+ZYsA68
	05EWcwQArH6X1tCap7Sg=; b=04puoNsgHNWqcdHFqea/lIW7mAlYC4o97cz2SGkFK4DFu3z8RQ
	x84occ5MPr50IQpsIddLIkAGGqCnRiEkysBQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654602; bh=kptvX166f60F7XV5+ZYsA68
	05EWcwQArH6X1tCap7Sg=; b=Y1ATLsMl+LIeK59jUtanijtNBZPEWk+0YVI57/OShWx/fC2Vmh
	3GiUN3LD60dupEJJeQUu7qtlyyeu38o5MlL4LlovVksF3qoFA3UAVeMG+DWg6NPVoFx7gIuQdlu
	mkq/c84sQ26NBop3yRWDQ7pqREq/MuOF/3jWI250ACgzWTizRSyTOxWjKD/EmMjBiHmX4AVdP6K
	/Afbny7MFWJ6MosSV829HSrZ8XMvcofB23IVPJm6KMuec9MDQks0t0X9rlVA/y0TgH8TlxC5hWS
	zSFXBEG7zxjuJ0vpOfinoqHnPMBanItKIILT2TjStry3Rqe5iXNFj2/Zj8QllqwbpPw==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 4/7] regulator: adp5055: Return -EINVAL for a bad dvs-limit-lower value
Date: Thu, 31 Dec 2026 03:16:08 +0900
Message-ID: <20261230181612.669-5-raum.jeong@ucgroup.io>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230181612.669-1-raum.jeong@ucgroup.io>
References: <20261230181612.669-1-raum.jeong@ucgroup.io>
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
index 9f4b359e1..f7426949c 100644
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

