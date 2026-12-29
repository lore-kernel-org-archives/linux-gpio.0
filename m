Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584338;
	b=PJ5PxgVFNl6nZ6vGSF/ZQuxeiUm2yq7VIVGJEecWbjCv0mfVSF1l67vyj+l8JrJiY3/e
	 PQYzLSRMvhTel+mRiBrSRTMgKt8SPiIOj7teOdH+ubOIOsENRs6Lzx55GZAK2M3tJNMXB
	 ild2EVUlgudf9SClen9eHyBttpIfsT/424dSLoUPbXAkbiaGWeZ1GgBbUf9Wc/tHs84x6
	 hMlOR8XN8nxGt+hO0SRiNjqVoKJvYCZlCpAa36XlSmzi2WDfMRosAahCnhX4AZPIGTxTJ
	 cwtv0lF8rnC+05kl0o3TC0XkSXKf3JcWU8OjMceLf5cSAAvy2PAZNBkd+fwa8oCNvYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=smcWiFRZoj1kQ6wDlr2o902Rqg6slm1QwnkF82esUIo=;
	b=fQ6veilmcMUuALs5d/F4KF6iUJ1I29vqW6M0fjjyU9/d0JM4gWpWPdbVdXEZlOAv8He8
	 PgwxPOy1wg+/Q29m/A8+/buVjTnb8iAgpbz4LUScwdOW8LStpwLEkOJ/jSz2jNnkXsanw
	 6Re1fEVM9CJI/8LXaDRILe2NIdJzZg7iRrjMrq333idFImFjMUBLyBykZfEFc9mry+Yyw
	 B+21t79imLFdS3XwdGfZkUQks0cdndQdsyDasMXu+XWsYjgHiLx7EmlpQTn1c1vA8URII
	 /sfTSscWFVIl3f03VkLKEMr23O7EfNgKSIebBwirsB5XdjtEVlx34aZhOF7T3buE7Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4dZ6THT;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F694606A682
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 22:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F694606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4dZ6THT
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1d6231bbce7so920011c88.0
        for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 14:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584337; x=1799189137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=smcWiFRZoj1kQ6wDlr2o902Rqg6slm1QwnkF82esUIo=;
        b=P4dZ6THT+g73EFojjpNAHzYSQNhHBDvv67m3kNoRTflYzv4m0qPeiMMHTEmXaPnZYI
         VbdKwXqU15Yf3tG3h/Q1LnNU2Vt1xr4axONPv7lM+WLcIZiP1pAWqrYYOttAURuythpQ
         u3ZP4UkHcAxFS45AUU3M5dhohamEzXNSNkifnGLaslIyvKb8DOPRLl+iaS+5bU4Zxctw
         osnvdvF2s+oFwJdHlcE66Y/6zxA7M887BLTUwD0/T5qKp2FN2oUH2WGigxGtJw4p1xm0
         vFs3HvfBbSTYAx9/yK1GBulh9HTwTSNorJeJcXOZ/g2WIt8nV1wP51SKo8Jv2tsMZqlO
         QJyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584337; x=1799189137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=smcWiFRZoj1kQ6wDlr2o902Rqg6slm1QwnkF82esUIo=;
        b=tejjw5cg79SNLfrIwPiRX0jolIhAk1m4H0KfzaxXeyf8G2bdpv4h4eMCg7CaFxf0b7
         f89rJcWdVB18VGPVMyN9dAR0Q4Ylx0+b9OssXpq+iOs2JwZAhL5sRd9l3vtV3PR+Hl5i
         Ik2zizk+WzsIwuX8+xrQpF3B43C7VWl1T6tPOAihY7nKVMjcrGuuxcVb6ZQSD5Ol7mjX
         g3em0Mf3kQuwe3vqK25KdJSW69iVac38ztc8y9VEAL6KmVnFigDyximnAqNXmZoDjPwK
         GLveujiBSctEsuf2/A4+YO5k8C++IYEFHTsboejqRA5kALdOwpOo1rm3ewmEDyrY9SAs
         JNWQ==
X-Gm-Message-State: AB4q+uFHL1DkFvfVYHaXFR0IGDwlZFk7dZ5GGJqsHg8pjbIe3LZpiL1o
	WrXUhUWyqqrecKi+TOq/h+TJxwE/bdGafyShVNMoWXhjbrAZfyLiTIJEWIQvXivC4IY=
X-Gm-Gg: AZFdTZe27l2RqYiip6d8SxRm3tOC8nZw1IA3FRHpoxF05wrS86iRL6Y83EYi4QJM7Zs
	mQ3FGAaU9QHWhqWzHQPpqwpaQd/PQ4iH2dS0SD4tyu+7kSuDk2tOp+TDigqGLggPqn1nkeb+KhM
	IxDXn3B9+LFul5zM2T7v5PX8saSh9uZRUwFtiODD9gMY5j4ZVKR03yYQoac+njwD/d8r8TazyJa
	m0soBU/P73hvwBX1Ddewnilj1gl5MrhZuolkRYESr/jvOYxI3IywvwkuH9L4XOrYIavO3iw7IDP
	iOt4xsB8BDvogXMyLl2qqKxJXCFwr503TXdiCbAhI0feWqkb8Q7K1Vmq+S/KhUc+nVEk9YsYT4U
	K+73tBO0Vw+wq/7z65q9GbpwuSFlBshQVsvgf22bMn16TP0Yark6M1Yf4CvXmAklS1kY02ch15h
	UlnD7AVKA7w3FsevN58ShoNIuoBj524WuRGq9JWRyNDAxdbMx5oEyB4cNSPUbw1eGy2VroDL8Uc
	Tzv640SRcVT5MAEFjgDoNOZc3fkAxMUU+Lv+g/kRUb2q0HE9GjnyvChsvUbKHqA67Zr7rzr8itn
	O+CS4r21DhkIQXou/G+Uwa2vSyLvLJPm9MmWuHId4i3v7HWIe9MgTsX8qIUktujnL0jhCOBqoUH
	fjl+YHbiwdf2PPXJxazqp3XYX2aHzZXTxMXXZAsThDMxaIDWXa1QoX09/dhGDC3nwt8APZfOVpT
	t6QRrSmIwYC/5RQ40rzqG2xoqkBWvFotU3yQgIGbgfmWxEW1az5OpDxJrWr90lfc+r9Vnkz/OB1
	8XgjVa0bruT7napekG9fw6eUEYAMbbqaQq5xUVsWwKY9pciOoz4xAwkZlHEgFu02I3vACGS6EhO
	3cQhOZEc123fOX0CwQ==
X-Received: by 2002:a05:701a:6990:20b0:1b6:21e8:bb7 with SMTP id a92af1059eb24-1c9b93e26f0mr24582283c88.26.1798584337242;
        Tue, 29 Dec 2026 14:45:37 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm93492381c88.7.2026.12.29.14.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:45:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: linux-gpio@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [libgpiod][PATCH 3/4] tests: edge-event: wait for the rising event before the falling edge
Date: Tue, 29 Dec 2026 14:45:30 -0800
Message-ID: <20261229224531.3780706-4-khem.raj@oss.qualcomm.com>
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

The tests reading both edges of a line pull it up and, 1 ms later (30 ms
in the C++ tests), down again, whether or not the first event was read.
On a loaded QEMU guest the GLib test failed now and then:

  timeout while waiting for edge events

With both edges enabled the kernel takes the timestamp in the hard
interrupt handler, but derives the event type from the line level it reads
in the interrupt thread (edge_irq_thread()). If the thread only runs once
the line is low again, the rising edge is reported as a falling one. The
GLib test then never sees a rising edge event and the C and C++ tests find
a falling edge event first.

Pull the line down only after the rising edge event was read. Keep using a
thread in the C tests as they check that waiting for and reading an event
blocks until it arrives.

Fixes: b7ba732e6a93 ("treewide: libgpiod v2 implementation")
Fixes: e090088c21b7 ("bindings: add GLib bindings")
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 bindings/cxx/tests/tests-edge-event.cpp | 12 +++++--
 bindings/glib/tests/tests-edge-event.c  | 34 ++++++++-----------
 tests/tests-edge-event.c                | 43 ++++++++++++++++++++++---
 3 files changed, 61 insertions(+), 28 deletions(-)

diff --git a/bindings/cxx/tests/tests-edge-event.cpp b/bindings/cxx/tests/tests-edge-event.cpp
index db387be..961da63 100644
--- a/bindings/cxx/tests/tests-edge-event.cpp
+++ b/bindings/cxx/tests/tests-edge-event.cpp
@@ -111,7 +111,13 @@ TEST_CASE("waiting for and reading edge events works", "[edge-event]")
 
 		::std::uint64_t ts_rising, ts_falling;
 
-		::std::thread thread(trigger_falling_and_rising_edge, ::std::ref(sim), 2);
+		/*
+		 * With both edges enabled the kernel derives the event type
+		 * from the line level read in the interrupt thread. Only pull
+		 * the line down once the rising edge event was read or it may
+		 * be reported as a falling edge.
+		 */
+		sim.set_pull(2, pull::PULL_UP);
 
 		REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
 		REQUIRE(request.read_edge_events(buffer, 1) == 1);
@@ -121,6 +127,8 @@ TEST_CASE("waiting for and reading edge events works", "[edge-event]")
 		REQUIRE(event.line_offset() == 2);
 		ts_rising = event.timestamp_ns();
 
+		sim.set_pull(2, pull::PULL_DOWN);
+
 		REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
 		REQUIRE(request.read_edge_events(buffer, 1) == 1);
 		REQUIRE(buffer.num_events() == 1);
@@ -131,8 +139,6 @@ TEST_CASE("waiting for and reading edge events works", "[edge-event]")
 
 		REQUIRE_FALSE(request.wait_edge_events(::std::chrono::milliseconds(100)));
 
-		thread.join();
-
 		REQUIRE(ts_falling > ts_rising);
 	}
 
diff --git a/bindings/glib/tests/tests-edge-event.c b/bindings/glib/tests/tests-edge-event.c
index 27b976d..92a0d3d 100644
--- a/bindings/glib/tests/tests-edge-event.c
+++ b/bindings/glib/tests/tests-edge-event.c
@@ -10,21 +10,6 @@
 
 #define GPIOD_TEST_GROUP "glib/edge-event"
 
-static gpointer falling_and_rising_edge_events(gpointer data)
-{
-	GPIOSimChip *sim = data;
-
-	g_usleep(1000);
-
-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
-
-	g_usleep(1000);
-
-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_DOWN);
-
-	return NULL;
-}
-
 typedef struct {
 	gboolean rising;
 	gboolean falling;
@@ -76,7 +61,6 @@ GPIOD_TEST_CASE(read_both_events)
 	g_autoptr(GpiodglibLineConfig) config = NULL;
 	g_autoptr(GpiodglibLineRequest) request = NULL;
 	g_autoptr(GArray) offsets = NULL;
-	g_autoptr(GThread) thread = NULL;
 	EdgeEventCallbackData cb_data = { };
 	guint timeout_id;
 
@@ -97,15 +81,23 @@ GPIOD_TEST_CASE(read_both_events)
 			 G_CALLBACK(on_edge_event), &cb_data);
 	timeout_id = g_timeout_add_seconds(5, on_timeout, &cb_data);
 
-	thread = g_thread_new("rising-falling-edge-events",
-			      falling_and_rising_edge_events, sim);
-	g_thread_ref(thread);
+	/*
+	 * With both edges enabled the kernel derives the event type from the
+	 * line level read in the interrupt thread. Only pull the line down once
+	 * the rising edge event was read or it may be reported as a falling
+	 * edge.
+	 */
+	g_gpiosim_chip_set_pull(sim, offset, G_GPIOSIM_PULL_UP);
 
-	while (!cb_data.failed && (!cb_data.falling || !cb_data.rising))
+	while (!cb_data.failed && !cb_data.rising)
+		g_main_context_iteration(NULL, TRUE);
+
+	g_gpiosim_chip_set_pull(sim, offset, G_GPIOSIM_PULL_DOWN);
+
+	while (!cb_data.failed && !cb_data.falling)
 		g_main_context_iteration(NULL, TRUE);
 
 	g_source_remove(timeout_id);
-	g_thread_join(thread);
 
 	g_assert_cmpuint(cb_data.falling_ts, >, cb_data.rising_ts);
 	g_assert_cmpuint(cb_data.falling_offset, ==, offset);
diff --git a/tests/tests-edge-event.c b/tests/tests-edge-event.c
index d84c9bc..e711395 100644
--- a/tests/tests-edge-event.c
+++ b/tests/tests-edge-event.c
@@ -97,6 +97,33 @@ static gpointer falling_and_rising_edge_events(gpointer data)
 	return NULL;
 }
 
+static gpointer rising_edge_event(gpointer data)
+{
+	GPIOSimChip *sim = data;
+
+	g_usleep(1000);
+
+	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
+
+	return NULL;
+}
+
+static gpointer falling_edge_event(gpointer data)
+{
+	GPIOSimChip *sim = data;
+
+	g_usleep(1000);
+
+	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_DOWN);
+
+	return NULL;
+}
+
+/*
+ * With both edges enabled the kernel derives the event type from the line
+ * level read in the interrupt thread. Only pull the line down once the rising
+ * edge event was read or it may be reported as a falling edge.
+ */
 GPIOD_TEST_CASE(read_both_events)
 {
 	static const guint offset = 2;
@@ -125,8 +152,7 @@ GPIOD_TEST_CASE(read_both_events)
 
 	request = gpiod_test_chip_request_lines_or_fail(chip, NULL, line_cfg);
 
-	thread = g_thread_new("request-release",
-			      falling_and_rising_edge_events, sim);
+	thread = g_thread_new("rising-edge", rising_edge_event, sim);
 	g_thread_ref(thread);
 
 	/* First event. */
@@ -151,6 +177,11 @@ GPIOD_TEST_CASE(read_both_events)
 
 	/* Second event. */
 
+	g_thread_join(thread);
+	g_thread_unref(thread);
+	thread = g_thread_new("falling-edge", falling_edge_event, sim);
+	g_thread_ref(thread);
+
 	ret = gpiod_line_request_wait_edge_events(request, 1000000000);
 	g_assert_cmpint(ret, >, 0);
 	gpiod_test_join_thread_and_return_if_failed(thread);
@@ -394,8 +425,7 @@ GPIOD_TEST_CASE(read_both_events_blocking)
 
 	request = gpiod_test_chip_request_lines_or_fail(chip, NULL, line_cfg);
 
-	thread = g_thread_new("request-release",
-			      falling_and_rising_edge_events, sim);
+	thread = g_thread_new("rising-edge", rising_edge_event, sim);
 	g_thread_ref(thread);
 
 	/* First event. */
@@ -415,6 +445,11 @@ GPIOD_TEST_CASE(read_both_events_blocking)
 
 	/* Second event. */
 
+	g_thread_join(thread);
+	g_thread_unref(thread);
+	thread = g_thread_new("falling-edge", falling_edge_event, sim);
+	g_thread_ref(thread);
+
 	ret = gpiod_line_request_read_edge_events(request, buffer, 1);
 	g_assert_cmpint(ret, ==, 1);
 	gpiod_test_join_thread_and_return_if_failed(thread);
