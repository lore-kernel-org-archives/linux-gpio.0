Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756399;
	b=KZ7B+k5Gk8WIjzrzd1PgS4GK/V/M9N9342nTPchMv32zEdn+xRt+bkod6elWCU7D0Q+s
	 33ccDPNvm5HzVxhsilJMSyv/wtTdWhB+2/lyonAli5c9Plkc5Xh/ZiFpOhZJxFs8I6iTi
	 xQb8xPTZTtSGhCK5krZnlBIVtYxskdAm2TfIINyTBq0F21PKKUJYZwspu6clt128QeP8f
	 zo4OxAf58nB8GYO9eGijFRcqqpdZPjMQs7Xx4+0bjizL1Sas2v74yj4ls9sO7zRCRlD2o
	 XZnrkuXjKXLne0F4LOJjFxe4XnSkfCeLSIyMk75hnQxU7g6IUq7Dul36rEMNcWenEIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756399;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gRZdVmtWDQmjtCxQamoIc1H3uxwFvb654GMiK1JwxCQ=;
	b=2Dn3Rgth7YQp67ARPWM9maWc204sWFtCjD869hcFnJoZ+CfON9JDbUk487869UIkbeOf
	 AtmiREB7g6gAt6OF5US6faHfP4wMIbJVSZI9e+3qMV5BGw/IbqYr0CLs+JnbleAvQDPyt
	 lzKBIG3jkVa6XGN+bPGLlRgwZZnsa7pYG2IDzeEslQ2GV34EwzS7QTW/o6u37HuE+pkgj
	 FhBkqhvtIXOVeuRl4MW8Q2n6/jOPLQIH64m4D3Ytbk6RZqXOnUA50PKP1PaneVpVivhBD
	 CVzN8AXD1iyLipnIXScqZbtQCznto0LWCm+L/hkelm07gv+BYRLBW+RoDuKzEi0EWuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNufq16w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF9E606A31D;
	Tue,  8 Dec 2026 18:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNufq16w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ACE21F0092B;
	Tue,  8 Dec 2026 18:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756398;
	bh=gRZdVmtWDQmjtCxQamoIc1H3uxwFvb654GMiK1JwxCQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cNufq16wD11HEghw4t7X9W5wV2UqAsibibh7I2CJlXOFhLlLAhNMZeSXzI1XbxwHD
	 WOBTQH+R6S6n/enzzGTQO2okLCNLc2btakBSHwuFXcnYPmBvcKDESrxG7tWrPRp4os
	 xAklsNA2kj4A37nIovlBlNSh2e2jCF+KTvKXxKTJ/cmv2fJc0VCvK7qLk3Vh4aZPM6
	 v5DEp6nMIyrabY/RWJ0rP75dvc5fCz/gQhcwtkUK3Qrq5ePAezWc+ZaPxwsnqY/sJ1
	 hZS15ZB7o/KqqoR7abvJimSu9RAyL3Ul0DRRp7k4GKxlgVh/A+vspalcOnMd51Nndt
	 +ecJM9IdI/4wA==
Date: Tue, 8 Dec 2026 12:59:56 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Sean Wang <sean.wang@kernel.org>,
	Andy Teng <andy.teng@mediatek.com>,
	Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: pinctrl: mediatek,mt6779-pinctrl: Fix
 MT6797 drive strengths
Message-ID: <179675639594.1882796.12503321839063163865.robh@kernel.org>
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
 <20261202-mt6797-pinctrl-improvements-v1-1-86e87235fcb8@protonmail.ch>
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
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-1-86e87235fcb8@protonmail.ch>


On Wed, 02 Dec 2026 16:46:59 +0000, Ben Grisdale wrote:
> MT6797 pins support 2/4/6/8mA, 4/8/12/16mA or 2-16mA (in 2mA steps) drive
> strength, depending on the pin. Allow 6, 10 and 14mA.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

