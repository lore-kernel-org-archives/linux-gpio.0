Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584339;
	b=qlAELpqqrU3g/AAm6y4fmp1Ca1LVJw4Apsxn3/7fAFKYHXXXJTV9/uopo8ygvUw0ug4l
	 tWX/aooshZNUSn+1i2SJAq2SYfEt1FT1NNgW1KxzYL8ioRacfYuB/O5OzRlKf7oJnJoVQ
	 Y7KCPJnWrRMHjzqKcJcf0Q2e81STGmpfaV/d8gHZZIOraY4WaaEVIDgfYE/NIPIXDAHtx
	 006jp+23ll9g07o8evkqGsZRpDaroxmaO39rlJZKD0tLvkblY9uOfkv9+YMmbUXi2/WGi
	 deM5aBAxJI6GWYWOTqZ8RsixqUZ9bKw6FRQUPFswNxyorsKq1TgKESFvEsnyQza32Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hVH3PnUK3+C89e0z+Vz0xrCFjUbxwKEUQJpkRCBqlDE=;
	b=rAJaiwhfa/mIjznLSbq3aoQVKCGIdwQwt/lgwKrmqyp5bc7EYuAs+ySp4R/hdxieKIFl
	 bVB/zKRMKFALKWGoOJMXNHQMXckVKrpVPlxb6X01WalKKzW6iLXsWnlG9+Br3JWwlKx1j
	 baQ3BpRKrrxKUmt9FOYqP6kSNMtESM5oqttiFMWwtKllqk3lBEqFj+FztoQQbQKXAc/7S
	 EzZWMA9sYyg+d2UxksgkDdAiW2pjB0oN8O9s4xL9bI/0IaHjayaNDEpLJKddk/w8XOrW7
	 fTr/5oLy29hrtRGjr97Tf/ql9Atkj8A4vGFyZ5G5Brab6o5tNDsbS1QEDkg4J9sq9OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0iGaXtR;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40026606A68A
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 22:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40026606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0iGaXtR
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1d6231bbce7so920050c88.0
        for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 14:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584338; x=1799189138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hVH3PnUK3+C89e0z+Vz0xrCFjUbxwKEUQJpkRCBqlDE=;
        b=y0iGaXtRopV+TDRkKKmK3f2m9tdEiqWu6WM3vMTLBIrXHMXnDzxVroCQzasO2mwUVJ
         3YxmoTRGheI8ZNBsfsVrl8V1OOkCj5yAta5EjxRzxGfG7HK1lH3Zl29NX3+w6G28iGhZ
         V3X6fxff+4nRaRZ7JeN5nT33D4SyY9+NB4kMhHpdpSBFaZbDeKSVXkmFHfvkllaBbt6C
         WKwt0BpuxuO9bUVgIPKrpatZxU+OA7TfviPaUi0sXog2kobECQKIxrjDOairSFSW8Irz
         TLiyBQDUisdsJD8eDWy7GhrLN6DzgNdm2I2kXSdNhWsFhxyX6rU/cKP7SLAQeNpFK21c
         TIGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584338; x=1799189138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hVH3PnUK3+C89e0z+Vz0xrCFjUbxwKEUQJpkRCBqlDE=;
        b=nPpB20Q2N2JHK1VV6OmRipUDXPWjYzYeJJgxtmT1Sz2J+2CqDzFJ9/hk6hio0a6alk
         EVVJapJHE6StZq5mYEuEplngNxh8wkQq673cHm5wixXUPYVhPZc2QRbkmZjDPfn9f92+
         G8np89QxfekKo32KaOahxlN8J9QJ39gE9+Kk69ZpJI90WR5q5GIfBFFVeUCOY58GYM+0
         fyt/equGtnOjOgr9rrbe9QMoimHPjtitxs9fnfSEnGijjs55vI9vk5t0lSkQsKLLlOCQ
         i6nFKxiE8enpyfCFVTXKmUJJnCmJx24ZCl2MIqYUDyP94Rhhre/opZ26NonzEVZ5Sr1l
         K/GA==
X-Gm-Message-State: AB4q+uHjPEJpPLarKi7H8d2YqBWvzd5bTxU0OrTqc9FumtHM2v7ZopIY
	Qrty/zuL3bkpDIt6VXDNfkURicyZpvMuQnQZXnIYo2BCvK0COdCq63IdKlG9I4e68gs=
X-Gm-Gg: AZFdTZfAe1gBajESxuYWeSJQhzKVzHLJplUgVT72npil3mmIKHjN2kfp5O/FkDr0Jeg
	si3CiaeoHbkLCQ0FhdPz+j7oAwr/YgsBKjC6H7g/K3Ks6gtnNZWlel1xPt5FVFBLwPOav0a4VId
	KOvG1fRRcvx3OUxGf1jicjZNQQAK4YPF5zNQmJBosy//qByUBEaEbx5LaBDSMpBWhda4G7UTtB4
	sfhl++yl6rX3mHZJjSz2Zq+JKm1jxhGHscLofSG1QIV/ZqgiUWTa5e/E/gwpw8iYO3mEKAz67Yg
	blxf8/p9EGhk/fSxR7q+LQ2CSaKcDNtzc7kYSR5gXD9UjTswgqExJ6SVKQJFJYiCCqju01u60q3
	F2onXSHWsm1DRDIPRsCeZ64oB74T64Z6x84z6h2snsNRi7ik4QVXnil8aWB8Vvvy2toLmrL34i8
	LFWQcAjOTLelwxtksUcsXTbT0wZCk7YcN91h2ygqG/2/NobpBWYg3PGzK7Z85wdhGBeZnzfg54u
	DR/NNBUnsipK1u35GNrLSFV5hmFAg8fNCSye5Y0LSCHcFi4vzJiiQ+G/fj7NP8oVT3ToVtcFHbQ
	StFrOm1quK+rqSU3SmMPhNGgDM11Qt1q1ym9FQ1voD9d2EMWhVn4IRigRjWNwDkb1H/FzOao2Gp
	X446s0qKTO0aNB/d5eloufsfo7YT0JVbfTurgrq2uRcwzCW39nU93nouiZARslHly/hUKRJ3odb
	V/ghXT0PhM1Go3a7siUG7cedzX/7p03PHUMQUwE6fuO0Lz0G9hThODqhnxwSLvIXcs4tbntNHn+
	LA2KLHfS1BaECaYAWQs+WVmxHpzMDomPoPYUlc6B6fLq4ivSKsBuIHKxBrRFmJ8E1XmiYczegWr
	8sMPGNOvKkm653VuXLM=
X-Received: by 2002:a05:7022:29c:10b0:1c6:e24e:5efd with SMTP id a92af1059eb24-1c9b7db269amr24670835c88.13.1798584338315;
        Tue, 29 Dec 2026 14:45:38 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm93492381c88.7.2026.12.29.14.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:45:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: linux-gpio@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [libgpiod][PATCH 4/4] bindings: cxx: tests: don't expect all edge events in one read
Date: Tue, 29 Dec 2026 14:45:31 -0800
Message-ID: <20261229224531.3780706-5-khem.raj@oss.qualcomm.com>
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

"reading multiple events" and "edge_event_buffer can be moved" toggle one
simulated line three times with a 10ms sleep after each toggle and then
expect a single read to return all three events. On a loaded machine this
fails:

  tests-edge-event.cpp:261: REQUIRE( request.read_edge_events(buffer) == 3 )
  with expansion: 2 == 3

gpio-sim merges changes of the same line that happen before the interrupt
is handled, and the events are queued asynchronously, so the last ones may
not be there yet when the read happens.

In the first test generate one edge on each of three lines and read until
all of them have arrived. Don't depend on the order of events of different
lines. The second test is only about moving the buffer, so compare with
the number of events that was read.

Fixes: b7ba732e6a93 ("treewide: libgpiod v2 implementation")
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 bindings/cxx/tests/tests-edge-event.cpp | 69 +++++++++++++++++--------
 1 file changed, 47 insertions(+), 22 deletions(-)

diff --git a/bindings/cxx/tests/tests-edge-event.cpp b/bindings/cxx/tests/tests-edge-event.cpp
index 961da63..39cab24 100644
--- a/bindings/cxx/tests/tests-edge-event.cpp
+++ b/bindings/cxx/tests/tests-edge-event.cpp
@@ -4,6 +4,7 @@
 #include <catch2/catch_all.hpp>
 #include <chrono>
 #include <gpiod.hpp>
+#include <set>
 #include <sstream>
 #include <thread>
 #include <utility>
@@ -238,43 +239,64 @@ TEST_CASE("reading multiple events", "[edge-event]")
 	auto request = chip
 		.prepare_request()
 		.add_line_settings(
-			1,
+			{ 0, 1, 2 },
 			::gpiod::line_settings()
 				.set_edge_detection(edge::BOTH)
 		)
 		.do_request();
 
-	unsigned long line_seqno = 1, global_seqno = 1;
-
-	sim.set_pull(1, pull::PULL_UP);
-	::std::this_thread::sleep_for(::std::chrono::milliseconds(10));
-	sim.set_pull(1, pull::PULL_DOWN);
-	::std::this_thread::sleep_for(::std::chrono::milliseconds(10));
-	sim.set_pull(1, pull::PULL_UP);
-	::std::this_thread::sleep_for(::std::chrono::milliseconds(10));
+	/*
+	 * Generate one edge per line and read until all of them have arrived:
+	 * the simulator merges changes of the same line that happen before its
+	 * interrupt is handled and the events are queued asynchronously, so on
+	 * a slow machine a single read may return fewer events than expected.
+	 */
+	for (unsigned int i = 0; i < 3; i++)
+		sim.set_pull(i, pull::PULL_UP);
 
 	SECTION("read multiple events")
 	{
+		::std::set<unsigned int> lines;
+		::std::set<unsigned long> global_seqnos;
 		::gpiod::edge_event_buffer buffer;
+		::std::size_t total = 0;
 
-		REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
-		REQUIRE(request.read_edge_events(buffer) == 3);
-		REQUIRE(buffer.num_events() == 3);
+		while (total < 3) {
+			REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
+
+			auto num_events = request.read_edge_events(buffer);
+			REQUIRE(num_events > 0);
+			REQUIRE(buffer.num_events() == num_events);
+			total += num_events;
 
-		for (const auto& event: buffer) {
-			REQUIRE(event.line_offset() == 1);
-			REQUIRE(event.line_seqno() == line_seqno++);
-			REQUIRE(event.global_seqno() == global_seqno++);
+			for (const auto& event: buffer) {
+				REQUIRE(event.line_seqno() == 1);
+				lines.insert(event.line_offset());
+				global_seqnos.insert(event.global_seqno());
+			}
 		}
+
+		REQUIRE(total == 3);
+		REQUIRE(lines == ::std::set<unsigned int>({ 0, 1, 2 }));
+		REQUIRE(global_seqnos == ::std::set<unsigned long>({ 1, 2, 3 }));
 	}
 
 	SECTION("read over capacity")
 	{
 		::gpiod::edge_event_buffer buffer(2);
+		::std::size_t total = 0;
 
-		REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
-		REQUIRE(request.read_edge_events(buffer) == 2);
-		REQUIRE(buffer.num_events() == 2);
+		while (total < 3) {
+			REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
+
+			auto num_events = request.read_edge_events(buffer);
+			REQUIRE(num_events > 0);
+			REQUIRE(num_events <= 2);
+			REQUIRE(buffer.num_events() == num_events);
+			total += num_events;
+		}
+
+		REQUIRE(total == 3);
 	}
 }
 
@@ -307,13 +329,16 @@ TEST_CASE("edge_event_buffer can be moved", "[edge-event]")
 	::std::this_thread::sleep_for(::std::chrono::milliseconds(500));
 
 	REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
-	REQUIRE(request.read_edge_events(buffer) == 3);
+
+	/* On a slow machine not all of the events may be there yet. */
+	auto num_events = request.read_edge_events(buffer);
+	REQUIRE(num_events > 0);
 
 	SECTION("move constructor works")
 	{
 		auto moved(::std::move(buffer));
 		REQUIRE(moved.capacity() == 13);
-		REQUIRE(moved.num_events() == 3);
+		REQUIRE(moved.num_events() == num_events);
 	}
 
 	SECTION("move assignment operator works")
@@ -322,7 +347,7 @@ TEST_CASE("edge_event_buffer can be moved", "[edge-event]")
 
 		moved = ::std::move(buffer);
 		REQUIRE(moved.capacity() == 13);
-		REQUIRE(moved.num_events() == 3);
+		REQUIRE(moved.num_events() == num_events);
 	}
 }
 
