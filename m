Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740671;
	b=fHlZqqwVdeCRX7dtdVRmQPd0Dc9kr8k0pzCWSNTDD+fBU0y7wZP8W768yZP3fk6drzph
	 iiUxoB+WiuqUWAvqDl7LvOiWlEwjuWZzyuz+q2Dquf/tqweLFoBiTLmLPfdzylnK/MweY
	 1KWP2fHDx62SrL3ZPIRcqdn4ZoqhTjVWaLXu5c5RJW1NqH1sbiE0ViVALoGDbLs9lxlkM
	 Ov/f+S3SfwTdPQgp/VuovCGvVNm5RFXdmtGN4ySI5WGpLoGNH7IfmEVYbtNxa/oyood7T
	 yBB+Gchq99zmGiTdZh/xRCOKM68wcBUMUH7xS53IL8CXTAk9HdUvJ5qfXAy8mR1q8LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740671;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WwJVggG9LL/8Ccd8wG4A0F+iTw1xgVQjXcuUThK0zrg=;
	b=niKHdYRJj4MnK6Chz/oP+QicZFfCVAjeY5BedAcpTrDZHOCOCaGqp4xDx45kLv6VpFsm
	 OTtcpB2MvCIZcnoT35Cym5kGcXKwZn6vYo1x3OUhDorYTyMb6b6mRmt3pWWm8UNB2YpIC
	 YfcR01ijCAwcXgy960Jzqu3HsvoyrzPiOCcQsVgR6CkO69uXE1mZ/II8wfYJMSiQufx2U
	 9KmmGpN7m9Ut+4GN7cX4c2kbVtLMzRihNHo1OKV4pcZcO2hQd5Ov9QkxwA0su8HRykWn5
	 HQuOmkSw8xq2aZlwdz4BIkws8OEI+Bz00pIh7h9pnIQIAsyOU5tpTXFnAxQh58dLmKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0EtQ8ex;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 01124606A32F;
	Tue,  8 Dec 2026 14:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0EtQ8ex
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B89871F00A06;
	Tue,  8 Dec 2026 14:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740670;
	bh=WwJVggG9LL/8Ccd8wG4A0F+iTw1xgVQjXcuUThK0zrg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k0EtQ8exv4F5ibNjxHm1yoED4kMJaUeY8H9tHWb8Ab8PooxH3LImgnYfn/HAsPjDd
	 q/jg/+P+18bLsT5pJTMcJxjkI/giAH2rtDBFYC6MfOs/G2wrw/+TrUABeD6IxmTJew
	 1Ug207unBSwXpZoA5Dhk771hw5raGHJQPrX/Dj3z9ZhKMCZSc6u77Y6wMaIZDnS6gw
	 pD9bYBHHIqQyhRvP7heddUXvdhH9LD1yN/CTEDsHPJVfKPQtiMgwmfjiJ49Oqi6FNp
	 I9y+Iofzud+IEgqTO7A9jVGESW6EYW18UGu3K3yD7j3cw6w4pzmfywm01J62CggJ4O
	 b02mN3El0Yczw==
Date: Tue, 8 Dec 2026 15:37:46 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 2/3] gpio: zynq: Skip register accesses of unused banks
Message-ID: <2xtqvhozhushqofkygqmdxp663m775k33q3rlouy3yvw3rj5q4@yvytbrzrtrdb>
References: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com>
 <20261207-gpio-versal2-v1-2-6339011e1fc5@amd.com>
 <sashiko-outbox-253495@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-253495@kernel.org>

On Mon, Dec 07, 2026 at 07:38:44AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] gpio: zynq: duplicate bank-skipping logic alongside
>   GPIO_QUIRK_VERSAL
> --
> 
> commit 6037bad498737d8fc6a217b8c0335b2f19e59f7a
> Author: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
> 
> gpio: zynq: Skip register accesses of unused banks
> 
> This commit adds GPIO_QUIRK_SPARSE_BANKS and zynq_gpio_bank_used() so
> bank-iteration loops skip unused banks with empty pin ranges.
> 
> > diff --git a/drivers/gpio/gpio-zynq.c b/drivers/gpio/gpio-zynq.c
> > index 365c4fcf6d025..78c99dc35c635 100644
> > --- a/drivers/gpio/gpio-zynq.c
> > +++ b/drivers/gpio/gpio-zynq.c
> > @@ -101,6 +101,7 @@
> >  #define ZYNQ_GPIO_QUIRK_IS_ZYNQ	BIT(0)
> >  #define GPIO_QUIRK_DATA_RO_BUG	BIT(1)
> >  #define GPIO_QUIRK_VERSAL	BIT(2)
> > +#define GPIO_QUIRK_SPARSE_BANKS	BIT(3)
> 
> [Severity: Low]
> Can GPIO_QUIRK_SPARSE_BANKS replace GPIO_QUIRK_VERSAL instead of keeping
> both bank-skipping mechanisms in all five bank loops?
> 
> versal_gpio_def is the only user of GPIO_QUIRK_VERSAL, and its unused banks
> 1 and 2 are already zero-initialized while banks 0 and 3 have
> bank_max > bank_min.
> 
> Switching versal_gpio_def to GPIO_QUIRK_SPARSE_BANKS visits the exact same
> banks (0 and 3) without affecting pmc_gpio_def, allowing GPIO_QUIRK_VERSAL
> and VERSAL_UNUSED_BANKS to be removed from all five loops.
>

Hi Vasantha! Do you want to address this or prefer to keep it as is? I
don't mind either way.

Bart
