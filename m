Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513635;
	b=pNCiXNtbY4y5U5cmkjFJJKMiU/hnXkQUPkkFLhx1i5a3r7p0moHewDFXU3UlDw+V9ycb
	 JUOCJokKzL3kiM/wC/wplxYDExysnHrqIVE1iml+n96vHrhhwZRbQlmSj+7NRItCxcoCL
	 cATKqLbdjoICbQy1HZf6wCOxY8ctBW80RqP0utLlp3Ne97TQXNYADQDTEFTn4r+EuO6VJ
	 fg/GTtJF5haxbO0dF93TcZnEgB7/Dmu06LUvdjBFcSdv1qJbcuU90mWq1QjqYbHCo2l8r
	 huXvq8unX1WsTZKQc8mwaRi5M71T2YcIlbmTDwIfTgeWeRKxn3nVRe0Y7QmH3Qh0fvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pGJHdYrgjKoBLBU616xCoPQG2ObxmWjPuCOrXXDB/Sc=;
	b=WQhLGi16zFveCkMh9c6wQ7uimOmYB+UVZ7Zkw0AVrdXnE/XWlir/e051EOOht40AKuUT
	 C8ACnVKNNrbYTL8znEQkwvVF34DvniKARRsfBxsX9ZnFiZsjwjBt7Z3rVNEhHXwCnAbrk
	 gfVgpeK7ZluEt00HwsCv8n+G2zNl1vJAavOJ4arIGYFna/VROUILcUmd/BoCoyayNISmN
	 OKNEok7/XtoGz/ytAn8/RWVvQx8H3/IUVbHFP5s68EKOPBs2dZ6UecGOblLYeRjjHjuI8
	 +RlZva+3nFobtwxn/YPQfXKD7mcBDVZjH6Fo262ooE0aKNjC1IPLajYZkDLkKAsk14A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mhob8WRf;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6078606A335
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 03:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6078606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mhob8WRf
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f22d28f1e2so561090b3a.3
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 19:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798513634; x=1799118434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGJHdYrgjKoBLBU616xCoPQG2ObxmWjPuCOrXXDB/Sc=;
        b=Mhob8WRfYTiqf5QR31ZkMAL8hFrYf42rxtBaH5I7tlTLi1ZCOWrzFvWEGZp4VMysdX
         nAY3LZ5lH7eXclq6+13S2nxNnQepixNl4Wl8DpiGqGz8I+P48uOUp5LPtP0xgliFwIix
         SyWpwz6wtlRHU5H34RiVMDNqXwvHKLfzjK3SLULrYBJ0g3HgCc+Sxl5ryrO/tj3Ip8WH
         VZd8tWm24v87KU3h82QpmXKYoDX3ShBhNjqOi/FIw5ilMshw6m9ERHCrCIMb+/9cA0Tr
         zGqFjC4MXRuGVmaLWT7DQwGagtGuGh0JqJJ4eJ18uXVyembV9DWlbft9DL8aFgXMCE59
         3ctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513634; x=1799118434;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGJHdYrgjKoBLBU616xCoPQG2ObxmWjPuCOrXXDB/Sc=;
        b=OKv31QTGqe6dmJfHQ7zHSuTKZ6cjT13WBnMzrNq//1k+T288OIo0bxQm6M24MzEq0p
         8KZ+VNHr9KPEdzx9DQHVBihRE85WaR871IE0TzzJkz79GlhDKTjNvzJEgnDlRBng2mBX
         IR3xkia26BlOhqv0fdcJEdS6nVl4fu48ZFYlKSzE+Mf/b+Lz0tRQLlV1tX/zo+HDQ9pQ
         gxsiRGWvDAFHu41wcJVHMEss+E/cMR2/hW8klbryeXOeiPFBEjuVMnwp5WjrlE8qJhxv
         AdSrFRsYC+mlFB4ZAzyIJx0YV/4Akfu1JXRrdXB4Nt8nZFXO4+nQVCS8rMMEZ4pjDzeg
         8BQw==
X-Forwarded-Encrypted: i=1; AL+hErGWs3N0ZbXiQIyZw0IsArr5U9aMZTk0g448qV817hUXj4W1uR2lT2JyUo3RVu+o9D6L6C99kgY/TbIQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFH2HabVDSvWEM1CF6NaTYL2WenmlKnaTEjEECE1BNBUvA6J23s
	ciVc2R6oBukpI6nN6B9fFA7D2pS2BQ0ub3fYf2FbMEzue2Ek2MPTHoD9
X-Gm-Gg: AZFdTZfaTwUdx2boS3ss0gVGWW38uIPYP8J8oUKFZNi5cQJpqHCHby6vwgF575ADaCz
	ntuAOjaBw73T3N5uR3YiKDHbXdVAMZsHbtROSbLXVMGMWOGIjg2VzqZpqMKxhMem+Mm+DN9nLDp
	ThLP9onVkssEew6GdA6lU+ZNkZ+PluB0qkRUau3YkQ7rVdl/iDpljBsGX2+UznZGmhqewtoq1JZ
	DB7nm48qHv6aY9bNtMjx2IFVF2c764MwQj2O5jsXh6SYvaSgiejUS5xatmdr/vJoFjjdBr9KVRt
	bZzz+YjixU7tWsmPW7Kv2/A+5yHYtsCmSxSX/ZXaMME5jv6zi/bIxDgTkn9V5rfu8zkQe+gYiAL
	NW79j/khLaMXbc0os+NhSyqy1LybLnF1xk+WhJFsP2CSZCJ/JayF9zWf5fsWmZ/26mUS9i1Vhrv
	do4s2leQ6nxX0ejJ+p8gZQ2znDAQUh3TZSgywgwiP3tzSjPt0K2v/Hslen81GbVdLcjhL+bNzUH
	yTxvpQHBQYQVa2MpzbPcMHdk3FXG74N4NmU6c3RGUDwLFGmvckCp41S/CICoGNnJLL6mZlqoEwq
	ojehzZd+6DJh+veqXur69WBlB8lEtckdg4Ko8jnRiL4oXUX8e5fuiRUIYUPK0bhQGPRWF20=
X-Received: by 2002:a17:902:d58b:b0:2f7:1a51:56cb with SMTP id d9443c01a7336-2f772374163mr297239665ad.4.1798513633958;
        Mon, 28 Dec 2026 19:07:13 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm176407655ad.16.2026.12.28.19.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:07:13 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pavel Machek <pavel@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Piotr Kubik <piotr@kubik.pl>
Subject: [REGRESSION] leds: trigger: gpio: gpiod_put() on a borrowed (NONEXCLUSIVE) descriptor frees another driver's line
Date: Tue, 29 Dec 2026 03:07:09 +0000
Message-ID: <20261229110708.623785608-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

Commit 26e15f2558f6 ("leds: trigger: gpio: Use
GPIOD_FLAGS_BIT_NONEXCLUSIVE", in v7.4) made gpio_trig_activate() request
its trigger-sources GPIO with GPIOD_FLAGS_BIT_NONEXCLUSIVE. That flag is
the deprecated "shared GPIO" hack in gpiolib: when the line is already
claimed by another driver, gpiod_find_and_request() catches the -EBUSY
from gpiod_request() and returns the descriptor as a *borrowed* pointer
with no reference of its own -- no gpio_device_get(), and the module
reference taken by try_module_get() was already dropped again on the
-EBUSY path (drivers/gpio/gpiolib.c, gpiod_request()).

gpio_trig_deactivate() and the request_threaded_irq() error path of
gpio_trig_activate() still call gpiod_put() on that descriptor
unconditionally. gpiod_put() -> gpiod_free() then:

  - runs gpiod_free_commit() on the line the other driver still owns:
    calls the chip's .free(), clears the owner's label and the REQUESTED
    flag, so the line silently becomes free while the owner still holds
    it (a second requester can then take over the line);
  - drops a module reference and a gpio_device reference the trigger
    never took.

This is reachable exactly in the scenario the commit message describes
(SFP Mod-abs/Rx_LOS shared between the sfp driver and an LED trigger):
bind the line to a driver, then `echo gpio >
/sys/class/leds/<led>/trigger` followed by
`echo none > /sys/class/leds/<led>/trigger`. A board can also wire the
same line into several LED nodes' trigger-sources; every activated
trigger instance borrows independently and puts on deactivate, so the
gpio_device reference count drains with every cycle. When it reaches
zero, the gpio_device (and its descriptor array) are freed under the
still-open chip and owner fds, ending in a KASAN use-after-free.

Reproducer (root in a QEMU guest, gpio-sim + a one-file fixture module
that only registers two LED class devices wired to the sim line, since no
in-tree board currently lists a driver-owned GPIO in an LED's
trigger-sources):

  - gpio-sim chip "kvtsim" (1 line) via configfs;
  - consumer claims kvtsim:0 through the chardev uAPI
    (GPIO_V2_GET_LINE_IOCTL), keeps the fd open;
  - per round: echo gpio > /sys/class/leds/kvtled{1,2}/trigger
      dmesg: "leds kvtledN: nonexclusive access to GPIO for
      trigger-sources, consider updating your code to using
      gpio-shared-proxy"
      /sys/kernel/debug/gpio shows the owner's label clobbered to
      "led-trigger";
      echo none > /sys/class/leds/kvtled{1,2}/trigger
      the line reads as free while the consumer fd is still open;
  - round 8: the gpio_device has been freed by the previous round's
    gpiod_put() and the next activation dies with
        BUG: KASAN: slab-use-after-free in gpio_device_find+0x2c1/0x2e0
        Read of size 1 at addr ff110001062a603c by task repro/285
        Freed by task 285:
        kasan_save_stack+0x33/0x60
        kasan_save_track+0x14/0x40
        kasan_save_free_info+0x3b/0x60
        __kasan_slab_free+0x57/0x80
        kfree+0x2e7/0x510
        device_release+0xc8/0x240
        kobject_put+0x1f9/0x280
        gpio_trig_deactivate+0x7e/0xb0
        __led_trigger_set.constprop.0+0x2c8/0xa80
        trigger_write+0x20b/0x280
        kernfs_fop_write_iter+0x2f0/0x490
        vfs_write+0x5e0/0x1030
        ksys_write+0xf4/0x1c0
        do_syscall_64+0x10b/0x5f0
        entry_SYSCALL_64_after_hwframe+0x77/0x7f
      followed by a page fault and an Oops in gpiolib_seq_show()
      (the PoC reads /sys/kernel/debug/gpio after each round).

On c44104f3642d (v7.4-rc3-803), KASAN + lockdep, oops=panic, the run above
reproduces on every try. master ec4bfec84a86 (2026-12-28) has the same
code.

The commit was also queued as an AUTOSEL backport for 6.12-6.18
(https://lore.kernel.org/linux-leds/20260831133314.4125787-347-sashal@kernel.org/),
and a review reply to that mail already points at a refcount underflow
when the shared GPIO is released; this report is a reproducer for it.

With the flag dropped again (below), the same run fails cleanly with
-EBUSY on the owned line, exactly as before the commit, and the owner's
line is untouched. The diff is the revert of 26e15f2558f6; if the SFP
sharing is still wanted, the gpio-shared-proxy mechanism (CONFIG_GPIO_SHARED
+ CONFIG_GPIO_SHARED_PROXY) is the replacement gpiolib itself points to on
the borrowed path.

I can send the fixture module, the PoC and the full log if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: 26e15f2558f6 ("leds: trigger: gpio: Use GPIOD_FLAGS_BIT_NONEXCLUSIVE")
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
