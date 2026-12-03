Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316069;
	b=WROjuPnVaSyogMszZrJ4ACEH6MPMhvoBkAifkmlGk0RrzQfdGNk8lCdDd1c/+6bcmNKG
	 Ob6oyweT79Ru1wRFNy7G7ZZqt8vRM7q0VmDFNa1JAcQxoU3Eh+IQHx/cy6hvlmrsVuso/
	 bH+3HfgbOcIZzxCLHemdwS0J4wrZetXGL7pa4Wsh5uaGvxldNSbGtVXXYb1NqRhw20wtw
	 kdd8kK37HPKW3hUOpM6LG2fv01L7MtdtrPL7UiuqBDUxgGx5ss2ne2NKMpMpf+h/iPmbL
	 LXU58IuzLBfSMshv2+GlKLs3eeIvwXemdtnjsmskUZxXvaXh7VJUlwZiy0qondaJhdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316069;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=VRSmj9oi3G5S3RB6pJoDKE+xAVaIloG4I5LjA40DI9E=;
	b=jp2PlD5WlCk5MC8ipit8DvzcfttxxnyzNbtTU/J+2tSqAtyVryQp00Gt6KfO76lDk0PA
	 j4qpgsm6Zh/asy7YoXCeyW1SMiowWzMm27uJLD2ExvokGex/DtzdL2A13bxmF0QTeLvrq
	 2RyTuvcTiYm3DinVD1gCtvmb6X/U3+rZmwJe6xOQs/tgGdOoq3EfPpTotR2Am75/97O5X
	 X4rgM8lGzI1fO6YGCcxW31dW3WfRw9J1WYEWPZizQQf2+HaJG9KT2hOytXv5W8ufJvpZX
	 +t4ikw/AHFBUILXocYb3JxN38sAZSyrdOtvOB1i7myBlf9IzlTsB+dONlzIz/HSellQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlZIvPHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D1B606A330
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlZIvPHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A14E41F00896
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316068;
	bh=VRSmj9oi3G5S3RB6pJoDKE+xAVaIloG4I5LjA40DI9E=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=mlZIvPHjLA89ckxYlrNDFq1hhlzQ6oUoWfxklHNkIVF55jJFbp1Q/IXZsxVZqFYxh
	 ZHstD+S7HObbTMkwyRPAoDeg8mm5IkczphqUKKdKPWBW85rhCj1BMqT+v04FebyYfs
	 zpmKfFnSya7LjKjQ9UUMKmM3QeiTX7neOUYT/a5Bq3q6skTkpnJ7hYPVurtZehMhEa
	 5jnas+RIgmu0YAA42/0Bsjh6rDZ3rSvW76CL5XAC4JDsaCfQbUvxZBNFNbBxZJjdzF
	 kRY/pjYgGBDCXlIRoppPKET2FgboSRRpJ9bS/gxKIzXO5G+BuVG32EG4BVvTeJG3fI
	 Dsrk1AnK8TNbA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B0D3805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:08 +0000 (UTC)
From: Hardik via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:03 +0000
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
Message-ID: <20261203-b221454c1-e3f9040ef400@bugzilla.kernel.org>
In-Reply-To: <20261203-b221454c0-ce0b5cc616f4@bugzilla.kernel.org>
References: <20261203-b221454c0-ce0b5cc616f4@bugzilla.kernel.org>
Subject: Re: [pinctrl-amd] FocalTech I2C touchscreen lost arbitration on
 Lenovo Yoga 7a
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Hardik writes via Kernel.org Bugzilla:

Hi Jacob —

I filed a related report for the Lenovo Yoga 7 14AGP11 (Bug 221494) with identical AMDI0010:02 lost arbitration symptoms, but using a Wacom WACF2200 controller instead of FocalTech.

I have identified two root causes and confirmed a working fix. The primary issue on my hardware is GPIO pin 157 (WACF2200 GpioInt per ACPI _CRS) having INTERRUPT_ENABLE and INTERRUPT_MASK cleared by amd_gpio_irq_init() and never restored. A secondary issue is a broken probe ordering deferral in i2c-designware-platdrv.c that already existed for Lenovo 83TD, but used gpio_dev->driver instead of device_is_bound().

Your FocalTech device may have a different GPIO pin number, but the same two underlying issues may apply. The patch series is here:

https://github.com/hardikprakash/yoga7-14agp11-linux/tree/main/issues/touchscreen/patches

If you can test patch 1 on your machine (changing pin 157 to whatever pin your ACPI _CRS GpioInt specifies for FTCS0038), that would help confirm whether this is the same root cause across both devices.

View: https://bugzilla.kernel.org/show_bug.cgi?id=221454#c1
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

