Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245664;
	b=Of59+BNnPpj9F1wJflllwZ6WYeFwozIxZM5H2DSKb9b8xiKSRsBlV4g/zp1RaLjS7+H0
	 K8X/VIof+GC5n9ozwyrwx2rEeIakB6wR8rQwKjlvmqRwOoavriH1DnhoBOq44aRwUuWpM
	 6Zl6c2ZJquuGZhENA0Gbmp+/JzJ9Vw5KZX/rFOoCCBFucrY4Or738RJps12Bcmt047hr7
	 mC/5GTt1EBYmLHcu7FDc08IGX7uj8vtLYtVFmfy3bndPPisLsZ56IuWkJRqDlwb3A67BB
	 1oljjBpw1zh6uG6L2lrjb6t9gCi6VlMCGbKIzfXcXjqpyv6yzAIjHEbT6gqUNrWGb9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=EV8NTlk62F3tJujad7dxL2lp45j408Q7ICH01fDmPEw=;
	b=j6RSWpgxR9OSZ+k/7MwMAwgLmYbz/C8QPokcQj+SGoAEJK97/MPBXPO+DHuZO15BGC7q
	 DH99ZjuCwDQGto5NONPSEy99cKDP36AiQYdoJ3AJm3JzlSbumWzXy0oCoFy1jrzwCUx2G
	 O/oTAAnPj9gPPd0qCUewXz+8qAf6u+lMmAbIcv1zwfZlI4vBEmRTXeUPSjWZrDDQ8AzlA
	 YZRivAExROdYDlSQ/Vg3YxH8DO8MPAadwUCBk+oBVovF7y3wjd2NZclOKp6dVRKQy4Chf
	 KBDysTz8lrZGglz7QHJCIW4KMB/H0qeDA6dAKoUprhVkV46rKwScPUbgG7eFoVtAI6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duKGv6rZ;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCCD606A32C
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 21:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CCCD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duKGv6rZ
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-53c156ba662so7707347b6e.1
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 13:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245663; x=1796850463; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EV8NTlk62F3tJujad7dxL2lp45j408Q7ICH01fDmPEw=;
        b=duKGv6rZeoWgFyU6FKrdhzKkWjN94htvY5zv4lnNKQKaneJiDDIRoFCMgpHL/ZDlZl
         elFK4cg4prRvVj++ZOKAM1w2IjBQ5Lit8UO6QGSLNQCXZWSbyuxwA+D3i9WGEWlghBGG
         amjUdg4gkAiQ0Jjjn0RYr+n9ZKd7rRJV40h6YAcUsm6oo0B3U5JLiKG7SpTH2wumIoWM
         gl/NmsuNh22/mYw1dupoEZpZBh9WiRHOp/6acPlS5tFOkUu/shrsQrPf4VES2B9lA5PG
         ae7F4j7f+afaoNFtXQXftAduVOSJjTrIN4ZMzCr5D2FhMHVAg4EShLgQmFhi61YQAgbH
         dFwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245663; x=1796850463;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EV8NTlk62F3tJujad7dxL2lp45j408Q7ICH01fDmPEw=;
        b=QvcfPNeH/HZTgsPrQf++pFICbhBkibiDJBcCK80sjj+t6PHLE82wiejGr+Fm3whQXU
         0Yla1WrfNWAHqFc1Jq68OUApU+sgpSkmAyXM22fdgRYCf2qIE/z5uWvr0vgzP7doVL6x
         tdKel6FFZ0/+ZupaqVyBwkWqe0TCfDfM9B+5ZqUm+/zzZKoZnnaFYYnmt2y3ReofPAA2
         b5A3smlhNrYeS7cLQeYzGH7Q6AbAgKZAkhyBmiUmkuXCwctAEyO63tqsENt7bJhfGh/C
         4y2BI0RvGHoto09T6S/SRqYk6IaT9sU+zzZGhWZT0UhLBJM1/9CFdzuZ0xB4vYRSsz0H
         1ilA==
X-Forwarded-Encrypted: i=1; AL+hErHSYr9EGX+8ZM0NLRAwgz9tGV0Szi8X/BlwAA9BGWnKxECkJuVTbpCAyenM4RCyj221hYdKPxrD2jYK@vger.kernel.org
X-Gm-Message-State: APuU4Z/RK/1w5PMUQALbFMEsVICPoQ6wcWN3mO8udHY+Ui3pSmFMp/qH
	e/EUFs9FrGhJJ5za0ASGKhuj+xZPL18qhuJ5Dgo1dqLXHXWFIrQ+g9Cw
X-Gm-Gg: AZFdTZd+/hCsyoGy3KAR/Ofj12ROJdMMYhk4ItPXPbMK865dlXH0AlP2UJQug/gzNZy
	aUGzhNvBF6MkR2+gfPiCzdITGQWwiwTLcXjk5Dst9hyXnSeKnZyDcoNUplWT9V+sgStRE0CelRZ
	LtDHm2UndFxYtbaT8HiBsPFw8XWaD5qtqw/AIzD8ediJgua3HDGL85+zODm8K9Uh1F9AABTgF7B
	7zzWUU9MgsnQWtOSYZdHxcm3+DxNe0iJCUMTMhZfHoqlaZpjaH0bs4gX9j9TNcXtYEa9v9IMZ9a
	mxiG4F1YiAYjD6FGw44hAOy5vOBWS0A7x5c1vluuK6CyG++fyrnyfwTBgs7ovZIVT76+Gv2JN+k
	HSyyKIZEaNOULRacJzj8oI+9bkILyYBX1Q6P0YzaXMUewpD3lstF4FpUxp8wUiOnre1Kmt5M6+x
	1ej09EqQJRTyjwPWMGi05XDmUon551GhrxbvHYeHgl2zHWGdnAFSU2LbiSgoOriLjYek/HHGTRJ
	+sBGwDmugx6nSaiQPZYL+1G5EDcki0wZphv9SM/nQgXscwqRqXb6lcfz65x5vPwmMTpXOq6IAX/
	aQrtWkiW2bh28v7LCgLCeATYCfbXn7WMhjZv6MqSUbpAFgs8Sg==
X-Received: by 2002:a05:6808:1801:b0:4e8:721f:2824 with SMTP id 5614622812f47-57a0ccdfd83mr40175538b6e.60.1796245663226;
        Wed, 02 Dec 2026 13:07:43 -0800 (PST)
Received: from [127.0.1.1] ([185.153.204.24])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35655a5bsm31659562b6e.13.2026.12.02.13.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:07:43 -0800 (PST)
From: Payton Fack <facksweng@gmail.com>
Date: Wed, 02 Dec 2026 15:06:29 -0600
Subject: [PATCH libgpiod v3 1/2] meson: fail if systemd is enabled but
 D-Bus is not available
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-master-v3-1-08bbf2ce59b0@gmail.com>
References: <20261202-master-v3-0-08bbf2ce59b0@gmail.com>
In-Reply-To: <20261202-master-v3-0-08bbf2ce59b0@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 linux-gpio@vger.kernel.org
Cc: Vincent Fazio <vfazio@gmail.com>, Payton Fack <facksweng@gmail.com>
X-Mailer: b4 0.17-dev

The systemd data files are installed from the dbus subdirectory, which
is only processed when the D-Bus dependencies were found. The check
that -Dsystemd=enabled requires D-Bus only verified that the dbus
option was not disabled, so with -Ddbus=auto and missing dependencies
the build silently skipped the systemd files.

Assert on dbus_enabled instead, now that it is computed before the
check.

Signed-off-by: Payton Fack <facksweng@gmail.com>
---
 meson.build | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/meson.build b/meson.build
index c92179c..6eac41e 100644
--- a/meson.build
+++ b/meson.build
@@ -85,12 +85,6 @@ opt_introspection = opt_introspection.require(
   get_option('default_library') != 'static',
   error_message: 'introspection requires -Ddefault_library=shared or both')
 
-# systemd requires D-Bus.
-if opt_systemd.enabled()
-  assert(opt_dbus.allowed(),
-    'systemd support requires -Ddbus=enabled')
-endif
-
 libgpiod_inc = include_directories('include')
 
 libedit_dep = dependency('libedit', version: '>= 3.1', required: opt_gpioset_interactive)
@@ -151,6 +145,12 @@ else
   dbus_enabled = false
 endif
 
+# systemd requires D-Bus.
+if opt_systemd.enabled()
+  assert(dbus_enabled,
+    'systemd support requires D-Bus, which is disabled or was not found')
+endif
+
 if opt_introspection.allowed()
   gir_dep       = dependency('gobject-introspection-1.0', version: '>= 0.6.2',
                              required: opt_introspection)

-- 
2.56.1

