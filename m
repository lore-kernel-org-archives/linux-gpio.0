Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316066;
	b=JFG6aB6ptPHfZK4Hm62EeiP2hdEFA3zn/II8MxiQiItAW61c0An9IbVrtzmX6uTZuYVa
	 QJkGft98f2m9Xn8T5mZ817G/klj45Bo2pD8xpTtzFPx0QzHX5nu7XSnJNNiNpnuoqnpqf
	 CEc36x9lk3BXcVn9XeENYls+mbFcnieGUV0A/nCZ18zpjeMCWsizreh+lYh4F/EBr+Ffs
	 Hoy74gAx0MdZ6E1icv4X/ywSgfNYc80u7/pVTWviySFJtAPgYqmpDDp12WC+gmdpI+aAC
	 eaow+f5m5y3IdRQ0ktBLMM/PWgB5kv+Dj3+Ju7ZjR5XzlkWNU3MWoAZzR4DZw4NHahQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316066;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:Subject:X-Bugzilla-Product:
	 X-Bugzilla-Component:X-Mailer;
	bh=TQJDhEZ10imhf0ZNNuq4+8cYEH6OlVbypTwqF2/X+Ks=;
	b=ZOzvreubZK7auA6nPJFXDK0RrNPJ824R0U9Qoy+bl2J2Zr1RK1eSYPdgA7Jsq13X+CLv
	 i6xGZlpcVgMKFwtYSU+bzr/4bdnBgBoC82tH52CptWNqlz2EtFoK458s0waV0RtmEq+0Q
	 vXw7vmuSCpbF9re+SJ8jaIzUVNvs2iYad+rBZ4GfEc/gedSmPeRUbpnS/NW56yeh35sdg
	 NvXhD0ktHiFN20K7og2hvzhW2eCKkfq102kLtXSi0jbqlHusYV0uX4p5ugjnW6LOXFd8L
	 gVEmeJVK6ex0nPv+dXpf4cXcWCgYSBNlsZ9TgCFcHPlWuSQrRZ33aB/28Ub9dUATbTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEFc0Bi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA6F606A330
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEFc0Bi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62EA31F000C1
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316066;
	bh=TQJDhEZ10imhf0ZNNuq4+8cYEH6OlVbypTwqF2/X+Ks=;
	h=From:Date:To:Subject;
	b=UEFc0Bi6tgZy/5kwhD2pdLOG9spAsNK8A/Z/ReSuhe7f8KPPzSgfUuliyXJBRd7TP
	 zkyZjNDqZtPmtVjtGmkxXuIoR+nqEvAC/wQ5quFRW9YeTnloRlp4+SkkNSC//T1I2A
	 vfwv8v1/0UGEOT+mxhe6Dmd4dkTc4S4QWa+iYrrAPFDjZXRB7dvag/cYNzzy4gyBPw
	 jNxuYF0TlqYl2kgmRcYtdJZrGJmy4b8G13Twk2bQACCVtzf9ZwbA9G/GtMCJNHDOOU
	 ov7wnwgAQiCvaz/dirHvjObHHx64Lg6LRwEhJVEJM9u3EGar6I3Yryx6ZJOdJ7bOeG
	 IQ/ca2kIb45Tg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59D8B3805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:06 +0000 (UTC)
From: Jacob via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:02 +0000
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
To: linux-gpio@vger.kernel.org
Message-ID: <20261203-b221454c0-ce0b5cc616f4@bugzilla.kernel.org>
Subject: [pinctrl-amd] FocalTech I2C touchscreen lost arbitration on Lenovo
 Yoga 7a
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Jacob added an attachment on Kernel.org Bugzilla:

Created attachment 310016
Archive containing raw diagnostic files (clean dmesg, untouched acpidump, dmidecode, and kernel version) for the Lenovo Yoga 7a.

Hardware: Lenovo Yoga 7a (14-inch)
CPU: AMD Ryzen AI 7 445 w/ Radeon 840M
OS: Arch Linux
Kernel: 7.0.3-arch1-1

The FocalTech internal touchscreen digitizer (ACPI ID: FTCS0038) is completely dead on arrival. The kernel fails to initialize the I2C bus, repeatedly throwing lost arbitration errors. The hardware is functional, as the touchscreen works perfectly in the Lenovo UEFI/BIOS and in Windows.

[    2.130287] i2c_designware AMDI0010:02: i2c_dw_handle_tx_abort: lost arbitration

Debugging & Analysis Performed:
1) ACPI Power State Ghosting: Dumped the DSDT and found the _STA method for Device (TPD1) requires proprietary Windows OS strings (TPOS and TOPD). On Linux, _STA evaluates to Return (Zero)

2)DSDT Override: I compiled a custom DSDT overriding the _STA method to unconditionally Return (0x0F). The kernel successfully applied the table upgrade, successfully bypassing the BIOS power lock

3) I2C/GPIO Pin Mapping Failure: Even with the DSDT forcing the device into an active state, the lost arbitration error persists.

4) Physical Bus Probe: I ran i2cdetect across all DesignWare I2C adapters (i2c-0 through i2c-3). All buses returned completely blank grids.

Because the I2C bus cannot successfully complete a hardware ping even when the ACPI power state is forced active, it appears the pinctrl_amd driver lacks the correct GPIO pin routing for the touchscreen controller on this specific Lenovo Yoga 7a motherboard design.

File: yoga7a_i2c_logs.tar.gz (application/gzip)
Size: 657.00 KiB
Link: https://bugzilla.kernel.org/attachment.cgi?id=310016
---
Archive containing raw diagnostic files (clean dmesg, untouched acpidump, dmidecode, and kernel version) for the Lenovo Yoga 7a.

You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

