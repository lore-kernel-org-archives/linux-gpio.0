Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806506;
	b=oRWr7NbTJT/lNrUfoCJZcp6tHanjKOqBC+StZAtZMxZAe1d1j2NeUZpniuV1wDGMPgFt
	 OiPnnLOHDITHz3+iTbZLLWMknliawewIUis1Iecv1ezC+8kgEY4KSMMLDR62WUk7sqdi+
	 D6/pfJ+7SrmVvFvSGh8XGM2CzBVm8wyYdLJ76HGmUWCXah1PXVCihA42tVBEVL1acUhwY
	 69goUEHzzrP+G3t1Eodo8awWAAzWp9SSxP9dop723bc2DThlP+J/VmNQsGap+QqA0MYpX
	 joBqzpqo7Wvzw2fkbcczHL59AnKAhm69u9s//y2FoS5O/amdCukVNRqHAD0ndnDoRnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iX7aQ3AgWti6dLXAig7D3BSidSOS43M/jumXBL5B/+o=;
	b=saBJOgq0H38wcif7k7CIXsU6rLexB6ZheSBSGobNHMpM/GqN8mRBDZKverBQ9tApEb4a
	 4i5DApddkyK6iAtvrgM4Aj0ZzsPY7wjtu/J943mJg4pu4UWCMvcjL8Uw+MJjROJxjZT/7
	 r3Fp/G5j6pQiZ3tvVApv9jSjXUZVHMdnw0F2Anu2Z7of4g+igNbiSH4TAowhAzL6j5fzF
	 vze7J2TyNUpC6A0Sxtg4a8XAd5hOZCBL6oXcBshdMpw8RfDRkTz0lb8R+C8mRp0n+LPOl
	 0yrg796mKh7spJdf6spRxb75IDlHB3j+gpcNXcE/lBgocFjBotcVEDqgrY7KxIgvQNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2VYSQC3;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B311D606A6A8
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B311D606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2VYSQC3
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce3f051738eso2078835a12.2
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 14:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797806505; x=1798411305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iX7aQ3AgWti6dLXAig7D3BSidSOS43M/jumXBL5B/+o=;
        b=B2VYSQC3//y8tCG6dETw91QcRzpf+UEdVJrrHKvGrXRzQj0BacfzoGuBvj8GQHtHEJ
         3uXnrDn40JeZUdJtw0GL2gZlMFNmLWhGN7cPbFQkg8953tW+0cyTDqulcYCtaX+U1Tu8
         mfJwvnkbA4Yr10z+QCp7StGwSEJ9N++9hG2ibCTokFeKIwFlquQ4vrK1GqYdXYsIZJW3
         s/OXnz56jAyNx43XIXq1motXqh64f/Jidr6jl/hSberkkPRxqomYJ9J7wrno581RVIoQ
         sMSe4XR+3SVQqtpbaz9M1bAJuJBFo0+YCgK9wJaVg4HFp2DrX8jqKKJaD6nabyt7XfXE
         RNbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797806505; x=1798411305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iX7aQ3AgWti6dLXAig7D3BSidSOS43M/jumXBL5B/+o=;
        b=GHoyvnSx3TDSC5JbboUJwIdznxKxOZJ54+Bg3Yg6hTNSvZbn4AOHiHo4vI7sw12HcD
         9Nb/yaMRGAAQegKHPGoHubg7i9UOHgmP2qgsADHU56rzkBjrYFM1/nXXlyuS3w3TaKdf
         ycku0pYBExsIS/CdkDxIJt2WVQO1JR6LsXURhMqhFeR+3hJ0rBhUodhb3VnH0fNCgbTk
         BqWojKiPnjLV6mhVGmPVX5KeOg5o0PSkpvRvEe5cMYmhY7fDaBz0HikZTlGPEVLJpfOY
         zJLHwi4U2bBwNRpJU0xZwW7yG58ZpTyeGuRabSv0/I645dMdL9jUkXb+XeaICOIZLkFH
         B8fQ==
X-Gm-Message-State: AB4q+uE0wp6A+5skvcXxNiLL/gUk6ZX2Mx4RqogEbSJzT7y0vjF00yrs
	/bUNSxTB5kfXc8QIZulvyo4GXuqroohhuod/bEaHBSmePkDlKNKObF2Z
X-Gm-Gg: AZFdTZcc2vqawDl/csun+aZ2nkkZzEBoHEC0NhFuETXYJBQHaeDRmlxRRqjO2dentRQ
	gin86Jy6fjzVAqUXOnIxOeEil3S1gtmcSlVqjlHuSFJ11AN4xjD/Qb8D8ukCanZQH4v1LDfYM8V
	7aBPpb8STFAP6wfS5QGyGsd2sUaJfPbW+sLiCLd/fnTetRS7nP0r+IFxLZ4wj5etelQdccUuWm2
	DZ8Nqb9G0juzedxVt1Zqc0KW26ORgA4rj4YtSUtRigIqpSfZh7F0P7R/2Oe/80ayfEKrnABeCfA
	WIUKgM2GJSCuAwDsqFKIQFPN2mL4bhSNAuI9NOILFYZ4DpSq0XrZ6Dq0Zfr1adSPoMZLaVQYEso
	DWePdlKr2JyYLPANbZfL3zZS6KHuH7tn277MtUQuRItW8iGFP4MnMsEn0HeQM8/q3x0yezIFQcY
	qx6sErvx4h5CAP4P+0lEa5Z09NX6JRQ/Pphg/J6IzSyoK7gxf/Zl+hhRkc6sQLXi0joFZZbnmI4
	hwgfW6mbbM6JhGK9gm4mj1JV9YAvbr6zUaM5l/GpYjasBUtEMEnu6gE4AWgNuCswaGl+6XRTYEW
	KVRDRKk1A6PBlYNLcTcWzqfSs/eZQWI0H8rSSiJwgrgu2eq5xFGqzsY60aHEnIzyTPeg9TNOd0z
	9CkJ0OnCkea7RiYRMTgQJNhVIuGFX/8S5hhAX9kdQL0gzBE7pSUHwh0NORYMfIHtZNidSCrJcvj
	y/tZQfrS623FQ5lr1Fkdn6jSRsC3stRzlkEFJMPqvKtEY9IhQzMya0x4p66X5Zykfvnk6NHk6AB
	CvEjrTi4A==
X-Received: by 2002:a05:6a20:3ca3:b0:400:8048:b929 with SMTP id adf61e73a8af0-42cd0dbd998mr3939221637.59.1797806504908;
        Sun, 20 Dec 2026 14:41:44 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm4050134a12.11.2026.12.20.14.41.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:41:44 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH 0/3] gpio: mvebu: fix irq teardown on unbind
Date: Sun, 20 Dec 2026 14:39:18 -0800
Message-ID: <20261220223921.262587-1-rosenp@gmail.com>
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

The mvebu driver can be unbound through sysfs, but its interrupt
teardown only removes the generic chips and the irq domain. This
series fixes three problems with it.

Patch 1 removes the chained handlers of the bank interrupts. They were
never removed, so a bank interrupt after unbind ran the handler on the
freed mvebu_gpio_chip.

Patch 2 disposes of the interrupt mappings before the domain is removed.
Otherwise their descriptors leak and keep pointing to the freed domain.

Patch 3 sets up the irq domain before the gpiochip is registered. That
closes the window at probe where ->to_irq() runs with no domain, and
makes unbind remove the gpiochip before the domain. Most of the diff
moves the irq setup unchanged into a helper.

A follow-up for gpio/for-next converts the driver to the gpiolib
irqchip, which then handles this teardown itself.

Tested on a Linksys WRT3200ACM (Armada 385) with the driver built as a
module against an OpenWrt 6.18 kernel, unbinding and rebinding the first
GPIO bank with gpio-keys rebound in between. Before the series, each
cycle leaked the two gpio-keys interrupt descriptors, and raising a bank
interrupt after unbind crashed the board, which then rebooted on panic.
With patch 1 the interrupt is ignored, with patch 2 the descriptor
count stays flat, and interrupt delivery tests pass after the cycles
with each patch.

Unbinding the bank while gpio-keys still holds its interrupts now warns
from remove_proc_entry(), because patch 2 frees descriptors that still
have an action. gpiolib's own irqchip teardown does the same.

An AI coding assistant (Claude Code, Claude Opus 5.5) was used to
review the teardown path, write the patches and the test modules, run
the tests on the WRT3200ACM, and draft the commit messages and this
cover letter.

Rosen Penev (3):
  gpio: mvebu: remove the chained bank handlers on unbind
  gpio: mvebu: dispose of the irq mappings before removing the domain
  gpio: mvebu: set up the irq domain before registering the gpiochip

 drivers/gpio/gpio-mvebu.c | 172 ++++++++++++++++++++++----------------
 1 file changed, 99 insertions(+), 73 deletions(-)


base-commit: 27791b886049fc664dc2cb1cd517807f0895450b
-- 
2.56.1

