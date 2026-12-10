Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875574;
	b=R74PUKV7d/8cE5g9EIb0UNrgN7ctC1vU6XEPJROypTMkU/EBtlrguNXi91cjfHUOpBh8
	 R1tjeTORO//61nvOrsN6L9xFhv1Ur8r8B4BAvhK+aE6/EdFwgGuPLfGMZyztsYeCqWO66
	 kmUNW5REnuDVRNzONXk1Y5wqoKcg3u7eENFG/S8jaDf0O5UrJ26K8oqo/N76AipxUxSMs
	 8PEYd6xJ+rDSrcDq3pE9iHRBRTJ/dKj9sJi80qAX34qXRXk3Gx0/qgPkNT2PTWbsNX3I8
	 82f3WvAGGlMPML5F4XEQFyuda8i/TCylTC4FRm/jzKbwdW0o0auB4HwZ/5GoBN/kW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2VZxTA3jL485Rjg+T17ANMpJ0RjewkRCCA8Xdz+l4hE=;
	b=wq7wBJwG6jpxwujyF3n+QXKocSMas6p4FFHE7cvVif2T+mGzkanl9XVBj5fdCLsJhUH8
	 k4jRdcWlF3Ril6AdNhp0q/l4GoVRYA0jQV1iNnIatyB/FBReotT9rlq2FaUhVByWwbz0j
	 8yv2BfN3rVn/SN3gKd16sIlMCD1Fpf5/ONue8VnUmJ1BPC/HkwH9gmgk/W1/ypcQ4y4hg
	 LwpACJ41/iFFF2KU7Dzakk8RKZ2+Msmejdj0sEFGZ+5T8rzlmiEo5zZIgj8UTIoFONMM7
	 boYizmE0QmX+n8MDKPxHIBsc9Mcioerii/lH5DU/5OOM4xftrsv/ajlBvXamxh6teYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OxLkfViT;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846F4606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 04:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 846F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OxLkfViT
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so2711954eec.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 20:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875573; x=1797480373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2VZxTA3jL485Rjg+T17ANMpJ0RjewkRCCA8Xdz+l4hE=;
        b=OxLkfViTWA5yy5hz1M0XfRe5jpMNX4Rq6rDAVMqSvJfxhjNNXg2HoR11UC21sjTDwl
         lrP0MJXkjs3k3FOAF5BmktBgc9ECHIaHDyXN5W5PjCKyi0MqfU5AwbKqlQxsQePif1kk
         vo/mM8ecfGQMzpvbWGdpwtyCaDuWL65raQCNgU6yD1P02p5/mdqyP948qIucGbo4YaMx
         wuCeH/2zqal+L1xFLayp/rgWmdf0+NOvDjPv5K809/+jgsfVRYcTZEgSsmHz7Z4o9uKR
         qR1EspM/+ndO/Tbuv/Lnnc8vgtGW8xqcGO52cp8SBr+t7KgSKXTvV4BDhuuFj9hKOIP3
         4DzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875573; x=1797480373;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2VZxTA3jL485Rjg+T17ANMpJ0RjewkRCCA8Xdz+l4hE=;
        b=YubGhQmRFnVaa2dnstyxYdWGOdvW0Lm76/mCrWXxEJXnFLhU/H+8KBQku38+5DVhUe
         mVMqddO6106iYc8iZwu4pYAxx30LMU+yCG6kYJFki8xSOOV40Hysmy9x1SFwJIvLwkUU
         7jUp4rEZ3mTTPiczSEq61RmX7CjJvsmkGbtg/NsIrZ4FSCfnMyElJx8u7kA9AYXgkcd/
         mUnyGckOZ+k856es+DJFtySgAVzxVxMwC6XyJU2mw1Vr9aKCSLhDu0yCZXnKDBok9qT7
         DxrqaODk56N+a8h6r26EqfBWLgM3dmBfZjsgmzUgI7P9ef7d+V+ubGRkhSgApCaDeMvL
         vAog==
X-Gm-Message-State: AB4q+uHC/Nu5L28oF/1vmAKMQamuazXeYFCeYwZTds+BVXqav+573BRY
	yS/4ugJ6z9cEnbhr2LEsX1ybKSLnSpIeI+5f/p1zVEp34EESm1XYwNWob26SdPr2pXqKIg==
X-Gm-Gg: AZFdTZeJPK+Chp/SMFFc0bFfMZxzbJjBh9jXu01nGDH0Y2JK5Wh5VHR9pvWmOKKTFTO
	xhH2G6oMY3jkRI8hPHrAagVxBTOOnrcThtcNCDI0hbg007IQik06p14De10EdixL/6LIjom8szg
	F4KCD5hQVwDRrZyqOIdyFUx/40Lp6CxOq5DEFURE/dKJgehsDtWoWLe6kiuzivA679ckuWEvi5A
	FZh1Z+Es6O12WbGenQcBDGJN8cXA4OlXd4tr2PZroyf0PN799cLWjwPSxAsfx6lHwloGxPwnvx9
	tj/6Tuo2XlNkLXso1CFa1bg66Asn7csK7emC/5Vb86qCN/zVQpLHrgCAup7iH+EJkgPpMOr7+Cc
	qCOs8TLc2fX0hsrZ07MYQwrdnJ28P/W9jD2K+/erAks2WctbbGtdNDkEquy6VYBHYd5E2xetTOr
	1LUqoja1LFyP1DEXAKFDmd/Y8y0/1XoeLIBOKVJ/tnFdkgxp/P1+bPk5D7OezScuSW+i/iPRBDZ
	bKa2ugOn3LbK6pHKliNWBTTMrKKErOpT6Jrhz3R4Np3G1WDwpslITJnvUvsHajT9DvWp4QK/p5y
	Lp30A2KVYG9YDvBMKnTzI9+w3eXWF817tTRkD45NzsvyvRoIMUfOTgXRdjxzlxxttyaP5RmPoOX
	vAHBfL5vs77cf7gxU8sqY+UcFnxZeLjN45k/S09EGYvpdn1xfegCgvNRL2PaIZV339a4/lnZzBg
	ISTQSgbljmvhLZkc/xw/i3HU4JTzHncMpzN6mEzanQEAF+/X0b2EwaidcHEaovjL44GsbVs7AYe
	3YtHVa4260zFgq3QeqqzHE+rMvTo8vgLyp6hyayTAFUcYf1duwSDfAH9zn7yd5tBU/MnlyLHYMr
	nu5q
X-Received: by 2002:a05:7300:a145:b0:373:5561:8d06 with SMTP id 5a478bee46e88-389bc3bd6a8mr6016102eec.37.1796875572599;
        Wed, 09 Dec 2026 20:06:12 -0800 (PST)
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm13676953eec.16.2026.12.09.20.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:06:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: linux-gpio@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [libgpiod][PATCH] tests: edge-event: fix races when reading more events than queued
Date: Wed,  9 Dec 2026 20:06:10 -0800
Message-ID: <20261210040610.1702138-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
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

The test toggles one simulated line seven times with a 500us sleep after
each toggle and then expects a single read of up to twelve events to
return all seven. On a slow or loaded machine (e.g. a QEMU guest running
the test suite) this fails:

  tests-edge-event.c:608:...: assertion failed (ret == 7): (6 == 7)

There are two races. gpio-sim raises the line interrupts through
irq_sim, so two changes of the same line that happen before the
interrupt is handled are delivered as one interrupt and one edge is
lost. And the events are queued asynchronously, so the last ones may not
be there yet when the read happens.

Generate one edge on each of seven lines instead of seven edges on one
line, and read until all seven events have arrived, waiting for an event
to be pending before each read and asking for more events than are left
every time. Each read still has to return the queued events without
blocking, which is what the test checks, and the final check that no
further events are pending is unchanged.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 tests/tests-edge-event.c | 53 ++++++++++++++++++++++++----------------
 1 file changed, 32 insertions(+), 21 deletions(-)

diff --git a/tests/tests-edge-event.c b/tests/tests-edge-event.c
index 6c7ce20..5c37c10 100644
--- a/tests/tests-edge-event.c
+++ b/tests/tests-edge-event.c
@@ -566,7 +566,8 @@ GPIOD_TEST_CASE(event_copy)
 
 GPIOD_TEST_CASE(reading_more_events_than_the_queue_contains_doesnt_block)
 {
-	static const guint offset = 2;
+	static const guint offsets[] = { 0, 1, 2, 3, 4, 5, 6 };
+	static const gint num_events = G_N_ELEMENTS(offsets);
 
 	g_autoptr(GPIOSimChip) sim = g_gpiosim_chip_new("num-lines", 8, NULL);
 	g_autoptr(struct_gpiod_chip) chip = NULL;
@@ -574,7 +575,8 @@ GPIOD_TEST_CASE(reading_more_events_than_the_queue_contains_doesnt_block)
 	g_autoptr(struct_gpiod_line_config) line_cfg = NULL;
 	g_autoptr(struct_gpiod_line_request) request = NULL;
 	g_autoptr(struct_gpiod_edge_event_buffer) buffer = NULL;
-	gint ret;
+	gint ret, total = 0;
+	guint i;
 
 	chip = gpiod_test_open_chip_or_fail(g_gpiosim_chip_get_dev_path(sim));
 	settings = gpiod_test_create_line_settings_or_fail();
@@ -584,29 +586,38 @@ GPIOD_TEST_CASE(reading_more_events_than_the_queue_contains_doesnt_block)
 	gpiod_line_settings_set_direction(settings, GPIOD_LINE_DIRECTION_INPUT);
 	gpiod_line_settings_set_edge_detection(settings, GPIOD_LINE_EDGE_BOTH);
 
-	gpiod_test_line_config_add_line_settings_or_fail(line_cfg, &offset, 1,
-							 settings);
+	gpiod_test_line_config_add_line_settings_or_fail(line_cfg, offsets,
+							 num_events, settings);
 
 	request = gpiod_test_chip_request_lines_or_fail(chip, NULL, line_cfg);
 
-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
-	g_usleep(500);
-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_DOWN);
-	g_usleep(500);
-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
-	g_usleep(500);
-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_DOWN);
-	g_usleep(500);
-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
-	g_usleep(500);
-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_DOWN);
-	g_usleep(500);
-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
-	g_usleep(500);
+	/*
+	 * Generate one edge per line: the simulator merges changes of the
+	 * same line that happen before its interrupt is handled, so toggling
+	 * a single line repeatedly can lose events on a slow machine.
+	 */
+	for (i = 0; i < G_N_ELEMENTS(offsets); i++)
+		g_gpiosim_chip_set_pull(sim, offsets[i], G_GPIOSIM_PULL_UP);
 
-	ret = gpiod_line_request_read_edge_events(request, buffer, 12);
-	g_assert_cmpint(ret, ==, 7);
-	gpiod_test_return_if_failed();
+	/*
+	 * The events are also delivered asynchronously, so not all of them
+	 * may be queued yet. Read until all have arrived, each time asking
+	 * for more events than are left after waiting for one to be pending:
+	 * every read has to return the queued events instead of blocking.
+	 */
+	while (total < num_events) {
+		ret = gpiod_line_request_wait_edge_events(request,
+							  1000000000);
+		g_assert_cmpint(ret, ==, 1);
+		gpiod_test_return_if_failed();
+
+		ret = gpiod_line_request_read_edge_events(request, buffer, 12);
+		g_assert_cmpint(ret, >, 0);
+		g_assert_cmpint(ret, <=, num_events - total);
+		gpiod_test_return_if_failed();
+
+		total += ret;
+	}
 
 	ret = gpiod_line_request_wait_edge_events(request, 1000);
 	g_assert_cmpint(ret, ==, 0);
