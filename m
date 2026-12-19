Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697533;
	b=Pxf03XPgd87roKWPpDOIot2XyNr5cQOogT66vYX9BlWXn6ycA7zU2GkKhLEbVPevvbYZ
	 PjLUnXnUvJOWdgRao4qI/VTiZC5OtGOPI6tmT6fMTtZS1LN53Pw5r4dp7dVxOAOQKVO9v
	 7Gcu+h263srvE5+kaeel2qUHAY8Ig38Yg3g23rMqBmfHft9ZolglqRnQ2kpKPtInexLDy
	 rbSs3vJEJJ1wzvsaob59O35WmjBoQh+WzzHcr6lmDKTsGSv6MgFHpTJYeWgzwecj8640k
	 xE+GP6P/YGgZPHbG8jdaWoptTRHclPpiL4Mfbfwmt02Y9M2sUpD9N74P02KSDb2l5EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Y2kMsHvXv77NXXzUXi1Dd2bKqpIQ9fv3apq0hBf0KAI=;
	b=z3MwSj2JthQ7B0oc/DHhNoMCsFd2HuWCttApxTLvcG690duQ48p49kMCh3DlzcP7y6Fy
	 BaAMRj23X3bWYsZBJ6T5NZRKcHXVkM/s8rVz6LFRKIHqCUHw+RLonRmcBq0QSoOrbHTNU
	 u1RqKZOTJPwxA623wmSlZ3sLhWRfuA3FBpjINQT61mEPyA+BKnsqIAWohSKxE2DZn7dIb
	 Zvvw4iyEJBV2LUtLyMyuyCAyRdvQmc5JK4/MysfQSr5qrYZGcmEqOVsTn7cknhUjb6l6/
	 tPdAO+B04NNqChJlVsMVtXoTEZvnXHhEShkBsVIGHhD8lGAbbnjo20I828YAWT884eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRh82zDi;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37699606A32F
	for <linux-gpio@vger.kernel.org>; Sat, 19 Dec 2026 16:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37699606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRh82zDi
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a456f1491so8873431eec.1
        for <linux-gpio@vger.kernel.org>; Sat, 19 Dec 2026 08:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697532; x=1798302332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2kMsHvXv77NXXzUXi1Dd2bKqpIQ9fv3apq0hBf0KAI=;
        b=mRh82zDisHHKU7CbrVIyQ4Limfwuca5EZurmUAbLsTSSJvsD200tmlOd9kqalTfGjQ
         tn4H1AR5fvOXkSmXkkylU/h52lQpAk6eYmj+vZr7rsUJMZhfs5DU6+rghs1yHaz78aOF
         npUxWq1JaxBFt2HQF3KXvL+4LBk3c8O38EIP6VJ30kwgQxFUKLWyeusIB35eEAD4K1+n
         dR+d5WGU97eTdcq25W4soANc3J9TmRxqWZnLv+QnwHhbATSYRhJf6Df6603Z5pqPc9kb
         hIRd8HpwFMLi6ARrwaJbLLiqTboaNHkHnR68MlRCvY4ztY8u/DRFYBtSFO7Z0Z6VGKzp
         nnFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697532; x=1798302332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y2kMsHvXv77NXXzUXi1Dd2bKqpIQ9fv3apq0hBf0KAI=;
        b=RpVlXriQkNMwnwTVChcAPgeIR5dfeLMlnaiCGsE7ERFfSlJ1ZlYXNviuJRSFo8rCn1
         OpgRWJkd0J0wcHGhAmERqMeNxatfBVApF2gQ+32Eb3nV5R7g/QOizEVdrf3xQ41ZfeGU
         aPmccOLXPOIKK65vAw6xdB6CdgDyCPe1To6MuBHtYUVU2sgRTYhFHwwcy1T1vMFakVHf
         BmEgPiv+Vx8EfRw5wwW11SxLdFi9ta2d9H8ikKnchpRuF9O/U6OtUtFbb80/aD3Lwb2w
         DS5iQDQHDpb/kk9gxize1YA35BxLncyuwMp4hh/tf9f8U4XBS02Gqzd2gqZkDw6DpPQq
         a9bQ==
X-Gm-Message-State: AB4q+uFwd8+omGxqNHnMex5zPVcUmac8Jz+3G1AkQXngxUqy9ZdL/wkE
	dV1INf5QP6I/KV0nBx0iIxArXaQ81753x38VgJDXTv3G9eKMbnoOjoOLS01UbCzdluQ=
X-Gm-Gg: AZFdTZfF/RBqHg4dmJgLiK/94WFwTxSiaqDAJmk9SOcpaYxl5+06at4QSrC38RySFWD
	mCs5nA7e+meKVCW2Zimkuv6EbjSVOoZ88aNaduVHHw+7U+xGsOsJRKy6MKdw8LudsCqUvQc2G1y
	hW7kaOyzF+KHK3IxlOzE6Y64NATdp5HnhyxohVl2y3FtFEUD2rGb1/ngjvA8zJSYNeRZ7xNNOoM
	bD7kVYqGGEhhL+Gj/Q61lOzsg3Eo4PhvvZ3Up6z3Z6e+2UkmxiAHyEQcql2XW8fVvBw2mHIU4eo
	S48ISdxQ/5aVgwIOXaUi2mJtusBhe+qPf8QT0dI+lneWwNmh5gjfBgfEEVfElhQQceztlCiPHkJ
	nyvCrcs68zXUN2i5DvhRbF8zpQBLXCLE0FfPHm/L3R03Nz+nwbCJk+iCWx+fW0Q7ldXK8sTouyI
	ufcGzso3MfpFQic8d26ptbvALBllL3YN1tNG5WRyae0VyvkbnGaJKiuJ9sf5n32uwTxo1SBtIgH
	2rwmqQMG7SJEUBXgRzvASr+pV2RYPKaeeqy68N26ykCoQA1tiwXvbVDolkgXtIJs7oogTnwOY97
	9Q9Ucooa5dB3737FZl0kc0Z7qRFXZmppgQH+JcAsp64EEBcd5+K3YQDtb+iaWjD+pG+PGbBEF0H
	bC6oKy1F9y+RUqIQEStx2WR7XT3KEAPAcD1P2J1QPDGVa/x8R+k0P+0m7rydp5R1OvTaKduaava
	1jCLbcSZCw4OXGd/7SGqjakjhr7bg09znp5iCUdSuDMDVaVI8Mt2WsL0OXkyiU6roR9nd7edcdo
	hCSjNPpwLk1UZCvUnV+aln2LcPY3xFxvQYebucbSin82xBN9rS4R7LmD8hqhlYluNk5hO83DPLL
	G+xYXqFzewHwpxY+kJraA/4Olj/k5YJDwE4b+UWK+Vqhm3g=
X-Received: by 2002:a05:7300:50a:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38a9a01993cmr3358028eec.9.1797697532161;
        Sat, 19 Dec 2026 08:25:32 -0800 (PST)
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm7165482eec.0.2026.12.19.08.25.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:25:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: linux-gpio@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [libgpiod][PATCH v2] tests: edge-event: fix races when reading more events than queued
Date: Sat, 19 Dec 2026 08:25:30 -0800
Message-ID: <20261219162530.501025-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040610.1702138-1-khem.raj@oss.qualcomm.com>
References: <20261210040610.1702138-1-khem.raj@oss.qualcomm.com>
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

reading_more_events_than_the_queue_contains_doesnt_block toggles one
simulated line seven times with a 500us sleep after each toggle and then
expects a single read of up to twelve events to return all seven. On a
slow or loaded machine (e.g. a QEMU guest running the test suite) this
fails:

  tests-edge-event.c:608:...: assertion failed (ret == 7): (6 == 7)

There are two races. gpio-sim raises the line interrupts through
irq_sim, so two changes of the same line that happen before the
interrupt is handled are delivered as one interrupt and one edge is
lost. And the events are queued asynchronously, so the last ones may not
be there yet when the read happens.

Keep the single-line test, but wait for an event to be pending and then
only require that the read returns between one and seven events without
blocking. Drop its final check that the queue is empty, which a late
event can also break.

Add a second test that generates one edge on each of seven lines, so
none can be merged, and reads until all seven have arrived: it waits for
an event to be pending before each read and asks for more events than
are left every time. Each read has to return the queued events without
blocking, and no further events may be pending at the end.

Fixes: b7ba732e6a93 ("treewide: libgpiod v2 implementation")
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
Changes in v2:
- Keep the single-line test instead of replacing it. Its read now waits
  for a pending event first (so it can't block when nothing is queued
  yet) and requires one to seven events. I went with at least one rather
  than more than one: under heavy load gpio-sim can merge all seven
  toggles into a single edge, and that is the flake this patch is about.
- Add the seven-line variant as a separate test.
- Use num_events consistently.
- Fix the author address to match the Signed-off-by.
- Add the Fixes tag.
- Link to v1: https://lore.kernel.org/linux-gpio/20261210040610.1702138-1-khem.raj@oss.qualcomm.com/

 tests/tests-edge-event.c | 65 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 64 insertions(+), 1 deletion(-)

diff --git a/tests/tests-edge-event.c b/tests/tests-edge-event.c
index 6c7ce20..53416bc 100644
--- a/tests/tests-edge-event.c
+++ b/tests/tests-edge-event.c
@@ -604,9 +604,72 @@ GPIOD_TEST_CASE(reading_more_events_than_the_queue_contains_doesnt_block)
 	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
 	g_usleep(500);
 
+	/*
+	 * gpio-sim may merge changes of the same line that happen before its
+	 * interrupt is handled, and the events are queued asynchronously, so
+	 * on a slow machine fewer than seven may be queued. Wait until at
+	 * least one is pending, then the read must return what is there
+	 * without blocking.
+	 */
+	ret = gpiod_line_request_wait_edge_events(request, 1000000000);
+	g_assert_cmpint(ret, ==, 1);
+	gpiod_test_return_if_failed();
+
 	ret = gpiod_line_request_read_edge_events(request, buffer, 12);
-	g_assert_cmpint(ret, ==, 7);
+	g_assert_cmpint(ret, >=, 1);
+	g_assert_cmpint(ret, <=, 7);
 	gpiod_test_return_if_failed();
+}
+
+GPIOD_TEST_CASE(reading_more_events_than_queued_on_many_lines_doesnt_block)
+{
+	static const guint offsets[] = { 0, 1, 2, 3, 4, 5, 6 };
+	static const gint num_events = G_N_ELEMENTS(offsets);
+
+	g_autoptr(GPIOSimChip) sim = g_gpiosim_chip_new("num-lines", 8, NULL);
+	g_autoptr(struct_gpiod_chip) chip = NULL;
+	g_autoptr(struct_gpiod_line_settings) settings = NULL;
+	g_autoptr(struct_gpiod_line_config) line_cfg = NULL;
+	g_autoptr(struct_gpiod_line_request) request = NULL;
+	g_autoptr(struct_gpiod_edge_event_buffer) buffer = NULL;
+	gint ret, total = 0, i;
+
+	chip = gpiod_test_open_chip_or_fail(g_gpiosim_chip_get_dev_path(sim));
+	settings = gpiod_test_create_line_settings_or_fail();
+	line_cfg = gpiod_test_create_line_config_or_fail();
+	buffer = gpiod_test_create_edge_event_buffer_or_fail(64);
+
+	gpiod_line_settings_set_direction(settings, GPIOD_LINE_DIRECTION_INPUT);
+	gpiod_line_settings_set_edge_detection(settings, GPIOD_LINE_EDGE_BOTH);
+
+	gpiod_test_line_config_add_line_settings_or_fail(line_cfg, offsets,
+							 num_events, settings);
+
+	request = gpiod_test_chip_request_lines_or_fail(chip, NULL, line_cfg);
+
+	/* One edge per line, so that the simulator can't merge any of them. */
+	for (i = 0; i < num_events; i++)
+		g_gpiosim_chip_set_pull(sim, offsets[i], G_GPIOSIM_PULL_UP);
+
+	/*
+	 * The events are queued asynchronously, so read until all of them
+	 * have arrived, each time waiting for one to be pending and asking for
+	 * more than are left: every read has to return the queued events
+	 * instead of blocking.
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
