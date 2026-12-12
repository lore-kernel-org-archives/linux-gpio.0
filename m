Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085930;
	b=sbE0zE9LWPAExNEp4Syq98K/nm8zydiHlmciEM9FrUi+5yAyD3XYL6zIeEMR4NffDphh
	 MlkDbwNnGQnqAKh8OJqBix7+wCaEz7mvGT5hrZBII//vpZ7mIjuBZuFwVdmsewnEtDkiJ
	 g5repnCO84H0M4vsnD1Yr+1Rn2VQDAKG29QvqgHC9Ui+AhLm6X93yX7NvdtOLo+oYdMAs
	 w4RjWTMTosznm1FpRwQQa+jKkX16Wx4vCQd5+7SmS3JJ41fRzne3rSDJfyZ+xKgy37xnl
	 AFDSIb+C4gO6mfV7e0scTEbnNqCaNvmy25HPWdKjrHkatBCJliad0feeBuzVTviN01A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XoJJ376s9V78D9AcpSckr9ut2cJgJO8/h6Z1xGhx5n0=;
	b=1DWFVMF8VpR2FtTAaw/kBhV2JQvBeXVFgRpG/zpRUZzglDYpPyFi7vhlmtbkKOhTbhlv
	 b3jOOo8/eW3gtY2auFhvZuhbdHVD1041TgdGt5Th7Et63qLQWgRjka0omUjUc0ZtsaYtk
	 4OBQ/TSeM2umHWAs0JY5GuP2bYOvoGGuqAQGWFLlJgMSc+Y8f1cffoeFJ3s6jwtMuQqkQ
	 I0sF3H76ITTHmFLE64GYnTPdBCliElpARvW8GxdAWF9kn5BlLzgy6qpk2rxQnzIn2vu6i
	 ZFNFhYwkS8MNbq1nrX0IvshPiqv7tonxVQevpkLyonqT+h+lrSGldgzGALz4f+1hx7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7nDuKMj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A915F606A31A;
	Sat, 12 Dec 2026 14:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7nDuKMj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 156A01F00936;
	Sat, 12 Dec 2026 14:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085930;
	bh=XoJJ376s9V78D9AcpSckr9ut2cJgJO8/h6Z1xGhx5n0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i7nDuKMjnb2sUJMHt+RdHQXOtfsjzefcEH4ynbJob7BdAo7c50I6vWo2vVx60wtdh
	 kvjBhDMewaK8VfUNwWU6LjJzzHgFVaGARp2tAFLGD3dw3baxySaioDyzkXKPnMTYUr
	 XB9CfS2+MkBm37KBstknyz1Cxz9aVd7x21ovllIKJIlL2+UlfykNNM7HlNRCXA0rBs
	 5Kalk7IDrU2UKOsNkFmoH5vKzN/bnRxyHrhkcpC/CziL7xizs5DtVU4p8h3/0kmM7+
	 2Cq+uaHCeja8kRAUeOIEXL7YTLyDPlaVq18oKpr3rONlMcoQu8TShtby3fuF/4/S6a
	 PuNRf4YXv+jqw==
Message-ID: <sashiko-outbox-265655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/3] arm64: dts: rockchip: fix hdmi ddc on
 rk3588-h96-max-v58
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joachim Eastwood" <joachim.eastwood@gmail.com>
Cc: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-dw-hdmi-qp-bridge_attach-v5-2-7cd2428bc15c@gmail.com>
References: <20261212-dw-hdmi-qp-bridge_attach-v5-0-7cd2428bc15c@gmail.com>
 <20261212-dw-hdmi-qp-bridge_attach-v5-2-7cd2428bc15c@gmail.com>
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
Date: Sat, 12 Dec 2026 14:32:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: rockchip: wrong Fixes commit for hdmim0_tx0_scl
  Schmitt trigger
--

commit 5cae5bc007355eff239fc8ba5427e3099168099e
Author: Joachim Eastwood <joachim.eastwood@gmail.com>

> arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
>
> Fix HDMI EDID reading by removing Schmitt trigger input on DDC SCL pin.
> With Schmitt trigger disabled reading EDID works fine on two tested TVs.
> Exactly why this is necessary for this board is not known. But there
> must be some kinda design flaw and/or signal integrity issue.
>
> Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box based =
on RK3588 SoC")
> Tested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>

[Severity: Low]
Should the Fixes tag cite af9feb0b85f9 ("arm64: dts: rockchip: Adjust the
HDMI DDC IO driver strength for rk3588") instead?

At b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box based on
RK3588 SoC"), hdmim0_tx0_scl used pcfg_pull_none without Schmitt trigger
or drive-strength 5.  Citing that commit can trigger invalid backports to
stable trees where pcfg_pull_none_drv_level_5_smt does not exist.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dw-hdmi-qp=
-bridge_attach-v5-0-7cd2428bc15c@gmail.com?part=3D2
