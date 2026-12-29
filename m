Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584336;
	b=ELX0KPhYliGNoEhuGHpM3cHQZuPybp37an7C0o1tx5R7Zq/ZTR13SnmP0mzeIMrgK8ky
	 6nQ3XOoxLWeVVzcMWH3NxIAGrAhTv0xvsj5bY51iHNW0Xvau2GEbMB6ZnQ8Mw49TGQa8I
	 gubQusxZmk9OkiRYBY/xs2P7DpdNzvcdG1zWgcRqI8hMgV9vf0XYfGmjyuiu2wDN3s/ft
	 h8kZTsW6orfVeySYTT370H44gZsyRVfqHrwmKynr/JzvrR4E3uuSdjPuriD+J5slxtxeL
	 7Wgi79ArPRitmDjiH4G5qWynuph+LadWyssClH+13WZc/RlbvmE3CQEwvFoUmTfs01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=isR67VJRHPeO+FoE8Fv4Kv2lCZ+iCKe35I4eHbR1Ll8=;
	b=GyMkMjVShaENojFMfP2Z/AErC9vmbiLpS5Ub+0/PMrPQsPOZ69+3Q+GvurogoUm/3cin
	 LN3imDEcgQKNAGcMQ2SrGM1KFS5bKdm5ki/KlZwRT01L5+z6uz9pzMLaSlA+4LSrjwOlE
	 ehCUuuTsmPXFoKd3UDSTo1t3PRt7Mv+AbTWRTIYj5Jc+PEpyZxwclR+8b4h6xuKn7IqTP
	 qPrt9kssit9t0QAjAAaxkYPypTa5OQnbwkcC0b6P4mE8LPlUHWoaDChz5/qPSn+/tgRRT
	 xojBI/qEtqcHbjZXD3+WFlLVVdSFVrfuGxsorDTiaAFTZPKMq0HPlasgrw3Rglqx7sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C28sXkYH;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8DE606A686
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 22:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8DE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C28sXkYH
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso6511846c88.1
        for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 14:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584335; x=1799189135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=isR67VJRHPeO+FoE8Fv4Kv2lCZ+iCKe35I4eHbR1Ll8=;
        b=C28sXkYHCeteMjnSrnkdMuEioC4+oQ6GoTo5rJU2WqrvAlVo0B6m9hy9s3OfhJZp5O
         dHWiVLujyjkMSkIX/J/Dk/5oRuWAs6WkL8mnzigGNnSPT2fRubdFulCpLBczE0nxurHU
         pviAjsZl4jU0hIlBFOZLXraaZai/FcVSMiYAa1M7sBioT/5zVu8lhuvgPEZOHTE3Jsk5
         maS8f4Inkx73ZRyMEd848BVXxwM7ZwtvSVP3/azgq3IrytdMWIMLxHQQcMg9z0lkpsbl
         Q0vEVl9PXnoipfn0KXJHq2/79FcD1T9CHytNscvwAqEGFRPPft09pyPS9WQjyWsZALNC
         uvVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584335; x=1799189135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=isR67VJRHPeO+FoE8Fv4Kv2lCZ+iCKe35I4eHbR1Ll8=;
        b=MxccVauASPVdCMlxk6h2DFgh6CeJN348mJAxPJ3QivRjduY9k9pgvx2jtuOmms+dvk
         laGmmr9VAmwCL8qC7g0Fw6GA7lCF6LKFxrH/QKkY0xryHwvK8FNndmmmUUvh8kvsGFbt
         HgqXY2VUIaMVrGaJabTC9uv6f2eI2tJMYjwm/ANmnVyTCWYUuVATIyh2rQQU/IBbHeIl
         3akDRd2hhCWPkEQYqShAzin42HZ3N0WbjQfdK82POsFJaRKD82lALqTsMuRScrzyvYsd
         VvRUKz8ottbFsoB2kX9PaGwv7bGdIMsGeGGmJ5516b2NdugVoJgaG77DV3Gug+1GqheF
         Vygw==
X-Gm-Message-State: AB4q+uFlGMGB1al1YKkvMJdI/w/ksUccmBtgKa/0kHtATxoj9WEGYP/u
	XYFs7Z8eCYdDS2JKeQJwWnk8nLg5HkJVKo2mOfmPm5rv64hRzfg+dzl+gJE3GUsGwV4=
X-Gm-Gg: AZFdTZdER5W0vxqWR1qDstXatSfrO51hCU2YfYe+Su72frvu+eQzFQD0ijB7JhTJWTQ
	bl6r3jzVWkSCittv7An370ddrAV/jzuqVYpUX/4BqBMG9RPKshVhdw6TSdVFy0DqsrEZd70XTwA
	Rs2de/rcYJ63k8bCaD/r+u4JID+x+bzcU7Qo9OYUnhs6TBU7QbCL07/7bYv/pNqC6uuZQnw+7yC
	HubPd7W8ZpztmACGk6CZgZCDx1L9Xp9Ks2V3GYRX8qgre+ckHnPH5GvH6djsjGxfPV79S9r4wAu
	B44zT/UccMM1EZMG0fJ9jQEfaMeI0Qxr/r1fH2UrK3JU82uU7eb2yeWmsGoXnrFLls8qkIhl5yX
	1Ktc1J9lhG7W0cyiJm2USCI3TFs5gU0+jKvQUYw47LLcClaojducWYflCZtXW0t1kco2HLG3vVx
	Mu/RBo0xpFq471pTbLs5yZUWNsJ5cZLtuOrilGRwhArr2nvprRolWp8cjiqqIfbsCYX3UwfHTTn
	UVyALeX0oHT5Kx9N0WI8z0h86bcD5d87tVze9tsl7hgGVt03iNT9pP4iQghKqS8yYn3ksvHXOlf
	px9g7GWwL6i0Cx4cluftoy0yym4R+3qicxS3N+2tdwxb9FrVhBg4+zI1BzfX5ytVEf0UdbdLrI7
	NHERsobP09kTgfId93FNUbNVBVixkrvE/oYRAieCguQtI1bFcMIiPsoL61TJvFcjANH/viwk1EE
	bh4pgta+o6VNHGDr7RY2qkrAbNhAGZn+vfrws6RdM5QDoN8GuLVmfUaOwGaG9jpkPVGG7oy1rU4
	cpoXRx8wJyyxEwmTki64kuTrDkc3uF0oi954aLYGDnq03QLQQOE5HbVOsIJgLnfsHBB2lDuw8vs
	MVNhZemyli3Df63zOA==
X-Received: by 2002:a05:701a:695c:10b0:1ba:bafc:89a2 with SMTP id a92af1059eb24-1c9b28bb8b7mr25571255c88.3.1798584333632;
        Tue, 29 Dec 2026 14:45:33 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm93492381c88.7.2026.12.29.14.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:45:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: linux-gpio@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [libgpiod][PATCH 0/4] tests: edge-event: fix more races on loaded machines
Date: Tue, 29 Dec 2026 14:45:27 -0800
Message-ID: <20261229224531.3780706-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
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

The edge event tests make assumptions about timing that do not hold on a
loaded machine. We see them fail now and then when running the test suites
of the core library and of the GLib and C++ bindings in QEMU:

- Two edges on the same line can be merged into one interrupt by gpio-sim.
- Events are queued asynchronously, so a read may return only some of them.
- Events of different lines can be queued in another order than their
  sequence numbers.
- With both edges enabled, a rising edge is reported as a falling one if
  the line is low again when the interrupt thread reads it.

Change the tests to not depend on these. There is no change to the library.

The patches are independent of "tests: edge-event: fix races when reading
more events than queued", of which v2 is on the list since December 19.
They apply with or without it.

Khem Raj (4):
  tests: edge-event: don't depend on event order in the seqno tests
  tests: edge-event: wait for all events in the index out of bounds test
  tests: edge-event: wait for the rising event before the falling edge
  bindings: cxx: tests: don't expect all edge events in one read

 bindings/cxx/tests/tests-edge-event.cpp |  81 ++++++++----
 bindings/glib/tests/tests-edge-event.c  | 100 ++++++++-------
 tests/tests-edge-event.c                | 157 +++++++++++++++---------
 3 files changed, 205 insertions(+), 133 deletions(-)

