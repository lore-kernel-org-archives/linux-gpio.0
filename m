Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434901;
	b=lXdg1coCl6WiuE6KpNgPMuw9Zl8hbRPS8LaJLZphjGEkscUte1bwS/neuU1j4fqTtxGc
	 GCzXb65K521BM2wQXHUBDAV1r58gEkOFQYrGUDsIWFMMaQR93Rc1Sc3pJVd8hjNinY/3F
	 jjKfgn5PuwfrbLMU9ev4ab0UgPV5GEkf9p8DBTWbr55zy6+V50Zhqp3FO1lt9ZgvLeHWg
	 ec6hwH66Sy/As1/O7K35J5fao8sHeKjRkFCM0bbhcBSbGr9sOHwZWhHJ/jxJgrPJNMZ1A
	 A/XwMQNfR0oLh8lOA4tYUirb3EILUodYhqbCOUWlDAPbmqlc4cAHqPiEjHGkfsjHAVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434901;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ue5dJGZwpjCDuQnw7ABmNjncrrgFWaDE/ZXFlpsm/YE=;
	b=LbiTA1l3PVMGU+O0G0BmTTt0x93YIft6shSkoK6P1XMYXc2CoIRvqQVSWCBPSSs9dl/q
	 cKL3ob41ksDEKa4q/T7UbCZHKAk1KpFUv76Epq+fhIdV+v6sNxoVDizXXgLP5ZOFDaEFm
	 FPJ7OHB4gakMPmFcfiL05h5HPjncfzOuKYI9om52Eq4HO05ohXiBlkDl7JRXggmIvCMrX
	 gWQf2ZsaQzZf9Ep1U8J7ETGv+DjsXu5ThCAjejP60SVXNu7oa/ouKR6ObESkUPu6YGvyQ
	 eBxg0UkdZdtb/RlrkscWLYFwcRM1q+6Xy2dOdPOHoU1siIxqP1cnPcHwMPnvBeki09A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ac7w69U7;
	arc=none smtp.remote-ip=91.218.175.162
Received: from mta0.migadu.com (out-162.mta0.migadu.com [91.218.175.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289CE606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 15:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 289CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ac7w69U7
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8wLtMelXGWWPOLNZkRfEbX0JItJMZi+T3nqN2RjHdQg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797434897; v=1; x=1798039697;
 b=ac7w69U77eA+8tJEjp0/ppjRXDa68uLjA1BKytAziOSspOy4VGZv3O688zBm1vAaVOXI95qN
 DefCMQu+vfhnhyw0FiBe3k5zzAv5lIUlfEODopiFmMjbnujuINLB1UUIENEZrbudnMXkuKTdtRz
 MNxB2VeStWBnWWuJvtf7iMKk=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e8a873127c10b1a2;
	Wed, 16 Dec 2026 15:28:17 +0000
X-Mizu-Trace-ID: e8a873127c10b1a2
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Linus Walleij <linusw@kernel.org>,
	Andrea della Porta <andrea.porta@suse.com>
Cc: linux-gpio@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH 0/2] pinctrl: rp1: Fix pin group name typos
Date: Wed, 16 Dec 2026 23:28:05 +0800
Message-ID: <20261216152808.18902-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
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

This series fix two pin group naming bugs.

- Patch 1 splits the accidentally merged "dpi_18bit" and
  "dpi_18bit_cpadhi" strings in rp1_func_names[].
- Patch 2 fixes the "gpio32" typo for "gpio23" in RP1_ALL_LEGACY_PINS.

This series is based on linux-pinctrl, commit 36727e33dc6a.

Cheers,
Cheng-Yang

---
Cheng-Yang Chou (2):
  pinctrl: rp1: Split the dpi_18bit group names
  pinctrl: rp1: Fix gpio23 typo in RP1_ALL_LEGACY_PINS

 drivers/pinctrl/pinctrl-rp1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.0

