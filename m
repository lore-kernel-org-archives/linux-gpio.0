Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386302;
	b=YcA2jx6pKNrSi2ftWtZRB0poXO+mnfUg5CAhHX5/k7hBdfwTPjS6Q/MI3q1ZiGaE2EBF
	 z5GzrsKRcOUUdMrrQK3NNfttyXzcuDvCO8Fn4R6VQeXX7znvSRCNBA5z+BlQ4f5lktBtM
	 71FhQhHXZdKPkVXWizumLF8vmXnTv0sROv5hqVVvGj4BDYAjbN5J1QBOLNXZtOaaErahF
	 0EtKiTsy9cBpu0rzTLeNK6V33bWxdwJ/aCxtmL9x4kCuASlItPxRa8cjHtFX1OqeVlC6H
	 /fGH7PVIj+YnB43oI3vSzVH13xvDpHp8ELUzd1Q3iWDyjZAn+KNxH7g52Z+8//93jlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9BnAIo8uQibvHVPn1FtRpr2n8QF754NOtOoqffTdF5g=;
	b=BLh9buN8MHx9PNPuxBVCr211OW1aJdFgxEUaXmP3nwFLbSVZoT49GWXTyfkyYKMf+gPe
	 LdmC/hHahv5GRH6YNkc5z0UnXt69lEXE1zyRhWVPTXPkHJgtwZiHMVHVIoWZ08YFZrers
	 9MHRCIuBKGk0du0s14GMaHuM2oBavRnfiq/oDMR++M6hagQeL9IZ9Hx/fENiJyvE5fUfC
	 x4w9ltNEuq2GUhpsVS64w6D4oDhzx0WBH7bXgFW56nMVqxpo/8MiPywyfvX0soPx6Hqh8
	 n4qR1yFPwcWeyzV+6lqsRaNr4y1ctdIRvJNyadcp6CuLmfg9A+JqCmclD5A8SjfVbtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjIYTmfv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1602606A32C;
	Wed, 16 Dec 2026 01:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjIYTmfv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8941F01567;
	Wed, 16 Dec 2026 01:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386302;
	bh=9BnAIo8uQibvHVPn1FtRpr2n8QF754NOtOoqffTdF5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HjIYTmfvpBQWrqtZ730xJYQViPDXUjKBUzunyWtRQv/qeq5z9fklmbTpFGVojVhK4
	 qx9zYwcY8VwubCpakRou/QNnSOJcyeYR+D2X1TT3o1rtkS9wdv+3OFrKvDIr0rOL2w
	 mdirtBoNW0IkuDz4TnAiqj2jGk8EOIIdzYlA8qu1v6m9dMmVH7okgHnm5Tz5eDjzGd
	 Q2RxQmpwfjAhuitbrhY5GZ6SkG1+e2LctCF9RNurxnlyqbEcGymAwWJa38RoP2cW4B
	 QcsGA/QYtZojEj5YMZwcqTGCpfFIgMTSKYR7nfd4tnLuN8p+L0ffsM3w1egWOK+pdl
	 /ogNg+AyarrAg==
From: Sasha Levin <sashal@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Sasha Levin <sashal@kernel.org>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Mateus Seiboth <mateusseiboth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume
Date: Tue, 15 Dec 2026 20:58:20 -0500
Message-ID: <20261216015820.1486865-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179733787572.3430835.14218687571985779973.b4-ty@b4>
References: <20261215120511.776619-1-mateusseiboth@gmail.com> <179733787572.3430835.14218687571985779973.b4-ty@b4>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 01:31:15PM +0100, Andy Shevchenko wrote:
>[1/1] pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume
>      commit: 94849e2fd360d626f7f95358cbc062bbc59ce321

This one doesn't build. The applied version drops the "unsigned int i"
declaration and declares i in the new loop instead, but
for_each_requested_gpio_in_range() right above it still needs it:

../drivers/pinctrl/intel/pinctrl-intel.c: In function ‘intel_restore_hostown’:
../drivers/pinctrl/intel/pinctrl-intel.c:1886:56: error: ‘i’ undeclared (first use in this function)
 1886 |         for_each_requested_gpio_in_range(&pctrl->chip, i, padgrp->gpio_base, padgrp->size, dummy)
      |                                                        ^


You need something like:

diff --git a/drivers/pinctrl/intel/pinctrl-intel.c b/drivers/pinctrl/intel/pinctrl-intel.c
index 85d722ea95428..9b2fe28ab0b18 100644
--- a/drivers/pinctrl/intel/pinctrl-intel.c
+++ b/drivers/pinctrl/intel/pinctrl-intel.c
@@ -1879,6 +1879,7 @@ static void intel_restore_hostown(struct intel_pinctrl *pctrl, unsigned int c,
 	struct device *dev = pctrl->dev;
 	const char *dummy;
 	u32 requested = 0;
+	unsigned int i;
 
 	if (padgrp->gpio_base == INTEL_GPIO_BASE_NOMAP)
 		return;
@@ -1887,7 +1888,7 @@ static void intel_restore_hostown(struct intel_pinctrl *pctrl, unsigned int c,
 		requested |= BIT(i);
 
 	/* Lines used as interrupts are not requested, but are saved and restored too */
-	for (unsigned int i = 0; i < padgrp->size; i++) {
+	for (i = 0; i < padgrp->size; i++) {
 		if (gpiochip_line_is_irq(&pctrl->chip, padgrp->gpio_base + i))
 			requested |= BIT(i);
 	}

-- 
Thanks,
Sasha
