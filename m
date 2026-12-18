Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562868;
	b=iKowFvfllM7qKWBm31Iif3gP2Xdi1CPdmbwksU2+zD5tLBlkQmkpW3DSsXUSq1UEKPky
	 hqt16ZQzad1Wl6g7NWj987xIiShzbbe/DHFKLCg62jz8YjJEYFm6q6Rp6TE0POcDog36J
	 +Y4kTgK0C8/nGiGbYRbngFrzkXUKQyLGeL8oaF4Wizk2+Yi3fIPpN5PYZV23AsjsplkSQ
	 bq2JG7oLaBObVyayQaGALjR5Yc8zecynRZhxYAPxhAwFgHW8gABhWBxDbwrDwyQ8qZ6pF
	 JuONAk+6rrg251lEwBjZN4x6z7bZknkfyaZJvoUDFA3XyKC/GrLcOF8E4rRso0ocRRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rlmwyzOvHyTuQCGEIw5sR9Q/Vx+CtwA9ADgrHTTP9do=;
	b=oACZgnigSFgpSYM1WpI1sFp2ORa2YrxnsCsSVMQxeg0WTWOkSO9ahlg8jONCWYJGEARQ
	 t/EV6gwrBApau1DBchp4MJLegoqy51TZT+5fnmgIyDJtN6roxdfn2Ddzwz0XuLI/M4hEA
	 WPjKVO7PIY76Y34sgOfXasDbgJKKMbtxfhyoprBWYIDHjjHNGOWYtTdpuPQSUoNWrRRiu
	 rNNTFLcEo+kHT94rb08bQQfHY6uVfK27eDb43c9PjSeYLHZQi/+MkveRlbRR8X6lCV7ox
	 +QI4cJ9bbnyh+n+CCT6/FbKk9tY34WGwf5aVgAD18l6q9/bVI5Lro4RsuzOAwKTaBMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgYvHzET;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B8D606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 03:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgYvHzET
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F20881F000DB;
	Fri, 18 Dec 2026 03:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562868;
	bh=rlmwyzOvHyTuQCGEIw5sR9Q/Vx+CtwA9ADgrHTTP9do=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RgYvHzETE0zCafm0FfU+KDfiEUMoe0uCPzhXY2WTOPbALg7+lofoTZzeYrlDKaEDo
	 Xpq5uEh24wNYyAxzK1UAdp8g+BHngC1lCnnhCLOeEe3Gk9ZI+4syYsVqKw8YzxYnc6
	 gjaYqEqQiiVm3qWuN3MVs64xYvwIYD5EvR0jj0xXyDTy5rvQg5zmTXYBqeyy9Zafyr
	 xaM6y4JdSUfGvkFXwIlxElSUXJH49XR9cSkWq9CwX5rW9+UolZX95pLDzawEijwkww
	 cBeqqKWB9OxZIcQGBGrwhuRRYUXJ3GgpybHgbePOSDtgVRYmsVoFw31AiqHbwcYaaN
	 pOPuBnE5G3qCg==
Message-ID: <sashiko-outbox-276596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] pinctrl: mediatek: mt2701: Fix pull settings of
 some MSDC pins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minase Ray" <nemu1.2500.o.o@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261218-mt7623-sort-pull-tables-v2-3-c82592633af8@gmail.com>
References: <20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com>
 <20261218-mt7623-sort-pull-tables-v2-3-c82592633af8@gmail.com>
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
Date: Fri, 18 Dec 2026 03:01:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: mediatek: mt2701: commit message misidentifies MT7623
  fix commit
--

commit 291016faca0b4d5f39a0ff89fb6ae4a8876c791e
Author: Minase Ray <nemu1.2500.o.o@gmail.com>

pinctrl: mediatek: mt2701: Fix pull settings of some MSDC pins

This commit updates the register offset and bit positions for the pull
settings of MSDC1 and MSDC2 data pins in mt2701_spec_pupd[].

Link: https://cdn.hackaday.io/files/1598986841076032/MT7623N_Public_Datashe=
et_for_Development_Board_v1.1.pdf # MT7623N datasheet, pages 208 and 212

> The MT7623 driver has the same wrong entries and is fixed by the
> previous patch.

[Severity: Low]
Should this refer to an earlier patch rather than the previous patch?

The immediately preceding patch in the series is commit "pinctrl: mediatek:
mt7623: Sort the PUPD, R0 and R1 tables", which only reorders the tables
without changing any entries.  The MT7623 MSDC pull fix is two patches
earlier in commit "pinctrl: mediatek: mt7623: Fix pull settings of some MSDC
pins".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-mt7623-sor=
t-pull-tables-v2-0-c82592633af8@gmail.com?part=3D3
