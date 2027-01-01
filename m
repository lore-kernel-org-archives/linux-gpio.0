Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770103;
	b=wUcVNvm18zErNDxOlsQUkW3xh8j2Qtj2pdouIKa8HXw5bTPt8GbZusmo41/dBkoweII8
	 KbkLGa4ityCHfK3AkAZcyNMR+/QveXEfjN0dvKEnHQm9igUm8pOk8iNH5/cOvDBbJp9Lx
	 60ja71fCsK2I7pR4Cz+ZxKCCS4HfjPbLJz0YN0ot7dOsUv2Cj10YnIKmCGYd/6cXgLU3I
	 jZLnq1fBMD4UFv3/KyoJ8Ow4NMvCa8zk+wMd6zErovFH6SF4NG0eDEr0klrqMHGuE1qG1
	 hhlWe7eKGaPNovpxjM557lN1G8CMMCbBbM+D86U1+mlT4EktELgZ39Y9OEQVdMKXHFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yMs9+slXANtS+fbuOxElRb1+decgvadi5oleIvYqBWo=;
	b=TF3luPIrabDyMIPNyAxf+s+bzg1VszOSKV69lxt7RprBTBQ+WTVpLdakNYP2slE0euRk
	 H11kSYTYODR2BFNHHWjhobSFo9zOuH9WfRvY6EFfF8EL2zRqIV+J32mj1sz8CWrHRgsjv
	 1bjRfxevjQJa7brRHUtwyO6uG7Hy3rwbXmgDcQJpAOsAlJ/eOZQFCmFT8M+5H/iITC8dR
	 0mmVmJvHUpleK72ZfnOqPTVspnPIrBT5QQmYNrZnvs9TwUK/mZqz0sIP+F9Yt6UQR81Uz
	 ea3zH2C8VgzduQl7u3Lww0phEgFYNq2WSxNq9yhcSk2FXs69o/L2Euiv2AuDeCMfIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LIy5A/Yf";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F62606A683
	for <linux-gpio@vger.kernel.org>; Fri,  1 Jan 2027 02:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F62606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LIy5A/Yf
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb6841cc91so1251316a91.3
        for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 18:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798770102; x=1799374902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMs9+slXANtS+fbuOxElRb1+decgvadi5oleIvYqBWo=;
        b=LIy5A/Yf/WI/tfLL+uuM3a4ix9VBJ8BVFxHkHu/HCEUN70uvVfNGVN82vCBuu0W5s4
         67jp2GYC9/wzu6fOb35h7k2wGHRKMhoLYGg2mlO7jAaMwR4abVKRpKuN3bZstAe8gBtW
         epc+n3hdrBwuzRWVOIxcSShlD9xrjOjVKKd1N9vV6qUow4kwESKTKQYy6U0Vbe1UikLJ
         l5vz5oLNjlqnoCSqGOO9vr4lH8l0Rdm10WApDy0fz3r4HbLYEG3J0rVbHgEFTnenGj/D
         maTU/ly/6H75+Rh4kpSrVCzCuLyxkqVbnvUVKUmWOCIQnERGa/kSOaxSYwIv5c05dKAh
         85Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798770102; x=1799374902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMs9+slXANtS+fbuOxElRb1+decgvadi5oleIvYqBWo=;
        b=vuPL5TZB1bpQHJjHtcgOTn0/TLFrEouZ9bPxQIKWkgICllYkUmfMuGihOWgul6crxb
         ilErYsaKAlN+i97TUPVD5HGLYTqBd0Ymaho5PfeBTGfZT51juNZU3pmpEnHCqVSjQr8R
         7T3UoUpSbPVGdkWwJTkIZjv6j7MQr0xlAYQ8OhQxETDtTwLVsWj/j1jNezmMX7xMZTbD
         /TbXx6/RUGVIy84e0zF4rRKxgx7gVEtCKkbmAtdiUkiaeuFifUn3n3rd9QoadfdNlymx
         UYd07vvStSKnD5zYxgQFdxpvDLbeSV8Y4Hv41jXWUH/RM9br2Pk9YTqtIM33zMtrFZGm
         tceQ==
X-Forwarded-Encrypted: i=1; AL+hErGpRLl9CWAiKao3cL6jfj0h6fW+TeKe6RjM4PvPSdZrxFMvUlf9NS3xXOwpqA/F+A/yM0Rh+eqb4teK@vger.kernel.org
X-Gm-Message-State: AB4q+uG1HmgXQe3/9IT78PAe8PG5qrHZq4Nk8T8K+ljahTVPXPiYAM+I
	a0qoDB6+MiDuA5KwqaCTrfNBcaBTjQyZBD3WmnQr9wkZ1cIqdU6glHss
X-Gm-Gg: AZFdTZf1d6nSkz1cZA10prDIFsk1dKiV0/A1WultaIkVdGfgd+QfzV0cwJV2Z9VjDx6
	e0wSHc3RIbqYVUwVL1PmF6PleQ5TN+pouYkxP1zmdOyH+HOabaaG/HnjPJRfDZAhGKYW6gBdshQ
	jaIudnEvj3T7nKXa3z5jtRk35KLpHZIIucF6gI/lrBB+ag3h+T8PuhGlvev49rWf24jReyamudl
	Hw/EKCzW8a4sfh5bBKvMZqlCPIfDXG5MBkAjFPV71YJYJ/99Rnq/9fl2pPuCISx6E/qVGjP3JQU
	2XQuFkwl0D6x8uNWCLGj5KQBB8v56Qzszo2NEPqJDkXMgdNtwwlAU0piK5f/hU3QvIyEAWbW94f
	UiP3DhC9NTU/0xUwUPBVo9gR1e+ze8z8IUeybN9z11dk4XwER10JfnDSlfjr58L/HE6yk7dNbm4
	KMIlK2kvZ7EygvG4Gm3yWZFUJ3VNvlFUNfQKx6UHqJsXNejWWsO61NdKOEzvkeLZCbzi6EpbYtl
	hRARZ/oavjJksV9a4jMTiokwucg8Ob6rJykE57i8KvK9bT8JnrD/Q3BkWi4kiCw+umffVvBgNag
	pCh6ZuNCRJRWt9suagLmnN8G58S7zllIobvGroYCMpXQifofIHw2IjYy+YZCQMK4YX+9l+M=
X-Received: by 2002:a17:903:32cc:b0:2f7:2bb0:95e7 with SMTP id d9443c01a7336-2f771b01ebamr421520725ad.0.1798770102113;
        Thu, 31 Dec 2026 18:21:42 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm188408705ad.5.2026.12.31.18.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 18:21:41 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: stable@vger.kernel.org,
	Piotr Kubik <piotr@kubik.pl>,
	linux-leds@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-kernel@vger.kernel.org,
	Junzhe Yu <junzheyu1@gmail.com>
Subject: [PATCH] Revert "leds: trigger: gpio: Use GPIOD_FLAGS_BIT_NONEXCLUSIVE"
Date: Fri,  1 Jan 2027 02:21:38 +0000
Message-ID: <20270101022138.1392-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229110708.623785608-1-junzheyu1@gmail.com>
References: <20261229110708.623785608-1-junzheyu1@gmail.com> <b3b03e82-8081-4925-b645-7cf67bb26d4b@kubik.pl>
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

This reverts commit 26e15f2558f66b6747ef981df8054d0d92d01b60.

GPIOD_FLAGS_BIT_NONEXCLUSIVE is the deprecated "shared GPIO" path of
gpiolib: when the line is already owned by another driver,
gpiod_find_and_request() returns the descriptor as a borrowed pointer,
without taking a gpio_device reference or a module reference of its own.
gpio_trig_deactivate() and the request_threaded_irq() error path of
gpio_trig_activate() still call gpiod_put() on that descriptor, which
frees the line under its owner and drops references the trigger never
took.

With a line owned by another driver (gpio-sim plus a consumer holding
the line through the chardev) and two LEDs wired to it, every
"gpio" / "none" trigger round clobbers the owner's label, marks the
line free, and drains the gpio_device refcount; the eighth round dies
with:

  BUG: KASAN: slab-use-after-free in gpio_device_find
  Read of size 1 by task repro
  Freed by:
  device_release
  kobject_put
  gpio_trig_deactivate
  __led_trigger_set

Piotr has confirmed this and reproduced the use-after-free of the
gpio_device independently. The SFP sharing described in the reverted
commit message does not work in mainline anyway: sfp_probe() requests
its GPIO interrupts without IRQF_SHARED, so when sfp owns the line the
trigger's request_threaded_irq() fails with -EBUSY and the error path
frees the line sfp still uses, and when the trigger comes first sfp
fails to probe. The gpio-shared-proxy mechanism is not a drop-in
replacement either: it creates no proxy for "trigger-sources", and the
proxy hands out the real line's interrupt, so the sharing Piotr wants
needs more work on top of a revert.

With this revert the trigger fails with -EBUSY on an owned line, as it
did before the commit, and the owner's line is untouched.

Link: https://lore.kernel.org/linux-leds/20261229110708.623785608-1-junzheyu1@gmail.com/
Link: https://lore.kernel.org/linux-leds/b3b03e82-8081-4925-b645-7cf67bb26d4b@kubik.pl/
Fixes: 26e15f2558f6 ("leds: trigger: gpio: Use GPIOD_FLAGS_BIT_NONEXCLUSIVE")
Cc: stable@vger.kernel.org # 6.12.y, 6.18.y
Acked-by: Piotr Kubik <piotr@kubik.pl>
Signed-off-by: Junzhe Yu <junzheyu1@gmail.com>
---
 drivers/leds/trigger/ledtrig-gpio.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)
---
 drivers/leds/trigger/ledtrig-gpio.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/leds/trigger/ledtrig-gpio.c b/drivers/leds/trigger/ledtrig-gpio.c
index 3b3e686..fc911df 100644
--- a/drivers/leds/trigger/ledtrig-gpio.c
+++ b/drivers/leds/trigger/ledtrig-gpio.c
@@ -86,8 +86,7 @@ static int gpio_trig_activate(struct led_classdev *led)
 	 * The generic property "trigger-sources" is followed,
 	 * and we hope that this is a GPIO.
 	 */
-	gpio_data->gpiod = gpiod_get_optional(dev, "trigger-sources",
-					      GPIOD_IN | GPIOD_FLAGS_BIT_NONEXCLUSIVE);
+	gpio_data->gpiod = gpiod_get_optional(dev, "trigger-sources", GPIOD_IN);
 	if (IS_ERR(gpio_data->gpiod)) {
 		ret = PTR_ERR(gpio_data->gpiod);
 		kfree(gpio_data);
-- 
2.53.0

