Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756494;
	b=LcldSIChbqLGZ8XrVthvOzJmD+KsqDUiZ3mYeNMWAp+N71gHyh4ddZW3VgqHOqeoHiqx
	 mfvQhZOhTU5I6Wb4pAQAVC05NcwuGYOSUOkBMS7LfD65yaFtMhu/9GnMuLIruyndN3YX/
	 3hrE+qfDGvSGraDBiVSbPTXsy6FSogdmI/r1eraOQ4IKiFDskX68tZPdBaAKr2FuY5MoP
	 W6z4ytITJ3L436g3aJBeCrMKVLvgLIiHVfEknyiGt6UOInWsipQn3b0r9Out2P3LSOu5L
	 qQb/EN7CYf8bp6yrmmS4ylggxqe4JQV3CHMo4cmXzhRXJRPYPQNO5Z7iHnl/gdse3cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756494;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zTpPTpT1O6OXLcH+PosczbKWNPKwX13VabWNRXILFjo=;
	b=nUNefmPC+xqMaLqd1pSwbPdWb039jAnVcNYtSRavsJ7MgNqSvM0fnK9bcmYFVMiXSKeQ
	 IgemQHcMYuBAY6bEiZb5hfrRoRUk+PrT1wqxeS4Lzme9McQJ6UvZKDDZQjvPAsuDo1bbC
	 HL6ThswhzpKkSBTGL8cK1xqDRYai+H/bGaE66so5AC12WtxPzjpGtm8u5vaXvSe1ncU4n
	 6WDaaCA/xt9LkGGj2cQlVx9FNAZ/ZKuhq6ouE0ZmsVyrA/jzd+Dx3aYNCGr8aJ/zAufe6
	 RDBJN6IypX/6OFwv00KomSQbaUB1uuE8E5KPiEzKFwowcko5pQLaOEpwa2Cw7xuLC/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjPm0HgL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193E8606A32D;
	Tue,  8 Dec 2026 19:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjPm0HgL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B25DD1F00A04;
	Tue,  8 Dec 2026 19:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756494;
	bh=zTpPTpT1O6OXLcH+PosczbKWNPKwX13VabWNRXILFjo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hjPm0HgLNiWXSaQmMgL5kE/hiwASKTTvCtENRA0Tew66uKA69cmCsSk1oCkAB9FrC
	 WwGVtgT6HqHJ/HIiB2JaZx8zjm26P28fPhY9k/YvtEGVF9tbTG5OHrRXkifW2KBcYW
	 4fifoimgb6UJO0G8ATsVsb4ygHXpz6OjEOKhUpCrrjypyffSJVc4G7XgBmGbmldMgW
	 San24BdRI+QFYANnPFfSc7OF9scif/nNzLWF0afr7SxP0K7dsV9htv76K8z0CSAlJH
	 aUX0LlTYNUmKLtZK432IuR/Ij02OIHZ4wNgn8ueVRdO+4VoNTrRXLmcxC0a/CvRD1K
	 QxTeZg+8TjSvg==
Date: Tue, 8 Dec 2026 13:01:31 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	Andy Teng <andy.teng@mediatek.com>,
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	Sean Wang <sean.wang@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 3/4] dt-bindings: pinctrl: mediatek,mt6779-pinctrl: Add
 EINT registers
Message-ID: <179675649156.1885547.818985435378787519.robh@kernel.org>
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
 <20261202-mt6797-pinctrl-improvements-v1-3-86e87235fcb8@protonmail.ch>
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
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-3-86e87235fcb8@protonmail.ch>


On Wed, 02 Dec 2026 16:47:01 +0000, Ben Grisdale wrote:
> The MT6797 pin controller has an external interrupt controller (EINT),
> like the other SoCs covered by this binding. Allow its register range to
> be described as an optional sixth reg entry.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  .../devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml          | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

