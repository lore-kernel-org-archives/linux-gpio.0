Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434904;
	b=2RGiEZWZtJutG5bS8gifpsjcAH52jAjgvVKuIx3aaCVj8HhbJU3FK3QXnNXRao9vdBIm
	 K/cFYzkCIGBD+BkXNkRL0bhU+mMP42NsjgpxD6u+lps8VcGYZhdIDzfDNyt0Jhwmb/A11
	 gT+naqSbiGjMky2ExJBt7m98ekML/xx/ciQyr1qf0/qz4ZPDNUq48SBEfoTstfi2OiqZY
	 vI2Vm7VwI8hagk/k2WnmeLLb2yVNOPMbnR4ek+oPRkstuKQFhsuxVcZhA3hjxaFqPYK5w
	 CRvfgv6iWfEen+OKlMXOwLugMWjWNJlUHgcKb7sjUoaF+XkGfM0yVa3zm3B8gfl4dnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434904;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=diznM5z9TtTZTqHYi5Jyb0EUldtBnvRSGKYeYjujUL8=;
	b=pnlNrM3Q0/4YiBK8LOUh5BCmCwJZO/EidlP7SGCSP1U2c2o9GucgLpwRG7QkBR0Jzz6p
	 hJPS58nfa3srRnrDVyHBhFCkHXe65/QUxfFZ79KobjyI2o0bHWOuZJE0cfsPf9KGMPIc3
	 IIXzWFtdN8jJv0/uiVcptY9P1lFWUstlRL1s4E6rHCpp5+hMndPpkvvJYKHUS2znmRAQV
	 XcAzoCzCx1kBi6b/KcB9cgNmd4DCoRwt4bqmLAwMxAL7BHqxgJiwe6SD2C4nXDlgiYmOm
	 yk67/u73pE4wQgTTg7vwKXDsrlKWJz6pHlISZ+kNwoscHL3OqOx/g8rL0uKdBJ2c/mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sd8kFIDz;
	arc=none smtp.remote-ip=91.218.175.166
Received: from mta0.migadu.com (out-166.mta0.migadu.com [91.218.175.166])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793F0606A322
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 15:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793F0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sd8kFIDz
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ICWGJqIlFN9nIAT0e4PPn12T+n7nvo/Th3s8B+biP2E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797434901; v=1; x=1798039701;
 b=sd8kFIDzRpRZ8g1ZRNuHalZES1nJha7Z2Mg47QXmmP+Kf5/+QL19O0iycdD6x0yMJW4OMjDL
 tQfOlwN9rjoNFm7wmPbXLeCjQgKigiTNOiokI8/7dm+ULIlVCyp0GBFjW349PVaZkxiua1oAA0b
 otT1hLDHQnjbfDC9ES+2O1a4=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id eae8be47ac321b89;
	Wed, 16 Dec 2026 15:28:21 +0000
X-Mizu-Trace-ID: eae8be47ac321b89
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Linus Walleij <linusw@kernel.org>,
	Andrea della Porta <andrea.porta@suse.com>
Cc: linux-gpio@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH 1/2] pinctrl: rp1: Split the dpi_18bit group names
Date: Wed, 16 Dec 2026 23:28:06 +0800
Message-ID: <20261216152808.18902-2-cheng-yang.chou@linux.dev>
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

"dpi_18bit" and "dpi_18bit_cpadhi" were accidentally concatenated into
a single string in rp1_func_names[]. Split them into two separate
entries so pin configuration nodes can select either group.

Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinmux/pinconf support")
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 drivers/pinctrl/pinctrl-rp1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
index dd0e85c2ca33..3dc51c656bf3 100644
--- a/drivers/pinctrl/pinctrl-rp1.c
+++ b/drivers/pinctrl/pinctrl-rp1.c
@@ -477,7 +477,7 @@ static const struct pinfunction rp1_func_names[] = {
 		"gpio12", "gpio13", "gpio38", "gpio39", "gpio40", "gpio41",
 		"gpio49", "gpio50", "gpio51", "gpio52"),
 	RP1_FNC(dpi, "dpi_16bit", "dpi_16bit_cpadhi",
-		"dpi_16bit_pad666", "dpi_18bit, dpi_18bit_cpadhi",
+		"dpi_16bit_pad666", "dpi_18bit", "dpi_18bit_cpadhi",
 		"dpi_24bit", RP1_ALL_LEGACY_PINS),
 	RP1_FNC(dsi0_te_ext, "gpio16", "gpio38", "gpio46"),
 	RP1_FNC(dsi1_te_ext, "gpio17", "gpio39", "gpio47"),
-- 
2.56.0

