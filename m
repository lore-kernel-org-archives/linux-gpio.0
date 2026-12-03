Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316091;
	b=GqlOUNlZmyQnrJEC6PwzV2PO8ELvktogzDsfUsB0QhsH2uuBoNvuaCiaL2G3Ol4O76Y8
	 itgZtbXxPv8wgg1Rhy9i2kljo3TH3xQiu9W17leqX3bgurIad8GGefk1GNkkeFMz37/S0
	 +1qF0M9PJbMaE+VJ60zchK+sGeCKBI77ITb7YEaKecAL8/O+OM5mR2GARi3VFWgyKX9nX
	 Kox3O3DMeNmsHOX29VSF8xUZ2vuZmrJzaqXMyCwBl3tiNcs7RaTMWnrS4+wnfH9vNNTRm
	 N0l/mf3OeHXXSdqSycL8RngUFmcou4LmHLawOfmYCCO07wsP5wdrwe+GYRuY5AIYfdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316091;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:Subject:X-Bugzilla-Product:
	 X-Bugzilla-Component:X-Mailer;
	bh=EO9v7uw2grukvLjJ9FPIWxGh9MCCxHIy7TMSOAwkGQM=;
	b=UQEAjyGQPOsfgjbHHbjrftP6AO+mZyp/5uSbAaDwAwD+qgA9lCbhw3KESFIzxAeDDMZ/
	 Nnfkh16EoMw17c8RFNrDxnvlzRs0g3N8xaNpdjnKz2ft+XrcmyW2z8Gmr3SyirDkxNGFA
	 0ADBXB+wFX0ZRvsPWTA2rklvGo2JoI+d7DDWFkBh0GdfgJs7BmClCal0bSti0GHq7tcL1
	 484KpEfqNndLzNXbueXlu8/hgmlfIl5aGpsGzyP7IfDShNXxl9x9HrlYE0beSVIZ60g1V
	 su0bJ/JpWhBszrm7GzvyesjYZ0jTzuSEjSii6NnYIyEDp/Wm6nfSSfExJSrGML3jy5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YU+MJIEL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E055606A686
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YU+MJIEL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3DAF1F0089C
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316091;
	bh=EO9v7uw2grukvLjJ9FPIWxGh9MCCxHIy7TMSOAwkGQM=;
	h=From:Date:To:Subject;
	b=YU+MJIELoKHCN8LXMKrdLQVl8QK9u5oORf+yx1wVz0ZhlJ/1CZj0irghK0qrUBPcU
	 R2ZLTDb1eZdB2dsXQsl/LmqBnfyfiK2YywHAqv9npYJ+0uCTZFd9H4IVihqlJ+Bo8Z
	 fy4w2SG2S3rvtiG7Dk7z9vOiBfobStMj6Kg/WAmH0yxdSgRvJOwJi/YNR88tjGLMQz
	 nZCMcirTNOdnqtZzz7qtJql5T11NEWAPdcnSWHRNezCZYcxW/8pL7o9z2cwmhNbA/o
	 l97DMu6mA+8AgcEb0exSISPG716cKJ8uGH46pQ0kyhMFYiwoWs84ljmiOSt9OqjJFi
	 05T1ShuaPEEkg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EA0AA3805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:30 +0000 (UTC)
From: Nikodem Sanecki via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:26 +0000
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
Message-ID: <20261203-b222137c0-728a9d2b1a7e@bugzilla.kernel.org>
Subject: ThinkPad L13 Gen 2a: Caps Lock LED does not illuminate
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Nikodem Sanecki added an attachment on Kernel.org Bugzilla:

Created attachment 311133
Sanitised ACPI excerpts and GPIO11 diagnostic evidence

The physical Caps Lock LED does not work on my Lenovo ThinkPad L13 Gen 2 AMD under Linux, although Caps Lock itself functions normally. The LED works correctly under Windows.

To reproduce:
Boot Linux without the GPIO11 workaround and press Caps Lock. The LED remains off.

Workaround:
Adding gpiolib_acpi.ignore_interrupt=AMDI0030:00@11 to the kernel command line restores normal LED operation.

System:
- Lenovo ThinkPad L13 Gen 2 AMD
- DMI product: 21AB004LSP
- Arch Linux kernel: 7.2.9-arch1-1
- BIOS: R1QET54W (1.40)

Investigation:
Firmware uses GPIO11 to control the LED but also declares it as an ACPI interrupt. Without the workaround, Linux configures GPIO11 as an input. With the workaround, it remains an output and the LED works.

Sanitised ACPI excerpts and diagnostic observations are attached.

Proposed upstream patch:
https://lore.kernel.org/linux-gpio/20261015193924.4081906-1-mario.limonciello@amd.com/

This report was created at the request of the upstream developers to preserve the diagnostic artifacts. The proposed patch has not yet been tested on this machine.

File: capslock_gpio11_bugzilla_evidence_2026-10-15.zip (application/x-zip-compressed)
Size: 6.25 KiB
Link: https://bugzilla.kernel.org/attachment.cgi?id=311133
---
Sanitised ACPI excerpts and GPIO11 diagnostic evidence

You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

