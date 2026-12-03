Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316099;
	b=uvnRxtroxeWM8HL3zhUp6EU6Twz7Btxo2uYA4KjYa8+dAbS87CTdVrHjJrRlKHlRhnav
	 KRObY50crt4jC6rT14+9//R4P7NWhMjGbOJFSn0nKUDDXG0YoPpWWiIXtCbQXd1u5HZIC
	 0yUbRHhT90kYjslCGsjneAQqvkjpUmYn7Hkm3YcZ9AnJzx7geuUySNi9LEwXHD/yfUZGr
	 jxWBJbJGDwLcwVFXRlN5qAnjsEj+CvdSjQk/lk90EAqNDQKdNWwBKR0LAHwid0KveeEoz
	 Z7jadD7ZeX7n93bOMOt2msB1XR5r8VtZwYoD6qDqqPOvUIEIQp3NiXTZ4H+yx9YoGxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316099;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=vunWXkS4Vl+7E7UrfIcOmjOHlCVYFJdp+RsEiPv045w=;
	b=QD7P9Wgw0d7TuQZNfpR7Fe/DPjmOLSRSiuefst3FeVe047zU9ESAMSzBgZPU8PVQ+ucB
	 J+cypUq9N9J9Xxp01AQNj9kNhAKNb/dtHfifM/iOL81V02Olj/6k8Eyn8MgyBqErJ3cFx
	 TwOxENQj+9XjOLloY8gGoSq4IzYGGWdKWsn+yfO+Y1j7tbZ7hDazrauwxQMFj6Pg7vczE
	 FUpSAE58q5+3FqO0BwKenNoCyPrcZURZw+Pd0MU9Ky3BCQx/7aI//GYFKO4nr3pVFBUv1
	 PZcMIX8eMZDlpkScF0hfZtfoJxYNAEI58nX8oREq7DdP5d7xJXkbH0HbG1Bqb/hGXNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhse5YRR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4811C606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhse5YRR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255181F000C1
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316099;
	bh=vunWXkS4Vl+7E7UrfIcOmjOHlCVYFJdp+RsEiPv045w=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=nhse5YRRiZHw8cfavudMNx7X7xW9hx3IpPHRxLl7gxavlwNfhAzKTj6C3BSIKOmqv
	 GOIJZ+/vXxBOOdSyAdo4+ChAAAL4x68hEHIR1LyRPk4+ZUK8BCiKvBaiWQjBTNDnyh
	 lY+ODPSV2j8+uPwT2rrgM/ZobR7YhWUAlQY4BK0lNrA9s5o+z95pMFcorCp9O0mrft
	 3U13WmNcAXl+uWjuIfl7eJysXqu/5kpFS3JSpzYWgoterigbvDo2OptCTxUQ/kdLK9
	 HZKJHDlUVWjVYW4S9Xtlt/9+TkojQEk/fOlQ+qBkuTtohX9hpK7wxwSfElTtZZJQt/
	 +M7atnOkh8fgg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA3F3805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:39 +0000 (UTC)
From: "Mario Limonciello (AMD) via Bugspray Bot" <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:34 +0000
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
Message-ID: <20261203-b222242c1-c8fc2f60bc9e@bugzilla.kernel.org>
In-Reply-To: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
References: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
Subject: Re: Spurious GPIO interrupt storm on AMD A520 / Ryzen 5 5500
 (floating GPIO)
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Mario Limonciello (AMD) writes via Kernel.org Bugzilla:

Well so you don't have any _AEI in your acpi tables.  So gpiochip_line_is_irq() is false for every pin.  IE any pin that reaches dispatch is spurious by definition.

> irqfixup pnpacpi=off

Uh, turning off PNP probably isn't going to do the best for us.  Can we start with a vanilla command line, does this still repro?

If so can you run with dyndbg="file pinctrl-amd.c +p" on your otherwise vanilla kernel command line so we can see which GPIO is active and causing this?

It may also be helpful to do some debug code to read WAKE_INT_STATUS_REG0/1 and the pin registers while the storm is running, for example with irqpoll or by booting with a handler that doesn't disable the IRQ.

View: https://bugzilla.kernel.org/show_bug.cgi?id=222242#c1
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

