Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161427;
	b=RGa0EgH3nJHh1I0W0R9nbYlYADuSFboeARwUbALDcWUyKshiWtwLkXMtsYP6jzVI7egm
	 DvcAVCyTO+3YfNcprr4VnxMd8p0FtOfCYCD/Cab16NgGhKMzi6VkB5ZXviuzI7QZr+5Ab
	 BTck9bFO2uLMjS+Mezs6hVu9aQ/O1F8jb/iRKDPPNYszsKYqo+NfHt82sN1jHLnznN/Ki
	 1SlqOChn/8f7rvG8bY7rI6+Y/3C5psD/1Gf5Uiba0etXQ1WdDJRQBUKEgjlM5nNzIBP02
	 Yfg1TZ61MDSliPoe5epkYsba+cVHYUfBiBHdcJ789ljq+753YLz1Z/E9CkuvzATBdZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5Io/088IGVFfcf4rkIjUaBzeh4mbGsnZZd6/Lp2tsJ8=;
	b=SrapMugzxFns/lsrw1N4C0+d5HCvOklzU5f+J21JhqS6GQ37/CZYr5cfcED89UgMJyzW
	 Gvm/khYiyZGul7hDgUbM3cbHp1bFhIHIpdXSOgCmqN593IoZMYjHRMRLswanjGv+dRScg
	 hQfkJC6m2ocl/3yWa/UtGvAWy29BSTd6vJJb4enVfv8z9YNa0tF9hF9DqB8x/IgJvynqW
	 dkOuPybzOXG+63OWWeXtaVVA+vfQTpfv7ExJ2bpRRyCspOj/eOEmAC3IAFfgqYBPjLh88
	 SFRERLTsQfCq65po9CpdiMC9BZEdpc00oHbGZCI+4n93TKMzWfJ2Oz95D7tQWWY9yjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZzpodzq;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1509A606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 01:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1509A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZzpodzq
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso2109458f8f.0
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 17:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161425; x=1798766225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Io/088IGVFfcf4rkIjUaBzeh4mbGsnZZd6/Lp2tsJ8=;
        b=JZzpodzqtjD088xUNX00SVikn8BKSFc1vyhtGaqIubFEpGnQtP/EuGjBWOPpUBgD0t
         E9GUgTnZhBztUvsKMZ3ySkTKz7MtsvMhYJBN1tfuHJF/HIZnKOQSTijNc1f2qTGYNoxf
         y0IKriOhBjs8cdw4qBtJN7LYIS7JgGw0wbl45Cp0B1CWljKSiUlrb7izng7PZWzKFnm6
         /3T3WUcMar4ZwBbdHRiooGcDsvtGwvxQjKkJnpSs3odoip71MjWYbmlvNnLTionfvQ+u
         SabOdVEmK8jK1o8FunJOiXHTnF+jfU5v3YSkvKwFaeVyt/RkK6O1bAX0RKhqCkf3a2of
         Hvuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161425; x=1798766225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Io/088IGVFfcf4rkIjUaBzeh4mbGsnZZd6/Lp2tsJ8=;
        b=pHRI/uDMC0ofAqemiEQhh3gkNcfgmoenr2mPC2eCuJZx9WF5j4hUfhThrP3Aht1Vwb
         Rhs7PgfiOSyu0F59mRiH/twstZJjBXIdkmk8dgWwsqrXtMpRiYSdMMfHemD8SqGDZJN9
         oB2weVwAG4M4BYVYwOUja7i5C3vMOCPKm9bY0vZ/gQLscjI41vZ0fEpJdiaFEficVuhS
         UdAeD618AQhWpEX+Nhctq2YAZ80WrWRZYcoQX26eFbgo0tg62dieqDBldzoyETrW7ICk
         GHIddUTIS6vlm6OhOFNTRClbECCkl2H2JqfZ5GDPW3M5E4D01zIlk0jcTTrpT2fGRt6S
         XmGw==
X-Forwarded-Encrypted: i=1; AL+hErFkz8wXnP41THWMXZsN9eSxLP1AqeczL6iQ/21rLIJG+Yvmw1lLue650ORwu3jO3WJxc8KJdf3MNFei@vger.kernel.org
X-Gm-Message-State: AB4q+uG/CiBULdED1hFcrAVPa030xGsc0zza+Y37hX7QaaDFIWx4NXkO
	esofco45hGqWqLKbKv+ishgN37TXvGHe+mBb1DKnMnhGXypvu3dYvDVM
X-Gm-Gg: AZFdTZeDfDSJmZvGJhX7GMQBh8mPgREXTge4erdPwJIRRTUiHOyTTGpihy98sDvgOMa
	Xjw54slChgP8GaJA9NgpZVj+axJJ4S5ePB3tHv4UkEcezZiD0qXR/nRx0pZWClo7lUZ9aZ9Bu5k
	GEY7HErhFa8KD89yLS5F3ThCUpwkHBSmrtyg7KcwdpFGMjS6ErPUUylrI++Ys3B1rHN3BXjFFDV
	dh9EwL4z/yZxKeF4d+kMBcktjbnHBO62jcsDm1LR+/LrenLv0hpEn1q/Gc+AbLXtyF5wiliix0t
	NJo1KJSyeiM9beMYgCTF1tv28SjPCTb2/DbaFwvrCR1/RF+GSkhG7F/ZvU8oZjCv7/lS5TKVVRm
	KJAwAVbCiFLGOmmiem60kQE0Gi8qGLHB+sMmmYJ8EQm/xbMzXz/C/M8Dh/BDKo57LLi4ZGaUx7V
	b9HZ1ZKE/026AjD8Z9aat3GDI68DyxceGqnmdQt13AMM0y1hSKS/goTn45HEl26OkPr7tmj9oH8
	s3YxKa9Kl0FY6WY5iNij4YJe9+Xzyi02EjCJhDx8sFP1mhg8tehQVoqi7SWPRV7Xenh13YQaSi6
	5mH1NY9WtQnwPbtDZSMpFSc6G4CFxDDhfBVRueohx+4sGPItHcqqW1bJUkRHYDxVgrJaI3Qvi9n
	KeeXpR/ivzecx7bL3NVTX58VfauItexttirmHyN4gHGJlrNR/Uap+J5q3
X-Received: by 2002:a05:6000:2995:10b0:4f1:4f2f:cb84 with SMTP id ffacd0b85a97d-4f14f2fcc3cmr4900206f8f.13.1798161425265;
        Thu, 24 Dec 2026 17:17:05 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:04 -0800 (PST)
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
Subject: [PATCH v7 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 02:16:49 +0100
Message-ID: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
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

The Lenovo Yoga Book YB1-X91F/L needs RT5677 microphone bias for
TS3A227E headset buttons. Restore detection after a headset swap
during suspend and restore the amplifier outputs after codec reset.
The companion platform series instantiates the headset detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

Please supersede v6.
https://lore.kernel.org/r/20261224235131.607267-1-mauriziocasciano7@gmail.com/

Changes since v6

- Serialize opt-in jack reports with card power transitions. Trace
  button releases and document the sleep and locking requirements.
- Charge TS3A227E retries only after the card is ready. Allow one
  delayed resample if a new interrupt read fails after the prior
  retry budget runs out. Coalesce repeated interrupts at maximum
  backoff. Release buttons using the last state reported to ALSA.
- Add Fixes tags for the RT5677 register transfer errors.
- Check core and digital power writes, force the digital write on
  retry, and serialize reference changes with codec reset. Check
  D0 under the DAPM lock before attempting bias repair.
- Acquire amplifier GPIOs at codec link initialization. Tie their
  lifetime to the PCM runtime so card rebind gets new descriptors.
- Block volatile GPIO reads during restore. Return -EAGAIN on a
  transient request failure and use saved GPIO1-5 directions if
  suspend intervenes between request and direction sampling.

Built the series on sound/for-next, including per-patch x86
builds with W=1 and Sparse, plus ARM and arm64 object builds.

On Linux 7.4 under QEMU, exercised card rebind, jack events across
suspend, poweroff with pending and running work, and injected bus
failures. The tests use driver functions and mock register I/O.

Tested a Linux 7.4 backport with the companion platform series on a
YB1-X91L. Adapted the core lock placement to the 7.4 layout. Checked
s2idle with the jack empty and with a JBL headset connected. The
microphone was detected and play/pause produced one press and release
before and after resume. Amplifier enables stayed low at the checks.
This was a silent test. I did not test playback or volume buttons
on this revision.

Sashiko flagged issues in v6. OpenAI Codex assisted with analysis,
implementation, testing and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
