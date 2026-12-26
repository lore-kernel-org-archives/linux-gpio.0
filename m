Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305445;
	b=LKEXmF6kLvoN0Fm4grYNrLSKB9YOkYQJg52C0alUSiRlSCL9tdJ7wh67dzhmNW8dluF1
	 iY9QxCl4Slzpl7tqAoswS+U1c82rgaL7OPGZCbqPgMB4cT3e14yeGpqrEm/b9L9PmjCV0
	 FTqNfaCHl0MT4wrW2b8LxulgYE6z7tqU2SPpN3REkz/d4QbCA6RU+7pNije415dqaLKdu
	 pNjfAbH3U+dFzzpii7omI1nrtgw3vKUL/rMsPM23cLDPvo7yY92qqm5ah5jLth9I7b0RT
	 GFdFc7KvcjnkvqY0iCkLazxrYRxj2+s6nABaR4eecyjgVdEqzufNkzVt4tynUat1ArQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mRu8YnPkNebqC1LLC01f6W2JRjIG269tEeF/HjC0boY=;
	b=bG4bnVlPQ9bv62qdddlD42RBvWcneN7KI1oJLhJZ55/a5V3Wk/u4b3MAeAVANqlbXPaT
	 ebi/EQmdI5dCfqoT5gA4RLiJeir5AH0c+ge79vyXTfA/txai3AzV1+o/Sn2GhdghEEAnZ
	 AeYobHAtfyNit7b2q+789vYH2v5bFdPvxr5qbj7DroJG8M196oWr6oEUaXPm5Pr6GCgJV
	 HIahFHZgF/BT5K3GyX0/5Q+1mjdryybXcDk1hZ/q1aW6SA9hm3xvryxAu50cNEodgL8ou
	 z6+kXiSiQZPn31HHdaHpk5jr6nLD0GznarNeyTf+HnoUi4koHFVgASB8hoUr81QmstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dHFl2Iex;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45BA606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 17:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dHFl2Iex
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so38551295e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 09:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305443; x=1798910243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mRu8YnPkNebqC1LLC01f6W2JRjIG269tEeF/HjC0boY=;
        b=dHFl2IexAErrgEaF6+kYBaeHSGNCwj7P7YNzHbcGzg/oK6LYHRp05+ZZge/SLOjeZb
         USvKb/mUuAVL9eVa90FVcyjYzJCnlm7fEuQ/Kw4m5GpYBfOTjGmaHTCQBX6Lufh4+zMM
         w0Ng1stLD7gFuP4wAVuZQthk+klxpvpEsw5rtUbtFlORxiS2/DVSHuyyVJNn+f9deEP7
         cRvRuXNwHc2X5+VAgoIelYu8cPSVhihxf7qLCPIAp1FqNZ30aIhnhEpPKcADEtRB1hxy
         9ZcrA8cBvh+WtOJ2kQfo2arKGgkuY6H44kCyXO01nkMrm124Fz+WaRsoaWvco7m/mxgl
         Y1hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305443; x=1798910243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRu8YnPkNebqC1LLC01f6W2JRjIG269tEeF/HjC0boY=;
        b=GUY7zqAD2r+WpWaWqFKxpDPCVr2O45MRHfAA5bmaOwxu4YYeHzk9G/yjIUYAmdLyKK
         HJX25AK25Z1BGLkzpPAKB1oUUmQjWuNg8WXtwxno5I+8gye48M2H7JvCKmAwnDDrdjYO
         2iCGXcRHK9yvlb9lk6FuSyk8bDX75iBEzga1PtQWgYNhbpyPFaz09bejWV0yMN6YJYtD
         pp9zIgKyW/ayBKLM4y+WAv5DdEj+776uMXmW8lbwTujonezA+KJOymGo6UrgphQ2EbwP
         K2qqIWcewNoLN+P34VuE3BZoD6EvD5wN1ZXr/R4tBd8FDxugwd9z386SLYaKxh4NRD80
         +/zw==
X-Forwarded-Encrypted: i=1; AL+hErGr8joJKRf7/TnpGuhUKwKiZsZd+hC1/r6GJtdFUjXMiizbOhb4qV528fem+SFzRd934jhkIRtyaBs1@vger.kernel.org
X-Gm-Message-State: AB4q+uHKveztvWOcF5cjmL2WdOf+QXNydlOmh2BaGQXr5ikZ0VEACbW0
	Q4KEuz5qzaF3ZAlB5Y0LEX8U7Kov0nFSCQPKZSOH1Yair5iRdF3STwxU
X-Gm-Gg: AZFdTZeDTtL4c5U7IeVl4LFBT3gUXqHBK1KnukdLfZ2RFij7WKwglRZPFa8wYflTScE
	IserwHBUt9uXISmzwrFT/bCg9STESG43f7vVk9SXiRm71dqPV94ez7w7Ukpwqx7RyA9OhwZK/t5
	DOPcMH7/Hbb1r9SbTwe1R8mkZ4wIttt1O9nQgqLksgfkHrtQid40DPZ6sTKtgm6VFsG+IinM+hV
	R9Zj2E3ZWyaaKUybnaTb40pIZD6GYyYa6MhRw/7wyZKDF8FD36GqYSGe/5ULUdG8iS0joMpWhlo
	1zuAzbPqgFr+gvFJJqIQs03pky+ZsuF8Jr3ZShOmJyDCCtgLatPC2N+6/IOMk06DnCNjB900d/c
	5ayrTp6gY74NxIA1bx3TJWz5u2GpdY/GydC9iJuytQXCMsz4ELHF+JGaZO1o3S2uuhs092QKZRN
	3YJyKcsn7TTZTZjh0e5Vvmf0+SmXyhbapD6G/WPWiBgmZJrCr29tc8Cv+0pe3taiKy33jNDKpis
	+UI34OGUV0bHZepd3UHFufwsmBBbAJQSleRZV0w9d5zl2Xq6WoCTZP4YwIdYsV3ZdXEp2hX0Zsw
	imz9ftAGbOp9NS7/0DOTvX0avHkEhyZsh5/bWJ21xuSXEL1V0YFl+rVScm4R7RWEf+qSvntmZU/
	URiO5rGqZb0w0mApsDGo8INb3n2HZBfit8Q==
X-Received: by 2002:a05:600c:a00e:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bdcf8b5779mr256536275e9.20.1798305443041;
        Sat, 26 Dec 2026 09:17:23 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:22 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v17 00/11] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 18:17:06 +0100
Message-ID: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Lenovo Yoga Book YB1-X91F/L uses RT5677 microphone bias for
TS3A227E headset buttons. Restore button detection after a headset
swap during suspend and restore the amplifier GPIOs after codec
reset. The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v16.
https://lore.kernel.org/r/20261226152027.1039334-1-mauriziocasciano7@gmail.com/

Changes since v16

- 02 serializes the D2 transition with active jack reports.
- 03 samples the accessory at bind instead of requiring a successful
  probe-time read. If the last interrupt read fails after clearing
  a change, check live status. If the headset type is unchanged but
  key detection is off, use the reserved retry.
- 07 preserves live DAPM widget bits during deferred bias shutdown.
  Drop the DSP mutex between groups of four SPI bursts and check for
  cancellation. Account for a leading 32-bit word on unaligned bursts.
- 09 serializes bind, PM entry and unbind in the core. Allow SOF
  quiesce to fail before D3 and keep the SST notifier path. Quiesce
  the parent IRQ before non-Yoga power-off only if we acquired it.
- 10 drains both GPIO banks before reset. Preserve the direction
  sampled at request until gpiolib can initialize the descriptor.
  Keep explicit amplifier direction writes so rollback can restore
  direction and level after an uncertain transition.

Patches 01, 04, 05, 06, 08 and 11 are unchanged.

Validation

Built the affected objects at each step on sound/for-next with W=1
and Sparse. Cross-built core and codec objects on ARM and arm64.
Also checked builds without jack input and without PM, with GPIO
enabled and disabled. QEMU passed 120 checks across 11 guests.
GCC and Clang tests covered failed latch reads, PM and unbind
ordering, IRQ ownership, interrupted SPI transfers and GPIO replay.

On a Yoga Book YB1-X91L running a Linux 7.4 integration with the
card hooks adapted for 7.4, s2idle passed with the jack empty and
with a JBL headset attached. The microphone was detected before
and after resume. Each play/pause press produced one press and
one release. On removal, microphone bias switched off and no
extra key was reported. Playback stayed muted with outputs off.

The only change after that build was the SPI chunk alignment in
07. I rebuilt the series and repeated the software tests, including
both supported word alignments and lengths from 1 to 32768 bytes.
The headset path does not use this DSP firmware loader.

Limitations

- Partial withdrawal can make the TS3A227E report volume-down
  before disconnect. This also occurred during removal in v15.
  The event can look like a real press while the plug is still
  reported as connected. The mapping is unchanged.
- Repeated I/O failures can exhaust the recovery budget. Jack
  status or keys may then need another event or resume to recover.
  Failed cache sync can delay bias readiness. A GPIO that fails
  all restore attempts may need a later consumer write.
- No physical tests of volume keys, SPI hotword operation, legacy
  SST or non-Yoga rebind. The silent checks do not verify audible
  output.

Sashiko flagged PM, bias, IRQ and GPIO issues in v16. I used
OpenAI Codex to trace those paths, revise the code, build fault
injection tests and prepare the messages. I also used independent
reviews with review-prompts to check the changes against v16.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
