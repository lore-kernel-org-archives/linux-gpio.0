Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135229;
	b=cKux0u1AWv1stVSeuuENRp9sSayhoDSwsnsfmFX+5Gx60oSIJKvID4nX8qWqtZxPVeDi
	 pXeN4YXH/Egb2KcaBVo5aGXyjctIcmordaL6F6sqNezGn87RBZI9Rg4wOxhycqOHEshyH
	 oBMO6BeIgmYEHAD+1ZzR/Qx8QgoOt6wbSqlBdQny59l+ivPU5s3+jDCEPkdUpkpxjn4sP
	 sd6bnaGiQWXTzTRGG4KoiQbwRtl8N6VLFteffj8IDptWkK5Gwbf791d0bQ8FSdIAiRaRI
	 fQ3Rm8UrTIJc8Wqzdx7AhEv1An65pfk7JJGcVnfYoEVvjsr2ZZXr9mITzusyEgX9hLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y0S6D18gk+Wy3aEj7lwuE5btLqzpidwdlVGEEgqHohU=;
	b=n9LsCB5NtfF5OY+c7KLN6VXjmuxL14KeuRhaxZtn4Rx689ALfChjc3fMEXvP67ZiNEzH
	 Q85wY2flwOl9piFGrcMKnIow6ogyMTqeX/MYzPa4XaLFGLaUhf3k+dkJT7d30SuVKi/dJ
	 4fZaYUVjHbiR4JamXwsrw+FxkGC91yLocUkzBKqoeWvVBBmhXikpxklhh6VfEcdf1ySnL
	 3YUOrJBzxS17OLZfs4dIZI7dnnR2RHwJvFYTDnaqnZ0KdtZOp/SFf+7+3CXTV0+Vkqka6
	 maeIhii8sdyaAluPabaEBy5Y93aMsDnBFtzl6YhWkIqUaJOVZ1EDUlZa1L4ofUDAqbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uEseRk/c";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82267606A33E
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 14:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82267606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEseRk/c
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a070755c8cso5641010b3a.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 06:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796135228; x=1796740028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0S6D18gk+Wy3aEj7lwuE5btLqzpidwdlVGEEgqHohU=;
        b=uEseRk/cQ4AqNrBOyRTobwvVOkByxsjM4PoVhRTmgPNsEWn9yROASw+BxEBno3ukCy
         5h3D1j5dm4bo//aDjxQci1mw1E3aII+uX/txSEF/zXfbrcYMxL+UYbF+rUESyou63zB7
         KYWPxLtCUpHG3Tk8p8vdyEBCQ7qOq7lonL4t/FD7R8bP8vDYBK5lmUhM0ZY2WlIwZNXe
         wQ7lq4tNtL0SpD2O0XHJQVMWr9Jit0SZBv+NeWUMM9P5coToQBBUyAGxMoU+aM59+65X
         USkmxxtqpaNYLS2BXc6LThG1V3lFFz6LgOpU4DwQNjMf5bEn63STFLxONVSmLW4N6Xl/
         Bciw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135228; x=1796740028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0S6D18gk+Wy3aEj7lwuE5btLqzpidwdlVGEEgqHohU=;
        b=m2jTuoRaiPKFib54L3eLpBc7EpnbQ9ZyFH/KyNMmh+yqpxVgiI05AL9TRR756BweYf
         hm1eZgGtID+KhwXPZjT1DluJQ5OLcOuOW/JvMqMrd3bjxIQMb97/7P81Wk6oKbQvk/8t
         wcuihIZlXYaaDHGh2nLet6/U6/n/j/X4uFhb23FM/7k0KlA7BsNT4o83yhrf++pTwrux
         QCnb4YMzh+pytbY4TDYjJqUwFLvwTCrfoEitafR+WgiLfdK6+dzNvRzqOI+pVgpjb9Xl
         GqJNSDKp3xbtD2SDVBDE7ug77qX6NSiKzwwhk7kHYJzCu09PWHrpprN/cTPzsmtjXgtN
         itsw==
X-Forwarded-Encrypted: i=1; AL+hErEt8pIuRuMBEUAS+DmXiXxvikcEEmV9DuJguOZm1lnNGqcWGFbNdmQHfoTuorPpHt3hCMOrygskC5Bq@vger.kernel.org
X-Gm-Message-State: APuU4Z8xQGUXbyHqYlTnf5d9mtd9yeDmPlyJU4Nj5dEC6Y0Htv+O4Sjz
	lY5AXQZF8rGU4Ynn1oeZ8km0guruO5ENiRO3duWNM4nUBwBlW+0zDhnM
X-Gm-Gg: AZFdTZdkNYnneOquYIIPiI4n4B86ofwhZdsO91nvRJNG2US893h90bTSRfIkVIR860l
	xB/mV4OvHlHkRsIJGCAUz06bGOOntR92xgZkDc2vYTN2xbYuDvdlSbT3RMhQgcchguJ6/cLAfy9
	N3xB6pGs089mx1JDKq/Q1C8VeSJTKZDQHjEYFWS12jTnMHXDt3Pq4EYG+VsmqX0b8urtBbh6AR1
	17ZY4MWBw1NqeqD94cpc3CCFNF6g3uJlk/lqlAaSREmIvvLF5macyJ4npwJU5nh+xWkC9VU6hwR
	6MbAGI5rw297WrjhQEJiYhja7uczmXY5k+lCKH3nr8DhgMTP+t73yADGA5lVRH6yYrhU7MAbM+3
	FwToVzwxrLuXHkNjZwm1Oy6aeN9sbw2OniZ8BNcuxTYOCQI6PXiDXu+ACQ0OzIMFB3X/3SL1gJY
	F8wnTISKQMgHe+O7UvElWr06kjjqTINzHf4cFu5ezkkXpzLWjKi1bXcx59iMqm4bh8NPiC0D8Po
	6XEtHD+DOvzy/HnN8oKjuZf2SBbg4qh16BCdsJKa6UkBYTQn6z5p6E3k+2EBRloh5m2nmdE8Sl0
	Lfy8qsUIat3L7+KycJBVzh1Fm40ow7muCTqDjd7wv3/b/ZciceaP85ec+0loWSsyKQm+5uZ5iTX
	Ar1aSD16IIdCACDrxmf8AHkHH6Sji
X-Received: by 2002:a05:6a21:a97:b0:3f8:87a0:9267 with SMTP id adf61e73a8af0-4014cf529f1mr40274087637.62.1796135227384;
        Tue, 01 Dec 2026 06:27:07 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077944bsm20280798b3a.2.2026.12.01.06.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:27:06 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Bamvor Jian Zhang <bamv2005@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-gpio@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] gpio: virtuser: add a selftest
Date: Tue,  1 Dec 2026 22:27:01 +0800
Message-ID: <20261201142703.900902-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

gpio-virtuser has no selftest yet, while gpio-sim and gpio-aggregator
do. Patch 2 adds one, driving the consumer against a gpio-sim chip.
Writing it turned up a documentation mismatch, fixed in patch 1, and
two driver bugs, fixed separately against gpio/for-current:

- "gpio: virtuser: fix one-byte overflow in lookup entry key show"
  (20261201024151.872725-1-rongh7426@gmail.com, sent earlier today):
  test 2.3 reads back a 4095-byte key. Without that fix the read
  still returns the right bytes, but KASAN reports the overflow.
- "gpio: virtuser: report the right dev_name before the device is
  live" (sent just before this series): without it, test 1.1 fails
  with "dev_name changed when the consumer was enabled".

Testing, in a QEMU/KVM arm64 guest (KASAN, configfs-next 2e0fad9d2eae,
gpio-sim and gpio-virtuser built in, busybox userspace):
- with both fixes: PASS in five runs, no kernel warnings
- without the dev_name fix: FAIL at 1.1, as expected
- with only the dev_name fix: PASS, plus two KASAN reports from 2.3

The series is against gpio/for-next.

This series was written with the help of an AI coding assistant
(Claude). I ran the tests above and reviewed the changes.

Lin Tzu Yang (2):
  Documentation: gpio: virtuser: list the accepted direction values
  selftests: gpio: add a test for gpio-virtuser

 .../admin-guide/gpio/gpio-virtuser.rst        |   5 +-
 tools/testing/selftests/gpio/Makefile         |   3 +-
 tools/testing/selftests/gpio/config           |   2 +
 tools/testing/selftests/gpio/gpio-virtuser.sh | 420 ++++++++++++++++++
 4 files changed, 427 insertions(+), 3 deletions(-)
 create mode 100755 tools/testing/selftests/gpio/gpio-virtuser.sh

-- 
2.47.3

