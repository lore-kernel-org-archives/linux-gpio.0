Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322054;
	b=MfjX3F2Gm9CPptDdi3VVZHMkrxGwCIf1t655iYqmKP4B1p2qivrvuRBES0rnE+yI3vx2
	 yhZXpcAi8IochUnN6KcQIck8Wunp4Vggs3v9tXDNMXkb+W/XmN2j5DpyHwdO1+wccuskC
	 GtRR8yW1WMpMsCoO1uT5Hm4tENFlJVsHFIgwKasTiMpJGF84N0ehQXl2x7mDfzspHie1X
	 67nmdo0HyP+p/A3hUoYzMsTZX53eTONjpYo6og6s8nKctaw32e2uOcnn/x8nOcwzYBtMq
	 GaWsSxJBua4mb523dbPlyram5VSuw6x9BWbwr9ZYdpP4Ov+yzBDlJMuFoCUjqDv/8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j8uaBaWM8L40hFh1c301CLAU+50Q/K16lofcx2gQ+AU=;
	b=cv6Yxwj/DpFPZFruOXrNgoH7xhPgQWRNXovH+fpUqwNyh7PQIP4+xQKs4viTHIpsdumL
	 AA3meKQatgak2veCXi1wGeB2A9IF8Jm4iNmZ4vFsc3AvxwLMii5Y/AKaMe8CBHIOS1+Vi
	 w2O30NNI5d9KKnHZm9jnsjB/I9/8zPcZl7N2qzZqgU7X9UbXRjy8KrTvSpkuJO32mML6T
	 QNQL0inF6dm4W+vqllLxxn/XuxFzicewf2Wyv+NurEV/tnadYoJuZdDKMcaGO4uQ07G2F
	 r+lB0KaHNYYHy2jhIi3E92Pee3ggoZBC49lMgk0jKeDx12u0Ys3wW2YAvS0TKVpEyZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAZo3SBH;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7B6606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 21:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAZo3SBH
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2690294f8f.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 13:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322053; x=1798926853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j8uaBaWM8L40hFh1c301CLAU+50Q/K16lofcx2gQ+AU=;
        b=gAZo3SBHGy9rPfEXJuE0zgzZ8RVK5aI+LrzVZ5IUfHKemn0MTa50r9XkP4IWYRTHx2
         uj+8EvFn7txe9bNeQnmcMu6ib8Z5INZgTtOpOlVPef41ysrv7E6tOd74z+5IR6jy5f2L
         zvsSxAaghwVsHfNDpyP+rGBv1CI0Vz7npk62OS6OJuREX0mULHqNg9v88q0puM5YHI74
         2YyoarEkC2n7fw702Xx/pVVzVuih/E/UicfwRCrPTmGtqjyzlOW7oBfNOcl8+swdN+iK
         QqOdjdZeSXb1PqKt7KCW3gjPbwk2JaWogQQWbIWwHJi+tLq76Tc4GUtEd18iNYplZn1x
         rhgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322053; x=1798926853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j8uaBaWM8L40hFh1c301CLAU+50Q/K16lofcx2gQ+AU=;
        b=GFRb7+tU45YNtFZjBwvwXNH4btf02M3A2rNkyyP6UbaIEIXITUdu3/cxu4oOUh4pgo
         BcDvIL8s7A8GYRLlZwn6RqP/MPJME3x8qr6G1pk0BwhBjnLRZrCfipmJ/rdLrmv7elpf
         2h+eIqFE5KoV5F6X5oGZ7s+HJnjUDtS2KidpiODXSMRqVEaXqsxL9vW0DHOHkaif4Ni8
         0gBH/2TtHLbny17tr33yYXCvBa9lZb55xbkVxTub1vWbzowKJ+WuHWQO9pHRiuI2BeA+
         MHfgpz5uQ7xrs5s2ygZ1E6PUdD6gD506/qakY2bEk0iG6y/TrG3WfFfb//dTi6GPu6O0
         cIXQ==
X-Forwarded-Encrypted: i=1; AL+hErGXXeIx8Y2d2bvkG8dBedMQgxHIeMyogX3pDAE9DC8GEd5FrY1Q5yPVI4axqO6tA7SKvZin3QjGlnzO@vger.kernel.org
X-Gm-Message-State: AB4q+uELz8e5naVJtgBmTogVu7UqAlYse5wMfchEMVkP2uqk0ZY+oNXl
	eCnwbxGHL2Mq7/CwbJLZPoCeDsjhD8Onv8InEbXXE16ULbuXx6Y7xoYU
X-Gm-Gg: AZFdTZdu+8HdUNOJb+2cI6uq5YEpo4rRcD3LAM84tcwM+Nr99ysNNYRNOj1UdSp6ZSO
	zXDeh5j9JIZQ7T54/8PLzBi//pUpKQ+vTufIgUDsV3DEIXQnEE/lq02Ab1VCCIguVIgchaIEOhN
	UKqb+EP3FPexnnk50Aefd5TKR5sWnL0eLQljK8Sa8jVgp1Chn9IMi4ymAzJe7xy5mADkl2j0uix
	GpOey5z9ZCX1ioL8n+9mgTg2BBQ6u0O6d0YvU/AeRaaXP2yfiRxjsIPgWqlVOSjrRBGilpst8BW
	ujF6oHnrtat4cKRSRXKrIXLOtLlBCDE5jWGwwQTF2avcMg3seH2XWLtJzb6GAmeAAhNQw7/+faC
	shQLhRxNKdMjcLQDFkKLhTBlCCXHkFPqclx56hSpqiK1ZFApMDXyrmvFh+V+y8MkkYbh7onqJnY
	gYzUTHH5UJW6eKIlGeEOcrxXmmUwUcYxfzjc4fWv3ZQsvExRtga8ZZTy2ygP4NQUvbvJ/klFRuC
	vr1dF1B4l0m+0Tq8Us8YdlVLHy1DSlOCflG0PC6A0mASbbYb7ka/UoBo4kCW0Vl1DWeK1xFsBi0
	qJF081z6f1tkMHV4sff579PGm8LGPs6FSXBsEO0cNsqkMvzFOzVI7p9QWz/SGt13j2F7QGdbyUR
	bx1itRckQcxkld6ssNrxKF9OViuK7TQ/mW8s=
X-Received: by 2002:a05:6000:430e:b0:4ee:223e:c7eb with SMTP id ffacd0b85a97d-4effbcc6e93mr20393900f8f.23.1798322052519;
        Sat, 26 Dec 2026 13:54:12 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:11 -0800 (PST)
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
Subject: [PATCH v20 00/12] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 22:53:52 +0100
Message-ID: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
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

The Lenovo Yoga Book YB1-X91F/L uses the RT5677 microphone bias
supply for TS3A227E headset buttons. This series restores button
detection after a headset swap during suspend and restores the
amplifier GPIOs after a codec reset.

The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v19.
https://lore.kernel.org/r/20261226204914.1546866-1-mauriziocasciano7@gmail.com/

Changes since v19

- 04/12 keeps the retry count at its limit when reserving a final
  sample. Distinguish a reservation from a queued timer and check
  for same-type replacements separately from report reconciliation.
- 06/12 preserves the outstanding sample when microphone bias
  settling replaces a retry timer. Clear it when cancelling recovery.
- 11/12 blocks GPIO6 writes and register-backed direction reads
  while cache restoration is pending. GPIO6 uses GPIO_CTRL3 and
  previously bypassed checks protecting GPIO1 through GPIO5.

The other nine patches are unchanged.

Validation

GCC and Clang each reproduced 12 writes and four direction reads
during blocked recovery on v19 in a 24-case GPIO model. None got
through on v20. The Yoga Book uses GPIO3 and GPIO5, so GPIO6 was
tested in software only. Simulated switch reports, key events and
timer behaviour matched v19 over 480,000 steps. I also checked
settling interrupted by an IRQ and recovery after a failed latch
read on the last retry.

I built the affected objects at each step on sound/for-next with
W=1 and Sparse, cross-built for ARM and arm64 and checked builds
without jack input and without PM. Sparse reports the same signedness
warning in soc-core.c as on v19. QEMU passed 120 checks in 11 guests.

On a YB1-X91L running a Linux 7.4 integration with the card hooks
adapted for 7.4, s2idle passed with the jack empty and with a JBL
headset connected. Microphone detection survived resume. Play/pause
produced one press and release before sleep and another after wake.
Normal removal cleared both jack switches and disabled bias and key
detection without extra keys. The test image included the separate
LED fix and unsigned and out-of-tree modules.

Limitations

- Partial withdrawal can produce a volume-down event before the
  switch reports removal. It can look like a real press.
- Persistent I/O errors can exhaust recovery. Jack state may stay
  stale until another event or resume. Lost button transitions
  cannot be reconstructed, and rearming can consume the next key.
  I simulated transfer failures in software.
- Failed cache sync can delay bias readiness. Persistent pin write
  failures may leave an interrupt disabled or a GPIO unrestored.
  A DSP power write that takes effect but returns an error may leave
  the DSP powered after startup cleanup. I have not confirmed this
  case on hardware.
- The hardware checks were silent. Userspace can restore a different
  volume on insertion. I did not test playback, microphone capture,
  dedicated volume buttons, SPI hotword operation, legacy SST or
  rebinding on other boards in this run.

Sashiko flagged the v19 issues. I used OpenAI Codex for analysis,
code changes, test harnesses and patch descriptions. I repeated
both functional reviews using review-prompts after correcting a
retry reservation lost during settling in an earlier local draft.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
