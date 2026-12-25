Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223857;
	b=0Wg8iv/1Mg9Ia8bEiGeYO3SnIo2zo1divi72J21i8D/RyK6CtyuCF5v7CHTPZVzIH4rk
	 w+HdFjjdQemaTVVDufrFjhOD51naVRSvrOfzO+1/Ughc4a11nN4L1Sy9zwPU8xbuxcyXG
	 z7ZXBORulZezA1HrY/6qOQhdOJlz0azhrZcbp9/ZPbP1ZZQsYMkcB0NtrxZHjEngxdgGo
	 MT6S1gjMw+vpOEHfvhzD2U7EYk9ybB7Dceh4OHYvPVasHtdw3lsjSHIl72/Hh22w3kEyN
	 kV3aA1ZhMW6n+/TjCQjQ16VYzSCOjVOWgaaa+UCyKvBaC7tXnCxJ3yyOvj7jecymIaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RUhxVhigpHnnn/KzlZvouUMNfvLoClx8SiDM1zNVlzg=;
	b=e63YLMQ/MH/1RJFT1UCnUdVmiETNoaOGR2VaBQ0hdYDJYqIYKk0zYNAlfAHeUQkP80yV
	 +fNSrUT4hxlxLKqiy768V9IJ4sfmoOJevGLrYVWTTF36PeYJFMFEvHgOk1clbQ8zDPzca
	 7mb44oIMAN3lXzQy4ZvAPOmRcYa91lEmD3SSO3TJOSvuATZAMRj5oi3lsTqzElKzYuUIu
	 Iz0+cXpx9VUMgbXMHK7PKEdaE/ORyNwHtrNqsr7LDsxmdtzU1dOHfe0HyAdT1QWwAG9tP
	 F1m0HPsK9tY1Ldn/CjlFTyp9IUvQrTNNgzPJOgv2ZS6of+dVnMvHtLY/GsLH05IJDTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRatxlEV;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F2C606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 18:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRatxlEV
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so26477235e9.2
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 10:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223855; x=1798828655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RUhxVhigpHnnn/KzlZvouUMNfvLoClx8SiDM1zNVlzg=;
        b=CRatxlEVLlt5UbgSzmQuXMbzrGgyYalUXAmxqf2fdnMJR6IH2HzeFYBJL6eoyUTtqR
         /RkSXeFGROnPknoj423ByPkqLmn5H2ed9tDIP/tcl+Bg1Dux40bzML9eijco3qW9D145
         KxdhW6zu9B4C5Dlc3dIfw9LJJ8tH9eBSWvn/wy9rtEFz0Bc5A5QqG93bXGRaOdkhbT8M
         SV76CgN843OTsJ11HdcnbIDWoMWQ6rhbm79v3NbiZjGnev8SPCsQL+3T8Fm736lqp2h6
         IJ2Q+iMBjSVGoNybGMOdiIc/I9NqVmG5pGT+9OilbRmhl7AkKnq0dqf2Mmw1uGkEZ9NJ
         DlVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223855; x=1798828655;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RUhxVhigpHnnn/KzlZvouUMNfvLoClx8SiDM1zNVlzg=;
        b=gQI7COIlT5GF8FaFVTufmsgZS+s4OTgZ/t1AGzoFAezpiTlAULS6dbp32xTF+CKX9k
         Vxu88nKd5j8NjaENKzp2sjvDmQa5fuAu7AgtAMqSaB6gvjgjA0R0w1Gp/78+Na/OB4ZW
         8qlQcGvdZUvl34CFySYBmd2igSZGjU1H5rgMrMW18TIIz/LRgvxuWQmrQXpq+tZQsurC
         dNcEkmMWiBzmkVE8EL2v026ytyhl2p/vMuDF6TYW++ynKlgLp6HyLvd1Vlrax2AO8G4Z
         wXnqnkLzYvu4uKHfosVaREI7uMFuvjBH/7nUGxdNBDTW6n58j9mWOgD85OQu8BKsQgma
         nuGw==
X-Forwarded-Encrypted: i=1; AL+hErGznJq/hDBH5KPt5pygnzrXU76IYyG4Ek5XzDso8P/OLNXNGwn4p+3V8QqCWERtXYP4ueFXNQjxqcRn@vger.kernel.org
X-Gm-Message-State: AB4q+uFFu08sEbWLTpMoyUxrYDq6xAFBvOIdcrvDzTRG39Lsiguw6SV+
	0lrtb0LHRoJgDzshr4u8lUHq2U5u4UcTDF4P+hNm3KMJ9g3T0KkoB3By
X-Gm-Gg: AZFdTZdUnHaOm5EbBiPRoxWRrjXUR30tENBRPSsd/YPWqHlVAZox/CX8xjQyFBDBlg+
	qY6LbzW8OFpQOpV3k8W7C8+2ylzRzaUxDj8/qBZb6c+NtM4Yf3LQkJ2Wqr/RdSjxNZgQWTKqo9g
	QKjtV8VOvz86DBzl7p9/nDmCrgYra7n4UALZQqjxmwT5cqmK6w/8IUnSY/aNW+Y9QSAasj/3/sp
	S01Z3ykM8hMG7qdvXTkkNqmfPvGlub3tCPHk0aFR1nDyl+r5hZ+sO3PzUwAjTl6Xxz0eY6RhUoU
	f1GHGIjVrgf/cHRN0dNGBKu19ugH10CT9EOksCh0BiKQnViOIv8W1mrI5BYtkSrSpvAnhXcc+Mg
	cHThMyvmPHlLFES/4l+LLwavW2IrANK4J6r3Eknzulwji/oy4o40OfTU8iHTrMYmC1PugpgZ+wF
	S9IE9vk3laYectqvXzKjMDdDUC4cCmVsbT25U0MuUoC73qY07S42m8um09CDPxRGe+HiD3tXPBH
	n5xPXVVq2cn/4a8flbEaNmF5+hNVi4hgryQlBnpQUMXhLCSTb2z7vm9lEcxXEf0IJiSgSC5wer0
	usKsAvUUkwwtB+3Sth/7jDnwjtU20sI+EsRIHWjy4dabmDk8EDMI0SP0jfUyGnq6hhhSgj+XjeL
	9ITd2OW5Gf7eaLdXtFYwJGyOHAGLWVLFdpgw=
X-Received: by 2002:a05:600c:6016:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bdcf8b9317mr148610475e9.28.1798223855343;
        Fri, 25 Dec 2026 10:37:35 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:fc8e:8753:f467:f494:bc6d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm13119646f8f.2.2026.12.25.10.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:37:34 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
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
Subject: [PATCH v10 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 19:37:18 +0100
Message-ID: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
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
swap during suspend and restore the amplifier outputs after codec
reset. The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v9.
https://lore.kernel.org/r/20261225140546.445667-1-mauriziocasciano7@gmail.com/

Changes since v9

- Publish card bind completion after the final DAPM sync as in v8.
  The instantiation flag is already visible during that sync.
  The worker no longer needs to try the card mutex.
- Start a fresh recovery window when the card returns to D0.
  Preserve the last accessory sample across key disable errors
  and allow a bounded resample after a failed interrupt read
  while arming keys.
- Reserve the headset ladder bias on cards without an SPI hotword
  path. Move DAPM sync out of the DSP worker. Fetch firmware
  outside the IRQ lock and share cleanup across shutdown retries.
- Quiesce the switch before legacy SST starts device preparation.
- Keep the Yoga Book GPIO provider powered across card rebind,
  retry pending cache recovery and require DMI for board matching.
  Restore the amplifier directions on subsequent DAPM events
  if the initial GPIO restore fails.

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built the core and codec objects on
ARM and arm64. QEMU tests with mock I/O covered jack registration,
power transitions, failed transfers and retries. Separate tests
with mocked transfers covered DSP cleanup and amplifier failures.

On a YB1-X91L running a Linux 7.4 integration with the companion
platform changes, the codec GPIO outputs retained their directions
and low levels after s2idle with the jack empty.
A JBL headset was detected with its microphone. Play/pause
produced one press and release before and after s2idle. Removal
cleared jack status and microphone bias. Playback stayed muted.

SPI hotword operation and legacy SST were not tested on hardware.

Sashiko reported issues in v9. OpenAI Codex assisted with analysis,
implementation, tests and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
