Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244287;
	b=MR/XZHJrkS3V7Xo8JyhytzieGIwQqAn5XjgCcS1G2Atf+NsEvy8uif2zc5sc7f+eOXf0
	 DVt7lyaoAQudr5dAb9RMNfRPMTuQoASce7HYGWNjz5zcq50PmdNCt+0W8fLqqtJY7nLFi
	 anz1SzonS6yKF3dJhMS8+rfMdhQyFo1URqqxdMM3QKmhzNMFHyn7aoqwgNdBVeaG3kuda
	 0ncyvoYpCFkOYRsnNWPjYEcCLHEgKL2rHqmiTATZ/Efxj2aaes5OJsv5PRUFLDKv9SPvK
	 zGz1xFVH5vmi4RQoBf9ucHHbkyj89rfX6r228LrAXMJn5FZhoK015txorfqzslcG/Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244287;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=UKY0uVQU95EkvrtwjnDLdAwo/ni3ZbM/aBRQScCI6xI=;
	b=XiKImn1fKycqBHzrZ2uMQRGdh/WAEd5dRjPIkDJ92NfptZXMk3mUZ1zY4w9qJ6peEeFo
	 iOa1vUhDLQBeMk0SjN+zvNKTAUDsZy1nueLmoT73rGsFdmhSit5lxB9Tol04EyMWxh63b
	 M+/yr2wHbs3eLs7cfqpan8UwACGX4Vx+5iK6+x7NjX7jM9iker9NjMSC2nwK0fSJL2lTg
	 RPUen/GWTCkNJ9BePtOvPnmnZ1jybUVadoCrKZW+KWRQhWOnRX2+dhWNqnGsAp5Q6TUES
	 xzN2U9FoZXSv8F32BtwETP+raEAkvPP0KWKA4/2bQfks3rOgb+Dwr2e1Pxv5tF5RmWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=XhbZqMK+;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E733606A31A;
	Sat, 26 Dec 2026 00:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E733606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=XhbZqMK+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=UKY0uVQU95EkvrtwjnDLdAwo/ni3ZbM/aBRQScCI6xI=; b=XhbZqMK+ijssSxi4m6zX0S1Jhj
	8Pm79khVVYzZ6BdNg4b+dsXfcnuex3A5MXlPbwhWR5+Gs1y9F1jEFevbBdpWv0KdLElTPdePFMCI6
	BaUF6YVmylZIsFMTOnd8219dJXMA3Ppk63ElKtHWa3uUOBWSTlp09uHL2Hc7wJsAtVvZ9YTT0X8YI
	IGPY5n2EUUJUSdA814X6CfN6t8OWdSiAkZVbIDb0pLGnZLQQUUGO35BaYd/w6E4qrqj62n3GeXMw0
	vuL8rS1vy6tM05XgYP10bGn9JphROOIPTNNRuQ3ZHil3TyylhMs8LTF5O2S6N2E5CTpSISR2ccKrY
	Yajks9kg==;
From: Heiko Stuebner <heiko@sntech.de>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Alexey Charkov <alchark@gmail.com>, Viktor Oreshkin <imselfish@stek29.rocks>,
 joachim.eastwood@gmail.com
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org,
 Joachim Eastwood <joachim.eastwood@gmail.com>
Subject:
 Re: [PATCH v5 1/3] dt-bindings: pinctrl: rockchip: Add input-schmitt-disable
 property
Date: Sat, 26 Dec 2026 01:18:01 +0100
Message-ID: <l3S1JRg1RF6BPUXXjRsrBg@sntech.de>
In-Reply-To: <20261212-dw-hdmi-qp-bridge_attach-v5-1-7cd2428bc15c@gmail.com>
References:
 <20261212-dw-hdmi-qp-bridge_attach-v5-0-7cd2428bc15c@gmail.com>
 <20261212-dw-hdmi-qp-bridge_attach-v5-1-7cd2428bc15c@gmail.com>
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

Am Samstag, 12. Dezember 2026, 15:24:58 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Joachim Eastwood via B4 Relay:
> From: Joachim Eastwood <joachim.eastwood@gmail.com>
>=20
> Property is already supported by the Rockchip pinctrl driver.
>=20
> Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>


