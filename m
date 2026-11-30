Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048683;
	b=NdmXDOYMws9aR/mHesNPN4pXlOj6qsadcTuuY++dGkst8OWR97FWeYAFwjm3uSqsR7kN
	 SVnGj+fIoprNlSZt2EW8/yonzJqZCWyMInbNBaqcNGtrAxBBUHA1CYwoIWx1XmglaMMOk
	 ylyB1xRV0zgjZslb9fSN6kNE0RrKT6dpXMU0eOw2TdheE/OuhK3zenr/qNmKQCA+r6pCh
	 7f+3N2ieMmBvv5OViMZmnSU377C+EQ4JeSer4nhq2XJqsgAXoGxnGiHGCb02eBAjv8VEC
	 6p9WFAAolEfcolgmwo610wEzY9ZQlwOK4OcEONuSHtApNQqXhm6+DrtWO5v/M6PoJDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
	b=O5CWtn2VI1kZzJc+y7/jxPMTJJdI56Cgx15k7p1qjkIFwZfizMM6Or1CkVSZxdE1vAlb
	 8uEcljuqOq3UXiJl43phngE/PWvJrEQaRcm5dt4WvJlC309zveg+Ch9h/rUEThFdOzs4F
	 EgRy9BH2XWdouFPEkBxsMNGU9VEHgnWfJNnsLGX8QDHpUGVgH2vXYHynzlSXP6lxq/M9a
	 Q043s3L5zCjm7IJNWQ9jRIsdYM+HDHGFFir/qxudmPBMMPNwiUTPGqJDMr3OJKBqk+Sou
	 PLsc1a0C+cWXmQr/oCsk6W7ytZGyS5cPGve05b+r9aY+RH6mOSrIBrwmEC7LKrKJ6ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdvBQOy6;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AEBD606A330
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AEBD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdvBQOy6
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so81828045e9.2
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 06:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048681; x=1796653481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
        b=VdvBQOy63H28IfT5exAQ+2E2fCQRPEWX0ZAtmldRFM6AadQwNqTKgA4YbkrhB8eVMa
         tLLCuBxDgI63LjPMalO34VPcN+gFV955Ij4nbjDp/GrvT5ISUe3EZK6iHt7obzufhof4
         90x2YE9J/vZiyvL8Tlmoetw4cl9RPah4/XqzuuNLliILGxeRJBLiTnp4FCBYroiqKzMF
         AezFBsaNXVJlxgY/AWCbK+ojO/YhFDSYxLy1canAooUqdJpRKuJ9P2PghcPQSWtpO/8C
         RJqZUgzwOmzDLXyFJBlSbMx+u8i/N0D29kFCp/EGzSz915mAQIOXm1VdmZkBxfwzk37o
         UPxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048681; x=1796653481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
        b=U82V8jzTAjaXOBGhkFc1qkcBQheFfDDAJFfe3OT8G9zdphmRt+vcz87pJ6j071NZi2
         CCUnfn8N7LzNRhQWbcolmLWQ1raimhoKLgv7mINiU44tMN8CLJ5A/qyxAOVA3PUV7B5Z
         sTlcL1o75jWswGP4m+geY+OyOX4fGz9ZoxZ7Hw0TyRkwlPu7Lpmuv9ernFEUMw1G/kJa
         iGFutnQGGiNJggUgnl2tU+/p5L4/ohZJmkkbJzUk9DpYBkgqSm01n7l5GedO72rNz7+y
         3v3IH3JajMC/xnlYWemJx007Nr1PLveSZSsklXKelkY1hhcf++hN4qoiiiDNZ8OwkCQm
         i0sg==
X-Forwarded-Encrypted: i=1; AL+hErE+Kn2btkL/eI0eb23/8X+4neqD08q1LNlcd8znh3d9o5VOUpriXstTq8nq9+yExKyJT7Bj5l9LrVxH@vger.kernel.org
X-Gm-Message-State: APuU4Z/FviyJJk73cNYLkvtsBYv3qnknbdNgRx1IkKMe74HGIfVpbo/A
	eVxs75yF5eGAjLvMO/5gRalGWS6x1nD/Lc4ks7/tbvcG04TK63MW+b8N
X-Gm-Gg: AZFdTZdraA2+7Xu3c8Sv0ov99axL2HAmZV4+RsNk/3HunqRR7JzK5M0M5DO8pbNLU/Q
	91Q1VSAoSK4ou33726gvP/rNGDp06v9SkCcZcwUXjsKecn55fNegxEBWGmZJs6bLYfdB6mgRlPA
	WgOg3DXOLHA20j8JNKTo/zjRxjWvpGo36+t7cHWFlblH3pOTzaqall16kYCJXsIyT+T5HGVEiZM
	N41HtRzwcBSaBA24Px0PqtcjeLXkvslBdL4655m+Hd7g2mll4nVF76OHoXHBp/JZvmXwrONXRZG
	GPhlVq8e72bv1IcWePBXmnTOfLAz426X8bMay08XRup0MrB8pmsL3WCFGqrwCsIgG9/DYmrid84
	39qil82CZpZ3m8UP7p3M1PQG+Vdp1iqXMj6IjMOPsCQDYTAmxZI0/03j63A82jEfoh9J5R3G/q5
	cFOFVQdvVtBldBNHfVjcNR1ovQmC21iX/pKEPADeJViA9UjFxAhsV51t22cPj2jFYjYxPDyhP3g
	gQ3DSdqf5ZZN6yGtH7oF9ASU86W84Dw0OmUxpGijHlr7fKpMIXZEjbyNe8wzxKf1UPXNaqbd8O5
	J4bhpUm/Db2gdLB9DyYmatpmf6M9CUXaVVniYhR4n+6/Z48Cb88osljcJdXycR0=
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr619024695e9.9.1796048681328;
        Mon, 30 Nov 2026 06:24:41 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:41 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: [PATCH 1/3] hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
Date: Mon, 30 Nov 2026 16:24:33 +0200
Message-ID: <20261130142435.1292201-2-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142435.1292201-1-eli.gavril@gmail.com>
References: <20261130142435.1292201-1-eli.gavril@gmail.com>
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

HTE providers report timestamps in their own counter's epoch, which
consumers cannot convert to wall-clock time. Add an optional
realtime_ns field for the timestamp correlated to CLOCK_REALTIME;
providers that cannot provide it leave it 0.

struct hte_ts_data is allocated and used only inside the kernel, so
the user-space ABI does not change.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 include/linux/hte.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/hte.h b/include/linux/hte.h
index 8289055061ab..076ad0a4ba84 100644
--- a/include/linux/hte.h
+++ b/include/linux/hte.h
@@ -44,11 +44,14 @@ enum hte_return {
  * @seq: Sequence counter of the timestamps.
  * @raw_level: Level of the line at the timestamp if provider supports it,
  * -1 otherwise.
+ * @realtime_ns: Event time correlated to CLOCK_REALTIME in nanoseconds if the
+ * provider supports it, 0 otherwise.
  */
 struct hte_ts_data {
 	u64 tsc;
 	u64 seq;
 	int raw_level;
+	u64 realtime_ns;
 };
 
 /**
-- 
2.43.0

