Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092918;
	b=Jyw8vpaMXXCGiep3pUeUeAIPmdCk+mY6jwXP4aOs0YABOJdZAlUPHr6y/hAhCeWYCux8
	 SbhDsVEiCBFDeWZ2BCrW35OmuIrveL+vnAVqarZExp0d2rQoW5BG8f0xU9Ou4chh9c/xD
	 H6DHwJJFCUrk6LHj2dVUz2VfppD1nN0fc8vwp39W/fSE80W0ztgr9niK2UjygA6e7ZtVW
	 LbSsOTjrc0gDxSeIdtjU4q2KIzCdywuACMQlF4M6TOszauwaIvbH3xT6e64/gyYGRZcee
	 HYbLk8Yo/q35D/D0kBvKAZ4LvfpmFrLpMOzy1kh2ldq0fLMUPIBzm52wi5kiXIn4wSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hxwYN8bpxIx6MVNJh/HlVJZxTwVsHRagj8MAt4RDS1g=;
	b=ywO8DvIiORqsO9xn+LsF6lUfLX3Qnt9ujT/esDmxHmnwERDMmdGENunb96cmXsntYpPt
	 N78D02XtYdM7F/FzXusz0rTuogPoGyZPcMBcFhTtmN/mn2GtW0KkWmAkC62wieVi6tMgQ
	 21TGktcIB525jsBt4Bs6Xeu929bgtoPQQcE+swQHbAkZnZyHlddAImWBkiQFa6QeAphdI
	 HmIft83/L200IRiLOumVnYcyN7KRzcvZ0H9Xu3Ngoe2fDfmAvu9vesayV/MSVlcHlY924
	 wn1g00wvynBmiPlXWL0C7lqqiLwDdVmoemsSnLYAq/WpUm/YPtrYYw1V68OJq1tGCoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tq+loVJq;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C77606A32E
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 02:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C77606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tq+loVJq
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso7323031a91.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 18:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092917; x=1796697717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hxwYN8bpxIx6MVNJh/HlVJZxTwVsHRagj8MAt4RDS1g=;
        b=Tq+loVJqq0caP83/tJ3bS7Y44ISJieha/yHbBtoeILLJcTjFAmTWOhlbdELLj8d/Wb
         y36zdsAIOnTQuC/zsM7eShaUt3tlpdXZ5b6WZpWfrXd+AMGeUwzK9fPp1oI118I/KDxO
         JRPWn6LfvF61UXqdLy2+gYUFZajgQ64Jwzb1+SGRr3ZIzf6tVAhTId2BemQ5oQCYHZSb
         eq9q4WTge28ce5Z+V/lMPjpLDQ60zU/V6PY0kzsDJLAsy5XOQ439KSBhZkfrnshRXjM6
         FkdIq5HoqEGHuJwmXXcXiZC4fyYxEV2cD1iHJnbgSePArfZH9ZdAusR1YKhLknWIgtfL
         5wqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092917; x=1796697717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxwYN8bpxIx6MVNJh/HlVJZxTwVsHRagj8MAt4RDS1g=;
        b=nMz7EdUkD3kq/QwYsjs5Ooe/WgSQUtt8tBMTfraL9rIoZqDkHVJ7F9nQ5OVt1/+PEk
         S9VDLkO8cNI2FKzUhaoexHMZY5CNPTxhbzAutuzviA8vuz/EjIXflIdQX5lvmONwFObV
         D2QcumOuPXQExywp95zkl4iFFqSJQCDLpPXTEMILWOxlossoJtO58At2uueTzJT+n3xg
         43JCmH5kYb16Xx35lv/icVzEJFNOVIuqbXcvjyHpkQwO2nIzvLfEZZY9xWX0e/yKpnDw
         RlT+T2aeeb43yLaEBiU6qzJznKjmj4NTt78MjBoT6TglCRyrhwv5kGiL9Id2rcnwyBmq
         So2Q==
X-Gm-Message-State: APuU4Z+8+BSGGRnaAXmjpooPWEWpfg2bZWzDnPc3mM2qC7YYiLSw6P1G
	BoUMeJDg7bNDUcaSJDs6IMnlz85gosRt6cRfCtXRRrOXdoy6y5rUllFr
X-Gm-Gg: AZFdTZdjHPIMgSgwMRNTNLwvLHNg7pE3DUHYnL1bKQeS6FGoXlwTEqbbS6eRalS6Xnu
	pGe6yO0mtOvsHakS04kuv5EEqeiVADLaK8pXqRgFx5RK7pjJ8JU3U2LmNsiKxSaPZlE6+/g/iFf
	M6i8G+P/OuDHWO6B2vcUJDsS+VQHvya7InHD/BzWkkrf1QRY7iItCsqmWmKw3IxJL3ud5+cIi4u
	YbQt9GnZTM9Fj5y//zBTn6Ipfovanq3gNXj0FK8G+W6811rWmsoj0k5f00bPBSF9Z3QJSWC2Xzn
	ADozocTiD/N+EVzE+48oyPHJ2/M7k3/zOcl7ngJUALXffYsvUFiGdKc4uqRKkMMEgBZswMRwabj
	Yu1dDqluItr+lXo6HVDqzMeW0gh+NHO321CEFIazVXq2sLROfGxYKhU0lJfsxduCzNNo0X4wfAn
	f7CQleTRCM1Ko/drAAy/sjapNnUADHy0stNerf+UPKn2vDHmVwyWrBcIfWXjsjK5PlHsdWRt1zJ
	q7+UIaR5+MbpKTJGPWDunK3LSPB0sABG1/2gOevWeCQurnGYoWXlnaP0dXb6617gzz51b6SLL1w
	lUsXQkfioG9vY+7/jxqiLrTQf5ZOyxjb0PCcebmENFB+qMCPCPWHD0kkDyiSx3sFekgbPGZmW1P
	FHqPC1v5e9FPnROc0IX+fXcPWG/SS
X-Received: by 2002:a17:90b:3e81:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b41c92a1cdmr32636251a91.26.1796092916895;
        Mon, 30 Nov 2026 18:41:56 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde7f91c6f5sm16106124a12.27.2026.11.30.18.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:41:56 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] gpio: virtuser: fix one-byte overflow in lookup entry key show
Date: Tue,  1 Dec 2026 10:41:51 +0800
Message-ID: <20261201024151.872725-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

The key attribute of a lookup entry is a configfs simple attribute, so
its store callback accepts up to 4095 bytes and keeps them in
entry->key. The show callback then prints it with

	sprintf(page, "%s\n", entry->key ?: "");

With a 4095-byte key this writes 4095 characters, the newline and the
terminating NUL, 4097 bytes in total, into the 4096-byte page buffer.
KASAN reports it as a slab-out-of-bounds write in vsnprintf() when the
attribute is read back.

Use sysfs_emit(), which is bounded by PAGE_SIZE. A key of that length
is truncated in the output instead of overflowing the buffer.

Tested in an arm64 QEMU/KVM guest with KASAN: before this change,
writing a 4095-byte key and reading it back triggers the KASAN report;
with it, the read returns 4095 bytes and there is no report. Normal
keys and the other entry attributes read back unchanged.

Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the GPIO API")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
The bug was found with a small configfs fuzzing script and the fix
was written with AI assistance (Claude); I reviewed and tested it.

 drivers/gpio/gpio-virtuser.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-virtuser.c b/drivers/gpio/gpio-virtuser.c
index 5bf5d891c4..6e244982a6 100644
--- a/drivers/gpio/gpio-virtuser.c
+++ b/drivers/gpio/gpio-virtuser.c
@@ -1082,7 +1082,7 @@ gpio_virtuser_lookup_entry_config_key_show(struct config_item *item, char *page)
 
 	guard(mutex)(&dev->lock);
 
-	return sprintf(page, "%s\n", entry->key ?: "");
+	return sysfs_emit(page, "%s\n", entry->key ?: "");
 }
 
 static ssize_t
-- 
2.47.3

