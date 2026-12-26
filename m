Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313574;
	b=3KBnF9rQ25Tv8M5JsRAcecpxT4wFTMwnOBJmXhVLaGJkLqqM1ObF1Ky2JMIEyWxG3l90
	 0+YNd0zOrfU8hyn5OYEE/xUZLYpq0SnHYy4RYIxD+zJWd3g/u6d7YnorDmTuGOfhY0ZM7
	 yRLpjT8BoXCf6dpUnaloF9Q+Wid+Y+o+BJnV9nv57aMk6+Oxd4ZtgdX7ZanOsc0je1SRx
	 k4V9oAxxF/iel5wuuhBe0YLhaDTyrxaM78QRDR9yKFiXR3Xa0SEzVFBlglpLqbtVglqvG
	 BxZnUGIDxq/2QenQgWaXpjr5a+5rr7Q11o6pN475b5fnf2dxF552MUpW3R8vTBy1syw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UnaURLEC1+3cDSszgtmnawOq9Lc4eOPyy8iBDMfNw84=;
	b=rCvhcm+iW4goVK8jLEP0JIvFtwE5pvxJa8ET1L0omRAccOZIhZlIL/rDUDATVcDXO+/9
	 z4VEvLg8xVuCCl/WMXtiKw5brEsJrzpSY9BYWm6nN+Ydf6DhoJA0ZrJKGXPh778L5jlPa
	 0WPT+KIdO/Ext1RwknGW2N1Swhx4iJQCIS4kIrZOcxVYVNBhXXueG96LQSDxQx0af1hBG
	 v+UMr85y8jrFk4G2zoEVBJ8TW6OO5Ne/izRSlOKs+HjYtYdvnXz0nLdtG9K53Gm0kTdav
	 ujdGMWkfo9oQDXy6/Y88CimPBxXOagfGFAFYZmz34/w7ns11914eC0s4k0v7Ab83zSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyDIGAoN;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0E2606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 19:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F0E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyDIGAoN
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f151f8c807so1686348f8f.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 11:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313573; x=1798918373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnaURLEC1+3cDSszgtmnawOq9Lc4eOPyy8iBDMfNw84=;
        b=RyDIGAoNsGUniP2cKQ2kVHpNvCdrYbKrL20lhCvcGy+asz5iseQq0X3kN+kWC96Lby
         RjeM+BLNK96S0WK8R1MzgsB3jbiyVoODbQpTFscWgpKMPBmaBANmmJyslYcG4uwAi5n6
         p2offq3n2x9wfd9pF5vl4/YEBZZqDV1tey0oMVTuAMXzUnFA28dc0itFQT2POrilJDl3
         zCIz4tsZO8dR8ekFNwtPqgoT5HoCQ7KdVSPJOZUoX19todK+PDcsP1hngF9nETN9/lyC
         lJn7jr4gAMStymngj3ofakMlPQRoiUxVfb5f51bMr3JqrOF5Gyz4bhoNVWYC5jFoN9Zz
         fstA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313573; x=1798918373;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnaURLEC1+3cDSszgtmnawOq9Lc4eOPyy8iBDMfNw84=;
        b=pch4LvaxV/F6y/neSjlstv2pU53Y4F4gDxNhAyavbbGbuFqPIkxVNRjDZqc53bBc4A
         zlfhAcTAttmHWc45g2dHf1lU3hpbjQ766W9FFAOC9LrRZq3ptiT7jTWSbeBcXDnFkUrP
         CllP+jU/Tlgjja2TTCljkeeVph7VEFunOrco+G4tAdeDPJgsBX8I8HQalgLMi73qQ9Pt
         QVrx57abnE/T9/DtWYHNALoXGH7SV7NLs/XHR1n+bgkp4d9KmRJujieRXAKHQQn4CJFr
         oXT68UlyFGWfGOoRX27rciX7t0N4htCG7YBbDiL1jkmcouMBbKqSR0i4N/vfm7MvxAhJ
         783g==
X-Forwarded-Encrypted: i=1; AL+hErFmskwhPBHaHB8iD8nUWAF+TynwDmoqeLU/zaYxt3ZCba5jFexH5bqsYVRJpku6ngvwrUYTcV9fGt1y@vger.kernel.org
X-Gm-Message-State: AB4q+uHX1cxXpGKjzWikCqKQf7DJpOcxGSjzDyHU2J9SGQmcxqaD5481
	HFtYi4MFrJZrNCHQvE12Cw4+ebWzTqV6wXjjSj6CTyYJXYdHJ5jtz5Dd
X-Gm-Gg: AZFdTZd/zaEsR63hJKHQyzobj8N/SRWE76H5pDd7GHWVhgW0J1m34nNrXaTwnEZ1FF9
	ApoosUFl9kPcYhXgViAtwxTxsiSMgfbPp4l3zsqWYU5XFf02E/c8/9R8j4oFKNmQn9RdtlfeS0r
	v/O9IQ/7RTwlFgkWA+QwtNhz1FtGc+417DRc4zRnsxTbWNRwx+qDRgNcxXikfxl6kck/NmapDny
	8/9vNeA0fM+GOSEHdkM0I/oOSrYxcg25RivjtkdUz5INPUfk3mH7Kxpcv/6tbeazPVhlp4dO+1d
	AEmRf4PQRadR0nzkRt3LrlQUdzZ7+HsVI/RNBYRv/nauvdvIDIxXB9mzeA1kDcUbSiiU9PcdbGG
	soJzRMmGMofuz8PcvHcT+z91pwiyvJBbjFlkQLLWvKknG4r6FfD9JxZ8zEf4vdoqqlY/dXUtF4S
	2oRlZ+p5PeK3m+57yJQMvxtVMG8jhOKk9SlFXeGLny4FpgMl1nlCVCzni7ptckj/mhVb7ytGirA
	j9JX/ngxmmPcKQ3tdxuCrDN1z5+mCAqTstnv/VdnWvj8chcwSrOy43H0jacpMvIvUA5CbNsIATV
	l8sMsdDadja3b6CX0v9OOPOfQu7XplP8dZoovOPzr3Td9ylfBOhueT3pVE0066oMmauKn7Nr+Sd
	/YrCEzEa3Z7sv1Tv6v2RcNy1nMaRkj+T2XxahUQqSi0DeaK3QttIE8gSgpA==
X-Received: by 2002:a05:6000:220e:b0:4ef:f933:e492 with SMTP id ffacd0b85a97d-4f00e1d5c7cmr26290283f8f.48.1798313572566;
        Sat, 26 Dec 2026 11:32:52 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm23235207f8f.29.2026.12.26.11.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:32:51 -0800 (PST)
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
Subject: [PATCH v18 00/11] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 20:31:13 +0100
Message-ID: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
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

This series supersedes v17.
https://lore.kernel.org/r/20261226171717.1271512-1-mauriziocasciano7@gmail.com/

Changes since v17

- 03: Republish stale jack state when the last interrupt read fails
  but the live accessory sample succeeds. Reserve one retry for
  transient bias errors. Document detector registration locking.
- 07: Preserve the MCLK settling delay and an in-progress firmware
  upload when a second caller requests VAD enablement.
- 09: Restore the volatile DMIC2 clock direction, interrupt pin
  function and jack interrupt enables after cache sync. Retry each
  register independently so a pin error need not power off the codec.
- 10: Invalidate the cached output direction after a failed input
  request. Use GPIO value writes for amplifier transitions, since
  the provider already restores direction on those writes.
- 11: Use the same value writes in the amplifier rollback paths.
  The rollback sequence is unchanged.

Patches 01, 02, 04, 05, 06 and 08 are unchanged.

Validation

I built the affected objects at each step on sound/for-next with
W=1 and Sparse, cross-built for ARM and arm64, and checked builds
without jack input and without PM. QEMU passed 120 checks across
11 guests. GCC and Clang tests covered failed latch reads, bias
retries, repeated VAD requests, GPIO direction readback, volatile
register replay and amplifier rollback.

On a YB1-X91L running a Linux 7.4 integration with the card hooks
adapted for 7.4, s2idle passed with the jack empty and with a JBL
headset connected. The switch detected the microphone before and
after resume. Each play/pause press produced one press and release.
Normal removal disabled microphone bias with no extra key events.
The test kernel included a separate LED registration fix outside
this series. The audio modules were unchanged.

Limitations

- Partial plug withdrawal can produce a volume-down event before
  disconnect. The switch can report the same event as a real press
  while the headset is still connected. The mapping is unchanged.
- Repeated I/O failures can exhaust recovery. A key may be lost,
  or jack state and button detection may need a new event or resume.
  A failed cache sync can delay bias readiness. Persistent pin write
  failures may leave an interrupt disabled or a GPIO unrestored.
- If the DSP power write takes effect but returns an error, startup
  cleanup may leave the DSP powered. I have no hardware confirmation
  of this case.
- The silent hardware checks did not exercise playback, microphone
  capture, dedicated volume buttons, SPI hotword operation, legacy
  SST or rebinding on other boards.

Sashiko flagged the v17 issues. I used OpenAI Codex for analysis,
code changes, test harnesses and patch descriptions, and ran
independent reviews using review-prompts.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
