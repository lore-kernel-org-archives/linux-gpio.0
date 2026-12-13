Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190159;
	b=kHhDqR4MP3Jx3ijEYn7RJosVFovLetBU8qaNEKCznhF6IpjMK+qYzjBldd9eZY074Aii
	 P9cIXctplvFOlL1mF8ct1xd5lSvDg+603LnG7XC5QBR8KsocgO8MX89w47HCB9NGn+GkR
	 zdyrLrZOb141ykg4mcodwC/ki0xQp4NAcb2kdePCQ5UflUvwSjQtI39rPED5l/GzBkzsv
	 b3IdD6aH4Xn/1GU94zcpqUNWT6gRhTwmMu/8GEA9IwzWfmbKvbTg70W6G9So+cDbwT1dY
	 m4AQRd6n7+x2sTdrW7EH2w+6ItFBtJ6Hy7+Hocr+gztYvB386wdBTz8qC7tPt3iMuqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JTaVSLY74zwelFzJHOUehIB8ApoQjNRdS0QwNrIdpl8=;
	b=ZDqSbX+EOH57UFPWrjgSd9+vWRJQqFIggpyyTv5qy0DWxgfyYkWujdoVlju/x7LwBOCD
	 iOWG9Yq4U6rH+T5HQ7qt1E1t1WlBlMYv1g/Xxb5+qbGtxDI6E9JSyyBooSZfRH5JOg/cQ
	 3srHBhhOKpyo0CmjTDHaXcRVjCdJofIkA3SN/h2oX4l6ywBSToj0jO5F3Tck+KCi7arJ9
	 fvrMzvX16/m7EG6uJBHgvC9unsycNXm64IoeIcPDksUl0bRr+fa/A/92/6RV/Y1gF0Zsj
	 trgjs0UTrwBWWXBbk3IdbEYlriyeNV3B1e8XhH4PQKDcrIgzQBv3ZtbSCWuNUUzzYpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEkVwiGq;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B379C606A329
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B379C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEkVwiGq
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dee593f18so1868006f8f.3
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 11:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190157; x=1797794957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JTaVSLY74zwelFzJHOUehIB8ApoQjNRdS0QwNrIdpl8=;
        b=oEkVwiGqhX3zRGYxMURAr1hF+pCz3LxlPtTIACT4juVZnoUJChy6q1vRhLN84bXSFf
         GXbV7P+lnmBcqBRasPAR0xve3+8tL68H+3V4uTac01BF9cTwRXwX0X23jszv6wZCOoNB
         INzH/XQMMn3iFUE3XgrqimaB3+y1LK4TMRihOb6c+Txx+0AZIl8pM2qx6i7TeK018DA6
         eq3B6iXnzzLwKW6oO/swdEShdb++h9xsxssrvwhI/fZYiGqbGXjJHSTKKQtDukNP/6yL
         xg7ipdou2rwNWMngoWnAjs0YvRMtGyd6q8mu5goZwwDA+SB1QiGrtFquqoSi7uGZ0OwJ
         Z0UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190157; x=1797794957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JTaVSLY74zwelFzJHOUehIB8ApoQjNRdS0QwNrIdpl8=;
        b=aFQ9945tWjrPIaV9A2W84RBbWGdLuzcOJJ+n6fONVVn6PQySMy1YH66IOviPejxYaI
         rphQnkbsh+MCll7BJlH44KiuCS5ZxkO4w4aAnlGGq0QL/EJQG35NhM0b4S85tVNlkZzM
         pb/zQTwhWmZqjVpjiQglM+uGN5XtjoEBbeNsg2Mk79D2rZ9mmsyqs/EH/jUyHM+FaWCw
         ji6TGd74Qccm902/mC4MLH9YjdApD7QTIx1xWaFSw31jTUKl8CGzOCN75DrXcvTys2Tv
         WqFMuufNG5cc656WycGkJJllQlsyo5Y3NNghE1ku6NVL5tEGoAPGI+9bEfpLT9sm3a/f
         k+HQ==
X-Forwarded-Encrypted: i=1; AL+hErE+d0O+kn3rKFRw08K6WcfixlxUV97amG51FlB2qX99+GMUvX8PXSVBV45CE4sqgAzvxFcK8GDygtsw@vger.kernel.org
X-Gm-Message-State: AB4q+uHaZDo7ZHRkH7VF3oWaylVBVd68FiEEL6x8PUfMQFsMNL0lXj2M
	DqvAQtUlORKkBZihE6rSx/a/2gmDunasdsVD+ts++3v0s3ALUoqrSnuy
X-Gm-Gg: AZFdTZenJFi4xU5j+Niqfx2hHt8yVJp8T/JMkbwRLpKmlsGTlfWORHYXi19bEy6CIDH
	sFSohhAFRV10forH9phyanfOBxM42YecRTRNor+FQZ3PwLeaZBn8ECN3ARYpjQfTBPzSB30KiUU
	fRP/V8YwlfFPnkbYEnjb1mzlddDkmr6s+75uTtm8vwi11eAd60obHnBapMOJZqLGJAhLPG2CUmt
	NbuCz9l2TeysmFi3BApIxAyXYL4DnHupO1d+bggkJYdxBDxEBCODKgVN8M/7Nr5bZl8TjFxouV/
	nlbka+ZYJdxPMrryjUvngx4UJIInkGHKMmWCXGI3dTCB/5i+dIiTtNQ0tMEMqEZv8rctDQKjs1/
	afv0CYyMa8X4vXGmAgtDfaQD5zlhJVBrlez8JDPKSXGchFdkaRgPphS5FB23j9/2gxKv5Gwq3id
	uFf0tY/Y9wDC7YAAbZmmG9JTHe0I3xZlaz6l7zTxLFcAM9CNFmdQlSMVCuWKCY4so2eqT9Soo2F
	VeRIz14qGgt9Gi1kVnYT0Pn8nIBLgX9M/OcZvPVLRSiSr3xNQLWlJYkGTYx2iviezUM+9DENymr
	7ks3ixfmnXkRrw/pcqGtEmmFqCXTXDilUEpmOwzbyAzs8lLvJgnZcYdcEDSMOlmMAexIu6HkDkI
	FWdA6
X-Received: by 2002:a05:6000:1aca:b0:4b7:6ea2:54be with SMTP id ffacd0b85a97d-4e558334689mr7521882f8f.14.1797190157099;
        Sun, 13 Dec 2026 11:29:17 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:16 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kent Gibson <warthog618@gmail.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Josh Lafleur <josh.lafleur@outlook.com>,
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH 2/6] hte: stop delivering timestamps before releasing a line
Date: Sun, 13 Dec 2026 21:29:06 +0200
Message-ID: <20261213192910.2934104-3-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213192910.2934104-1-eli.gavril@gmail.com>
References: <20261213192910.2934104-1-eli.gavril@gmail.com>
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

hte_ts_put() asks the provider to release the line before it stops
delivering the line's timestamps, so the consumer can still be called
during the release and after it:

- A timestamp captured during the release can be delivered. On Tegra,
  disabling timestamping on a GPIO line can capture one, and the
  consumer sees an edge that never happened.
- If the release fails, the line stays registered and keeps calling
  the consumer, which has freed its data. This happens when the GPIO
  controller is unbound while a gpiolib-cdev request is open.
- The secondary callback's work is flushed before deliveries stop,
  and only if HTE_TS_QUEUE_WK is set, but the bit can be clear while
  the work is queued. The work can then race with the clearing of
  its callback and data, or still be queued when the next request
  reinitializes it; either can crash the kernel.

Stop delivering timestamps, then flush the secondary callback's work
whether or not HTE_TS_QUEUE_WK is set, and only then release the line.

Fixes: 31ab09b42188 ("drivers: Add hardware timestamp engine (HTE) subsystem")
Reported-by: Josh Lafleur <josh.lafleur@outlook.com>
Closes: https://lore.kernel.org/r/20260930-hte-crash-v1-1-baf61530800a@outlook.com
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/hte/hte.c b/drivers/hte/hte.c
index a42350348213..91ad2492d8c8 100644
--- a/drivers/hte/hte.c
+++ b/drivers/hte/hte.c
@@ -190,6 +190,18 @@ int hte_ts_put(struct hte_ts_desc *desc)
 		goto mod_put;
 	}
 
+	/*
+	 * The release itself can produce a timestamp. The consumer can free
+	 * its data when this returns, even if the release fails. So stop
+	 * deliveries and wait for the callback work first.
+	 */
+	spin_lock_irqsave(&ei->slock, flag);
+	clear_bit(HTE_TS_REGISTERED, &ei->flags);
+	spin_unlock_irqrestore(&ei->slock, flag);
+
+	if (ei->tcb)
+		flush_work(&ei->cb_work);
+
 	ret = gdev->chip->ops->release(gdev->chip, desc, ei->xlated_id);
 	if (ret) {
 		dev_err(gdev->sdev, "id: %d free failed\n",
@@ -205,12 +217,6 @@ int hte_ts_put(struct hte_ts_desc *desc)
 
 	spin_lock_irqsave(&ei->slock, flag);
 
-	if (test_bit(HTE_TS_QUEUE_WK, &ei->flags)) {
-		spin_unlock_irqrestore(&ei->slock, flag);
-		flush_work(&ei->cb_work);
-		spin_lock_irqsave(&ei->slock, flag);
-	}
-
 	atomic_dec(&gdev->ts_req);
 	atomic_set(&ei->dropped_ts, 0);
 
-- 
2.43.0

