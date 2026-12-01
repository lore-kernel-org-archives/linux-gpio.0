Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145770;
	b=13O7QhIOrkYmnpZVhTANo6RGHZJmXvzZgU3gTkpDZ9NFyydId96pM909YgA8yVvGXuKl
	 qYXLuojS8fTEeR/liq3A2AQylKUUFRkIQmdgWonBUhmXM1n5eO8LSeHGu58xHY5+g8cV8
	 wY4Yl+8P+j2NxlhMNMvBdL+oQ0djR3ZdmA6IjFm6BsWxlUotB5c7yN1F6ByrjBf0YycDW
	 kR5koDtwxSf9E0PDDXL6q5d6iWBnzZTfxhdf63DnM3Cmhfq2/CmCPGt15mGltBlLeQWGA
	 /u4w7Ze2Na0HZ5+r9RuROggFWDEGBGdJ1DBIPwMrprR3FBfAzo5DUSqi3vKQA37WoxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145770;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=SwRrURFbg6ShOGuw/11ApmzpFBCtRJ4gFf7ZhQlm/sU=;
	b=SXqR4S6198uIhh3lNdk5XBN1fZHUmHj9O3YDsoe4N3pQYQMAOk9nLuPyVYxxlEKD3Sue
	 IrfHMA+EMiw8bS7w1IIpb66eAqd/rSbvUq6Wn9b5UjUaywG04cbzq0nSpvkX8QdBKYuef
	 o6Yy1MOZtQlVPJWBlhBixMrC9rTm7vrkwQlinY4qoXmyYISYk6zGL8YmPDdHDIn+wPZ8k
	 lrv9EBNSBZgotyauq7tGXjar38dVU5yxFTDjTHI/of6Kwe5u1iR4wtUk0db5YlPf5GRB+
	 h17FDpRLVNWCP6gTn+WKZP9xXoLDHGwimNDilMaNk6AShLTuFaJxd2VLrNdKP2CZ2Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc6LksPv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE93606A31A;
	Tue,  1 Dec 2026 17:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc6LksPv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF23C1F000C1;
	Tue,  1 Dec 2026 17:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145770;
	bh=SwRrURFbg6ShOGuw/11ApmzpFBCtRJ4gFf7ZhQlm/sU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=gc6LksPvbU44cg2Gpto4VSqwGhD7bVMIJTDOExfXloaNGTh89hhRTUAAUMrYNx+Yh
	 SyfWkMj0lWG5jNTHikLexWZzwJYRAyXgFUM5g3604DC6gNwGMBX89mr316O1lLoGKG
	 4Yfn4TSeMX2tNasrWUkx0MvjpYJ0f7eSWGlIVjkhSQ6jckDP/cE7kcjc7Dk0jub2Pz
	 bLyPHllSFjiIIW1eA0yV+hMvmZtYbFHSuRjeKeLT49e8DA8EB1oNENdSNrdkeQtwh7
	 T2J5qF+bR9GMggfURDnrvQrqciPJVH+7U+XW8RtCPvJRnqS4z9VSdejXO/0uD14gVX
	 gzFNw4bQIHd7w==
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: mediatek: Add MT8163
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@kernel.org>, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
In-Reply-To: <20261117-mt8163-pinctrl-v1-1-2cfd12206b17@protonmail.ch>
References: <20261117-mt8163-pinctrl-v1-0-2cfd12206b17@protonmail.ch>
 <20261117-mt8163-pinctrl-v1-1-2cfd12206b17@protonmail.ch>
Date: Tue, 01 Dec 2026 11:22:41 -0600
Message-Id: <179614576191.1559807.14546482375333656753.b4-review@b4>
X-Mailer: b4 0.17-dev

On Tue, 17 Nov 2026 21:00:41 +0000, Ben Grisdale <bengris32@protonmail.ch> wrote:
> Add device tree bindings for the pin controller on the MediaTek
> MT8163 SoC, along with a header defining the pinmux values.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

-- 
Rob Herring (Arm) <robh@kernel.org>
