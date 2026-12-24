Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090998;
	b=v6HEXrXfZtL0wHzOi5MGh3DnXhbrlhz4lIuaDr2UcuBct3wton5x1vfASGwX1v8Tadoh
	 h05HZCBsb7y7IT/+bKrZ0P+Eptplecb5fJQIf8+sebjx4auP3LiuIxb1qADONh3Z21byO
	 oQxMZq8aaDHiULa6dxcSK83tBmbsn4IlFc+PN/tCfuuTCqbv+jX5cu37jzcWc8y2VN9jr
	 35AqdLQhclXg+EcO5dN2eTD+bU1SG8XjqQ8+KZC/YuRZtrWkynJN6Tkjr96ILMCSoBGL9
	 /q/DOZjQh41g5+iL7hAzLtCdVuNc9yuyYiyR0XmmgJ9Zt67iQpVDB8GoxW/iHBKcAkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OnlYS7vRWDimfJtnAxMWcyzS20YkDkg9cucex7NNMCI=;
	b=P7MG3gTPvbg6AzmaCdv280ymCxAzqCV79Wzgtcv/IUgQ+7Tt53YnTui6PzaCnj1+eQDD
	 yM9y1H6juNQy4PdXPovZp98FeIq6E6a/gYodpOfw1qxpsJ3dFB3Th85LSp3gcTUQfC8vo
	 a15USjhr4MVPvcGw+GH9alFG7flqbahyfqW/fRynGNhuFr8ZZx/iIOXzrzncwbA361vWp
	 dBphn9hMHsjY2B4tqUSYgVL/v+ebWIOmhuV2ZEPhYuA2a/uGQlLoEBRT7I7rSCiGDgZJt
	 qW7XPo9CRxAaUF9WgihMZR3gF3ILhNCXeZ2w4iLRuHIbN5NbAt292bGRnoLpD4xuWLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSEt4I4g;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7C4EB606A336
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 05:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4EB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSEt4I4g
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so1394974a12.3
        for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 21:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798090998; x=1798695798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OnlYS7vRWDimfJtnAxMWcyzS20YkDkg9cucex7NNMCI=;
        b=qSEt4I4gZ3Si3oDUZVFz6aezET5IsnUVWXpLHum6hYxaE/EpUIzq+elhKPHBTTRzWK
         p8au9e6+sSm2dLPXBzVlNjOw/c/181A1MqDf/kR220fZRWQLfFBUxYe5EFPAPL/y7ji2
         fU+JWS0xMifQPcIQMD0TMRaFJVIfXRZIBxWahyWfCaWc5BzbDTyO+fkOPIbNmoDJhhs4
         STNqWCIdUTlnooYW7BrTg33Oa46gMVrgnKVourrt5JVci0QSLdpvUpMF3cyL9cN6v/Zy
         gD1hx5ow9CMY9AvXwNPUlAAege6LnThc1IFmT2jUmEsAVa6zYQWXqqHnj8XEs+3qorXZ
         JdcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090998; x=1798695798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OnlYS7vRWDimfJtnAxMWcyzS20YkDkg9cucex7NNMCI=;
        b=Izu9mChKUWcfxZSxw83KMZzLFNUvwg/w5x9aWjCKoQyg5TbSD1VWIoHdsz5J5MtjDN
         /TEdF5iuQDGnbVxujyozoJYCm8zMHkd23Z1EQvEtkiTKSoDcnMaDXxgOWVNSsjcZskhQ
         tmeJLYKPwskDibodY9iFklS8EjtocS048NnSG5aFkOCV6iFRXbdHculYOnvncBSCZrsw
         +CjXN1khlfUhjZFBg/FFRUhkh7xbws5ZVmFlH2b4lhpqn3SaKYBgbJUS5b4uA46SsQat
         AC0WSERKYj6AhYvJB4MGaWwcKmShF3y+e20zpbklLkKx7AmF5CyIic4ZWYn4pI5nO/wI
         ng1Q==
X-Gm-Message-State: AB4q+uHjGwG+NUrTSrSO7VHWX0hxfeGJmgpPEUXeFnd4HQlqDp6KX873
	AFMzR9GH1tX4B/FGbwVHtKrKZ84p4u3+peUQhKnEpem3lniDMBn39pm9gPHLpQ==
X-Gm-Gg: AZFdTZeMSc6aMXkR0UwuVQWL3wLAMtcwwokzKohGmUdGi2NCeDw64MD37I4bh0hENM9
	RBUTWivJmHv53G3Cvmm68EaRSXwsrUxX+RJ57SNUY0CVBhWKeKa2YiCvX12JBiKlveGC+bBuVSB
	HzcojXzay3agpcY5rI2rsjPnxoQU2YsNbPL/6Q0xy6H0o2ChQ/oJ78d5xsZbwsctSi9G+vj2n6a
	Cz0U2nhXhqVqVdV9V8v+1Et7781gn2ZB9KjC5sUmcLMaXPQ1GxlDKx6T4GEQUSyICloHQ5jYF65
	sRFL9Uao3lOL/xP4WxQLvMjBCQuVR/mVH9GUrs9T5TdgMgLdS3wdBzghdlFMJccN5Y9morJ+QNG
	4cQsT0XbKdYkX2HPJ8kQE1ax2/4dXWOodxx5tZ5Q9psNcZOWMUOXu/vdCK/xkI6L/WL+FkV6LDK
	2UKqR9aBX3SVfe5+7WXLbGGuNqtKE0wnw7Z0ApChdgjF2vG/LX5b7S5qGNaqjYk2KCbLPQQih1X
	YVtdbEB8JMNdDKJ/ZrtE+xlDqKVikxcjEvIxM2VURryY1O1IAN8frRe/yfSzNiMm+x0nz3EzMEP
	hz+HyRHeXSkbk3aTFHnPDZCBXBTP0zmUJpqtLG14e1mf1aSZW/5B/JkxGEO8l4gpSCwCRsFvUd1
	nVwCDtT0aQi8V9n9MEcUVu2mC2567gLfxk484kqtcmvyoML8K0SIKUcDsjCYq/vynk55x6WKjpq
	wlGBrIPhgWzY47IifeNQIaw2DMM1Z2edNED954gq4SEZ1pRUMO5f6RyHGb20E=
X-Received: by 2002:a17:90b:35cc:b0:3b9:7d93:16b9 with SMTP id 98e67ed59e1d1-3bbbb49a178mr6554220a91.45.1798090997647;
        Wed, 23 Dec 2026 21:43:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm12598436b3a.35.2026.12.23.21.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:43:17 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v3 0/4] gpio: mvebu: fix IRQ teardown on unbind
Date: Wed, 23 Dec 2026 21:43:07 -0800
Message-ID: <20261224054311.1173518-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The mvebu driver can be unbound through sysfs, but its interrupt
teardown only removes the generic chips and the IRQ domain. This
series fixes the rest of it.

Patch 1 removes the chained handlers of the bank interrupts. They were
never removed, so a bank interrupt after unbind ran the handler on the
freed mvebu_gpio_chip. It waits for handlers still running on other
CPUs, then masks the GPIO interrupts, before anything is freed.

Patch 2 makes unbind remove the gpiochip before the IRQ domain, and
makes ->to_irq() return -EPROBE_DEFER until the domain is set up.

Patch 3 locks the GPIO lines used as interrupts, so that removing the
gpiochip frees the interrupts consumers still hold on them.

Patch 4 disposes of the interrupt mappings before the domain is removed.
Otherwise their descriptors leak and keep pointing to the freed domain.

Changes in v3 (from review of v2):
- Patch 1: remove the chained handlers and wait for the grace period
  before masking the GPIO interrupts. A handler still running could
  unmask a level interrupt again from the mask cache, and its
  chained_irq_exit() unmask the bank interrupt on a parent chip without
  irq_eoi(); with every GPIO interrupt masked afterwards, nothing can
  raise the bank interrupt. mvebu_gpio_mask_irqs() now writes the masks
  before clearing the edge cause.
- Patch 2 reworked: keep the IRQ domain set up after the gpiochip and
  the PWM, and only register its devm action before the gpiochip, so
  the domain is still removed after it. A deferral from the pinctrl
  gpio-ranges or from mvebu_pwm_probe() now comes before the domain
  exists, so the clock deferral hoist from v2 is dropped. The domain is
  published to ->to_irq() only once its generic chips are set up.
- New patch 3: gpiochip_remove() only frees the interrupts on lines
  marked as used for interrupts, which this driver never did. The
  domain now exists only after the gpiochip is registered, so
  gpiochip_reqres_irq() always has a gpio_device.
- Patch 4 (was 3): reword, as the consumer interrupts are now freed by
  gpiochip_remove() before the mappings are disposed of.
- Link to v2: https://lore.kernel.org/linux-gpio/20261221231734.26516-1-rosenp@gmail.com

Changes in v2 (from review of v1):
- Patch 1: mask the GPIO interrupts and remove the chained handlers
  before clearing their data, then wait for an RCU grace period, so a
  handler still running on another CPU neither sees NULL data and skips
  its EOI nor uses the freed mvebu_gpio_chip. The mask-and-clear
  sequence from probe moves into mvebu_gpio_mask_irqs() for this.
- Swap patches 2 and 3.
- Patch 2: return the clock's -EPROBE_DEFER before the IRQ domain is
  set up.
- Style fixes from review; say IRQ instead of irq in the commit
  messages.
- Link to v1: https://lore.kernel.org/linux-gpio/20261220223921.262587-1-rosenp@gmail.com

Tested on a Linksys WRT3200ACM (Armada 385) with the driver built as a
module against an OpenWrt 6.18 kernel, unbinding and rebinding the first
GPIO bank with gpio-keys rebound in between. Before the series, each
cycle leaked the two gpio-keys interrupt descriptors, and raising a bank
interrupt after unbind crashed the board, which then rebooted on panic.
With v3 the descriptor count stays flat over 10 cycles, the interrupt
raised after unbind is ignored, and interrupt delivery tests (all
trigger types, plus about 1.4M edges with disable/enable churn) pass
without loss. Unbinding the bank while gpio-keys still holds its
interrupts now frees them without the remove_proc_entry() warning v2
gave. The race with a handler running on another CPU was not
reproduced; that part is from review.

An AI coding assistant (Claude Code, Claude Opus 5.5) was used to
review the teardown path, write the patches and the test modules, run
the tests on the WRT3200ACM, and draft the commit messages and this
cover letter.

Rosen Penev (4):
  gpio: mvebu: remove the chained bank handlers on unbind
  gpio: mvebu: remove the IRQ domain after the gpiochip
  gpio: mvebu: lock the GPIO lines used as interrupts
  gpio: mvebu: dispose of the IRQ mappings before removing the domain

 drivers/gpio/gpio-mvebu.c | 178 ++++++++++++++++++++++++++++----------
 1 file changed, 130 insertions(+), 48 deletions(-)


base-commit: 27791b886049fc664dc2cb1cd517807f0895450b
-- 
2.56.1

