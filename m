Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190156;
	b=UhQIrzu2FEG8zDEZB7PC1O0vKCXifZstS45dorSHTDO9eYSdfPdOrrKHUvYq7HbCSWv1
	 rxaDLekLilUBHW3686d2lnixc4k0tY7odkK8GfzKpCF5JnJ1cMNedff69Dr3cryF85tgx
	 N6w5FEWcJq+Ikxk+prPGmtTbiYfcp2WsvxKiSKibxTVIXIHQFft+xlwlqNmDPlG8Ef5Ey
	 hCtM1iuVebbgU2PlISaAoKU07jvvy5jwBX+IDggT67G0MG5MSJ8LIZ1BIVWvf+al1AdUs
	 hb6DT23AGUmcaVYKcPRdxDHNzhpQ9Jdx8H/uXXqXa9ZaisjrbxCSwbMk8LWA2lvKW7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s9D/qvaPgFtPnGcfQ874XZhnzQWdsBnoIGscNj06RkU=;
	b=bNRi63ezBw+Yq/TE/avIcJEXszDKque25aHLlBR6stOfxhsZqY7XwxF426NA9EzBcOo1
	 vIciiN0g17AcxViByhJhMKm0ZiDnr3NFPY9VKsUJw5ShP+FklAGksRr+L/NNkMIDaVEZC
	 Y9lTk3PMEm0vdMzFbx4jLePKFmrM2JZHlwhWrd+GX1LiTlzwM8pvI04q5PbRNHuM8S3dQ
	 YxQPOR4fWZuL0euxjRNjNpvR5vfbHr0g9UzJJlth3MvLw8agh3iuSmZ9boQPmPAOsWCrv
	 hlG89InCwZc0Zfux2Hh/jPqn+SUvAxC0ZE1juExspGfaBLrL9JtCgy64bpMHsyIRUhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6x7p2eT;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BBD606A32C
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BBD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6x7p2eT
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so11207545e9.1
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 11:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190154; x=1797794954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s9D/qvaPgFtPnGcfQ874XZhnzQWdsBnoIGscNj06RkU=;
        b=D6x7p2eTyiawb15GgTJs1+Q3R3bmSIuFZu7hAGMg1avJAkYl2Zzsb9rzjClZ3viNug
         wz6NQ2gb6gTkAfmb6CuiIpH4TcXNe5vUgFkYTIntT1OU/sPMKjfI0mVS/IhfrikkV/YG
         37Qjr+cjQyGi03ctDmVZR43kVLCQ1zAdkQDFKjMGNoMx40/vEgKyBX5tZ6UA/65jhrv8
         HyvuhnKxYjuJ1Vo8/0Fz/eZ4Opi7mMm5MfEMiBnuX3ucJ0R2d0sDvojVPOrbN1ulhGIt
         Uc8H8sSWiqoFkPP9bBL2wToNatB9OeVFM4w6JekAJgCrTKKdiNt3EhigeSUj+dVNQ+xE
         5tgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190154; x=1797794954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s9D/qvaPgFtPnGcfQ874XZhnzQWdsBnoIGscNj06RkU=;
        b=G6BQiPQI10mBR2lV+1QQj7WZ3Om3w7Rg6O2RGt297k0f+/HZTLJ5hkC+lFAQOHCgQG
         dWKmWjDEM3F6PU5nBljsh7H7mJC5WOl5UhZY+SWejroRXazPsPAjgsAoItT5xiLzgT/s
         Fuz3zxmoDe9UQqqhXGF9KEjvImI+Rk6//WcID2NRGOncAxZgEtVe1M8LIE4N3RlqbMMQ
         O6WQNYyznGOnA3r0u6RhEhXE9BjX9EHPNbmcdJwSWMf9lArNoMAdGKwqHiI+gWydmINN
         pFC0M3IZMILfhmMmAyAMY7iie+z65xUyb0JYqgvtLSI/HNPV8ubm8ZSooilpdsvz8qdm
         yG2g==
X-Forwarded-Encrypted: i=1; AL+hErEQfvb+wgOOHKxaYwCAo+w7grJiqVyXY59jcB5nf4cAIQL9RQSZMF64WWaUZGLbe7PE2uyLPelmcNAP@vger.kernel.org
X-Gm-Message-State: APuU4Z9eePBycIAW4Kds28fmgbcdGlydrWu7+v1r5jsSaJs2tXOnEJhj
	jL3btoqrOj49Zjl03klkHvJJvTMwV4byLswTtcayNDrYIXcjETLVR6j5fSi5TwTXTjY=
X-Gm-Gg: AZFdTZeOoOQxmP58kN98x7gHNm7E8jVEValmEt2fhVW4RJvi+DApYgXhn9REx+Lj2JK
	qxoW7g+//pJwiwoyCbHkBpCtr1dam+50pQPiRmaMY7zzi+5Air7eiqzt/3/dZDbT/6iQeZR4h02
	YP59jgR5EUu0jk8Vl/8JrgFMl7l5vDFPyu1qEiqugL9KXQ8Q1r3BSlsw0fFnnSzUM5AxOCxMVoD
	M3sXlQ3Wfyxq/HMVS3rZ7IL9Sdrdpl5m4dps6xROjX6ZqYvfHR1cE8/Z5hDUW6dTyBZ8aZMLFLR
	2cjYs7eSey5ADIrdPSFPlmAC/8qS75aul/F5FvJ0f5Kuqgdw0B2r/2I1x3csrbSwQACCqOczFut
	sY3587zRpTOxLzadnlRuV6YIDj2JRCdyuKnWKzxYFxpHiIRLic0a5XgUGDTaZxukwAXFo6fg4d9
	jHOzZmSFVCpGxP7EXBNKAOAMP90rgd9lbSVcJfCTOk7rNNG4ZVCps+QJvVzyhFAa8KI/uAKwbqV
	7pQRkR0AMPSPcYsYWIczoBD43kEe7L6dTqTLCfJrGJz30FuAZnLD3ilK9DGlgMwkjiN9rCMSpKt
	GtNSia7lk5aqzJziV5PGm1FXxCrw/cXjr1aq4jt0EeKWZOPwUrHwlyOlhK07/WGfd91flwXg1Cf
	Da/N8iQ==
X-Received: by 2002:a05:600c:c173:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bc34d3e59cmr83291805e9.6.1797190153883;
        Sun, 13 Dec 2026 11:29:13 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:13 -0800 (PST)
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
Subject: [PATCH 0/6] hte, gpio: fix HTE line release and reconfiguration on Tegra
Date: Sun, 13 Dec 2026 21:29:04 +0200
Message-ID: <20261213192910.2934104-1-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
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

These fixes came out of testing the HTE CLOCK_REALTIME series [1] on a
Jetson Orin NX. That series depends on them, but they stand on their
own.

Patch 1 releases the HTE line when its request fails; today the line
stays unusable.

Patches 2, 3 and 6 stop timestamps from reaching a consumer after its
line is released or before it is enabled. Enabling or disabling a GPIO
line in the Tegra GTE can capture a timestamp of its own, which today
can show up as an edge that never happened. And once a request is
closed after its GPIO controller was unbound, the next edge calls into
freed memory.

Patch 2 also fixes the crash Josh Lafleur reported in [2], where a line
is released while its secondary callback's work is still queued. Like
his patch, it stops timestamps once the release starts; it also flushes
the work whatever HTE_TS_QUEUE_WK says, even when the release fails.

Patch 4 keeps gpiolib-cdev's seqnos across a reconfiguration, which
today silently drops events; it depends on patches 2 and 3. Patch 5
stops the Tegra GPIO driver from reusing the trigger bits of an earlier
interrupt request.

A failed release is still terminal for the line, and the unbind case is
made safe, not recoverable.

Tested on a Jetson Orin NX (Tegra234) with a 1 Hz PPS, on 6.18 with the
patches backported, with v2 of [1] and without it. Every event had the
right polarity and a consecutive seqno, also across reconfigurations,
and none was captured before its request was enabled or delivered after
its release, also after a GPIO controller unbind under KASAN. With
patch 3's filter switched off by a test-only switch, spurious events
reached user space; with its wait in the release switched off and a
delay added to widen the race, stale ones did, but not with the wait on.

Not tested: suspend and resume, Tegra194 and Tegra264, the LIC GTE,
debounced HTE lines, requests of more than one line.

The code and messages were drafted with an LLM coding assistant (Claude
Code, model Claude Opus 5.5) and reviewed with two further models
(Claude Fable 5.2, and GPT-6.3 Astra in GitHub Copilot CLI); I reviewed
and tested all of it.

[1] https://lore.kernel.org/r/20261130142435.1292201-1-eli.gavril@gmail.com
[2] https://lore.kernel.org/r/20260930-hte-crash-v1-1-baf61530800a@outlook.com

Eli Gavril (6):
  gpiolib: cdev: release the HTE line when its request fails
  hte: stop delivering timestamps before releasing a line
  hte: tegra194: drop timestamps captured before a GPIO line is enabled
  gpiolib: cdev: keep HTE edge event seqnos across reconfiguration
  gpio: tegra186: clear the trigger bits before enabling timestamping
  hte: tegra194: stop GTE capture before disabling GPIO timestamping

 drivers/gpio/gpio-tegra186.c |  5 +++++
 drivers/gpio/gpiolib-cdev.c  | 25 ++++++++++++++++------
 drivers/hte/hte-tegra194.c   | 40 +++++++++++++++++++++++++++++-------
 drivers/hte/hte.c            | 18 ++++++++++------
 4 files changed, 69 insertions(+), 19 deletions(-)


base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.43.0

