Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298435;
	b=Ib22Yl84A3BJnqNGvrF0fHL6PRj71/CuA+8sAxQc+rDY4uGPDfhvr1xZMU6zNj5gZJrz
	 F9cJF/nGLFZIi0/EM6mEsQ2NYOnuY89E+t6ZJzKPLdLjbw8B3f3mcfI0iC8vZLOXt5nSo
	 nftkKKeHlow7Ulv8dNKw/V8i/N3rwQ5uzHxFpgdeMrYAlCPsQuCmSfTCZHvEn9XSaCEIB
	 VvG5Tg8YliSMlbjvvcJVDgr9/eJk1BzrKweygpmneNBeF6x5LgRPNkjAuxrJq4zE0y5xB
	 kslDVSCUvkWTJVuPOranJV5NrgmGeLauMJdO6ByjWDriaDssPYA6uIBgE43Kk3gXmxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t+lEPllUnvEqXkp0w5a+aGPosP793LAvIhx5plAQDl8=;
	b=MHDyKrAHU67KCCkp+3dJAqbU0g5gQxL3CpNvEf4+rj5zjIv8mM8hlFxyn6OEqd4JdhfA
	 QLk0mZC/VjXY+yC5HQbeGFKilAA/Acvc5BVww9ugsVkEW28JHFfjWocpiMWbMfsLLccgz
	 YtE12zwNJnIlm41UZtVuT3YVEgtAdPuYMGTy3gSliB5VTBCOO42c2YVrPBUmxg85vWdK0
	 h3glDm0/PSLrlmRQWDOf5yDPU3lwJIji3eWy9qCTZNONLwfM6q8ssWE/nZU0j/NBdy5Xm
	 oDR0W91+ILTT5rTLEi/rFA6jvYM+bpWigAlcYFcHMxRU60qmR9OH2zjoKax8g4CE7Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r2Po/uMl";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0E4606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 15:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E0E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2Po/uMl
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso34695495e9.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 07:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298433; x=1798903233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t+lEPllUnvEqXkp0w5a+aGPosP793LAvIhx5plAQDl8=;
        b=r2Po/uMlprpZuQ9BHcVQv6VlkFrpgkIWAMKnarArKdXnMAW5haRD0aWwuExoy2A05q
         SyMYfmuejpSBaZ1xIaicTd/u2SK61nmxU8Ue/LsT3WCzt4bUeV3oV3mPeZQVy+HmYs+S
         PAw5p1fwUNBscmEKVf01mBxkjJTplUj5JoKdqIHPpNLLKgtLk1G2AHyuHAINWJnEIh3B
         3ZC/QO0tLjoXSkiJPVhxclVxFe5+hMV2Vh6cMfBvfpRQoB/0VAz8wfkup+PjoaLfnYzJ
         7BneS0ld943c1BtrH9VjHC1I4G9jmVGnvlAtzZaVMCawtdivsHWbv4kfOJ8vmbfCyzm2
         X/fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298433; x=1798903233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+lEPllUnvEqXkp0w5a+aGPosP793LAvIhx5plAQDl8=;
        b=0atXPJLMpcN+5lboM5dNCoqxuY5pIewTXKMMXYPyAvaHwaumK2lzX38jmIRHyqzziN
         Z42PU9uB7HIcozUotVHxCq1n0Q4PexHPMbI76ay+mrhFwPtgRxcjjvW4MF08+VylOsSw
         ppzbiRYWnfChbI7GOruNcOswToL8sJg2ydrFJ1Ae3su0BZCE+AvcDwepUzoIIkJY4Ffp
         CbkjACDypbV2K2FySPv3KRdHk46WcLKcjyfpT0eeLBgHfLUKhvbFZExVpyeClwtdNsF6
         FQ8aQUiy8NxeEfsJhNBkgBo5t0gFebAe4wXsUF2AEGNNf723TE7gCbWiUIbU8j2GnuCm
         7gGQ==
X-Forwarded-Encrypted: i=1; AL+hErG8xRF3rkapOxdw/MEX1Xms5TUjRmAk/xRQZcMrYJ3/Cqit8Vik5LQyuJQdmmzV1ljLm6OjnMLSifml@vger.kernel.org
X-Gm-Message-State: AB4q+uFB8J3KB9PISwQrmtyp3WH02Ogahg3wn8ehGru9eHkC0X1kCqcJ
	E05LmIKpT0GyV6JhjNNfMwOnA4gXDPccldRsRTTvT8qutY9ZncExbkRm
X-Gm-Gg: AZFdTZe5aBzeL2IEERDcZGgSrnuPQDmWpg4lofVwUIdc483QJQGusTmh0oxYlxwOwc0
	4DjLVIXLjivRbEGn8Yj1Qml3lC1qViJQ36KTVYcn13ncF/pizGI5JGMfC2vnLa21QZu2k3Y6dYJ
	EufozLLCOW14IGwlNGPMy8KVK8WhpcHpc6ChC1YVXG+bzfBRHJJiLs/oeDe7DVqpoOMt2QCgBQ2
	/mr88CSGqATqENpwGOUOnJa78KuSEGzC6hD2d3x7yaaJ3KumYMp0ESeUARh7PbqDwMWbbuXbQp7
	hL0VzrBAqjkczWN+ffaNmPZv5zgPMNQTGsqmfnWaR+X8f+oDdpe4XfqmH4X0NssAHMim/xLo30d
	s29LdK0WeueEUztPSefVR3/A9sSGqUVdaPHd679rstS7Ja4SDlGc36vUlXj8pVn34fWJuRhUAqK
	jgjPvxfqzP9Lkw2uZDwDaXPTnporKCEcYxKDimAVs5tU41W7MltXmzxOJ1In/oQHGBCsT3FrZQ/
	WnfR+/NLQgDpoZXdIS6ivi1FNGuSyemXuqt2LaW5gJlcViF/ferIvx+DBjL38LV+hP8ijAlS/6B
	mow+7pVcC101redl0B7qntSagQAEFQa7JIP+c2cNVnS30DQ7lsJUbmMLeOtVvhRJ82U2ZOODauB
	ZI1AxOZDvAWjsyzsg+Q8TKBDwHLQcIMR6fA==
X-Received: by 2002:a05:600c:e546:b0:4bd:8494:a60a with SMTP id 5b1f17b1804b1-4bdcf8b1a80mr169174635e9.23.1798298433453;
        Sat, 26 Dec 2026 07:20:33 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:33 -0800 (PST)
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
Subject: [PATCH v16 00/11] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 16:20:16 +0100
Message-ID: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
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

This series supersedes v15.
https://lore.kernel.org/r/20261226141704.961205-1-mauriziocasciano7@gmail.com/

Changes since v15

- 09 serializes SOF quiesce with card unbind while allowing
  deferred resume to complete. On non-Yoga boards, mark the cache
  dirty at component power-off and restore it on rebind even
  when CONFIG_PM is disabled.
- 10 drains GPIO operations before powering down the component.
  Invalidate cached directions across reset and mark successfully
  restored outputs valid again for the next suspend cycle.

Patches 01-08 and 11 are unchanged.

Validation

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built core and codec objects on ARM
and arm64. QEMU exercised card bind, rebind and power transitions.
Also built without PM with GPIO support enabled and disabled.
Mock tests covered concurrent unbind and quiesce, failed cache
sync on rebind, pending GPIO writes and repeated suspend cycles.

Tested a Linux 7.4 integration with the card hooks adapted for 7.4
on a Yoga Book YB1-X91L with SOF. Suspend and resume passed with
the jack empty and with a JBL headset connected. The microphone
was detected before and after suspend. Each play/pause press
produced one press and release. Tests were silent with the codec
outputs disabled. SPI hotword operation, legacy SST and physical
volume buttons were not tested on hardware. Non-Yoga rebind
was tested with mocks only.

Known limitation

Unplugging the one-button JBL during the v15 test produced a
volume-down press about 42 ms before disconnect. The key was
released at disconnect and microphone bias switched off. Earlier
register traces and a separate v10 test showed the TS3A227E
reporting key 4 before removal, sometimes seconds earlier.
Replaying those register sequences with the base and v15 IRQ
handlers gave the same result. This series preserves the key
mapping because the observed press can look like a real button
press while the jack is still reported as connected. The v16
removal test did not reproduce the event.

Sashiko reported issues in v15. OpenAI Codex assisted with the
code, tests and patch descriptions. I used review-prompts for
two independent functional reviews of the changes, following
Dmitry Torokhov's suggestion.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
