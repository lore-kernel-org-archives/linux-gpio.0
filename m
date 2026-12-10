Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867107;
	b=HGEPF5nOiMX56xURr5uFx4Gbwkf4G4+R8Bm14mEt2TQnSQJTEB7JKvadNdI/jACq4k0X
	 QU5Kc04RvkDDf5WVlFA3t1Y8EXhV2nXRkxqH3A4YNms8YRwJDR1czDegGfnkZ7dhGR7xR
	 qibtJZtkzIfMcGkvPpwsXkgcFwVMoZwfDijzhw92vOV0Rq2imCtFYlL7/WUIsmtjQ78r+
	 TT3KYZ+focU8UOHoVkteVmsCUg1ePcAEggtNOSV9mbeVFkULOVcsXbk6/72OGtKI9y1VC
	 YLsHhK0Piu8sM2W0d0whqbOD5Q7ua/bxC4uRt/afNHyDgtD8Y+ajqGVLJd+zU3yNBgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BWSiSYKDBKPqYc234exK8QNwyLONIjD34cpwOjRwPhA=;
	b=uIu2QEAhRod7hcyiB7SP/CID1SneySwch6Tyg1Wg9B3/xLjfJL0f4fhHYnSIhKweifwb
	 qfE0OdqB9ieUTJOSjVy1VaXOYoRYLwLKkILF17GKrpSe5yg6Prrd7pB7DV4fXIVbMrdRp
	 B2ET+glwHcJ4ICwvCPT9M24F/EjfpM9nzxgJArAnzBe3wBEAEzcJvC/Z9NYmoM4mOmVQb
	 GPId6IwDeyL9jhzDVcFwYt6Mn7yhFy03K4+VNTmhy0MbA4w1IR7ORhVhYeerk36e3i0K4
	 7NfegSY/y6lpPPVqHawgigNtTHjY/9Dm1wWA5vg/3NC5VRlTXylo7xm7nqUaTrFPwyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEssQyEG;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADE7606A329
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 01:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADE7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEssQyEG
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04fab527eso1423855ad.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 17:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796867107; x=1797471907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BWSiSYKDBKPqYc234exK8QNwyLONIjD34cpwOjRwPhA=;
        b=LEssQyEGDgW/hXEl/tmSgQ9SFWlXjylf/bztKypkkQWhduh+iFxzfhnqUgYFz71Wz4
         2xSRPCOfTe5ruT3dUlUz7WTrE6yHRUsMq80b9pn4Sie6+lzBuNgor12FO1+fq3g7TfQN
         WjxeIGzSNQTUQxsoZVIjepMEtgUSpV/zoliWFsDQqgxCQL2HSruHq8toS5syMm4BZ+5u
         A16pTu/6jsjuxsGUngxpDnOfOMMtTqW6OTEGnFJG8+dLZ7cbEFXNXLd1xMlBgx9d0CU1
         G9LMWeo3mjsm27s8ccSIvZMRUat7mV+gpyYets95zIypn8ld3JYECHy/2pwFkFzWGT+T
         DM7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867107; x=1797471907;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWSiSYKDBKPqYc234exK8QNwyLONIjD34cpwOjRwPhA=;
        b=SZ+4QBZswuhIDiTH+HSeVT/KtcYQnFphnaeGXJvjRSteSSJSOFch+dzSISUEx3/epo
         TZIMLKZIYtlRXAUHZUfo1JOY/rZ0x0XRcsfSt487hbURaADOi0ECa0fJ1iJRhtxc3apY
         S4UtYAlLkmtZw0hm2ja0Xuxoy8xkLRDttlgGGLl49jSG18guq/k5t0ips8Qf/smu15Ak
         wGJjSa+UyBdvDTTiwhdjwG9VoK/x88KtikkpmF+fQ7p4sm2Xbm5IDMd075PVWuk0yyZv
         fnLadLv1IH0L/ZBaoVHh61xhEKnDXo/uXQO4flGed3IyPI02KzJEKJ70xYZh75+DwCSz
         Xt8g==
X-Forwarded-Encrypted: i=1; AL+hErGQUsDkX7j8lX4BC7DGl8TgKyunMLxKA+ZDqro8lE7wgnSfI834B2kfTRJfwq9CYly3BdBdMm0hc7SK@vger.kernel.org
X-Gm-Message-State: AB4q+uG621CcBf54EFqet4BmvaMxzWWVFPmJ8YFKmrVk6HOiw/QhrHL8
	UgqLbiuuqMRZ5sJAUTRaVAIgQKDwiPAI0iTX1bOCyJVktn0r4hucdGJr
X-Gm-Gg: AZFdTZeA2PrePyxi5oWnkLpI2Lojr36ebZwkwQzMKZxEb/4w4w5wjRZ9qKzJictyMhU
	kpRk8kCvGrfBZE89r4ZqlLAb5X1YtCkIBooPjwQYMeAHlkaACEu5hA8qYgcS3RDAQk1xcWV90Cv
	5VMYTf/mLd+M5xM70vbfd3U26NwITTQ0u07sXWXOxJZa4tr6g2diBM3k7gqKnufxKQ6AfDxw004
	waKJP4IfBMEOhCbg/8FzvChHATvxVYpf6aNWyjYmXKGjTtpNqlIn1lANQhqI1LjcgsKa+/XNenm
	UnaNkXpqk7Cg0XT8o8f9bsc9BAi8EKQZN1oS8eSw3CIWnuBFZHQrtZCYY63Lq2GGrpWDgQso18q
	0PIF+YyFqP8mDqkFzuLSP7fhbkUs1ZdbuWpXDo+UYZLhUZmzOSXKLBN5MtWqNUFdTy9UooCpgyg
	kaqC08WbX3bMBHS6UuLEOgYBDv5sd4lir7MpR3HJ3NqFlTXdZbhj7wp+UwBXl9C4q5YJCjervgJ
	SylQ2dVP6ra0CVuNj9t9u3O8H8erCVamxZBBkVtsXilIJJmUybbQKbO366Q1NPMNCQUsml/xypg
	qwK8y9g1ue6aEdgQ5qNXCn8s4om3i4lzP5QZoQgj4ES1HG5DdGG5h7bEnvXaVSFWc1T+q2JVGPb
	Sf80nc1sPpwRmenwZAlbqhaejjta7MRD8g9kY0I9gqKLoho6uyIMlzLTIQxwjqPxGO5OTiN/92y
	+qKw==
X-Received: by 2002:a17:90b:2e51:b0:3b4:9d6:5be3 with SMTP id 98e67ed59e1d1-3b86f360e76mr4859242a91.11.1796867105423;
        Wed, 09 Dec 2026 17:45:05 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm1475462a91.13.2026.12.09.17.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:45:04 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org
Subject: [PATCH 0/2] gpio: mvebu: PWM polarity and noirq resume fixes
Date: Wed,  9 Dec 2026 17:44:59 -0800
Message-ID: <20261210014501.22418-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Two more fixes for gpio/for-current, on top of the v2 series already
applied there [1].

Patch 1 is new since that series.  .get_state() never
reported the polarity, so the PWM core showed an inverted PWM as
normal.

Patch 2 moves suspend/resume to the noirq phase.  Since the wake-up
support added in v7.3 set IRQCHIP_MASK_ON_SUSPEND, resume_device_irqs()
unmasks the lines before the legacy .resume callback has restored
polarity and direction, which can make a level-triggered line fire
repeatedly after a power loss.

Compile-tested on arm (multi_v7) and arm64 with W=1.  Suspend/resume
not tested on hardware.

[1] https://lore.kernel.org/linux-gpio/20261206092341.951083-1-rosenp@gmail.com/

Rosen Penev (2):
  gpio: mvebu: report the PWM polarity in .get_state()
  gpio: mvebu: restore registers in the noirq phase

 drivers/gpio/gpio-mvebu.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)


base-commit: e78236a3cada1e34587aa9bc6e31130b91827ef5
-- 
2.56.1

