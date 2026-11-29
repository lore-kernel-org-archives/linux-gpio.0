Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968919;
	b=TI+JBj+Snsig0V/I+2nihuDkVehSY2sn6dv338P1Sjcxq1+vaLSxhGlZzDOu6Z0B4y7f
	 WwVjx66unj0UmCO5HJVIPemTO2zPcbdCy7R2PNdSfoiwU1VFxhyuRBGd6Up9WuNzA/1Iw
	 18RFhy3pJfzBBXPV093JtwYWzWeSU0t4QXXfy6x0C39d1LeoceP1ix+H0hneI9EgM/bEf
	 a/DfCB9U6KPhuQrZuVNSyGCxggytw3CJl6Neh3dLyFj2u7l4mKIFF9C51ldmmu05OYnvp
	 cur5Aauuv7Jp6kTzFNBBa3VVMTbtg0ugrOJ1YOu8/jVqePVvyptWq8hLOOox2dsAuUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968919;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=rmGw+PzhsoKYlTnIKlMqyzV+aLvcqkb71fMjyb91xqM=;
	b=Eqx6p2xkDKYLZAAEtNCV2fAdaEdXhxX508hsboZct9EgAUDOX8LbhIVUO7gA5T93yBwW
	 Uznnf0Qb7Suj+AYKwSKPm36oBwzdF8H5jkeWU4Vhy/P37q0ZnZxXXU2hUYeUypohn+bVp
	 2UpDQCvHRcXtDm6vt625ZGIQWvPJUlfpdRtwiBCC7+3DdzYNInR/0qsSFVYqVLUeptG2q
	 6sIxzOePF4O2l8xLl3N6hFCDF3atkoeDVJStzclOWdKADHudnzzk2W0Dp7p/GeEqsxx6h
	 sR7AsuYbuNbGwTqJvkTbQsvBsZ+R1Fi1yrHR9vElERjoLw9dgibUrfo0gdzGiwqPF9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="tbZ/lw8F";
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F38E606A325;
	Sun, 29 Nov 2026 16:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F38E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=tbZ/lw8F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=rmGw+PzhsoKYlTnIKlMqyzV+aLvcqkb71fMjyb91xqM=; b=tbZ/lw8F+WO4X7La4YOcjLTMzp
	t839W1CT4dyUEraNxmQLvlkaGSBAS/1H5eiqigtFNYcB5uFyPDD/MXqvGN4Nh07GGx37qEQz8gijT
	DPxHfBmiazRL8g+YIAX36wIqfiRubfMVhA1WcvskH5JkmNBMMFaU1g8JIMQ45h3C6l+3xFANNrHw6
	5ysoMtGP8UBb4Yjxm05q7vKEJ6FxQ2qS1BmpnorXe8ylCZmclo2g1ftn4aTeDHWReEJkzDLMRWSME
	WlKC7toBMOqom+92UZkbxP8bgBmvv2fkMHedQP18MjSaVNDu8F6gxP5vI/2sUN9Ugnp7owuByI4CA
	bcINKzdw==;
From: Heiko Stuebner <heiko@sntech.de>
To: linux-rockchip@lists.infradead.org, Abduwaris Nurmemet <daabu@qq.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH 1/3] dt-bindings: pinctrl: rockchip: document io-1v8-domains
Date: Sun, 29 Nov 2026 17:14:54 +0100
Message-ID: <xpo2DErXRhaLkAFzEYdQWg@sntech.de>
In-Reply-To: <tencent_9AD984A6BE60BE89025645C689A413032507@qq.com>
References:
 <20261129071403.4890-1-daabu@qq.com>
 <tencent_9AD984A6BE60BE89025645C689A413032507@qq.com>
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

Am Sonntag, 29. November 2026, 08:14:01 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Abduwaris Nurmemet:
> Add the io-1v8-domains bitmask property.  It tells the pinctrl driver
> which I/O domains are supplied with 1.8V instead of 3.3V.
>=20
> Signed-off-by: Abduwaris Nurmemet <daabu@qq.com>

v2 [0] sent 2 hours later, dropped this patch


[0] https://lore.kernel.org/linux-rockchip/tencent_8CBF26AEE0A30976D669C6FF=
243C03645907@qq.com/



