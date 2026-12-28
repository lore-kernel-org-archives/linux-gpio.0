Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500280;
	b=VI/hB0FSmgaa++0ypPrVjeqTN5XEeX9uJR12RNHSZvfJE9zi9LtcLSZ1t4bl3hmcF3Q2
	 pDuQNobiqPsdGhauqGp9SBxRJViw3+vwowtTRJ3y+SyvECT4WZNPmy8J5Qck1axzkxIy9
	 SQ+bc8oz2yskz5Lbl7g2kP7MLxFgUnhHwDA1eeOHy+BePDfvNeH2eXfTlyRhoQn/m/txh
	 bRbhtCFgequHp2sR9dWUdp812mEj3JU7XbV0Yid6NBJ3oLQqqp147K9XqDe+ycHZCJF4k
	 EFmsI/t/qU5SWQdQqNuoK16H3Zj4MCPbp9T/Ph9PjWp4LJ7hkwrj5naoXDMfBWymYjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500280;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w3kQ3hBPH37l9816N3xrX3f4deZByjj+274twfgFkNM=;
	b=DwgKkH6WkqjAGgSyeWeNEIbsb0+PuGE1WnyQfldDhnLzPOGydDlVcvaq8s5sIzUMs6dY
	 H+WEDUlXuMjCkGboDwe1coFQ3n9hhoFtVG9/+VFyca78gWyQVjst44lqzv87e8nO396sw
	 5Zk4pStc4rhlls6tjZhvcRcOqm/aTNwoDwo9QHVcz6IQxo7rrTi+fyzGnL3OMI7N5ka6A
	 Aw8RN2vs6yMFW4J3LUQbo7T4gXubvlKuWoqii1qk4Kz5GxQcO3nJCQ4NcOsrYbLjbobbq
	 vqyOMMytJ8rLgAcCZKiPOsYSDbk1rEKyEKizqkrOPdvlXZKROGA3C5q6htmyv33aNmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcX7oVby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86710606A31F
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 23:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcX7oVby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE6901F000D9;
	Mon, 28 Dec 2026 23:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500280;
	bh=w3kQ3hBPH37l9816N3xrX3f4deZByjj+274twfgFkNM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TcX7oVbyaUPvLDPCGimeup9BoVEE40ClZyJhSrUworg8Fpc+fbIo3Qa2OMfdrBWqm
	 /ffK8mSbESkHFMhsTYp0Aq2l1s6g3M0T00U2pivPzzed0w4WD4rAb/J8m7OUxjlLSm
	 uE9Qvcn0AMoW0JMtGKjXNMsvO9/hpPzBf+e5dLFQp9GD9c8X/TDUe6+SX5QgbOamOe
	 oPkg3dhwtQHxiq47X9epSnAejLOHRJLuhHdJkg4jEGAtb+wdvxRPZcANykuFsr/6c3
	 ZULM/l6XpiJgY6EEU7mjOyXKHo0/BbHeH9o5z+NFbuEh251LYNaz5kTYexLh3nkoa9
	 oUCyKCn8ZvIeQ==
Message-ID: <sashiko-outbox-290995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pinctrl: amd: Don't lose INTERRUPT_ENABLE over suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lenart Kos" <koslenart@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261228231309.58594-1-koslenart@gmail.com>
References: <20261228231309.58594-1-koslenart@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 23:24:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pinctrl: amd: TOCTOU from double amd_gpio_should_save() in
  suspend split loop
- [Medium] pinctrl: amd: lock drop between suspend loops breaks per-pin
  RMW atomicity
--

commit ff6ae47949265ab816005ce406dd18e1f8fbae84
Author: Lenart Kos <koslenart@gmail.com>

pinctrl: amd: Don't lose INTERRUPT_ENABLE over suspend

This patch splits amd_gpio_suspend_hibernate_common() into two loops so
all active pin registers are saved into saved_regs[] before masking
non-wake interrupts and clearing debounce.

> diff --git a/drivers/pinctrl/pinctrl-amd.c b/drivers/pinctrl/pinctrl-amd.c
> index 7bc8505d64874..36e05d13e98b3 100644
> --- a/drivers/pinctrl/pinctrl-amd.c
> +++ b/drivers/pinctrl/pinctrl-amd.c
> @@ -1060,6 +1060,16 @@ static int amd_gpio_suspend_hibernate_common(struc=
t device *dev, bool is_suspend
> =20
>  		raw_spin_lock_irqsave(&gpio_dev->lock, flags);
>  		gpio_dev->saved_regs[i] =3D readl(amd_gpio_pin_reg(gpio_dev, pin)) & ~=
PIN_IRQ_PENDING;
> +		raw_spin_unlock_irqrestore(&gpio_dev->lock, flags);
> +	}
> +
> +	for (i =3D 0; i < desc->npins; i++) {
> +		int pin =3D desc->pins[i].number;
> +
> +		if (!amd_gpio_should_save(gpio_dev, pin))
> +			continue;

[Severity: Medium]
Can evaluating amd_gpio_should_save() a second time cause this loop to
write an unpopulated or stale saved_regs[i] value to hardware?

amd_gpio_should_save() checks pd->mux_owner, pd->gpio_owner, and
gpiochip_line_is_irq(), which change outside gpio_dev->lock.  During
dpm_suspend_late(), concurrent callbacks can claim a pin after the first
loop skipped it, leaving saved_regs[i] at 0 or stale from a prior suspend.

The second loop then writes that 0 or stale snapshot directly to the pin
control register, wiping its configuration.  Recording which pins were
saved in the first loop (for example in a bitmap) would keep both loops
in sync.

> +
> +		raw_spin_lock_irqsave(&gpio_dev->lock, flags);
> =20
>  		/* mask any interrupts not intended to be a wake source */
>  		if (!(gpio_dev->saved_regs[i] & wake_mask)) {

[Severity: Medium]
Does dropping gpio_dev->lock between the two loops allow the second loop
to overwrite concurrent updates to a pin register?

amd_gpio_suspend_hibernate_common() runs in dpm_suspend_late(), before
dpm_suspend_noirq() disables device IRQs and while other CPUs are still
online.  Releasing gpio_dev->lock after snapshotting saved_regs[i] opens
a window across the whole pin table:

CPU0                                CPU1
amd_gpio_suspend_hibernate_common()
  raw_spin_lock_irqsave(&lock)
  saved_regs[i] =3D readl(reg)
  raw_spin_unlock_irqrestore(&lock)
                                    amd_gpio_irq_set_wake()
                                      raw_spin_lock_irqsave(&lock)
                                      writel(new_val, reg)
                                      raw_spin_unlock_irqrestore(&lock)
  raw_spin_lock_irqsave(&lock)
  writel(saved_regs[i] & ~..., reg)  <-- clobbers new_val
  raw_spin_unlock_irqrestore(&lock)

Writing the stale 32-bit saved_regs[i] snapshot back to hardware erases
changes made between the loops, such as newly set wake bits or output
updates, and can also cause the second loop to skip masking a non-wake
interrupt or clearing debounce.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228231309.5859=
4-1-koslenart@gmail.com?part=3D1
