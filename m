Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190157;
	b=5Ftdt76/nWU4HTDCgUFlQem8ocxCU0TebtK23Ocq4ul1/CfBYazCcREMdAU2wOdWZVRG
	 m+Ftp3HjOBlHR7S42A0icdwmCxigEMH8bQ/QUTtiN+otZgjkR4r5BAUtknaw2ycsjCHJB
	 jvkxKKzyBeyn1V2XgDhSoTkQ4nizd9fUl16uARvzFBpPei68O5XB0dz4B++FzjWFa9+td
	 jrYHg1uZKkMfrbf9o2XrJJVoOA2uJGElMtWzIy6YqZ49ppAnnJXqfrw29nBT0oBbBfE6O
	 +0J1yl/yaAE7zpD2+6wfdia40az2tx7k/JkV4liMxhJh2hq3bbwKzqCxk3eB/5LO32Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JwUl3u680a4E6ub9DPrVWF+wrvShjpZGp7cExUfBnzg=;
	b=EVHY6sg/h/0FlM51HkUUF4fbxPATaqENUxV4BF5DBXIjUQJqTGxt2lISfoIVwscZBa95
	 OWWQmnC/4XguIqZyCy53MHp3yGeE19cDE0ZB8rErxbhQHZUCOv6+1YNBi/Zli6ev2mmfV
	 xBI4+txtAy8hB7WJOm1aODhoM8h+d4kGBhMqKdTVK6esU8F1bCUxtgmcRR2Mr7jtVtCU2
	 slwT1uCPzYnCcM8xnL89cTuuo1h7T/pmGv+cNLsf2EGxYmc5S2uplTU/VQGikGimpbA07
	 rzuLPE+d8P96Z4mwQm3/J2Bl2m37T0o617KOnbrNRGBw7tv5fk/OrJ5oDICw0KVfDQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFh92rbM;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA04606A32C
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA04606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFh92rbM
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a9be758734so1316903f8f.1
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 11:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190155; x=1797794955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JwUl3u680a4E6ub9DPrVWF+wrvShjpZGp7cExUfBnzg=;
        b=LFh92rbMNshFPRc+TK93cdG/xXKEc59ZSGoJTUTavHC7Jg1aiLoZ5R1D3OrT4+K9bK
         yp9LEg4zJu02UJLl7JpdbmXrLWzkDqVHepfzL71aqbtkI7l3vrW1w1kVAWotYkOsuHiw
         wKl3C+IZHqdiVvAKY8ZUuxNxJadJ8Qvl/BFGeBYvu4WFE48CivSiTaN70PYW81v0C3gC
         M4nEtoF7/0LVMEHEjrjDteHHB16YhipzEJzlF0roZ1mSaMTcXXmg/wFQ2GI4puNjH3QS
         4IugYedO2qhVcNkekkpTU9y3+cRvQicwriW70uu7+Oxe3M5qdf3wufQm4xsROqF2ImRc
         sUYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190155; x=1797794955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JwUl3u680a4E6ub9DPrVWF+wrvShjpZGp7cExUfBnzg=;
        b=tOUno1cWL0ePkbXG9xM1/CFpna+5/2UyKRi5IRtdu5nHeO8panOGeH04TRKgSKXXKB
         DHKDIm0QmFNIgYEjFFzhDy8t7sX1p45Gby5c80HOQX85hmw4FQFL4gf0aYz+tmweOv2L
         BQSWDrRKkXOTo+NTXrzgB9cm+EmEhl0p9Of5CQevOiPeCjBwBcZ/3UGICKIP1iuat0L5
         Ms/LsPrSWGRg6yiPVXu2xlaxSg+jv1U2MLE7/kvW6qLz2LvfGTs6QBEMJdUTPDgYCdpk
         d6/QaS6Ab620X3LRX/6Vo4GmHBXakQq55uLHuXj4M5vWodTv17Zfh0H97lilzjHnzatG
         pRlg==
X-Forwarded-Encrypted: i=1; AL+hErEdE+Wm6EnkgDn58zWfJyBPSABofycz+NAWOAEUjX+L7UZvsw+jprP+eeguBng9kdeCUX5PW/yQW8Ec@vger.kernel.org
X-Gm-Message-State: AB4q+uGwIPjlD/AfdRpl/GeuMRpKQsVn7UOoTo/l+9MCzwo3KfUQF9Gu
	ADaaaYQ2vsiWEcstYzJ6A/B3m8UXe9Y/023zgCTgc38D9UnHNlqtvlAF
X-Gm-Gg: AZFdTZemfiTdAFd27H+uk5ozw4Fnfdr4ptv70dyIvRMUmRjBVSLwQ+avnI2WRWcsMrB
	Mg6lsokbzODRgGSR+u6xdQTNT77H6VdiZvAgdcR5EGmDQs7C37BKYO68ZSlmRnt5p215nnEAtP3
	IT1rhdCaLnxQWXU7MnqqfDhvn/WUfBGs1Ton9DdCqLfkdY7iyPQgKmhjoU3bmfHvxbwschL/Yp/
	oQ21/X1J9Yrl9T7e8p+moF5cPAMSsL6yI1/buXFegIRs1/obzhS05wMtDYQVtz30RvmtCIfnqZm
	U1J7l2nmqrFki7aWmFYNmmzNKqWm/jRSVDWIdGllsfb97gXUEt+HPpywNnjP2zr5U6pkkqtTKaZ
	l4HB+gMfRJlF0SBYZXNwtM1Ksb155okdMBzn5S7DnKlfhzhiwTdnl4fgi+HnpMKdddRN2Yy5BN+
	BDIPWS9/0OAu6UJVZuiypfoufgyaX1M8nplWfAHRVM338BWBNCAsGgVw25/tVtmKduE+xOWnzzU
	7d994fLv6rKWRf4dllHNaVjZp13iYwqp4lkDZRVq8a75sFLaWasZmIgpuAjmaSWRaiIn5DfEwla
	OR9UkHTn95fFO/sTt0gjqNm326I+gS+T3cOk2LEoO5Mrr5qXkHLELXAH8lEwhAvufERQSwtrwN5
	mgvm7
X-Received: by 2002:a05:6000:26c3:b0:4e5:11ba:915e with SMTP id ffacd0b85a97d-4e511ba991amr8382926f8f.43.1797190155446;
        Sun, 13 Dec 2026 11:29:15 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:15 -0800 (PST)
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
Subject: [PATCH 1/6] gpiolib: cdev: release the HTE line when its request fails
Date: Sun, 13 Dec 2026 21:29:05 +0200
Message-ID: <20261213192910.2934104-2-eli.gavril@gmail.com>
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

hte_edge_setup() does not put the HTE line when hte_request_ts_ns()
fails, and nothing else does: linereq_free() puts only lines whose edge
detection was set up. The line stays taken and every later request for
it fails with -EUSERS.

Put the line when the request fails.

Fixes: b1a92e94560d ("gpiolib: cdev: consolidate edge detector configuration flags")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/gpio/gpiolib-cdev.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index 17b6285acb68..efaa6244241d 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -731,8 +731,12 @@ static int hte_edge_setup(struct line *line, u64 eflags)
 	if (ret)
 		return ret;
 
-	return hte_request_ts_ns(hdesc, process_hw_ts, process_hw_ts_thread,
-				 line);
+	ret = hte_request_ts_ns(hdesc, process_hw_ts, process_hw_ts_thread,
+				line);
+	if (ret)
+		hte_ts_put(hdesc);
+
+	return ret;
 }
 
 #else
-- 
2.43.0

