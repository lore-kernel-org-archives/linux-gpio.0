Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584337;
	b=e/ScrvjxUOMXUesbjNTDPcOnYwkUGO8bJrfk4iuawjvkYB8Sr/OqiXzxSJintfivp4Os
	 +wIUCnruz5NKkXfEQz6sDX6JoD/ZNDbaol2ZoajWKqTNC8B5+Zo3JT+9YilOINSeGgup3
	 Py+aObvsVAuO80egndMDT2afLOgyeRv86h3Dyu/+mPHQSte0u6lDbnCG/FoEDqOgew82F
	 WKpOebPmr+rllBROYTUB5ioaPhIExCRcc0ounU1FabNBN9glF+lQwhOAHrGOprGZ3TUP4
	 pLTL29pzHp79Q9BTca93D1zshzIXAo6zb9Rt7hpK1bpn8N+OtfYzYq2QyCM6ZlK518Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6H/fC9xD0Z+1XZwF6qOZNjWxPwrPwKaSYFwsw5PB8dY=;
	b=Oyt6bjXlhwZc/9l3W0i6GmMZEBlYVGkEur1f8JCOVXhipBJd9ss3HLrHGFTgksLbF5Rx
	 QXDEMj5frUND/WkEgU68D/puHGMtWJ4M5MYGY8hVjGe9FZ7Ju5UvPWTHe9z3heXuSe4nc
	 10xY+78595xEA6OstB3FKICkATb4NyCSiGgxPK/UEE3q0s8z7A/ll9QJWysh1phPmdLQ+
	 OidBFICGmQhvE8KNmBGDJ6Gco7d8ZpWif2uPolUFlVsLRPqFlEEUVay7PFtkuw6B3beoc
	 u5SZq31fI+d4zUreLE8rw1XwE14+d3VcGN3XAJJPjUmxkpX1pSWD+Y2P7PlJPi/FqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/lZYGQv";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB41606A698
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 22:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB41606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/lZYGQv
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa42d64daso11194068eec.0
        for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 14:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584336; x=1799189136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6H/fC9xD0Z+1XZwF6qOZNjWxPwrPwKaSYFwsw5PB8dY=;
        b=e/lZYGQvk1giO6IHQ9bUW4Qv0DtsewfFp2t8+Fe/JqOObCEqb+p98zqecwwoz7FlUr
         kCEvqME436vsefOZdB9URzgrWvDKj5diu2zETrVrIeamX8JqsshvbsfDC0OVbW8xCD3+
         paY2kEYHSw5PeayqaokoVhm6mdCUeNVaQfBtgVmZQdvrGR8K95EgOmm7hcbMeIMGcYus
         9AFj+QKIECc9nPTsk1IAHj96j+wF2M9ip0TM/VHPXyZt51GR64I8mwb07EZ5NW9yL5ae
         nOd9+pqE/Klw5QzMlJqsQwS2fazABHuOUMpsSETspvbllTCnU1X6En9g9cYl4dWYeQUz
         bp/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584336; x=1799189136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6H/fC9xD0Z+1XZwF6qOZNjWxPwrPwKaSYFwsw5PB8dY=;
        b=Qc8PZlVUFx+ps82IFXLE4V+SScDpWcdGKpfBdIQf+bCrjfKXqtJG18n3KHAkJ46RsN
         ttVuuNBQS0cVbSOTBnUrHLpt3AaBumjkqIcHbhhhnr+O9LG6/eE4RTFGUOKUEMDnlJTr
         +dG/ujBYIPLZD9glKlhEJU54Su+dnaYWnwLO5CHzMwZV9AeH162wx/cWtACqaMl3VZoX
         RKf7GDxO+YuPQk6mdRmNMz/0ESPz9ej1QmNUzLUTN2uqy6/0vFhvLjOhV5s4+bqkQKlP
         BKx8UYV4HTZhvnKpWaic0ht0fJmN788LrNIpVz+UdCRWjxN2YXgp0A8UokXWe+InYN+Q
         nYxA==
X-Gm-Message-State: AB4q+uFR6CxyKDCTwd21KSqMz1BtsK3uBnXt+0ZYAycMLmz5df/yBb4K
	LTVUWAl8l+d6QAepnXyUMMXdzZb+wMyYZifXP3M39IVBxblAqE16T8QcLYa6pxlJUh8=
X-Gm-Gg: AZFdTZcCjk37YzTbNZVB953B0bDmRVJugXK6owU1spQ0PkGvJ9LCz8TIxyYIhTK+mNy
	oINhyjW25ktN1UmHLuFUKxdhr/KBsSSpnPORIyCcV4kf11QBeZ00jaJWC6niFdHRq+5BVckuCb5
	GSRGzMLSDwsgrBg3LWwN2ymWhgAw29Z32rNzyfiNmvm0yynDLTTXYUOaFifQAwX1NFB36N480k9
	4pXIn4E+IH8gz5qyXIDTAnj+NH2sc0SsiHq6M1UO452v8cmgNlFDrxJa6k/gdEMjv2FGD8GQmP9
	9Nj2erfUvH+5JNhRl8odgNWLD60PjWA70LP6ltgMTUvh3QgQfByM5BZWEtbU+LAk8D9OvCtCADo
	nv4x/1Oul4JhE5TCs7svdQ05sETcO7kfhD0TU5bMic42bE745+sYLP1eCc5e9L0o0oYGN9ruKtx
	eFIsb74cPJi7Ni/hUOnaPUcF4b0nHRO+dgR3P3r+j3zyTAamKi+ktRTbWCbqZUbLfTNJNJWABWE
	GT64r2ROwUCzuGQW+QOTmhC6QeYOEeMN+EB90Z7yMNVRQKELPLjQfDzdYLzFgc/QeYjiAnyOUdB
	iyiv2N/7eUOkVk+bzLrB5Uv6bZNW20GIaBmjGAybJLH1MHEdA1/h8C19m6wTajp+1JXyyhv8FCw
	q8eyrzjFCVK0Zm+A9folbAswBz5vBlqAJItUjRdFybF43jmrHX3WPT+GorIQKevwNZGef8pDU9G
	bD7rE0sBxpNOJkX+OOLRfU9rfmWe0CxziPE7SQTzsac6HcZJxKbJWkRAQQpSWj5GjVYcdxZW3+t
	+IUJ7p+m/MoyTpW1PDU7mcZAthhFyLxaH6sVRK/EReyANL4xsykj4mkFEzPH2Lw3YP4hi4/hQqU
	s0m2bOw7Utys/myTr2pdE7cSTa7AWRL3D3J21Y0=
X-Received: by 2002:a05:701b:2714:b0:1c8:2165:2c97 with SMTP id a92af1059eb24-1c9b7f9cd1bmr28079691c88.13.1798584336076;
        Tue, 29 Dec 2026 14:45:36 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm93492381c88.7.2026.12.29.14.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:45:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: linux-gpio@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [libgpiod][PATCH 2/4] tests: edge-event: wait for all events in the index out of bounds test
Date: Tue, 29 Dec 2026 14:45:29 -0800
Message-ID: <20261229224531.3780706-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229224531.3780706-1-khem.raj@oss.qualcomm.com>
References: <20261229224531.3780706-1-khem.raj@oss.qualcomm.com>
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

The test toggles one simulated line three times with a 500us sleep after
each toggle and then expects a single read of up to three events to
return all of them. On a slow or loaded machine (e.g. a QEMU guest
running the test suite) this fails:

  tests-edge-event.c:721:...: assertion failed (ret == 3): (2 == 3)

This is the same pair of races as in the test reading more events than
the queue contains. gpio-sim raises the line interrupts through irq_sim,
so two changes of the same line that happen before the interrupt is
handled are delivered as one interrupt and one edge is lost. And the
events are queued asynchronously, so the last ones may not be there yet
when the read happens.

Generate one edge on each of three lines instead of three edges on one
line, and read until all three events have arrived, waiting for an event
to be pending before each read. The test is only about retrieving an
event with an index beyond the number of events in the buffer, which
index 5 still is.

Fixes: 8bf7b0c46f01 ("tests: add a test case for incorrect retrieving of edge events from buffer")
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 tests/tests-edge-event.c | 39 ++++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/tests/tests-edge-event.c b/tests/tests-edge-event.c
index 4ad12c0..d84c9bc 100644
--- a/tests/tests-edge-event.c
+++ b/tests/tests-edge-event.c
@@ -675,7 +675,8 @@ GPIOD_TEST_CASE(null_buffer)
 
 GPIOD_TEST_CASE(get_edge_event_index_out_of_bounds)
 {
-	static const guint offset = 2;
+	static const guint offsets[] = { 0, 1, 2 };
+	static const gint num_events = G_N_ELEMENTS(offsets);
 
 	g_autoptr(GPIOSimChip) sim = g_gpiosim_chip_new("num-lines", 8, NULL);
 	g_autoptr(struct_gpiod_chip) chip = NULL;
@@ -684,7 +685,7 @@ GPIOD_TEST_CASE(get_edge_event_index_out_of_bounds)
 	g_autoptr(struct_gpiod_line_request) request = NULL;
 	g_autoptr(struct_gpiod_edge_event_buffer) buffer = NULL;
 	struct gpiod_edge_event *event;
-	gint ret;
+	gint ret, total = 0, i;
 
 	chip = gpiod_test_open_chip_or_fail(g_gpiosim_chip_get_dev_path(sim));
 	settings = gpiod_test_create_line_settings_or_fail();
@@ -694,21 +695,33 @@ GPIOD_TEST_CASE(get_edge_event_index_out_of_bounds)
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
+	/*
+	 * Generate one edge per line and read until all of them have arrived:
+	 * the simulator merges changes of the same line that happen before its
+	 * interrupt is handled and the events are queued asynchronously, so on
+	 * a slow machine a single read may return fewer events than expected.
+	 */
+	for (i = 0; i < num_events; i++)
+		g_gpiosim_chip_set_pull(sim, offsets[i], G_GPIOSIM_PULL_UP);
 
-	ret = gpiod_line_request_read_edge_events(request, buffer, 3);
-	g_assert_cmpint(ret, ==, 3);
-	gpiod_test_return_if_failed();
+	while (total < num_events) {
+		ret = gpiod_line_request_wait_edge_events(request,
+							  1000000000);
+		g_assert_cmpint(ret, ==, 1);
+		gpiod_test_return_if_failed();
+
+		ret = gpiod_line_request_read_edge_events(request, buffer,
+							  num_events - total);
+		g_assert_cmpint(ret, >, 0);
+		gpiod_test_return_if_failed();
+
+		total += ret;
+	}
 
 	event = gpiod_edge_event_buffer_get_event(buffer, 5);
 	g_assert_null(event);
