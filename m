Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757447;
	b=F8iGVGTi4Au3cAB1eKVdMRM2PK1du4y9z9Wc8qj7+WaPSMhIoRQboH7y6Lo0tNOEOTDg
	 GSiCXj+khz0aVqBbYn/CktJGLRkGdHqi3EWWHsOHZ1scFWrLVsL3ZR0jjvy/qYzz18Ool
	 Xfm8YofI/+VXck8Pihkofh2gUtiYps/efIrOEPJaTg09Zrc9Qa5GwNjwZlVK2BPkL/42H
	 POZx45/S9LZ7A7HkIGlXz4r2Hr2Lt5dZ3GtcqUdWA12ceg5NTOPvjOqv3QdqjYspIucqD
	 88TiGP8zqRvfcUUDmd5jKhoTx2vJG8FWP1P7xpXJeIPAhS3wSFMq7oGmFjykaEPTW7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BNayRkGiFEJSkazkZOK0gAnh1UcP+xH0xJ/NH/lbw3Q=;
	b=VXC+/1KMr9acmXzXJWOusKTEAJ0s1p3bHp633tpICdAAITA1RdicB5CD6JtJMgcI/BEm
	 kecVdT9CxgeHwMwIh4tZ6OEq2Y4h9oRmDx1eSVUxCzyzM1rxeB6uPV2Fiiom2g7wIVkG2
	 hlx+H9NnoSVVmAXLOu5/0pvt8t99j9qB1AYtFonu/99bvLZ67UY2oL3+BfK1FK5IYD+FM
	 OOWn9ATMpTViKLRj6i+UI0mlA+RjG/vxVph4CXqEuRDTAwm1/YYB7w+zT7Jxx159fzMa3
	 NnkFIK0WxiOxtBnrWmhCD7qKuQ0Absfxj8T6QjrK+wWrO0tVA6jtBNT1ZwtyZVg0z4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLLdWNz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E12606A31D;
	Tue,  8 Dec 2026 19:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLLdWNz5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37D6E1F0092B;
	Tue,  8 Dec 2026 19:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757447;
	bh=BNayRkGiFEJSkazkZOK0gAnh1UcP+xH0xJ/NH/lbw3Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oLLdWNz5csK26/UhLEG0g4SDPOpblEMg++uMWejNxktFhdYWtM9vnDS9ZRxekvWoB
	 /zRxQrdPqUGP/Byw47VZsLPZ2VCdDyK5z8EwNg1PwU223cV9/AYWtWuXKaiWtI8/PV
	 XhciDyDuJ3Ov6QfsJUsTEKssNQQ9c05Em15rIIgb5UP+abKWPcLQOwdbni0zKQXlEK
	 JqRfdlUR2fmWfsL9E7uLCtW9ddnk3wA27L6IdYOfF2wf1HzuvSKZNYqFgE3uIL9xGN
	 olYgGNQicCGQRdHSsSxQaXgXm+U9rOKM/4Af0f3aCJniocWI+Apykqh/P/VpJa3TPL
	 6mX50NDlx1mgg==
Message-ID: <sashiko-outbox-257307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] riscv: dts: canaan: Supply the K230 IOMUX APB clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ze Huang" <huang.ze@linux.dev>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-3-1412e6c93649@linux.dev>
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
 <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-3-1412e6c93649@linux.dev>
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
Date: Tue, 08 Dec 2026 19:17:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] riscv: dts: canaan: missing Fixes trailer for K230 IOMUX APB
  clock fix
--

commit 42d1393d20d25694f0b2eaeb826fdf741c91dc08
Author: Ze Huang <huang.ze@linux.dev>

> riscv: dts: canaan: Supply the K230 IOMUX APB clock
>
> Connect the IOMUX to its APB gate so the pinctrl driver can keep
> registers accessible after unused-clock cleanup.
>
> Signed-off-by: Ze Huang <huang.ze@linux.dev>

[Severity: Low]
Commit 8f0a393b7d91 ("riscv: dts: canaan: Add clock definition for K230")
added sysclk without supplying K230_SYSCTL_IOMUX_APB_GATE to pinctrl@911050=
00,
allowing clk_disable_unused() to gate off IOMUX register access.  Should th=
is
include:

  Fixes: 8f0a393b7d91 ("riscv: dts: canaan: Add clock definition for K230")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-zehuang-k2=
30-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev?part=3D3
