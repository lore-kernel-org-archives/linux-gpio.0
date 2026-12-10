Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871909;
	b=LaoUeaHGCgOVSiAwEswlUfco3ZsHBsielMuQdcCsBgyunxpDtBMxVfiDWOT9Il2Ii2gc
	 WMyM5ZRiqrCKhUv1SpBfLdUfQfjSyjq6oJJTMX+KA5/3REqD33fjkZXaKhVNhplv/Gbia
	 +JtMFbJKzo3rKOcw4sJVFx4uvmXWxMcGwX9/Qz5gjrdw8MLfQoGrpTk33WtnC52LYaeGv
	 8BV1LsfTfisfRCC1hKD0SOluKuNUAxzcAKeCjgAbdyOX7HWCvmd5b1443VhNRUoOR4Tsp
	 vMd8EWvb6vsU7n8fIh2LEXJLAJY3JsIlz56E1JeVsPaiBLuDf+wNFLm8BUfCxlnaKGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871909;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To;
	bh=FVDO5rsUjLBPOHCdyj9W16N+ToMFuE9JCWT+36ASMiQ=;
	b=gJ6IVQGV67DipeNvOxpZk+XOQaH3LF6v2L9gfbBDndg0PzwF+i5XFyS5R+wdqli9y9lX
	 iJP66FwFDiSpxpsDDful8KWxRemMb6cu3U1aVNStBMQKwGn/mi7/4qyyp/prSO2vqbjFC
	 O/H1Z9NTbsOFfRe2AStoNpEGCCuPYQrcbFxUxstLCd0Dy1JaEuWGrMi51D2LeI8La1KLU
	 kJn0U/pUJUy9yljpTEMhb8jmd70MOz965d4NDt1UGBLDqQuyhrQoIXapgWvWhVEFUxuQE
	 lPhe0bwBYjd3Ee2xp7Op2PLl+kM1Px/O28Oe9BXk9dtymmV2PR2SZ505r33men7fPeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pi5gC0IB;
	arc=none smtp.remote-ip=95.215.58.34
Received: from mta1.migadu.com (out-34.mta1.migadu.com [95.215.58.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9008606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 03:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9008606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pi5gC0IB
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0/SCTqkVYsqZRc8gDvJqc/7z7SxgQRyTaQ//zOiFR8Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796871906; v=1; x=1797476706;
 b=pi5gC0IBnsO5IbHcebaimL+2Vp5QXk9MzhqPMESSjicakkCzRsJs5sSairts/y7sxEJOJtJm
 t0b1QMIQO5uCGaURMqezANHR6axya0WHWEd/96JIjbRg/1yMBsO0sHtA793Bdqjyk7y3hWLZPZw
 nmobYe7Ief09iz7h3dSwNezg=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5a64c670ad26dffd;
	Thu, 10 Dec 2026 03:05:06 +0000
X-Mizu-Trace-ID: 5a64c670ad26dffd
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 11:05:02 +0800
Message-Id: <DNGPXG9006R4.2Y0F8XFR4XAD6@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH 3/4] riscv: dts: canaan: Supply the K230 IOMUX APB clock
From: "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.21.0-146-gb5c16ebe1835
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev> <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-3-1412e6c93649@linux.dev> <sashiko-outbox-257307@kernel.org>
In-Reply-To: <sashiko-outbox-257307@kernel.org>

On Wed Dec 9, 2026 at 3:17 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] riscv: dts: canaan: missing Fixes trailer for K230 IOMUX APB
>   clock fix
> --
>
> commit 42d1393d20d25694f0b2eaeb826fdf741c91dc08
> Author: Ze Huang <huang.ze@linux.dev>
>
>> riscv: dts: canaan: Supply the K230 IOMUX APB clock
>>
>> Connect the IOMUX to its APB gate so the pinctrl driver can keep
>> registers accessible after unused-clock cleanup.
>>
>> Signed-off-by: Ze Huang <huang.ze@linux.dev>
>
> [Severity: Low]
> Commit 8f0a393b7d91 ("riscv: dts: canaan: Add clock definition for K230")
> added sysclk without supplying K230_SYSCTL_IOMUX_APB_GATE to pinctrl@9110=
5000,
> allowing clk_disable_unused() to gate off IOMUX register access.  Should =
this
> include:
>
>   Fixes: 8f0a393b7d91 ("riscv: dts: canaan: Add clock definition for K230=
")

Will add the fix tag, thanks
