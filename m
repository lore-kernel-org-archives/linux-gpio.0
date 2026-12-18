Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616290;
	b=THtetOUyc4mhO156XvP33jNnNABTeZQxZlhX8ug2NIoNd75pGLVF5SJyVWDqXcv5T07V
	 IN1HpoOJby/K0jQao87FYpbcZ79sh8VS3bar8RB4nEs+gkyTPdwuAPNoWRxNa6j9KekvW
	 sKj+6K09vWN7DVogMauX5MbD27PrTRhxlN6iDYd3uRvtBiNihORTw9kSrsY9FI56FgUIC
	 wQsvHMe6F98OrFRurVqeBwd31y7k3T9Xh4SQSED79JdcA5i9q7MvAyOGoPpidX+4Vvo/f
	 nnrxfT8ayQx5XE4f4YkCEeh2YjBznXNdiWoHjpw9ZhSJazXAKuKPC3/sAArhtNAajsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616290;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=hbau3541JmJOs7xRwGIEBmxBLWv/Pq2XCvBzdGJ9/Zk=;
	b=L4gVvtucmcc6ifJLsQ7g+ivxI0ls39X3F1JMJ1s30n6ynzgAYALR77uNs9bpIDiJS3Vv
	 ILXCPhhZ4OA/y9UAwD/NLP93r+OqitWLiCGgrswkFhKY5Y/A2eWhNhfi1yQohTq2MgSVZ
	 B8fAXNbiQ5sV+XFD+mBND9uKoX9Xz5L13feugvoimtkrKJsMKae1T5aT8JiUMICtlgkcl
	 cCU/EfCJrdvgY0OeaAMoYrhMjntmLz7PMhkpWsMh3t0LEU5axp0JkgDBoXlevjQltGUN9
	 uNTR/EYrXrALam2CzSr2Gxnat0AOhBLdLuCyCP1eBChlmWYxFR18yMdcGu2QXVdlspQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Yk7w+IOx;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F45606A32D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 17:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F45606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Yk7w+IOx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 273DFC072BE;
	Fri, 18 Dec 2026 17:51:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0E63D6044E;
	Fri, 18 Dec 2026 17:51:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FCD0103C1006;
	Fri, 18 Dec 2026 18:51:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797616281; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=hbau3541JmJOs7xRwGIEBmxBLWv/Pq2XCvBzdGJ9/Zk=;
	b=Yk7w+IOxIU18XWMe8YlRqk49Ef3IOd2oA2we2TOQIooWekQr1rGjcuf82OG1k3/8xhaXYy
	nuAhuE3SamtmuVKRzHu9JkxjzB8KYe541sf3abjvI3mZyLN82zMbXuk34rxFfioL5w4Hjm
	trdAZ8OtBHfWWODlZwW3mDvMI+O8oqlRixGAWNEB7H/I4k5Vae1eJKoV8uhCwntjHqDCT4
	By/c7Iln+ofS/fDLSaZBrLUzQIxDSwbLmuLp/ZMUbYVFkkF48ph4M1B8NbuJlEVTLofppr
	yP9Mxnkxv7MsY7lO7tld+E4hysIqYeIpS/X5+BQDUm92yOjve6LZ4kupltPExw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: [PATCH 0/2] gpio: nomadik: support running on PREEMPT_RT kernels
Date: Fri, 18 Dec 2026 18:51:14 +0100
Message-Id: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAJJyJWsC/yXMMQ6DMAxA0atEnrGEPUDFVSqGQExwEQlKoKqEu
 HvTMr7h/xOyJJUMnTkhyVuzxlBAlYFxtsELqisGrrkhpgbTjn7TiCGu1umCPFDbWnYPmQhKtSW
 Z9PM/Pvvb+RheMu6/DVzXF3UvoatzAAAA
X-Change-ID: 20261216-rt-gpio-nomadik-2b177a2d8ef1
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

irq_chip callbacks are ran in no-irq context but the spinlocks used are
made sleeping when enabling PREEMPT_RT.
 - Turn nmk_chip->lock into a raw spinlock.
 - Avoid grabbing nmk_gpio_slpm_lock on EyeQ5.

Tested on EyeQ5 with a PREEMPT_RT kernel. If you thought to
yourself "but MIPS doesn't have PREEMPT_RT", a series is incoming.

Note we don't fix the code to allow PREEMPT_RT for Nomadik/U8500
platforms; that would require an in-depth rework wrt nmk_gpio_slpm_lock
which cannot be made raw_spinlock because its critical section calls
clk_enable().

Have a nice day,
Théo

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
Théo Lebrun (2):
      gpio: nomadik: make nmk_chip->lock a raw spinlock
      gpio: nomadik: only take the sleep mode lock if there is a sleep mode

 drivers/gpio/gpio-nomadik.c               | 68 ++++++++++++++++++++-----------
 drivers/pinctrl/nomadik/pinctrl-nomadik.c |  2 -
 include/linux/gpio/gpio-nomadik.h         |  6 ++-
 3 files changed, 48 insertions(+), 28 deletions(-)
---
base-commit: 419c42b3231fbd381b78e5a50ba3d53ee7a56a62
change-id: 20261216-rt-gpio-nomadik-2b177a2d8ef1

Best regards,
--  
Théo Lebrun <theo.lebrun@bootlin.com>

