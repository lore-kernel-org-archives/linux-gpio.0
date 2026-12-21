Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845849;
	b=QfbwswIXxp2nShNRcrRBaKnl6+RXdjk2BryMiDlEx2sn1TBrohhV3+oezMMRWWrw3t9l
	 UjKJ9kcq53os+eOct74JMsgnn3+k0wt1X0PaiRYivbKQvW4CK885YzWrT0sJZgjpkrbOi
	 EvrAWx5a8DHPkGljcFst0r2+OIkSJaUprR4ZQehJb10eIiCuFBT8hepEWm0ScMK3irKaB
	 rbcZUqeU7Q+0BJPLiUASyv8IXXmlDezDulgXddJY16Q+nkVibo+ywMdvbzhPu+pMUDOEh
	 MQEAZoqsTg0dbqa/S0CYzkBzTUflJHhP6lYdJvvuEQjQOlsF+3o8xBsIAqX8YMrlIfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845849;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xgk//Ip4sQuZqjsARaZM03ahvjsN0v91WcG0i+ezT3c=;
	b=DiHaVtZ2NOuDmGEnLCpUVARK4XdDqTu3t/1Zaj5Ayz8SnKLgaNSDVFdPpx3WT/MSEOD/
	 72HVK0eoGiVf52ZrCFW3ALabcaOJa3PFL7KS0AVfJFRwZytEmrrvvbIngNXrXCJmu4O5+
	 wmci60dntsaSTJa3MUBB8DG5xL9rWaJuVT/MVZm4CPvpqAqBWj9Qrp6RiwWMdMbDaFO/n
	 ig3RbERlLFvgjqfBS7EpQwIBO//mpRyWL3TPfcPzIArCSIVNQqdbbsmQPy/HvbyaxOANV
	 FNnHPlD/X++bALGJjSHvxYSbRztyG8E784K++1LIgygoSLKpksI3Z/u/sJ3Xv+QaKnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4M8x9M7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35422606A692;
	Mon, 21 Dec 2026 09:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4M8x9M7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FA491F000DA;
	Mon, 21 Dec 2026 09:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845848;
	bh=xgk//Ip4sQuZqjsARaZM03ahvjsN0v91WcG0i+ezT3c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i4M8x9M78hd6u/XnFKSPaT3yR8CTUiXhP1tN7ERFpsf84t/KVnJujadNlm5qzXK62
	 Ls4oByWi9Pb8fD2R/Tg5amR4WTZb7CW4MQLV3Xz2gNlZxzm+G8D77IqPkE2Qn1t7eg
	 6bQWJAJM7txf7Z4NlHDcGMCL3G7DTpDrzTNyv8FJoDZnDLc2zPWttvyZJxHU0pyPs0
	 7zU45DdjIJe3fGyyRo79ZZcTVLxa3JkK7adg4qvcwvlZ+2II9Xh7Ad0Jv9IFYHUCbg
	 24aTceR5dmSf8CRJANY2rM4P+8k1tS+JJ+nuhe1cZgcLv4wSxxI70tPcq0Nt5DAFF4
	 vAMGQl3ROVy8w==
Date: Mon, 21 Dec 2026 10:37:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Francesco Dolcini <francesco@dolcini.it>, linux-gpio@vger.kernel.org, 
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, Michael Walle <mwalle@kernel.org>
Subject: Re: [PATCH v2 2/5] dt-bindings: gpio: Split fcs,fxl6408 from
 trivial-gpio and add diodes,pi4ioe5v6408
Message-ID: <20261221-maize-dragonfly-of-potency-fa0ef4@quoll>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
 <20261214170603.121255-3-gianfranco.mariotti94@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214170603.121255-3-gianfranco.mariotti94@gmail.com>


On Mon, 14 Dec 2026 18:06:00 +0100, Gianfranco Mariotti wrote:
> The Fairchild FXL6408 and its pin- and register-compatible second source
> Diodes Incorporated PI4IOE5V6408 provide an active-low hardware reset
> input, dual power rails (I2C bus and GPIO port bank), and an open-drain
> interrupt output.
> 
> Move fcs,fxl6408 out of trivial-gpio.yaml back into a dedicated schema
> to document reset-gpios, power supplies, and interrupt controller
> properties, and add the diodes,pi4ioe5v6408 compatible with fallback to
> fcs,fxl6408.
> 
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
> Changes in v2:
> - Drop redundant "#interrupt-cells" dependency enforced by core schema.
> - Pick "^.+-hog(-[0-9]+)?$" for hog patternProperties to match
>   dtschema's schemas/gpio/gpio-hog.yaml ("-hog(-[0-9]+)?$").
> 
>  .../devicetree/bindings/gpio/fcs,fxl6408.yaml | 96 +++++++++++++++++++
>  .../bindings/gpio/trivial-gpio.yaml           |  1 -
>  2 files changed, 96 insertions(+), 1 deletion(-)
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




