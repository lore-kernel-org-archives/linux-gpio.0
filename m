Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434912;
	b=l/q1NRbP4Uu24JVx6lWrNcz4CQ3xigEvT27vlgGbySFUwjc91sO27tS7zCYm/jxNzk0k
	 6PXNhXphNJR+8JnvLtD3QwAZDbXeHChAqre9voDL61ejMlPEa7GBpbG/XP5EKTgsjSuY0
	 YSVgYn8HpC2I/YhyvwruH9byZmEs9Zjg8y9FOu2SyY3uomGhad4idxSca1gSPiUMWc3Z0
	 ArrKmt2qAx4uPGHUCgnQ67/x2lQu1UzaTIPjsWwexuaBs3Zi2/crTO1TGDVlxDrI4Bjv5
	 t0KsSrT2NZjqQkjA2W62PdNI+J2ERyIM0wNvFt9lvFseqnFvtUZ00TuQbNfOBe95iHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434912;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sbbrd5+QyCi9TlDILtVRrHL2TsuJUWN8ijnR053vLrY=;
	b=IyYa7cqHGg+6yEPupwokDgnb5mC9JtbTqCWg/togLcYWHUANkrDJ+2BwxOVxUBews/Hz
	 W9DK6qcd3L6Veo7OV3tHs2/jiURf3NL0OU3C2sTYWqEkHa+61iykyO2eNSwxk3vq9f7NQ
	 h4Do5zzaP/0QfkSdmbj8eLNErsE65wWY6I+TH366lNZczz40xvST9ww211OFguecGgISt
	 MboyGH6hl8KMBm5tGvCFs5zUYJhr+3FkBpum280rHXmhM0TogHbtJ2W7tmAdtj6Tax9eS
	 zv5UjGIdqFPXdUz+Qq/V26Ra9AFs4Be5jT1IMOrtEbjbQwXmrw2Dbw+3guEi0IQLakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Jb4R3F/d";
	arc=none smtp.remote-ip=91.218.175.168
Received: from mta0.migadu.com (out-168.mta0.migadu.com [91.218.175.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A788606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 15:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A788606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Jb4R3F/d
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wO4Z488iWJ+j2W5smfW8Am/nh9WqL+cvPhtEyvRsSDI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797434909; v=1; x=1798039709;
 b=Jb4R3F/dICuAxqdbJz0t7GRW5qvR+oNs621bF0idhcr/sgoQAk1SVtiFaa8nD20Py4Qh8nT2
 9gXZMIEcqZXSmNtBg4BkyqlSGErSTDaQT7OdXk30E9VXkEp4iSs9QKF28Wlc4QP+U1wW4tTgCjn
 zCXx4avVn8RxKmBFqypiFgtA=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5047799c0ed281c7;
	Wed, 16 Dec 2026 15:28:29 +0000
X-Mizu-Trace-ID: 5047799c0ed281c7
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Linus Walleij <linusw@kernel.org>,
	Andrea della Porta <andrea.porta@suse.com>
Cc: linux-gpio@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH 2/2] pinctrl: rp1: Fix gpio23 typo in RP1_ALL_LEGACY_PINS
Date: Wed, 16 Dec 2026 23:28:07 +0800
Message-ID: <20261216152808.18902-3-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216152808.18902-1-cheng-yang.chou@linux.dev>
References: <20261216152808.18902-1-cheng-yang.chou@linux.dev>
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

RP1_ALL_LEGACY_PINS mistakenly lists "gpio32" instead of "gpio23",
omitting gpio23 from all legacy function groups. Replace "gpio32"
with "gpio23".

Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinmux/pinconf support")
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 drivers/pinctrl/pinctrl-rp1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
index 3dc51c656bf3..96e69d976fb3 100644
--- a/drivers/pinctrl/pinctrl-rp1.c
+++ b/drivers/pinctrl/pinctrl-rp1.c
@@ -452,7 +452,7 @@ static const struct pingroup rp1_gpio_groups[] = {
 		"gpio5", "gpio6", "gpio7", "gpio8", "gpio9", \
 		"gpio10", "gpio11", "gpio12", "gpio13", "gpio14", \
 		"gpio15", "gpio16", "gpio17", "gpio18", "gpio19", \
-		"gpio20", "gpio21", "gpio22", "gpio32", "gpio24", \
+		"gpio20", "gpio21", "gpio22", "gpio23", "gpio24", \
 		"gpio25", "gpio26", "gpio27"
 #define RP1_ALL_PINS RP1_ALL_LEGACY_PINS, \
 		"gpio28", "gpio29", "gpio30", "gpio31", "gpio32", \
-- 
2.56.0

