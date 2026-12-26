Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318162;
	b=gmePH07KAvkOlCjgM5K2voOOpMincGhyJteZF06nKS2xadW9uNG8tXLAv6RGUhEVcFFd
	 WxSk0nJiU4gBkuv/8OPqtwxM5qkN27pZDIQFv50B+NnDnArr1IgJKjaR4PohR/wKuhuB2
	 JjZyriCyDOaRqDoJsddjEzS9Alcq89JwmOnzKofzSnQ8c3SbxclNoVhgFKENtopHXrl8K
	 uwFQGF41EdGF1zhSsCXfWCsUL3vkPtM1a+k43/bn2Yei3fpeqPq/6OD9AvLECl2sblUO6
	 P/+0+gZMsDXyoOuzVdh8+U/msIXWMdVu8gi+YNGWoL8rgXJzo7S+drZ26w4+zyEQoDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QuiU30R8rwi9nN+9Dez2BOTnRh8eHdKNFlm63ArJBZY=;
	b=WyEpDU3bqAbmeRPay71iKnwBkR4SawIUPSt+HlyI9pNXPqnNIvwvmBXDlw1AGgjxk0Bx
	 Y6oqwzs323fzf8N6KqdTl06H8JRkwiZyMnmMcT7d4+0u2gdRtxmlUCJ5FhhQmg6x4Sp3o
	 pTPAa4NuWkFCwaQFZNElB+TNfai/uMe4nXk9AmpkveGjMhUrsonU08K4Rwa3/P9HdPoBz
	 nTWrgsgBfEwaEcbqFPqlQ927f/NX5Osn4MPXvTr6GW51uJTjCjEDPW7E7jj9F//MVvz9d
	 BQ97kC8fRqclpF/KsV/MwtOk716G3B6V7XuJ/T/as9KBpF1eYCRrSMrhwUC8L+JhPfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZYr65cH;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E387606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 20:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E387606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZYr65cH
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f16819c856so40751f8f.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 12:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318161; x=1798922961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QuiU30R8rwi9nN+9Dez2BOTnRh8eHdKNFlm63ArJBZY=;
        b=AZYr65cHA8Uhnj9ieJqOlaQFPQwWzwq5kxxarN5iJ4lfOy0GmSdBIds5iKOOE4QNYo
         KU6PyTJG5PN43rNSEfP6BzgdFr/ul2jTkPYKwn15viMeEA1L6Sfc+PJTX6F6KoaYFED7
         ygoDvyaz5X/Z8jeGCR0CnNw9eqiKzW/1htOVKkAw7NoTIkuEcHfnblTQeL9kidW/I7T1
         ESyyAT8gw94pdXbX90rUSeftBBVa2PejB06S8TVi2iVAA2IQqaPneTgR8IVt/FTi29MR
         bPQzkeEbgXMAqQ9f3RhyC6TvcMu6dOx/uPxVO1WSBQNrC2Ewdi+rULSuzo1RK1grUSDI
         B7cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318161; x=1798922961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QuiU30R8rwi9nN+9Dez2BOTnRh8eHdKNFlm63ArJBZY=;
        b=ES1m1T0Kgw7zhIRCFfUKLfengmXO83AWD1kZ4Dg8ACVJhf/xsxXYKFCn1ClFBpI8m+
         WuLkGqDYj+wlfNqKPL/S+3pN7b6/jgDyS03GWWon05x9NmI+HDQcTQ40sqlGEUgYsBYe
         CztxJ36najXChM1IjPgQMPswv1FK2+jWEywbx4lAVaDRT6uyu/g0E6/0NglNsH+IlDGj
         B1IJxIm3e/rz9snn654deyTbEgcvWEyarztl5RVC0d77m1zVhe2gKYzFTDjUD3l9N8HK
         f7k0owx5RCDNVBiXQx+1VzznAnZi4GMnfGOQww/gl38uRRPXGYFE6ykbgAWnB+mlibYz
         lqaA==
X-Forwarded-Encrypted: i=1; AL+hErGaMrKuu977SJALdOeDH9O9VYJfTJhmTPXNglWh3xX1fFkS69YF8aP2AWBKKvqVFTyMyUHHNwc6Gs5g@vger.kernel.org
X-Gm-Message-State: AB4q+uHQNk24Ib2nkhWE9vRRQM/XQJIp42ZocPMGeF9g7/Y+HCzQDKAa
	iC3CObpkQdbLHxKcbNT+j7lOk/vq9dmzjFXZmBFGrkyAJjXlXfk6YsgR
X-Gm-Gg: AZFdTZeh6RO15eq6NcLCa77oEowjYRR9zqoJnzIu5BhPDDR7jsLVo/ymJRRvVj0TxlA
	OA6b5owGjoAD+foIiIVE/Lk2VPikwJCIAoeg8rxgcml3KpZtnAvvGWfKpQU5bYSaVfvzYCRwE44
	besmbpHYgGOquQGf8yvfoQV2eKRAoNVe3lvsRUnMwLPUbqVXb0ObuUuxQaF2NC2jgss3G1XwPTu
	rtgN4iR8XR8GKrBtHQ5LXFTdZ61luwygTOxPHmbluyIGgviF3oloyLIki6NCmTgN8aFSp6Cdgg4
	y2PJCxNMFfoOjpxHIj/NFcUk6OgZJZlRYsodLUdbkqs9NqZpQrpHZJY6vN6xxqbMh70Ik5wZLMM
	T2uZmxl+tXiexp44EZAZOoRDx0wA2MZiZEBXt8TA4zW/CYYnX4r5/P0Mv83E264QUvrLzGms4k3
	LMG2GVoF4jJ5EyV/2KfM+1PtU/3KTj1HWn6Az6mPdANJodlrRJ5XII/+cmrkZY/u72og8lkw7hs
	Diy6o2SK+etj0wKPT8u46NfHtOBKp+LRHM4duz6SuwtAyGziOC8RMv7sEhsFktuy++pqaVtmZaK
	g6HFEbMZv8sAwjmkupcxU6wuChYPfnFSWrQQC/GaBbuVXeTMuV/ctVDscQ0DvSlzW7cwnWvVjqz
	anvjbfAAdvG91lJmnGOFzPb8dBEzCuHeUs/Q=
X-Received: by 2002:a05:6000:471b:b0:48c:585b:8825 with SMTP id ffacd0b85a97d-4f00dc0af06mr28631634f8f.18.1798318160574;
        Sat, 26 Dec 2026 12:49:20 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm34200606f8f.47.2026.12.26.12.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:49:19 -0800 (PST)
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
Subject: [PATCH v19 00/12] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 21:49:02 +0100
Message-ID: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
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

This series supersedes v18.
https://lore.kernel.org/r/20261226193124.1454905-1-mauriziocasciano7@gmail.com/

Changes since v18

I split patch 03 into two patches. Patches 01 and 02 are unchanged.
The former 04 through 11 are unchanged apart from renumbering to
05 through 12.

- 03/12 moves detector lifetime and key mapping into a separate
  core patch. Share the button limit with ALSA, use a registration
  accessor and unwind a failed late registration without calling
  the stop callback under the detector lock.
- 04/12 handles both read-to-clear latches together. If the last
  recovery attempt reads the interrupt register successfully but
  fails to read the key latch, check live accessory status before
  giving up. Discard incomplete key samples. Separate reconciliation
  from latch reads and centralize the last retry slot policy.

Validation

GCC and Clang each reproduced 20 stale reports in 96 simulated
final-attempt cases on v18 and none in the same cases on v19.
I also tested failed registration, cleanup and a subsequent retry.
I built the affected objects at each step on sound/for-next with
W=1 and Sparse, cross-built for ARM and arm64 and checked builds
without jack input and without PM. Sparse still reports the same
signedness warning in soc-core.c as on v18. QEMU passed 120 checks
across 11 guests.

On a YB1-X91L running a Linux 7.4 integration with the card hooks
adapted for 7.4, s2idle passed with the jack empty and with a JBL
headset connected. Microphone detection survived resume. Play/pause
produced one press and release before sleep and another after wake.
Normal removal cleared both jack switches and disabled bias and key
detection without extra keys. The test image included a separate LED
registration fix outside this series.

Limitations

- Partial withdrawal can produce a volume-down event before the
  switch reports removal. It can look like a real press.
- Persistent I/O errors can exhaust recovery. Jack state may stay
  stale until another event or resume. Lost button transitions
  cannot be reconstructed, and rearming can consume the next key.
  The latch failures were simulated, not injected on the tablet.
- Failed cache sync can delay bias readiness. Persistent pin write
  failures may leave an interrupt disabled or a GPIO unrestored.
  A DSP power write that takes effect but returns an error may leave
  the DSP powered after startup cleanup. I have not confirmed this
  case on hardware.
- The hardware checks were silent. On insertion, PipeWire selected
  an unmuted headphone profile at 100% while codec outputs were off.
  I muted that route before continuing. This series does not change
  userspace volume policy. I did not test playback, microphone
  capture, dedicated volume buttons, SPI hotword operation, legacy
  SST or rebinding on other boards in this run.

Sashiko flagged the v18 issues. I used OpenAI Codex for analysis,
code changes, test harnesses and patch descriptions, and ran two
independent functional reviews using review-prompts.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
