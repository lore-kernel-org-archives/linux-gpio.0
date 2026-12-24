Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148074;
	b=oAJ71b5QXULwPaVo00ojFlLD4E6aQvv6gKvGcXBUpqa0qgXt46fQTnkMauhxfoVYhFYX
	 pX5k7WOhgWTdPR7+PW3zZzJAGpz8q9tzHK6VqVka4YnpU3O436NpyyxB72u/K0BsuwXGb
	 slQDMMMPNrBvJI+ME1Cgw4i1lmwtMSq3mAvL3Z/JS1zqi+a3E9fkZxZmPbDMc1OBvQai/
	 ae1sz100xKWBOgyObIEesEIfKzf56sxLw6ejH7udxyzeKQ76IcfGkQUwCgDH9vlWyiSef
	 efEXmvDm0Ehpp6Bky4Vq4WU1duFcTdnxHZgkxEu/x/NCPMsWP/Rj47n7Bgp6t6RsVgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JLcCslCuyhXce7sBRh2Ylzat9d/4zNFlsivPOjp9dr4=;
	b=0yTdTNgQZng6eBDRQkUWMWG+P4D2ylUdridyJoJ9mcNWOV0W9potHohFSvyj+awJzKJ8
	 lU9tBTjS9rvDSdr2kWjWJpd+wtl3zgF5VsCbh4CKOlCFSte2mKiqKgd/uS8MU2PIRD6nY
	 BrWyLQ+k5149WJAXzzvspSn5WU76Cis1YHtDSKp29cx3iY7fHTIEIMw7IG5fY/8EDvM2b
	 gvA9T5kmXypXmVPn4xOKrx6Z8cPLFNr9PIyD5sVsIgTuDQR/yVMpvTBS7ptP6cCVm2/nt
	 29MCXhGZK1Vp6luUx0PpB4pxMfregKfjj88K/e8A13RW4Mvy/fP513HT7kTcu928rng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8t+RYo3;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F49606A324
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 21:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F49606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8t+RYo3
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so22448285e9.0
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 13:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148072; x=1798752872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JLcCslCuyhXce7sBRh2Ylzat9d/4zNFlsivPOjp9dr4=;
        b=k8t+RYo3vXX/5zJD5pa8nbyfhvhO4S8TcHOwoH9FsCI/YHboeM3Lb4oG0X/KjIFAhX
         PrUtI8S2c/eI8sHj9RlPa9zwI+d0so4xc1PU2qlB8U4okfEH5rBBOmWSelaaPHcfMwsj
         j73hcvhrR8l1Yu0YcL26q6qzHMHp43SQ1MvVG0PA1r96YtOcDAOq0S1R3FAFRSl8O+5R
         cBCB/9RXdJuXKM91J9ZDc1JGUdy60agrgH0z8PTniyOMQUzlibszxmuzx/yLc29/K6Ln
         yEMeXcGTIKJGsZn15L9MVo1mS2WKh92n7t0UuLBfTaA+R+Nj/dgmsiHgXm1K1uVu4HgE
         KrQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148072; x=1798752872;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JLcCslCuyhXce7sBRh2Ylzat9d/4zNFlsivPOjp9dr4=;
        b=uEsRvASLzMFXvHeSdrfr6mhsCYWaj4zNy3D5eVxBxCdXApzf4TsjDSdEXEEWWOSdWX
         TWdhvfKm19n4lyJbnMiZa1BmCrmCi2s0io+jYyREuyZF8i1LfnLjC1SCAXn88KsUbz+5
         mtB9AqSvhy6Zz5KJWOVeVenI2Nj23Evy0QsIqTy+Zr+41Cq7Bj4T3pYbY0cajxnzRaxV
         AezEjM35uJDmIoFuYubflhj+O/wOvEj0A7YISj7t4Phl1jtgeC5jJ0y/DERKX2g29Axc
         musnNZMh/9779F8PmVahzY7l7d+e7arRRuMPRkIco8VWKx1JQPqyEOVnWZrBBNYW5/Kz
         +RZA==
X-Forwarded-Encrypted: i=1; AL+hErH1GsEdtjWTee/by90A2elFIQK+Lnfq39gF6l27QuxLmMpe9wvJ5+RdgvHaH9B9mGBSuqI6wzZTlOXd@vger.kernel.org
X-Gm-Message-State: AB4q+uHvXM2GbmDc4p0HzzJDPDMvRaJAdq6SmmFN6kDiCLaAzDKHQ/e4
	oip3CDW/TPOOfmzRGaTVZwTa1QYWem8aJvg6RHQihPE97zd7BOTG+AD5
X-Gm-Gg: AZFdTZcxzY50+oXVrsXEWebxl5xznNBWWOC6Ykiawk0uKnl1rnKwnuLRF3yWSMy4/jq
	KxmXKJfddhDmmfd97zd7KCKEMTj5Fhy4innKGroCk84YXwxLEroE8rBAju5MZ73H7GE67p7StaV
	25TXkFUZfiQON1l4AxllGwbeWDLUBI/Bc/R0jhWc+zqD8uTvahpZuLm2LP6BVnP8TW0G9yj61hk
	DVqw5i4f96hCIN1TDjXjFbiFyrEOP8PiqiV5WFZKyP0xH6ZS4CHeNzGVjsYkJ9QYFVDT3X6fOfT
	35NqlfuXZzOEEC6lLX6M6t59+QczqUI2EjZ+uy4ppfVlXnJ07m+I5wK02GY4ZfSLB2de4FbLkZi
	bfxXL8vP3o0vYv5sZT4XgLsivOgOfJpC/YJ5WIsb5TbZk6tGS5qKHJ3gcK+7QycBYocKuu2qAuD
	N1XHcy3Yw3GcuUNUfoS2ZYa3maMuse+mVhWh5Mba418tcovhOmlsiNOTWqTZUE9AuhLb4VhiImJ
	tqFAMqvmHU27RVGskYrm0i87hMCwutPkK1NF9mV7DITrPbhI1x1jzYfFptmlpqTGpmp6z/vr6yZ
	FqYUPkmyRIqAaK1mhIiXMc4GwUiqYvFhZpz74l6oYnLPS2z0VKqbsEqqnlWfDQc5FMGyONArE8s
	YwCGwAj7mgWR3VHG351uT7GQyPAy0AP8cH3U=
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr178718135e9.34.1798148072045;
        Thu, 24 Dec 2026 13:34:32 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm321447925e9.3.2026.12.24.13.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:31 -0800 (PST)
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
Subject: [PATCH v5 0/7] ASoC: Yoga Book headset buttons and GPIO handling
Date: Thu, 24 Dec 2026 22:34:20 +0100
Message-ID: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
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

This series restores TS3A227E button detection after a headset swap
and sequences key detection with RT5677 microphone bias on the Yoga
Book. It also restores the codec GPIO outputs that control the
amplifiers after the codec resets on resume. The companion
platform series instantiates the switch.

Please supersede v4. In particular, patch 5 in v4 could wait for
D0 after legacy SST had already suspended the card in prepare.
https://lore.kernel.org/r/20261224022004.1746487-1-mauriziocasciano7@gmail.com/

Changes since v4

- Release held keys even in D3hot and register a late jack outside
  the switch lock.
- Ignore stale work while waiting for bias and reset the retry
  budget before waiting for a supplier notification.
- Expose the RT5677 notifier through a component accessor and
  document the callback locking constraints.
- Limit the machine PM wrappers to SOF. Keep the card callbacks
  for SST, which suspends in prepare and resumes in complete.
- Serialize GPIO lookup with codec unbind and defer if unbound.
- Restore RT5677 GPIO outputs across suspend. Patch 7 relies on
  patch 4 propagating physical read errors through rt5677_read().

The switch uses mutex_trylock() once per ALSA registration to wait
for card bind to finish. A blocking acquisition under the switch
lock could deadlock against disconnect. Would a nonblocking ASoC
helper for completed bind be preferable here?

I kept the backoff capped at 1280 ms while awaiting D0. A finite
retry budget can expire during deferred resume and no new interrupt
is guaranteed for an already inserted headset.

On a YB1-X91L running a local Linux 7.4 build with SOF and the
companion platform changes, the JBL microphone was detected. One
play/pause press before s2idle and one after produced exactly two
press/release pairs. Bias switched off on removal. This run used
an unsigned TS3A227E module. I tested SST ordering, delayed D0
and fault recovery with simulated devices or test fixtures.

With patches 1-6, GPIO3 and GPIO5 reverted to inputs on the
first wake. With patch 7, both remained outputs across five
s2idle cycles. I sent digital silence after each wake with the
codec outputs disabled. GPIO5 also switched high during a separate
silent stream and returned low afterwards. These tests used
unsigned replacement modules.

I did not repeat the physical sleep swap or test audible playback,
capture, dedicated volume keys or idle power with this revision.

Sashiko identified issues in previous revisions. OpenAI Codex assisted
with analysis, implementation, testing and patch descriptions.

Base commit 62c222565af6c8af3b2cee6ce60ff7b53606b60b

With Best Regards,
Maurizio Casciano
