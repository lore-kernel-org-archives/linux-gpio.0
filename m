Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584336;
	b=SkLYZ/U7d6Iw+/uAHx52j7vK5H0h8Gh3V9qaFzANMSeQVmqR48COAR+d9Dp6Y1k1/68n
	 PKKhmMBHq+RxmzI8J7vRj299hUtg9E+cyVmXM0aWbNMuvlHztig8CIgsVPyEZNeLURDaG
	 HykxoNbYj29NTPkDNU7hwO5uETIJhIMCt89xqkKSpd3eBtREP/CrKEqj7b5lsGZ6lSSxK
	 UzSO9JR3D81091UP19YKp/AoAc9vniQk4GdU7IEIPX1b9C5JPVn19BI0Nhstdq3tIEuCf
	 TQqhUVvpLBBsy11NI2bn1/1MvGKlHPpTzsH7FshtjsVCUpmpCmtlsNJulo9sZzbA1TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GC+cQ5WwE6uATtmyfc8aj075ycmCQq7T4Nq6SE6CTQc=;
	b=kFWd407W80d9m5krGaWzZfdvtjlCKtUQPdiarI+zOnBwoQ7aDrBqAsu03pBpKFsL6QGC
	 4za/o+xVkOnyWOvg1oVtfaEVgdQ+b7cvrlzftlfInMWAR7QLEL+JkXRQ153PgutkeTpGj
	 YnlDiNiBx6FnJbfSVMFaFu1RySi1P4riaq6NEvrPhzYBp8sYp5kfW4ZXSsaRWfffinWxS
	 2duHIwsypwAfWaHJM54oMI84UeFnbhI5nkn10tFpH5l6QcrzanULL/23EhoEc8QNCaWuo
	 aycugXPrDhJcOn6qyhwWxlK3IvHVg0xLxNUqE0ZRG4Gs7vl8cubdf917mo7nzKMnaiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c01e+mGT;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCB2606A68C
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 22:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCB2606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c01e+mGT
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b589050416so4834834c88.0
        for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 14:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584335; x=1799189135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GC+cQ5WwE6uATtmyfc8aj075ycmCQq7T4Nq6SE6CTQc=;
        b=c01e+mGTEdXdxEfJvVpRkK9hxhynmmtMbvh1M8rxbExjtTxWAE3f8PWlgeBr71964j
         TooaFvvwE/C49/YaCQXFLmgCCaWuRqeRiGymLBV0bUMbv/FI/2ymL763HDHjGCkIz2JQ
         ZRcIZHvBe+psBLVZCkLU5Sbal58SS4O08AMadO9VoQ98h6Sl4YJU2t9gix6IglGX+Bl2
         nGKOarX9ZYHNG2CYbdrY5nwDMNzZUMQkPxxwsdoF0yv9H1Q5cv4TyJ1wozjMkFYXG7Wx
         vRfJ80kko8abX8oEjmuyejvVgMvqySm4zT81qbqeZXTpuE+NuDz/ne2A9kDJKb00EgSc
         XeFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584335; x=1799189135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GC+cQ5WwE6uATtmyfc8aj075ycmCQq7T4Nq6SE6CTQc=;
        b=e6gb5rp8UhPErfTPbTxwP5yRuXmuJJkL5+L8qhs7WKyfxk4R1Hd0BZmFah4xo7Gc9f
         h8u+V7dqN1Xanq0paOVHIiJYOiB49BZ0SeAFwv/uG3SHnGzYb8LFeesZYIYPYKg1U668
         T2ehjxz4Fg5uBcSY4r8Vhbjp/d3LBr7v/8wvusVXM/FKiX7s7leI6IOrycYAET45YFiM
         ho64JEGfYmUcNzHG5XCs+VMnS7uSZTkWYltMNAYw+XeBVo8KadG6OxOx9np4bfCHkHfj
         z+0m+/OVkrIbNB26iK2MZ5LSThYaeCHX0nlC/VoXODxxdYs2N6lENrEk1kDNCUzT4gBl
         wT6Q==
X-Gm-Message-State: AB4q+uGqobnkdF6eNjENL2jE7+Atum4GyqAgol4V/ueadrPkhmYo+F1t
	vikoYP/lqb1huGE9gHPfp+fGnU5oUpdAXxZmvzuJhcfI8fKhwKdn1OvcAWpzVLbDfzI=
X-Gm-Gg: AZFdTZcG6HowJArzuVYK/C1bZ18kqqrsEnBqyocVzCBK3roevgYC2ruIyg9z3PGK4PO
	xb04Wfwj9KoXt66PbMkvu7bhwaHUd1IsxucggXgVZyFTtDtQlFXDneNQoH+iCqh4ighl8Ztd+tn
	L8L7azU6xSE2Rej3xWZLp4zEcBzpUUZrwcUK12ygK+WzHcEMMCEgbQ+yxGBAQXOVaxcnRzz56Vm
	Fpoy+yEoJZJWlYkLSAy+PRxa/NN1VSkXxDRJpk4qjzslJtI/RMHzexaqIeszJ6Es6FxDFvDRVoH
	boItt0KH+Ho9/5W7WULMDqbiA0G7D8J/ZU4NPNszjIEg5s7tL/FRIbf0KJ/EHzLahN+/h3naTGr
	kvOmKaUCZwVJDSeTDST1tz5rLpttRaa7ssyZOCkxip1zkjmhYVy8y5bGcTqzeZW6dBL+BJOdF2p
	XkD+V/cdHEriZmrE2hqQ0SqIPN63duRdyS3KNsnOow9ZNwcHB+MHLB8hI2CqSOiTlgwcFQYbGn8
	czZodtp9BeW3XyWwnq8uu9DAn6X7NbldzeYYbMEHisZXDBmd6AK0RUmeSgc+qvxFF/OYIeTh/HW
	O9+pbtK8kvvW/ozuXq6gVs5BZc+dK+2y0ntzXhCwzevQXMcNPfaW9hZ4inPv9AzMgTCmvbe/p2+
	N0scLwkzNsM/YYCMNXgfxL3unCGv6ajbAQGowyaxTZPEH2J2MTuOPMeUXzATMwtGfgtCKvJT8kZ
	UxBPzDO9CNesvhpYvOxPp9qavOulA1mGWOmc4QTmbNRxKmoRwsM8f6t0S+QxWEx0U49VwoedI1Z
	sQCrSZUE8iBnGlHdbw+wLe/Q/69AkFO4FfAu1xZvmAUMMlRyRNkfxtOsillOfj4p6wdc2y2+91I
	ZMi9m6VIw3ZmLd8eiw==
X-Received: by 2002:a05:7022:b053:10b0:1b7:8073:c15e with SMTP id a92af1059eb24-1c9b6d54b05mr26154386c88.17.1798584334865;
        Tue, 29 Dec 2026 14:45:34 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm93492381c88.7.2026.12.29.14.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:45:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: linux-gpio@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [libgpiod][PATCH 1/4] tests: edge-event: don't depend on event order in the seqno tests
Date: Tue, 29 Dec 2026 14:45:28 -0800
Message-ID: <20261229224531.3780706-2-khem.raj@oss.qualcomm.com>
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

The seqno tests in the core library and in the GLib bindings raise
offsets 2 and 3 one millisecond apart and expect to read the event for
offset 2 first. On a loaded QEMU guest the GLib test failed with the
events swapped:

  tests-edge-event.c:219:_gpiod_test_func_seqno: assertion failed (cb_data.first_offset == 2): (3 == 2)
  tests-edge-event.c:223:_gpiod_test_func_seqno: assertion failed (cb_data.first_global_seqno == 1): (2 == 1)

The sequence numbers themselves were right: offset 2 had global seqno 1
and offset 3 had 2. The kernel assigns the global seqno in the hard
interrupt handler (edge_irq_handler()) but queues the event from each
line's interrupt thread (edge_irq_thread()), so events on two lines can
be queued in a different order than their sequence numbers.

Match the two events by offset instead of by arrival order, and keep
checking that offset 2 got global seqno 1, offset 3 got 2, and that both
have line seqno 1.

Fixes: b7ba732e6a93 ("treewide: libgpiod v2 implementation")
Fixes: e090088c21b7 ("bindings: add GLib bindings")
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 bindings/glib/tests/tests-edge-event.c | 66 ++++++++++++-----------
 tests/tests-edge-event.c               | 73 ++++++++++++--------------
 2 files changed, 70 insertions(+), 69 deletions(-)

diff --git a/bindings/glib/tests/tests-edge-event.c b/bindings/glib/tests/tests-edge-event.c
index 4368e0f..27b976d 100644
--- a/bindings/glib/tests/tests-edge-event.c
+++ b/bindings/glib/tests/tests-edge-event.c
@@ -114,38 +114,42 @@ GPIOD_TEST_CASE(read_both_events)
 
 typedef struct {
 	gboolean failed;
-	gboolean first;
-	gboolean second;
-	guint first_offset;
-	guint second_offset;
-	gulong first_line_seqno;
-	gulong second_line_seqno;
-	gulong first_global_seqno;
-	gulong second_global_seqno;
+	guint num_events;
+	gboolean seen[2];
+	gulong line_seqno[2];
+	gulong global_seqno[2];
 } SeqnoCallbackData;
 
+/*
+ * The kernel assigns the global sequence number in the hard interrupt handler
+ * but queues the event from the per-line interrupt thread, so edges on two
+ * lines may be read in either order. Match the events by offset.
+ */
 static void on_seqno_edge_event(GpiodglibLineRequest *request G_GNUC_UNUSED,
 				GpiodglibEdgeEvent *event, gpointer data)
 {
 	SeqnoCallbackData *cb_data = data;
+	guint offset, idx;
 
-	if (!cb_data->first) {
-		cb_data->first_offset =
-			gpiodglib_edge_event_get_line_offset(event);
-		cb_data->first_line_seqno =
-			gpiodglib_edge_event_get_line_seqno(event);
-		cb_data->first_global_seqno =
-			gpiodglib_edge_event_get_global_seqno(event);
-		cb_data->first = TRUE;
-	} else {
-		cb_data->second_offset =
-			gpiodglib_edge_event_get_line_offset(event);
-		cb_data->second_line_seqno =
-			gpiodglib_edge_event_get_line_seqno(event);
-		cb_data->second_global_seqno =
-			gpiodglib_edge_event_get_global_seqno(event);
-		cb_data->second = TRUE;
+	offset = gpiodglib_edge_event_get_line_offset(event);
+	if (offset != 2 && offset != 3) {
+		g_test_fail_printf("unexpected edge event on offset %u", offset);
+		cb_data->failed = TRUE;
+		return;
 	}
+
+	idx = offset - 2;
+	if (cb_data->seen[idx]) {
+		g_test_fail_printf("duplicate edge event on offset %u", offset);
+		cb_data->failed = TRUE;
+		return;
+	}
+
+	cb_data->line_seqno[idx] = gpiodglib_edge_event_get_line_seqno(event);
+	cb_data->global_seqno[idx] =
+		gpiodglib_edge_event_get_global_seqno(event);
+	cb_data->seen[idx] = TRUE;
+	cb_data->num_events++;
 }
 
 static gpointer rising_edge_events_on_two_offsets(gpointer data)
@@ -210,16 +214,16 @@ GPIOD_TEST_CASE(seqno)
 			      rising_edge_events_on_two_offsets, sim);
 	g_thread_ref(thread);
 
-	while (!cb_data.failed && (!cb_data.first || !cb_data.second))
+	while (!cb_data.failed && cb_data.num_events < 2)
 		g_main_context_iteration(NULL, TRUE);
 
 	g_source_remove(timeout_id);
 	g_thread_join(thread);
 
-	g_assert_cmpuint(cb_data.first_offset, ==, 2);
-	g_assert_cmpuint(cb_data.second_offset, ==, 3);
-	g_assert_cmpuint(cb_data.first_line_seqno, ==, 1);
-	g_assert_cmpuint(cb_data.second_line_seqno, ==, 1);
-	g_assert_cmpuint(cb_data.first_global_seqno, ==, 1);
-	g_assert_cmpuint(cb_data.second_global_seqno, ==, 2);
+	g_assert_true(cb_data.seen[0]);
+	g_assert_true(cb_data.seen[1]);
+	g_assert_cmpuint(cb_data.line_seqno[0], ==, 1);
+	g_assert_cmpuint(cb_data.line_seqno[1], ==, 1);
+	g_assert_cmpuint(cb_data.global_seqno[0], ==, 1);
+	g_assert_cmpuint(cb_data.global_seqno[1], ==, 2);
 }
diff --git a/tests/tests-edge-event.c b/tests/tests-edge-event.c
index 6c7ce20..4ad12c0 100644
--- a/tests/tests-edge-event.c
+++ b/tests/tests-edge-event.c
@@ -458,7 +458,9 @@ GPIOD_TEST_CASE(seqno)
 	g_autoptr(GThread) thread = NULL;
 	g_autoptr(struct_gpiod_edge_event_buffer) buffer = NULL;
 	struct gpiod_edge_event *event;
-	gint ret;
+	gboolean seen[2] = { FALSE, FALSE };
+	guint offset;
+	gint ret, i;
 
 	chip = gpiod_test_open_chip_or_fail(g_gpiosim_chip_get_dev_path(sim));
 	settings = gpiod_test_create_line_settings_or_fail();
@@ -477,43 +479,38 @@ GPIOD_TEST_CASE(seqno)
 			      rising_edge_events_on_two_offsets, sim);
 	g_thread_ref(thread);
 
-	/* First event. */
-
-	ret = gpiod_line_request_wait_edge_events(request, 1000000000);
-	g_assert_cmpint(ret, >, 0);
-	gpiod_test_join_thread_and_return_if_failed(thread);
-
-	ret = gpiod_line_request_read_edge_events(request, buffer, 1);
-	g_assert_cmpint(ret, ==, 1);
-	gpiod_test_join_thread_and_return_if_failed(thread);
-
-	g_assert_cmpuint(gpiod_edge_event_buffer_get_num_events(buffer), ==, 1);
-	event = gpiod_edge_event_buffer_get_event(buffer, 0);
-	g_assert_nonnull(event);
-	gpiod_test_join_thread_and_return_if_failed(thread);
-
-	g_assert_cmpuint(gpiod_edge_event_get_line_offset(event), ==, 2);
-	g_assert_cmpuint(gpiod_edge_event_get_global_seqno(event), ==, 1);
-	g_assert_cmpuint(gpiod_edge_event_get_line_seqno(event), ==, 1);
-
-	/* Second event. */
-
-	ret = gpiod_line_request_wait_edge_events(request, 1000000000);
-	g_assert_cmpint(ret, >, 0);
-	gpiod_test_join_thread_and_return_if_failed(thread);
-
-	ret = gpiod_line_request_read_edge_events(request, buffer, 1);
-	g_assert_cmpint(ret, ==, 1);
-	gpiod_test_join_thread_and_return_if_failed(thread);
-
-	g_assert_cmpuint(gpiod_edge_event_buffer_get_num_events(buffer), ==, 1);
-	event = gpiod_edge_event_buffer_get_event(buffer, 0);
-	g_assert_nonnull(event);
-	gpiod_test_join_thread_and_return_if_failed(thread);
-
-	g_assert_cmpuint(gpiod_edge_event_get_line_offset(event), ==, 3);
-	g_assert_cmpuint(gpiod_edge_event_get_global_seqno(event), ==, 2);
-	g_assert_cmpuint(gpiod_edge_event_get_line_seqno(event), ==, 1);
+	/*
+	 * The kernel assigns the global sequence number in the hard interrupt
+	 * handler but queues the event from the per-line interrupt thread, so
+	 * the two events may be read in either order. Match them by offset.
+	 */
+	for (i = 0; i < 2; i++) {
+		ret = gpiod_line_request_wait_edge_events(request, 1000000000);
+		g_assert_cmpint(ret, >, 0);
+		gpiod_test_join_thread_and_return_if_failed(thread);
+
+		ret = gpiod_line_request_read_edge_events(request, buffer, 1);
+		g_assert_cmpint(ret, ==, 1);
+		gpiod_test_join_thread_and_return_if_failed(thread);
+
+		g_assert_cmpuint(gpiod_edge_event_buffer_get_num_events(buffer),
+				 ==, 1);
+		event = gpiod_edge_event_buffer_get_event(buffer, 0);
+		g_assert_nonnull(event);
+		gpiod_test_join_thread_and_return_if_failed(thread);
+
+		offset = gpiod_edge_event_get_line_offset(event);
+		g_assert_true(offset == 2 || offset == 3);
+		gpiod_test_join_thread_and_return_if_failed(thread);
+		g_assert_false(seen[offset - 2]);
+		gpiod_test_join_thread_and_return_if_failed(thread);
+		seen[offset - 2] = TRUE;
+
+		g_assert_cmpuint(gpiod_edge_event_get_global_seqno(event), ==,
+				 offset - 1);
+		g_assert_cmpuint(gpiod_edge_event_get_line_seqno(event), ==, 1);
+		gpiod_test_join_thread_and_return_if_failed(thread);
+	}
 
 	g_thread_join(thread);
 }
