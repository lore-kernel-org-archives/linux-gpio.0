Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798635949;
	b=KB7CKGe62t9XYgt34ow2+RwU9RtueJyxANRGwWuYBqc6jQRR//kcXBubRGVuppJQqss2
	 e21D/yIgl8RX60Dr32CsRzhbmRW2UD9R6xERLnrKJySbjNYHDWzP74hH/RpydiDkBFHGl
	 +HWIowBzZOeq+j254bNwQnmXyqrPHXJ+Z1w4K8m7R8Yx3/yQLKc7lzaVZA2tdUm/WYSPV
	 ksMKBp0gBYnICKXFMM1NWSeUo+1lVrjR7zG/CElFXANZ0H8F/luzLuRybL+mCeYqySMJg
	 HWOnjM0o876vnfo4zEy7IYQoGV6VY+yJ5GoVyx2nI6KUpIy4Zv/yq8FK2iTMwiCt00A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=PxmR/nXuYPHzuvED6tVWaInHu3jfZH7CsN7aY4/Oww0=;
	b=Up6/MVnRVqPNcJxyfuIqNTwtlAWGNvpu0MvorPPeTVsC03NjmlkctWe3it8YFrtiXyLY
	 6WqeUtL/zYStFXIbtgn3ZzhIA7f/oBAXeexz72IL5/foJ3yzBEe1Sg1t/ABgmiBhzcKrQ
	 NfPN0SZfzBr21Kmtc4IKwijMrMb8bn2Q1LLLMTkhEdnlF/9E+KrA8cmfNz0DV7twl97De
	 tYwmDb1V/zlvxqpHftbLHGixC16Lk9J5cifKNaiF/BS5kaddXLNMbkwWdxIJgFTX3k44e
	 O2YTiBi+owgSaoPWRipWk6WWe+f9+ZNHw8H2wWGhv9GfVcCeHRIlFYqOK5xa921l9Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dI1vyz/l";
	arc=fail smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CB7606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 13:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dI1vyz/l
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so4348223e0c.1
        for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 05:05:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798635948; cv=none;
        d=google.com; s=arc-20260327;
        b=IvS+OJE9Ljn83leaFIu87P4YtRJSxW3bKiDPxu6F7FuoGA4LPHYj5FS2Rqd6NiZyaH
         JDcRDQpGS4Of+YEIMU+aKMifVT5tfCZmTOaiv8xyN+r7fKTnGMLD3zCIA/TmgyQvMpKA
         Xz6wsA2EUWC4pAg55ycUfGLwffQCt6FnJpaIlog2Ap4TP8+36t2gokJw/v7fVjWbaF02
         EpimLWj2UHMIw3buq/cfWIlXqlW13VP3sNHXE4ApvSgCTkVBD0OTlWrnkdH6CsT7s5xp
         h4Nu43pyvzrxxd/M3LyhdlJ77fZmKL4gK2vxg0tgAr30pPYHN+Ho11lybRah56Ub13Xs
         i5FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PxmR/nXuYPHzuvED6tVWaInHu3jfZH7CsN7aY4/Oww0=;
        fh=TOmiNSZPlU0rNZVuNyUXSDRUtfrjY2YNStm61vIJKbM=;
        b=aeuNasWfcbQtd/zuXaH8kiwCfSdbKpre5+FECq5i1h+Qq1b+NJTc/FWkviYotg4twP
         o6RRvlin9sb7EU175w6QbF7SoR0eRHNT1FNEVAOpx1eXYaszOK1mVSfaJ69ZM37enrC7
         3qlLD237Iq5p1VLKetsW12cqjNg1ZVUhzkoIXIYD7nzAYn25Dwy9cr91/1ac4iAH2T9z
         Gf/FxyoCi6JOJLjL/9Ob7QfmYYN13UKjD6BwCThXPikbEKItOYJCInMvsX9GZXZR2O3R
         JljMhMZTzGyeVpdBMfAV1ARtTffhtGBVe20qEsxVFXg3KEzAGratRGQ75M0Mq4uMXl8g
         +xOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635948; x=1799240748; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PxmR/nXuYPHzuvED6tVWaInHu3jfZH7CsN7aY4/Oww0=;
        b=dI1vyz/lPO1wwXjed6GMx4oVg7zY4ehyeGx8ilbyIPU7R4BgpOy8Pua/HPECJrrZlA
         RrljluKOSaq2C2x4uThgenyMD9TY9maPJq3h5tMXQql3El62FMwOan1/Eyq51BucA4HC
         ZWKVlWggu1iSawHM3RMGkO/Fx0x7Ab8SQZtQ2qF7PyU0tReX2E0inDNd4SE17zO8f0KX
         Bk8DNwIob/9YsS0yE/a4aksGNyW5bYlryHaW0WzSMNzRX3tyZaR0J5B5Ae/WwP1Qov02
         r7yXGKWUWm+AGQB6p9ZZ89aRMUss5EuWuV1fwM+mRbJexFsS4byKIouraa5t+NTar8Es
         /BHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635948; x=1799240748;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PxmR/nXuYPHzuvED6tVWaInHu3jfZH7CsN7aY4/Oww0=;
        b=veVjLFsrkNZPgrqhR0XUn8rwkjKwkpuvkehOGSLWnvyeUqqGFzqpMDpIhfRJWtLhVs
         pyamQVS28fTLiymgYEd3FOsO2J+LJK0qtCMNV3QvpxxdNc4+AJtG2YyqON7HEeWnclNw
         RQwZEYyHbuuaENuhor5uSOzAz0y0jZtHWWcsS1O1D1vzOuivr4qGuR9WWpU1y5MC15yo
         hHhdCCdRFqGCDvurq7eF6NorebSDdRZGi4cJYuvPZmznXLQZCvxhDaeC93EM7PXGOwxq
         XBa4TI9zWRKuVKpkkaYtLqa3PZqnZJNC6ClzJIGwbzSTeYy04C+6Ug9tn0oME43H9Tcg
         c04Q==
X-Forwarded-Encrypted: i=1; AL+hErHhkP1eVhIgaUV/uHs2iDIbtfgHEZCSdveD9znkz3UVRswudPbI+kRGJZQPHBhK/M5rlIjtkZoG9H45@vger.kernel.org
X-Gm-Message-State: AB4q+uFu0v2s3DxwtLPz+VAVyDrcpcepNBbWvAEhHzcoDDnoighRrGf5
	zvLpKyZjFVTE0QwZHZ6TbhihgIlfL57/8lR352AOfYSTRMOluk6LN5qRVNwr+rhOhY/ikEXJRal
	RqPjXq1UeD9lHsvBtcJvkCo7dM3PstTk=
X-Gm-Gg: AZFdTZcezGsA8Ajr8DYZQ+mOWw5XLA89BqoxZ7kFHAzb6F3hqplokjRitG0/hljbSIo
	KneAhmFtMKocC75FrSwjopaHLBmNTw3pkXQNuuukspMxMRPBYUsS/gV35CinAnGXYoSLSYmuNbP
	zc3Mm8SF3qyMWG0lukdF72VDpB/HfdNi15viNjIKjdqBb6yAeI0Gy6SPUKNZyAg279rG2YMwBSy
	BFjj/2iImt3QDfRrISjAe2J+uJI3qanTV9CdX/5W0f4deY+coc0oDYR6Qg+U8zOBL4/ocO/hCmS
	KjBg6lAn1JshXwWJljGkdmgC2k7OCnxeLmHWI3XASo3h6Z4fSjUxrtZGvDrzDPe5pgs/Qa4A8x0
	pb97TW/qtlpmIZj4insfjmxaPLYwsxRJBFlPbUe3S8m0w7ETgp0qd6sMD06tLBb8bFKd7ciYEwf
	blXnABZGERdhvgn6Xkl2K+Qd73+AsmS7NpN3DxIfV23q+XTz+NGJJm6yIM02t6F44N/5qLJ+O9u
	Wqi4uL9Ah/0ar2IOldS/M0=
X-Received: by 2002:a05:6122:e149:b0:5f1:c955:e7f3 with SMTP id
 71dfb90a1353d-5f1f4c04066mr7808735e0c.15.1798635948204; Wed, 30 Dec 2026
 05:05:48 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Wed, 30 Dec 2026 14:05:35 +0100
X-Gm-Features: Aa3M54rnDX8OHQDeKlp3YV96C73VjxueROwZ-0_yifxENN7TK6h5r3UoEguPX14
Message-ID: <CAO7O_xhP4dOAH3YQRCEXrz6wYRbgpXQe1HUuw1XHnwmC8R0g9Q@mail.gmail.com>
Subject: [RFC] software node: stale gpiochip link after parent node removal
To: Bartosz Golaszewski <brgl@kernel.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

Is it valid to call device_remove_software_node() on a GPIO controller
while a gpiochip sharing its primary fwnode is still registered?

While testing Yoga Book X91 haptics [1] in KVM, I found that if a GPIO
controller driver rebinds while x86-android-tablets is loaded, unloading
the tablet module leaves the controller's software node registered.
On the next module load, registering that node fails with -EEXIST and
one actuator is missing.

I reduced this to a one-line mock gpiochip on an ACPI platform device,
without the tablet or actuator drivers. The test module stays loaded
and keeps both descriptors alive. The parent starts with no secondary
node. With gc.parent set to the parent and gc.fwnode unset, the
sequence is:

    device_add_software_node(parent, &node);
    gpiochip_add_data(&gc, NULL);
    device_remove_software_node(parent);
    gpiochip_remove(&gc);

After the third call, the parent's software_node link is gone, but
/sys/kernel/software_nodes/yb-order-test/gpiochip0 still resolves.
After the fourth call, that symlink is dangling and
software_node_fwnode(&node) still returns non-NULL. This happened in
all three runs. Swapping the last two calls cleaned up the node in
all three controls.

My reading of 47c288728a64 is that gpiochip_choose_fwnode() returns
the parent's fwnode and software_node_notify() takes a reference for
the child. Once the parent clears the shared secondary pointer,
dev_to_swnode() can no longer find that node when the child reaches
software_node_notify_remove(). I haven't traced the refcounts directly.

In separate X91 guest tests, all eight cases with the child still
present at board unload retained the node. Removing the child first
allowed all 80 control reloads to succeed. I haven't reproduced this
on physical hardware.

If this ordering is supported, should the software node core retain
the association it needs for the matching remove notification? Or
should a gpiochip inheriting its parent's fwnode avoid acquiring a
separate notification reference in the first place?

If the caller must guarantee child-first teardown, how should a board
driver that adds the secondary node but doesn't own the gpiochip
meet that requirement?

[1] https://lore.kernel.org/r/20261229231729.1593026-5-mauriziocasciano7@gmail.com/

With Best Regards,
Maurizio Casciano
