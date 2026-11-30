Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048685;
	b=ksgSGi+ElZeRd3Dq2DilQNupj2Q+MgaroWCylD5EjOGJpwe5dONT0+axXioUBD0xfrR3
	 bPFJNT0EM1dwUH7fO7FOk0BS9F1rV+Nx8sVPxnR1Ect2ojx2VCE3dwfp/SjM1Yc/L2sOg
	 d4GGrdGqiDpbWs8ohl+m85+MXARLO92a6XmIWNnwEidqAwTBWsT1oeJyxMVxd/pYwjbSI
	 i+/QqGgtFKbgTejbxecWlG33VNNWp0N9DjDJbwWHrio/JD5GXA1bC3M1BbBLdn3Nbzw51
	 /bFFhHFw/W0oIXvb0DewHPKJ0cqbZZorXunGYClRjMtP780CvAIFK1vyO8udtzS7hJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
	b=NYD08WYkNnzXNnMi3tf8vMKO548duRAwtej8Ric/WnUNKuEv20DLG1gKyYpWinD68oGY
	 cdHNyFVASTJLx9SUs1KN71o0UZuDThJho3+6G1SHETuvsIfO10rVf2XfP8EHlkDmq8L+D
	 zfu9JRJImpm+nTYKJwRfxN6+vxI2u7G4t1PoH9FH3cp7usVt7heueSNQ7XmXiI0yOPH/n
	 sJD+TPblpPnY1HoRwd3+YHcKxZi4lUNUfl5zc6CEbPWifxzamsgtU6/VYxCmdCOWgTvkT
	 SHAPmQ8IZ4e4Oy16X+oGU/6NKxZZkg2ZlAFZfTI0Y/WpiCDIECeySJxgc5VZcEO3h2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=My91wg4k;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103A1606A329
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 103A1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=My91wg4k
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so9055508f8f.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 06:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048683; x=1796653483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
        b=My91wg4kbMdBjn2sVl3gPHijmuXZP1aQKJgbmS6pyPJp6UlDmOLsOHGnes5IjTzTUl
         GXpgvvgzNVjlddz8RGBWUGiHrWLA/h7izLjHNURP5ygyRflrCIHS+moJ6J0o1vmpnzoD
         5JuoZmFlwgWb4ndNQwY9VJ7Q+o0sabWsqJFNj6ypc0g/1AKoC0b2h+nGuLJT8qBQXvT4
         boo6fZGwLPVy7l3gRKVE00U99t0pbw3OUpJUcHwbfAw7dYVkQQq9bKqDm4BCXTLRTLZF
         f6Z1LJ6h0tFomQAZ8DBkBI8rKC7nORrEAjTJDbVBn+qjnTmuHbUb87tb82JOa2sBgRRI
         M9FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048683; x=1796653483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
        b=HFVeMbPu1MMHi4jZT873MIH0G+qbauRDNmJgjv18g02lsXBKmo0eth5mojTjxYdKDZ
         37cGj8Vw890SLCBxqm0Mt06ThPCVGFi/CEi1H2377p8coLB/sMMQOwMp6Bi+fSagfuHE
         DocnP0DaJCvt0t/tvlDgx1nJ3DonhQPdbD57wkH9AjA4qtUwdRkthkRRGT/s25tQVZeT
         n+DvsjmnsUuDaVbm20z/V801jIaaMTJOkkZmsYI79/frgsjjtTYyKw4lCzmpgjGRputR
         Ewf+9JGsaGGJZEoIPlkQhcsEiNtCatWj4SaOBzyKqfHKPeaP5K5c3Fsf6vCLvXZXHhiH
         uwUA==
X-Forwarded-Encrypted: i=1; AL+hErHniErSU0C0N+p8RsTTKt63jUdO5OGv/8w/H9wqOHQTKAMamZ8ILsLiSz2tgygzNvAkmKp7s/7SvhqB@vger.kernel.org
X-Gm-Message-State: APuU4Z892mJ+5VWgsShci+cZs8tbqN7Ras7qgBetKFXpRERz4pY1yZBN
	wG8sM/SKRttFvOjLbOepdBK5gRpXiQ113RJ2Oar+KCOsry+q5BFocBvk
X-Gm-Gg: AZFdTZdHbWg49SBzK5BZ9EpIhc7ff2sCI8lJn4ISaIl4In5Gqa4yAPkZMc4a8rxBlPH
	Bref+CXsYeGtbNZ76k8q4ekr9OoMWOspceCHI4Bn3BpX4hMDmgFrJHnyPgXuTGlkTwuGdq4Fn7z
	7GNrLimiR9RSm0LXTwPQrh+EEuZ3e3nF0mhXSzPHXTRCuinAVQkhjOYX9hleTqp+GENS3F2qeWi
	w73GKBouNlPS7FuJBlYr5OT9wHMvVlCrGncRMuqNiUI0TugI07pH8MK8rTnGPJG0Q0Y/093dBjR
	OEVkysPRfjutdrEb5iqvZp6b+hIcEjP/a3Z9bTq2FS8xT6A3VPNdMUVkewgZSMPWwkBzLxRSajG
	dM9TG0T0k6IBL7sHzM25k/US/YCo18+zZmp8rcfmwMzLNIYeCwFEbohpv+2iCtVV13Q1ek7NHSB
	aUEKO7HbhZZwU3JvzC1UPtUk8N6KSRKSDlfOUHKqEdF16ZaA8poiiItuq5xHISov2Fktb2jJ6zZ
	+ap25Uv82RjR1CCHMC82Wp1B4xwbnB1PVogKCwDVboTaXPJCdeYWIC7Z8P1mVy3tFE6KzaTBZG/
	hoWpwyq7xZdXzmbkXflwyeA3LS6rfMJK3J/1TVxjdg==
X-Received: by 2002:a05:6000:4617:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4abb18cbe2cmr65427289f8f.27.1796048683381;
        Mon, 30 Nov 2026 06:24:43 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:43 -0800 (PST)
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
Subject: [PATCH 2/3] hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
Date: Mon, 30 Nov 2026 16:24:34 +0200
Message-ID: <20261130142435.1292201-3-eli.gavril@gmail.com>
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

The GTE timestamps with the arch counter, which also backs the
arm_arch_timer clocksource. Take one ktime_get_snapshot_id() per FIFO
entry and subtract the time since the captured edge to fill in
realtime_ns. A single snapshot gives the counter value and
CLOCK_REALTIME from the same read, so no gap between two reads biases
the result.

Leave realtime_ns 0 when the snapshot is invalid or the arch timer is
not the clocksource, as its cycles are then in other units.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index dea5f9e79005..72ae7bbbb295 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -14,6 +14,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/hte.h>
+#include <linux/timekeeping.h>
 #include <linux/uaccess.h>
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
@@ -722,6 +723,7 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 	u32 tsh, tsl, src, pv, cv, acv, slice, bit_index, line_id;
 	u64 tsc;
 	u8 tsc_ns_shift;
+	struct system_time_snapshot snap;
 	struct hte_ts_data el;
 
 	tsc_ns_shift = __builtin_ctz(gs->prov_data->tsc_clkrate_ns);
@@ -739,10 +741,18 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 		pv = tegra_hte_readl(gs, HTE_TEPCV);
 		cv = tegra_hte_readl(gs, HTE_TECCV);
 		acv = pv ^ cv;
+
+		el.tsc = tsc << tsc_ns_shift;
+		ktime_get_snapshot_id(CLOCK_REALTIME, &snap);
+		if (snap.valid && snap.cs_id == CSID_ARM_ARCH_COUNTER)
+			el.realtime_ns = ktime_to_ns(snap.systime) -
+				(((u64)snap.cycles << tsc_ns_shift) - el.tsc);
+		else
+			el.realtime_ns = 0;
+
 		while (acv) {
 			bit_index = __builtin_ctz(acv);
 			line_id = bit_index + (slice << 5);
-			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
 			hte_push_ts_ns(gs->chip, line_id, &el);
 			acv &= ~BIT(bit_index);
-- 
2.43.0

