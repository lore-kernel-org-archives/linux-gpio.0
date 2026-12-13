Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190162;
	b=s8AFRYNSpICFIltOZBse0XzpaM+gO7w96N5Lh9i9OysaiZs6PK77zN2GwVu+hJEMXHUh
	 lepdg6v+JOlif7r7Qlj3+Ubw3F2oJQo5xmN1X19DAmU2RAPQmzAWtdYug6ww/VTUvmeIQ
	 1T+PpHfChJHnj633PKKQOB5hN/WAis7CasXflW4CTX1A2Tub7Dr2CuS498UlvB0cZ25fE
	 JcViaVgutUyluk0lOteXspd93Y2SAeOKKVPffofKGUU8juREIWLSiHc/vlsxpnBa2EZK9
	 bYv1Fc8E+x8Qduu2v6tv9G+AJsMn2N71e5eOYLCxAIOXRjfReAwYBpR2bbURttAtakw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ixodGB5KRJa3C+NQmc7+u0YZeraAOObYlNXMiJcemk8=;
	b=nRSkQnOcRhrP2TccUNNnV2CPNnDi9PrVGkKWN+gaRw2mEHOnA/LT0k7joHkFaA65A4iP
	 chiSBllH9ygtaAzS3+H35W8LK8mcG2KkRw/oxtI8MNxXfCyjEVVkXhFaPUtHnC18I0DhD
	 VPkIjJwEKPnJ1jGNx1Kmxx4DvzZud+DJiWu9tDXXTnF+gF1rRAUl5O3DCNt+8pSYZsRIy
	 2jFBetIKht0280TTIDoH76LmsKStgUIF/pTwxCTkqr9BV3GNrBN7chtpH0WCMmwu5+Mw2
	 K5nfpyNneYbcUaN4fNwzQNm3MurFhQ0Wt7Et/kQrePidbF4TaS5oQm/iLC1dq3lvBEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BASQIUhK;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AD3606A329
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03AD3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BASQIUhK
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2219578f8f.1
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 11:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190160; x=1797794960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixodGB5KRJa3C+NQmc7+u0YZeraAOObYlNXMiJcemk8=;
        b=BASQIUhKjeI2tg6d+QWGk9Kywx4IvwdxmWS6L/SC2AZ5HbB2vIcSNiwkeII4TzUgCl
         6Kz7CBq4gsoEulecBpxWJp5DAAJ472Trw+lAxkirSJ+zK9ot/zhQGJHOjqzcEq1PkfA2
         lZMxcMjHl8OwVLhyNSiaOGFi01z3iY9+K7u/+XgTGa1kOFd8kOME2U8tn9uwkfvHm73P
         pZmgYacoaUYEQgNNd2BjwKCRQwsWjAG4iA9FrgQqG/gTtu/8Pbruusr89dD6OTwDM6Qf
         0RroZ3ud75BZNrYg6ehHFfezR/tutaFB5GQv9UI6P5P98D1ZpIitVBzUfCSA52kYgvkB
         xk9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190160; x=1797794960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ixodGB5KRJa3C+NQmc7+u0YZeraAOObYlNXMiJcemk8=;
        b=LEiH89uTRs+EpWL2JmDS8IYBuumdJrG2Q50KoD5cBg1oJ2jwFW3Bhs39/WopgJ+kZ3
         F0JLHBFFQY0T5sbu997SPFJpnLgh1NHNWsbxwmxZlrNTbM7VXwPmx1bhhz0Qjc8i4W8E
         1CQoMjtljKwv6efnqEQgI8MrIEgInNB46Nk6Aj9nqZhHZLqToGcTrv7OZ5pQAmoGKw/n
         YN7QL3wppY+s2f1qKmZ7dEt/CtC2sU031NmG64sVcBsBr4QKoGXgASEjWG9LFYK8QO0S
         uAm0oEdolfc0Poiims6bnBLKuIn2aK9iSAqf3HdKtapncWpAyMU7xlnveYbZzc3ElshJ
         tODA==
X-Forwarded-Encrypted: i=1; AL+hErEjjgFAeXsyEXBIzobtsNiGhmSmSSO12Vd7RDxE//edyrCj3NQjpK88+hxxdUJJ5+6H+M6EuYyGxfkg@vger.kernel.org
X-Gm-Message-State: AB4q+uGMmyVNFm2Q+SUE6pWJJcqTCubPupl24PGjOV9TyEQ9fPGd0Wra
	0FFe2ltOdkyy6ooxUq+qbGCBPaBdDZ9kVzpjFjxuu15bcUSxpHiPkw+8
X-Gm-Gg: AZFdTZcOiZBzwtzEnuWfhp7czAA6FqkRhh4jZuSXrThHr4efISTAQJ9M7eVE+Vxlnbo
	G+wAUsLAqZxc3bLqTCeZzD2n/iq4eoRYhFhEIRcnNysOHY6CCypPkNL9X3r31cz6FeyUykQnU7C
	Ik3nsdB0qPSqBTij1E8F0E8SZIO2RrwDR0lg9Y30jcZVqPQQdDgLDALAriY17e5W0GttSyFgzDc
	ZpVcKk4libbH700XlrLhWvTwKMz9IVv0upBDQvozjHSp8Q49kLUOY1FZuFUzRQm+Z9J6YFTQ56S
	dLvH/Tf8yQIaLsZCzf+FMscqUaXv6dxOJMcuphsW+todK2SyDvvBOStbTubuJqWp2THyaiAv2A1
	6e+OHVNBAG/wTxwAVune0GEjyYsrbDKOGmNpXrBWwAXYxxRN2uW7Xs3ABnB+jFGrVl2IQd8HWqN
	c34R3wlUtvJ6tak7mqu728YZJbzClXgUGOrXX1YPhPezGEJicvuRsuIZijeQUJfhWG709lMZrEA
	q8j2KjO59mhkbcx30i5gGh83vsPpqU2T9iLP813fmTqyukvUbg9lA0Uecdp1bV3Tm8boWjrO0R/
	kWYnjmkEeo+6MKrvO35iMoIt+afebQwNaBNfm1PU48y6UnWkh0oYP0t/awrte9Is/5asXXqH9o9
	wWZ+v
X-Received: by 2002:a05:6000:4513:b0:4a6:a5f0:be41 with SMTP id ffacd0b85a97d-4e55af82ff9mr3807667f8f.54.1797190160404;
        Sun, 13 Dec 2026 11:29:20 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:20 -0800 (PST)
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
Subject: [PATCH 4/6] gpiolib: cdev: keep HTE edge event seqnos across reconfiguration
Date: Sun, 13 Dec 2026 21:29:08 +0200
Message-ID: <20261213192910.2934104-5-eli.gavril@gmail.com>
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

Reconfiguring the edge detection of a line that uses HTE timestamps
silently drops events: if the line's seqno is N, up to N - 1 events
are lost and seqno N can be repeated.

HTE numbers the timestamps of each request from 1, and process_hw_ts()
drops events numbered below the line's seqno. Reconfiguring the edge
detection requests HTE again, which restarts the numbering at 1.

Continue the numbering from the line's seqno instead.

On Tegra this also delivers the spurious timestamps that "hte: stop
delivering timestamps before releasing a line" and "hte: tegra194: drop
timestamps captured before a GPIO line is enabled" remove, so those
patches must be applied first.

Fixes: 2068339a6c35 ("gpiolib: cdev: Add hardware timestamp clock type")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/gpio/gpiolib-cdev.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index efaa6244241d..74be03cc3f01 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -416,6 +416,7 @@ static int linehandle_create(struct gpio_device *gdev, void __user *ip)
  * @raw_level: the line level at the time of event
  * @total_discard_seq: the running counter of the discarded events
  * @last_seqno: the last sequence number before debounce period expires
+ * @hte_seqno_base: @line_seqno when HTE was last requested for the line
  */
 struct line {
 	struct gpio_desc *desc;
@@ -481,6 +482,11 @@ struct line {
 	 * last sequence number before debounce period expires.
 	 */
 	u32 last_seqno;
+	/*
+	 * HTE numbers the timestamps of each request from 1; adding their
+	 * numbers to this keeps line_seqno increasing across reconfigurations.
+	 */
+	u32 hte_seqno_base;
 #endif /* CONFIG_HTE */
 };
 
@@ -675,26 +681,28 @@ static enum hte_return process_hw_ts(struct hte_ts_data *ts, void *p)
 	struct line *line;
 	struct linereq *lr;
 	int diff_seqno = 0;
+	u64 seqno;
 
 	if (!ts || !p)
 		return HTE_CB_HANDLED;
 
 	line = p;
+	seqno = line->hte_seqno_base + ts->seq;
 	line->timestamp_ns = ts->tsc;
 	line->raw_level = ts->raw_level;
 	lr = line->req;
 
 	if (READ_ONCE(line->sw_debounced)) {
 		line->total_discard_seq++;
-		line->last_seqno = ts->seq;
+		line->last_seqno = seqno;
 		mod_delayed_work(system_percpu_wq, &line->work,
 		  usecs_to_jiffies(READ_ONCE(line->desc->debounce_period_us)));
 	} else {
-		if (unlikely(ts->seq < line->line_seqno))
+		if (unlikely(seqno < line->line_seqno))
 			return HTE_CB_HANDLED;
 
-		diff_seqno = ts->seq - line->line_seqno;
-		line->line_seqno = ts->seq;
+		diff_seqno = seqno - line->line_seqno;
+		line->line_seqno = seqno;
 		if (lr->num_lines != 1)
 			line->req_seqno = atomic_add_return(diff_seqno,
 							    &lr->seqno);
@@ -721,6 +729,7 @@ static int hte_edge_setup(struct line *line, u64 eflags)
 				 HTE_FALLING_EDGE_TS;
 
 	line->total_discard_seq = 0;
+	line->hte_seqno_base = line->line_seqno;
 
 	hte_init_line_attr(hdesc, desc_to_gpio(line->desc), flags, NULL,
 			   line->desc);
-- 
2.43.0

