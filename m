Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968926;
	b=w7z5P8EwDWc5SrmpUvydpTtM4HnPG1Us3pJvQpWxq2fLNbB2wfm9w+56UEJEeGJ2K+gf
	 ufYlGF4FacOh5gLQsBsE4DJCm6SwiWm5vkKhty3cAMHZOW2vYcVb4iGk5/5dsHDrkNU0h
	 K1U3C5lw7NoOIuUPhbPmPHHb7hTzndmSmxkWMShINsEtRLeTIlFuoB9kyZlvUSyFo9BLi
	 UHtG9E0mwLExRXKjkKn0MwAj/31vL2TfxUPG1BYyDsvu9oA+W9HzGY8cYl1f5fHb4dYb+
	 sSWKRMLI8DVOZ3R/Y52B4l/anMdF2eSBjHetG/0g9kgIexmD7CrR+y2XSxjH9Pqv2KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968926;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=pZq5WuumVbj/TufMqFk5Nx6b7sqnvzvyiphQ+ZrHxPI=;
	b=OMGgLyw6ZkA7x7TkBi2U1p4U5F+Kd9rVOsVd4OZ47VuhG+sPzJPy+7l52rE3gGEiK9/D
	 GZrA6lJNof7rGCWCGWbqvstf2WBxIII5EylVGQsUQK30HFkRRo1uDV3klqxRgXdaVynbz
	 S87mJe0QMYhybFcUZ6e2wT5PkQLUGCac/kt5jk7Zcwmzh4lvT8L6kaKFSDccNTwjVdosy
	 6WNTCkmZsVLYPgGkBKKF4dmHN95tkuOyzFtvYnH7EARWAi93EQPfMFGh/FLDMQemeNIJ8
	 j3rKHm0M0BJyvqbou0LOy6GvkVzvCfu+yh8J80es/aul7pnMHxASGgmxMJ88AluCskg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=ydKQmlm3;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C8C606A330;
	Sun, 29 Nov 2026 16:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C8C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=ydKQmlm3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=pZq5WuumVbj/TufMqFk5Nx6b7sqnvzvyiphQ+ZrHxPI=; b=ydKQmlm3VEQ2kmQ0kIpn/Donaf
	fxy6Wt+frKGS7ZhOUAAIuXhR45qfs9uLg/dljacTxgKdVNbEIBfNwvfAFoN7Sc3x4qPfCc1HVOO8+
	Dv59DBf8ml/Gf+Uei8bc/1HjvHnBNvmwJg8L6p/21W69IPZiqh9N+hUXhpPGimwtFhi+wkMEzaIUn
	n15OLUVKjAnPovFliCeVHgYWteSiFGfrpiHSPaR+CeP6oCb1BIJCFDkTgGkSbKa0EnGfAHsUjgMXF
	h8V8hrnR90JyZzMureFhVU9CR1ANTyKme4C8Y/2mPRsKkR0wiUlxIXk/1TUrYShh3RUpl2Ptc9ixT
	O615VqCw==;
From: Heiko Stuebner <heiko@sntech.de>
To: linux-rockchip@lists.infradead.org, Abduwaris Nurmemet <daabu@qq.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH 2/3] pinctrl: rockchip: program RK3308 I/O domains before SDIO
 probes
Date: Sun, 29 Nov 2026 17:15:18 +0100
Message-ID: <sPFZ6cJGQt2ZffCsNlaHTw@sntech.de>
In-Reply-To: <tencent_17B4819AEC459370F0ED840B6B3CA378D206@qq.com>
References:
 <20261129071403.4890-1-daabu@qq.com>
 <tencent_17B4819AEC459370F0ED840B6B3CA378D206@qq.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Sonntag, 29. November 2026, 08:14:02 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Abduwaris Nurmemet:
> The RK3308 SDIO controller is only reliable at 50 MHz when the I/O
> domain feeding its pins is switched to 1.8V.  The generic io-domain
> driver probes after the MMC controllers, which is too late: the SDIO
> card is already being enumerated, so the bus either fails with
> -84 or stays at a very low clock.
>=20
> Program the domain selection from the pinctrl driver instead, which
> probes before the MMC host.  Boards opt in with an io-1v8-domains
> bitmask property on the pinctrl node, where each set bit marks an I/O
> domain that runs at 1.8V.
>=20
> This follows the approach used for the Rock Pi-S by Brent Roman.
>=20
> Signed-off-by: Abduwaris Nurmemet <daabu@qq.com>


v2 [0] sent 2 hours later, dropped this patch


[0] https://lore.kernel.org/linux-rockchip/tencent_8CBF26AEE0A30976D669C6FF=
243C03645907@qq.com/



