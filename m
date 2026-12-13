Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190298;
	b=cUinR/6A+YQN+fPkk4tUgrhZaYYyGWMdLUL97SvouuLC86xNcBw2iRAEPg7nA4PlJJ7K
	 BZz9uHggRPjx/tDQa2nAHOis0bGU/nLI9AxV3ZlKHjWwVzNLPynjXsKcftoKj27Ihd507
	 HearthbdhDJRsTGB0KlqIljzv7nwJuLk51jVccd/sHaxvQTxvCCbMr9xa+YdB93SuA3Nc
	 VaJf/iMWPp27zjDtolVbECuNJpBPTMXITgf/xcIJbabt90a/0hAPM9xNLZFpo7BpG7OLa
	 essBy4hCJSkrUJObst0r+5+/0/o7YhoF4Am/i3CwyL2I615pEBhKP2x0wYN2zimGhGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
	b=obs5kc3JFaVpuvXKwQKRRVyCTiSlokN0tz9XUW04B0uuH8u4W/Nirhbjfi7F6bgVoNGI
	 DnDPiEiUcwe2WmNn9ZXnJ4a2V48PmhfgIhpn8YH4/2znD0dXBol20H8H5kbCICXwLxRIx
	 rdD+cn2PaFNFG/T3wxXEj4GeSXff7LYiz68hirh/umktNeJnagQnh8p029XFU1+6Y6BRC
	 hX3bu0PW5e04VMEDNtrURVJEPtAYxnXdCa0mFhpYssQjXOHZr/0+7b9eR3/H8Hpa1K4IC
	 oIa1ykHTixmUqaIV4Os7O0/MK0Vps/fxM2ekYOgWgsz7pHjmrqmS2pNvgpd2XzI1rmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ1+Dwlf;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24AF606A32D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ1+Dwlf
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd813865a0so4071215e9.2
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 11:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190296; x=1797795096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
        b=tJ1+Dwlf2J3BnVTfru/jOszTiApwRCWTVeDAXM6/6+Oh/kLv0nwM4XrPuBQIB3YU+M
         NOej+G+HDmwif3EEMdzdveXbODMrSeU3Hw+l71L2Yk6Rs2B4aLmljm7DzDrZhQDmd2Pq
         WoG2yDj7nGUDM3S6TlGfmbE+QBS1Zzk4vAhuh+xh1QCzGMq9yXepoABOFS1bWAS5Q90R
         /GluXcAiP4zRvua94L/LP0b006K6R++WY5lWv5RGxm0kkpnrX62cBP0qdY8wpvfuDrSf
         Ih0Jb0mXEb7ASraXNgdFLUK7h8gVgFFCGVDPMpd0QIDnPAX5fTQQkf/7VSE45CCEtoKw
         Cvyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190296; x=1797795096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
        b=FACI7lpXksZNA2eY3SVO4WvI2vvbn3L2iFHk2t333+38HT3ZZq/ECF5upgI8XTWDFy
         j/5ZWPDJs896X/8ctAZhovC1jYWiasPOwEm2htD13RUc8CFIRXIFCAcb5t45ewEve8fK
         yAWbowanXOKtQ9o2kBh4qniYDkUdv5uVZh2FH0cgsuk5Vb9cglkKSNHP/CHN/mS/0QGT
         gs8gZycEcgO/MeP5cSOx1RR7rlJmqfr8AsxjdkNIf4hWg1gCaSHuXuAX847pUsojVtqg
         XRp3a97rhGSDOC2hPJMOXSsR6N4i8nk5lW5FOhFSNbDlFUB2tuHxAA5PplCq6JuG1I6Q
         a8og==
X-Forwarded-Encrypted: i=1; AL+hErE2f0s9hvT9mAQVLdwVQoA0aRHe3Q8zXeNIsz8Omlye7PE9qjSbfYdpEGYbWufsU0rq0cLYgq8tcV+7@vger.kernel.org
X-Gm-Message-State: APuU4Z+p+olHdSy1bBWksqRSPjM7ZLGnNGRdAxHmDZs1LefO3/1BaGaP
	L0EFHkSwh6bpP4VHclUWqNlERU22dJt1QbbNkWd2flk8qo4CTs5Cxzdr
X-Gm-Gg: AZFdTZelP5ujVCN1NkvaSoX6DUNs17rX14TwWOv17RMcg0Eti/Wq86TbDApglQ5GnUv
	1UOrODqgJjEyeKHg9VMgBrJ3tIB7xCRbrsGr5jJXN2qQO6s9g1CeaD1lqf1iN76lZ7cbfcN+1ah
	u8t0n6Zic2rp14lgxj9eqbWS3+EOdWldR7cucrbJZJ41FaphHHte+Eqr7TvuGJmyUD1OI4DooLA
	SrF7vg2L80k2QPwiIo8kzdflPKU6AtI7sPP7LuvL6oLo2/aX1hHvT8B90T+Tue1CTaSshiLmZFy
	Xk44lA+V7br//jQMVyGxR9biUV4Ujiaw3RdQPcMDB1qBR46n8bZ++a22gnDDZIJCSky+UueTZe/
	nUEzQWo2FEo0Bkcpu+x1eKVzStu0sLiJJq077UkwWqZTYGX45X2HOuElgbA5kbTSWn4j+XtLa9H
	c2EL2CXvMuw1VYEUR/XF0ymRKdyaigmrB2K8FfyFeuQw7XJ0ks2pyuiFAMW1o9OFDyT5L2+VSEz
	iIK1xqXhZEnZUpOTEQpbPn4XPHbDkqnr8cX2SdWWqiuibdEeaIATGJc/oAUInboq1ArC7+bps9C
	+HhqxfT9G+TUUvUXk3NJVSuwQsrm/5wRaRFFYhD7YmEKGaYsuHgSf45XAepFj7uVuurc/ptMmYS
	cvvN8
X-Received: by 2002:a05:600c:e554:b0:4bd:8348:62c0 with SMTP id 5b1f17b1804b1-4bd83486547mr5490425e9.25.1797190296119;
        Sun, 13 Dec 2026 11:31:36 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:35 -0800 (PST)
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
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH v2 3/4] hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
Date: Sun, 13 Dec 2026 21:31:26 +0200
Message-ID: <20261213193127.2934478-4-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213193127.2934478-1-eli.gavril@gmail.com>
References: <20261213193127.2934478-1-eli.gavril@gmail.com>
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

The GTE timestamps edges in system counter time only, not in
CLOCK_REALTIME.

For lines that request HTE_TS_REALTIME, take a CLOCK_REALTIME snapshot
in the GTE interrupt and subtract the time since the edge to fill in
realtime_ns.

This needs the arch_sys_counter clocksource, which reads the same
counter as the GTE. Without it the request fails with -EOPNOTSUPP, and
an open request gets realtime_ns 0 while another clocksource is in use.
Only the GPIO GTE supports the flag.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 Documentation/driver-api/hte/tegra-hte.rst |  7 ++++++
 drivers/hte/hte-tegra194.c                 | 28 ++++++++++++++++++++--
 2 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/Documentation/driver-api/hte/tegra-hte.rst b/Documentation/driver-api/hte/tegra-hte.rst
index 85e654772782..9b9afb1fd9f2 100644
--- a/Documentation/driver-api/hte/tegra-hte.rst
+++ b/Documentation/driver-api/hte/tegra-hte.rst
@@ -31,6 +31,13 @@ For userspace consumers, GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE flag must be
 specified during IOCTL calls. Refer to ``tools/gpio/gpio-event-mon.c``, which
 returns the timestamp in nanoseconds.
 
+A consumer can also request HTE_TS_REALTIME to get each timestamp converted
+to CLOCK_REALTIME in hte_ts_data.realtime_ns. The conversion requires the
+current kernel clocksource to be arch_sys_counter, because it counts the same
+TSC that the GTE uses for its timestamps. If another clocksource is in use,
+the request fails with -EOPNOTSUPP. If the clocksource changes after the
+request, realtime_ns is 0.
+
 LIC (Legacy Interrupt Controller) IRQ GTE
 -----------------------------------------
 
diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index a2d17590400f..8a6b917fb7e1 100644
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
@@ -653,6 +654,13 @@ static int tegra_hte_disable(struct hte_chip *chip, u32 line_id)
 	return tegra_hte_en_dis_common(chip, line_id, false);
 }
 
+/* Usable only while the clocksource is the counter the GTE timestamps with. */
+static bool tegra_hte_snapshot(struct system_time_snapshot *snap)
+{
+	ktime_get_snapshot_id(CLOCK_REALTIME, snap);
+	return snap->valid && snap->cs_id == CSID_ARM_ARCH_COUNTER;
+}
+
 static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 			     u32 line_id)
 {
@@ -667,11 +675,17 @@ static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 	attr = &desc->attr;
 
 	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
+		struct system_time_snapshot snap;
+
 		if (!attr->line_data)
 			return -EINVAL;
 
+		if ((attr->flags & HTE_TS_REALTIME) && !tegra_hte_snapshot(&snap))
+			return -EOPNOTSUPP;
+
+		/* the GPIO driver takes only edge flags */
 		ret = gpiod_enable_hw_timestamp_ns(attr->line_data,
-						   attr->flags);
+						   attr->flags & HTE_EDGE_FLAGS);
 		if (ret)
 			return ret;
 
@@ -705,7 +719,8 @@ static int tegra_hte_release(struct hte_chip *chip, struct hte_ts_desc *desc,
 	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
 		/* capture has stopped: forget the line even if this fails */
 		gpiod_disable_hw_timestamp_ns(attr->line_data,
-					      gs->line_data[line_id].flags);
+					      gs->line_data[line_id].flags &
+					      HTE_EDGE_FLAGS);
 		gs->line_data[line_id].data = NULL;
 		gs->line_data[line_id].flags = 0;
 	}
@@ -745,6 +760,7 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 	u32 tsh, tsl, src, pv, cv, acv, slice, bit_index, line_id;
 	u64 tsc;
 	u8 tsc_ns_shift;
+	struct system_time_snapshot snap;
 	struct hte_ts_data el;
 
 	tsc_ns_shift = __builtin_ctz(gs->prov_data->tsc_clkrate_ns);
@@ -771,6 +787,12 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 				continue;
 			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
+			el.realtime_ns = 0;
+			if (gs->line_data &&
+			    (gs->line_data[line_id].flags & HTE_TS_REALTIME) &&
+			    tegra_hte_snapshot(&snap))
+				el.realtime_ns = ktime_to_ns(snap.systime) -
+					((snap.cycles << tsc_ns_shift) - el.tsc);
 			hte_push_ts_ns(gs->chip, line_id, &el);
 		}
 		tegra_hte_writel(gs, HTE_TECMD, HTE_TECMD_CMD_POP);
@@ -899,6 +921,8 @@ static int tegra_hte_probe(struct platform_device *pdev)
 		if (!hte_dev->line_data)
 			return -ENOMEM;
 
+		gc->supported_flags = HTE_TS_REALTIME;
+
 		gc->match_from_linedata = tegra_hte_match_from_linedata;
 
 		if (of_device_is_compatible(dev->of_node,
-- 
2.43.0

