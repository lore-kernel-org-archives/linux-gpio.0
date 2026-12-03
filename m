Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316108;
	b=Mv+tCasyBXPa/G3nn3tw+S9MySQHAnoKbsBAuTvampBMxrbZr4y5zhBFB56tvxOjQle6
	 5pLOOBQExlB3nUk2ue5s7GBiu4rY9PczQCuXtEIHPaIOjRKcaLy8D9s9b5V1WH7w0ci7g
	 uLdEXxd075wHw48bl3fVXR/3dw2KibPsXJsqakWHHUSl5lw+M0XAW4olpT8FVnNIn80PO
	 cfh+Ak+EiydfP5UKpGfZlViz9EgcRAb8nxMGnE6JIXRt0pztMsRXPVDmNjGFUr5TyE2U1
	 9RQyXP1j6b7bzuUSlvsK6cJz4Bxov4sLGCeqpfo8xwoalKsJK7npdpvQUfnRW+bltUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316108;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=DToo9UFbI6ln0wzb3EBZIkcVRU3SHRvdyVRAKPHdTTc=;
	b=0ntto1+TDsCqHOYksRMLH3rYear0lBUxCyF+5hDE1qVgGGAXHokKxlY7ie6xyHD2Pa9D
	 IGp2J85hD/RL0JsTFRoCKboMnG5mFeqNztnsNcuBj+Apf2arbDtX+fG8ahtHf6WU7UVES
	 +3RIf1/WO4KkwM/ba7iJcsSgoIW1df+AS/z/Q8SuhSTeLHz4PMQq3gkq7M+Z/L6RcUrap
	 ueqDI4z7AQ02VOV07AoR2r7UtVPyt7x2j2ydmOc1XWPiPqg2sq/XVZqqvNabNxRWFz1Ll
	 ce6DG615kWufOkhttB3C7+kW9kulIIhjf67HcjclPk6gafY7fTvfScovcA8jGGzlzQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsAxANdt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E11606A32C
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsAxANdt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0E261F00893
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316107;
	bh=DToo9UFbI6ln0wzb3EBZIkcVRU3SHRvdyVRAKPHdTTc=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=OsAxANdtvASwEshzsZeA0VH5wSeNx2FDog/Mrwfsts7c5hhmcc2WVWCCmHk9c2waV
	 XsO/eyeI5ldEgUEYO/HEGOUYeIE96VIVKMoEsxp0Mmpr3kANg5jgr3tPziNLGQP5A+
	 vrpJb2ZdCWMe36ZpmScdU7sak+XUajYxipE7XXg9PkNJzIqZoWkAvKyCKpL7stNGu2
	 +hgd4Sohqeg2HfqoXo921/Zpt3PrnBNeXnMfQ/sEK/iuaWFvY/RJyAlYJTw+lveAVu
	 9+40708k6fEbMpNEThFY56dILGMZsBnR5K2mFTB6RdzvG2WtY5l3bPi62CM2mCOLbw
	 DsKIo51gnJVjA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D5D313805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:47 +0000 (UTC)
From: Munique Feitoza via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:38 +0000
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
Message-ID: <20261203-b222242c5-8cba948d5fca@bugzilla.kernel.org>
In-Reply-To: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
References: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
Subject: Re: Spurious GPIO interrupt storm on AMD A520 / Ryzen 5 5500
 (floating GPIO)
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Munique Feitoza added an attachment on Kernel.org Bugzilla:

Created attachment 311443
Diagnostic boot logs for the AMD GPIO IRQ storm, including kernel messages, GPIO debugfs state, interrupt list, and kernel command line.

Hi Mario,

Sorry for the long delay in getting these logs to you. I had trouble getting the diagnostic kernel rebuilt and booted, and then ran into issues collecting the privileged logs. I’ve now booted it and attached the requested data.

The diagnostic kernel captured eight unhandled IRQ reports at about 5.008–5.012 seconds into boot. In each report, STATUS_REG1/0 was 0x1f000000/0x00000000, and WAKE_INT_MASTER_REG was 0xff000000. The pin scan found zero pins with interrupt-related bits set. The status and master register values were unchanged between the pre-EOI and post-EOI dumps. Shortly afterward, the kernel reported irq 7: nobody cared, showed amd_gpio_irq_handler as the handler, and disabled IRQ 7.

This appears to show an asserted controller status with no corresponding pending state in the pin registers, though I can’t tell from this dump which pin or signal is responsible. The archive includes the full kernel log, GPIO debugfs state, interrupt list, and kernel command line.

Please let me know if another measurement or test would help.

Thanks,
Munique

File: amd-gpio-logs-HUXJea91.tar.gz (application/gzip)
Size: 31.91 KiB
Link: https://bugzilla.kernel.org/attachment.cgi?id=311443
---
Diagnostic boot logs for the AMD GPIO IRQ storm, including kernel messages, GPIO debugfs state, interrupt list, and kernel command line.

You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

