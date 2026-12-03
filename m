Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316070;
	b=muSCXRT4xS7w2tw9xAtQQBm555nBLCROMdmvlth7BwAEwZc+54ef504442gWmlzkVK+T
	 z4Oc8aAJfftXDS8t2DCZ9cw/w1Rt4aSZlSsW+T4ISwZEClLbSxw0lqRoD19UPlssIMivL
	 0nOqOnMLAKEtUAlTVb+JOjW890VJGcDlnA2GFS6eu1fspFS3hb67xMqOZ50bK4mVPcLvd
	 xrN4mh1FTv1ZxcfGvTTFR3m3asMJXLuuYKIn8VT/geiIGeBqNXNaqL55XI9BJdrFEV5En
	 30+dsi45AOxb+tGg+YRHe8HUby1I9iZ8I8m//jfBBgkzFR1AmlgcyvOWZ8Z9s0jkTBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316070;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=Fg77hXjRYFG5POXjySd9LEXa7j7wyrXBviCNZJZS/0s=;
	b=WNrJijmEXvZaAnt9ST9ILHYe8akrup1Xsj5iaxXkD5RjJMnLrgajyiC32zFhDHNB7g3Y
	 Wrd+tp8GkkBm6SdewZl12KP1x5ljaLWOHd+AwtNM/KtI0575oBLAIIXJE4zohlHrTV5ih
	 9OSS0/OFBVEcQ+jE1EcOAjqcvnWf+Pfko88q9A9ii8FR7IGOHZf5OZt7YB6Frz6bLMHMi
	 BiV6qRWrcL+niw8mUhTx3ElIycSfa64gW8j5X3RZVPYWCxMe0bZMbnYAWVN0zNFVCvKmE
	 kge6DOolv79FdErTKA8OG1wRYFgZf8Ozap4iZSaZkKq5dmrj5WEPPA/vdYdk1gNfziQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpc6aTYL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50788606A32F
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpc6aTYL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD9D1F00898
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316070;
	bh=Fg77hXjRYFG5POXjySd9LEXa7j7wyrXBviCNZJZS/0s=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=dpc6aTYLKWdKsra42HoNQ+ZLBUsQugYRUmLD2wwmz69AQOMZon78kohxhV2GTxTI0
	 I7X/YsQl6TO9KHXr2ERPHMfdgLSfcji6vwHhJDgttuvzD/0OjUgKduYMIaA6bPOoRB
	 mpEwgEEhVHabx/XBLEHFqbytceJCwoF7NB6OfbQrxe4J7/igxDVwN1EFNi8q1sF8RA
	 NRfxzvPyyTQF4WLVPYghpo89hPu1Y9CNRW9Kjtu0EKLOox6LwMYwj+KzhmJRwP4vMu
	 xuf7E3WJuAu1WwdJGkYxMjSeHl8p1tqgaJ5zSBBBqiW+lkm6PbEgnj8coMKkRXTtPP
	 BdHyUh0SukMKA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9BF3805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:10 +0000 (UTC)
From: Jacob via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:04 +0000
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
To: linux-gpio@vger.kernel.org
Message-ID: <20261203-b221454c2-f28c3d6ed4e6@bugzilla.kernel.org>
In-Reply-To: <20261203-b221454c1-e3f9040ef400@bugzilla.kernel.org>
References: <20261203-b221454c1-e3f9040ef400@bugzilla.kernel.org>
Subject: Re: [pinctrl-amd] FocalTech I2C touchscreen lost arbitration on
 Lenovo Yoga 7a
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Jacob writes via Kernel.org Bugzilla:

(In reply to Hardik from comment #1)
> Hi Jacob —
> 
> I filed a related report for the Lenovo Yoga 7 14AGP11 (Bug 221494) with
> identical AMDI0010:02 lost arbitration symptoms, but using a Wacom WACF2200
> controller instead of FocalTech.
> 
> I have identified two root causes and confirmed a working fix. The primary
> issue on my hardware is GPIO pin 157 (WACF2200 GpioInt per ACPI _CRS) having
> INTERRUPT_ENABLE and INTERRUPT_MASK cleared by amd_gpio_irq_init() and never
> restored. A secondary issue is a broken probe ordering deferral in
> i2c-designware-platdrv.c that already existed for Lenovo 83TD, but used
> gpio_dev->driver instead of device_is_bound().
> 
> Your FocalTech device may have a different GPIO pin number, but the same two
> underlying issues may apply. The patch series is here:
> 
> https://github.com/hardikprakash/yoga7-14agp11-linux/tree/main/issues/
> touchscreen/patches
> 
> If you can test patch 1 on your machine (changing pin 157 to whatever pin
> your ACPI _CRS GpioInt specifies for FTCS0038), that would help confirm
> whether this is the same root cause across both devices.

Hi Hardik,

I modified Patch 1 to target pin = 9 (matching the FTCS0038 _CRS GpioInt) and completely bypassed the DMI check to force it to run on my machine.

I compiled and booted the custom kernel (uname -r confirms it is running), but unfortunately, the AMDI0010:02: i2c_dw_handle_tx_abort: lost arbitration errors persist immediately on boot.

It appears that for the FocalTech variant, while the IRQ mask might also be an issue, the underlying I2C SDA/SCL pin mapping or power sequencing is still failing.

View: https://bugzilla.kernel.org/show_bug.cgi?id=221454#c2
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

