Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048687;
	b=2hPtMlfF0Izzfcvk2+foeisP7Lz3Wk0z96NQAFjt/h8Zx7phQ+z7Xhe1HwIgInaOcU+p
	 72vkcGdRhPz38PFpzUpmkTRP9DsE+eYCsoGU2g8zuuCTxECsXC6bIoo6ARsA+qcITWLbv
	 lUnL4XEaVIXtmL0fiMT6zDt7OXwG6GTjoCvoNfSd3DgsthZzKU4DitNKubdFJ6WEp/mvG
	 /SKKq4v6VsR7INmDMPQcHpa564Bvf/H6P5W0jTi4NqxuxS11X+pkZ8tCzWQdhJpboTSHX
	 i+5E6rZYtkfWm4E7B7ZuP2c8G4NKHChlCs++uHk3BsoYgaBfLfVXVh7pWTZdyRHGPPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3d0ZE6KvSgnJuJeRTGCDP+W6X5fff3xjYtSMSGGiXU0=;
	b=EqnjF3+GzHeM6MSthDuaTaCxJ+M+6nuKCIiQEAy4/7FHriv6A3IVLF3jRSrNL7bpGgJe
	 I4u0ytNnkN1RBWsk53POMjCoK1Zv6bShbUsM/EzkzQi7QDNe/50zZ1brPVfks/h9n5Txk
	 BvxlH6iBr+M+I02Ca9uxlI7CBiPX8ST1WODgGHyLc0MkfWOyq6bWJumuqAMFAPB8Vz6CY
	 VaTer57toXd6ECWQ6ZEetFIGmMB17A0yZ2LxQtC1Pzco/FvnhkCOkFE5XV21ahDG5c3Zj
	 wQ0rDnX7Lsl5saKJvT7hRQ8RAiojkuVS5ESzJOQkMiXWK/PN0GuliWjWvkThxhYMT+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gE39XgTH;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0201D606A31C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0201D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gE39XgTH
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a42b34e930so9344216f8f.2
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 06:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048685; x=1796653485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3d0ZE6KvSgnJuJeRTGCDP+W6X5fff3xjYtSMSGGiXU0=;
        b=gE39XgTHSlslM1YYh4IKKkuUWq9ubdBxbtrSfbiq6ABRtJRcVaWXZbCd2jLPI2zhqK
         LXzgqaDiuZ9B/Un+JkohBo243OwuybKXtY6bieu4L/2Ae6QM9nJenOBjANYakx5sLrUE
         8PX65tg0pVcPP8VkUTYwZ5Gs1GahWuOflhVWYeYSMUOak4Qa8FMdj/lxy03v62MCm8FP
         gACRHFw5btiDcaUeD9eA+jNuYWgL7exMrgVdyuyvVroQ2GsztIVoqnctaWk1XfLSLSha
         dOGcMjnrrJbofR7lJLfepuvNd7We32s3KdK5fHGxRlb+TKrce41c3aR9EDn5AsnSOTOs
         3pyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048685; x=1796653485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3d0ZE6KvSgnJuJeRTGCDP+W6X5fff3xjYtSMSGGiXU0=;
        b=Dsn6Nc0zEUfjLeLns4OWEZwxxveDeQ/V/szmo8s4qdSnPFuBjyQC6GJ+Fl3EYKNdZA
         v39+G0KDapiECnAU4wuwF9xtd5ZAScobkBmlaoyceyzzvkA4eH7eSapE9lP7UNcVM9uI
         hJM3cjpOR4E7QnQvKGXv4OZdPunRHBgeBsYE/PuhK5iDIHRG8OZ8ilPOuvkZU+dY+e+5
         bTYPbgcUivFkTT9D9ecc4lIzzE8eqs6HHZUyiLThILzfe/dDFqLBdYtoRo5iS0YX8LqW
         khVr5W6QwA0umcqJIFJRsaQahSJSLgiVzzwP61/xSVJrZaghBbG4pCTAjoLJhSj3sme2
         8saQ==
X-Forwarded-Encrypted: i=1; AL+hErFAELQPB/dH6AWc5VyY/Z/Ea6UTRT002p3I4k4eeyutq6RYMGn2bDpUetYRZOqT2qaAFqPfAbDddlwV@vger.kernel.org
X-Gm-Message-State: APuU4Z/e83HvUDIZV0mU8N2wvuoLJbCKvpQyDJ2imU/ngmscZIe/FCtH
	MjFejo1ZeHBxTxPyPFN1NC2W9SEmqi0TgrM3zPBTsCO+k6VEi/TW/poe
X-Gm-Gg: AZFdTZdzQUr3wxylUpBvvH2hVTNe4tvdDGEFX2CCn3oaVWsA/Si9wPfkfljL2gbOJb5
	WjrrnOyH41x0u6ukjb6Czch7f0/c5i9GsjPH4tR9MMuPexZriBGZ6nPzn+RSHKTQTtLBMzFLIjP
	0WsEGnLLtAk+7EBueTCQfrdf05v4Wzr02cmGfmVSyEBoET+WnlSTOfDdvUo4arI5a8PJ6lMm7Bm
	XPLckr/PvN327tSBIiB/6PS27++gmUYmI+BK3VJxrD0WNB+vbwrfYM2oRNjVlgiYUA83arUgF8K
	YTj2fiQV0chrkRAOL8tZs9GaIK86hCTo6FlGbsMlVtwg4jTC1LGBe2rPFNKs6fp3lI3H6NHAu/f
	Vl77i701XID3lz6Ps1Au8p78gW80YBk7S6FclUiz1tN4rySLQ838/JA5PQsQo4ZmqGF5eKTrXBR
	BAVkUn2Uv4YvqPQffbAKpDHwUA5u3XEAjhKKCf9eWFxDdVYH9ry9c6ZG/C1ljg9xeIocu2pqFg6
	5NqsUCDSy3aCrmpUtDxm40X4eFLqtki7UirVLmEX9GYkhI4SeMAqzxfST80j0QZXRlYya2uODuH
	YC1Id/z0BrRIr5PDheTc1rRdW1FC096ETIe3YnGVogHvPGPmqUAEVRUuqITVp9s=
X-Received: by 2002:a05:6000:29d5:b0:4aa:5833:c0fd with SMTP id ffacd0b85a97d-4abb58ec23cmr38758326f8f.52.1796048685406;
        Mon, 30 Nov 2026 06:24:45 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:45 -0800 (PST)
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
Subject: [PATCH 3/3] gpiolib: cdev: report HTE timestamps in the CLOCK_REALTIME domain
Date: Mon, 30 Nov 2026 16:24:35 +0200
Message-ID: <20261130142435.1292201-4-eli.gavril@gmail.com>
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

HTE timestamps are in the provider's counter epoch, which user space
cannot convert to wall-clock time.

Requesting GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE together with
GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME is rejected with -EINVAL today.
Accept it and report the HTE timestamp correlated to CLOCK_REALTIME; a
provider that cannot correlate reports 0.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 .../gpio/gpio-v2-get-line-ioctl.rst           |  3 ++-
 drivers/gpio/gpiolib-cdev.c                   | 21 ++++++++-----------
 include/uapi/linux/gpio.h                     |  4 +++-
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst b/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst
index 6615d6ced755..b05c5b8f374e 100644
--- a/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst
+++ b/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst
@@ -77,7 +77,8 @@ The edge flags, ``GPIO_V2_LINE_FLAG_EDGE_xxx``, require
 and falling edges.  Requesting edge detection from a line that does not support
 it is an error (**ENXIO**).
 
-Only one event clock flag, ``GPIO_V2_LINE_FLAG_EVENT_CLOCK_xxx``, may be set.
+Only one event clock flag, ``GPIO_V2_LINE_FLAG_EVENT_CLOCK_xxx``, may be set,
+except HTE with REALTIME, which gives HTE timestamps in ``CLOCK_REALTIME``.
 If none are set then the event clock defaults to ``CLOCK_MONOTONIC``.
 The ``GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE`` flag requires supporting hardware
 and a kernel with ``CONFIG_HTE`` set.  Requesting HTE from a device that
diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index ceecce572a52..efec7fdb20ab 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -567,11 +567,11 @@ static void linereq_put_event(struct linereq *lr,
 
 static u64 line_event_timestamp(struct line *line)
 {
-	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &line->desc->flags))
-		return ktime_get_real_ns();
-	else if (IS_ENABLED(CONFIG_HTE) &&
-		 test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &line->desc->flags))
+	if (IS_ENABLED(CONFIG_HTE) &&
+	    test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &line->desc->flags))
 		return line->timestamp_ns;
+	else if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &line->desc->flags))
+		return ktime_get_real_ns();
 
 	return ktime_get_ns();
 }
@@ -680,7 +680,10 @@ static enum hte_return process_hw_ts(struct hte_ts_data *ts, void *p)
 		return HTE_CB_HANDLED;
 
 	line = p;
-	line->timestamp_ns = ts->tsc;
+	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &line->desc->flags))
+		line->timestamp_ns = ts->realtime_ns;
+	else
+		line->timestamp_ns = ts->tsc;
 	line->raw_level = ts->raw_level;
 	lr = line->req;
 
@@ -1176,12 +1179,6 @@ static int gpio_v2_line_flags_validate(u64 flags)
 	    (flags & GPIO_V2_LINE_FLAG_OUTPUT))
 		return -EINVAL;
 
-	/* Only allow one event clock source */
-	if (IS_ENABLED(CONFIG_HTE) &&
-	    (flags & GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME) &&
-	    (flags & GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE))
-		return -EINVAL;
-
 	/* Edge detection requires explicit input. */
 	if ((flags & GPIO_V2_LINE_EDGE_FLAGS) &&
 	    !(flags & GPIO_V2_LINE_FLAG_INPUT))
@@ -2319,7 +2316,7 @@ static int gpio_desc_to_lineinfo(struct gpio_desc *desc,
 
 	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &dflags))
 		info->flags |= GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME;
-	else if (test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &dflags))
+	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &dflags))
 		info->flags |= GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE;
 
 	debounce_period_us = READ_ONCE(desc->debounce_period_us);
diff --git a/include/uapi/linux/gpio.h b/include/uapi/linux/gpio.h
index 5515b718886e..eef4e388b2ea 100644
--- a/include/uapi/linux/gpio.h
+++ b/include/uapi/linux/gpio.h
@@ -67,7 +67,9 @@ struct gpiochip_info {
  * @GPIO_V2_LINE_FLAG_BIAS_DISABLED: line has bias disabled
  * @GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME: line events contain REALTIME timestamps
  * @GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE: line events contain timestamps from
- * the hardware timestamping engine (HTE) subsystem
+ * the hardware timestamping engine (HTE) subsystem. If combined with
+ * GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME, the HTE timestamp is correlated
+ * to CLOCK_REALTIME when the provider supports it.
  */
 enum gpio_v2_line_flag {
 	GPIO_V2_LINE_FLAG_USED			= _BITULL(0),
-- 
2.43.0

