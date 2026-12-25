Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242275;
	b=Jh+5wv2meY/eLT17a1MklkQpDJZv4kL6B1mgM79kSNOcCcn72ZXeTie7M9NoPa8/B5RP
	 Dal+sNmOkH17wMepPND+UZ6TrlxNKRBt1CelrL2p7lj9jPlkNfFHENLH9gbpZz8jpkqS3
	 jQXfQA9cWbb5qg19XSHg+MWTQhu09jd89Vn9mnfJkhc1w+ioa24pu5jpFHFU7Z+ePE5bG
	 AGui2tUkrj+oxYDUK/SCv5ppBdsYLH68uNgCa2CXfVILP48YkAAJVERJ/zxhyld5jkrpF
	 LTDlg2fY7oBf6EWUZIgkSWqZOIxxqKxaPikvrF6vPqa8JwKgv75IcAkHhYfuc7r1uow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xLsJ4hMQLbdxHbNJg7a9F8NiciThfv0tjv7zxqBjV1g=;
	b=zynWBzzVsYj4eRvNFUP9kYEU/kYSGs/Vdeef/IafLnf9JxUkDp+sOyQ42tnLsLBib8uX
	 zyhggSxcDT7EGmsE59RIg/Npa2fkYFxATDpIdB1WGv3y5O3OVV5RX9GM1vTCVorX2hMtJ
	 g4RPfc6V5Z/NtM/syZfbtPWxZJeLGR8gsMim5ZfKIspUhgHER5qKY0ZoMbSBVkor8zJTy
	 ppfd35Eto4Z11BoB7VowRjs/yW+Op9ndLQ8Mic3wwlANHd+iUTqBUwXL+xZI8cmO8NUze
	 rVTVz6bTJbDVazosIVD3u2805tliJamF3NuNSHn2jzbHwytunxFxfcpEj32YipJQmDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c63QG0nV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B489C606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 23:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c63QG0nV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 629D21F000D9;
	Fri, 25 Dec 2026 23:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798242275;
	bh=xLsJ4hMQLbdxHbNJg7a9F8NiciThfv0tjv7zxqBjV1g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c63QG0nV4FR3Mi92u1uz3ameU9/e+wY0qCoSsxdgBPPQg0XCWSYn8/CErM0fZpfaW
	 0AEuRvnDnNSfuIPKxkPeD+uF6Kfn3n5HYjFZTHFv+XqVEYtY+8zr20VRPOe/Gax5W2
	 BylFaKa5xYgCEsXhJK7/rWz+EFSWtgLf2/CwPSU1QY1VxbzkGpHb2yk/I90OjAvW2i
	 4Z59CCZscyTV1AYtYGzqSetc4u2BcASYC16UBTIy/CQqP5WYPWIpadRcyYeu6XBHcw
	 cdwGKVkQKRQhPStsYlqu+rcbB9UliojyXFUIGUAdrudvxRR8agDzCOLBQYbNZkQxvh
	 zl3Vtv1VZYeTg==
Message-ID: <sashiko-outbox-288532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] gpio: mvebu: remove the IRQ domain after the
 gpiochip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225232938.746244-2-rosenp@gmail.com>
References: <20261225232938.746244-1-rosenp@gmail.com>
 <20261225232938.746244-2-rosenp@gmail.com>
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
Date: Fri, 25 Dec 2026 23:44:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] gpio: mvebu: commit message misstates bank IRQ handler unbind
  teardown
- [Low] gpio: mvebu: missing Fixes tag for commit 644ee70267a9
--

commit e3eac987a1fc7f71c38d9c8e4625b00b4fcc84f0
Author: Rosen Penev <rosenp@gmail.com>

> gpio: mvebu: remove the IRQ domain after the gpiochip
>
> Probe registers the gpiochip, with ->to_irq() already set, before it
> creates the IRQ domain. A consumer that looks up a GPIO interrupt in
> between gets irq_create_mapping() called with a NULL domain, which
> falls back to the default domain and fails. On unbind the devm actions
> run in reverse, so the domain and the bank handlers are torn down while
> the gpiochip is still registered, and ->to_irq() then passes the freed
> domain to irq_create_mapping().

[Severity: Low]
Is the statement that the bank handlers are torn down on unbind accurate?
mvebu_gpio_probe() installs the chained bank handlers with
irq_set_chained_handler_and_data() without registering a devm action, and
mvebu_gpio_driver has no .remove callback, so only the IRQ domain is torn
down on unbind.

> Register the devm action that removes the domain before the gpiochip,
> so that it runs after the gpiochip is removed. The domain itself is
> still set up last, so a probe deferral from the gpiochip registration
> (pinctrl gpio-ranges) or from mvebu_pwm_probe() never tears down a
> domain that consumers could already use. Build it in a local and
> publish it in mvchip->domain only once its generic chips are set up;
> until then ->to_irq() returns -EPROBE_DEFER, and the devm action does
> nothing. Remove the domain directly if allocating the generic chips
> fails, as the action no longer sees it then.
>
> Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

[Severity: Low]
This also fixes the unbind teardown order introduced when the devm action
to remove the IRQ domain was added after devm_gpiochip_add_data().  Should
this include an additional Fixes tag?

  Fixes: 644ee70267a9 ("gpio: mvebu: fix irq domain leak")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232938.7462=
44-1-rosenp@gmail.com?part=3D1
