Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193554;
	b=z/qeXtiH8JOwtNPyuKWJBdMl5V0v/pMjuK05rz3fcWcBsCcfxGMxL4zqRZ/tNaxwqfHO
	 2Ai6wXk022QHGaN9IhabIHmT7+RXNBhRVyooKa9OSRuwatT9IjeF/NJkP6Fy/Gf6zvT1A
	 QIPtroLigSIr4ot2/IJO38tabVrFuyVJR9kKMkIMzasWXV9VL1Gs84tpYWjF+19QsAy/4
	 YYmVgmxc+yFglYqiHl9Ke2MMJA7tDcs2mFDqGjCw4fNHS9eXhcdLKuolnFsb9hhdkpvSp
	 evoz7Pvy0w+UWgvgzoRAwXG2Vs3jJvJT4xjul6iHmRT7OluFAsf/OGeXkj9YCXhqh6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kIMvCC9nkrtakLMxu0AyjRW3mEKx1lo6HHdA79er8/4=;
	b=5FgsHkmtTecAWSk/KwEQKb7zFVEhK7SBQEnxfFiXGRn07P4cnrryUCEazGeLSlPV3UUg
	 lyM7yAvUOpDCGagdFs3I4z+ypCR5gvkZPO5v9fcVw5GG0JWRRNNDWIjZ9BsZ1//YYEDW2
	 QZWxFX2r3mvRMNCq8tg/PZ250KZmCPEvJI1Vwk40ZqIrDBu1JSP5+WsnLrA4DV8leGOce
	 uiuRcPLYcjWHLuNmni3iIGc+tZ8CJfpIph7yXpYzf6H4HunJrMma9618X1hLR+QuhoRK+
	 jcZ8sh3zKs/a+mFR17JSyVRfN/Eu4bhUWoj86O9Ps7Su27yroeXF9K/ICz4WLwICW0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyCAohrz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AE1606A31D;
	Sun, 13 Dec 2026 20:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyCAohrz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 771711F00936;
	Sun, 13 Dec 2026 20:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193554;
	bh=kIMvCC9nkrtakLMxu0AyjRW3mEKx1lo6HHdA79er8/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fyCAohrz9cW+vIjzaLHRn48N2T0eupm4NZHbGO43qgMyBJ7WVyHe1Wf1fAh0D7z89
	 07Bc1Y4Ea8rfu3nx/jQJqSyFcFG3PR+wk3LkBV9MGxh9ixGM3MxQPlPWHaEYvXSznC
	 bFFS8tCnKZS/8x3TNkZQHCftefMP404NBdboBl3NgiQ2SeTuDgqlJ8cG4phdt5C880
	 JbavmVvBxduwOfDUoSmPXw7Q2sxIWxvclNAY227YpsGrPEyNKfOxkqjxtVnmFo4rvU
	 DsAs1qb3ryAuJkbMMaNj8YrNGu2+plcwsdN3qj+dptMhBqZm0tNropvyCIdczLMJrp
	 9KlGBLQNez1VA==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-next@vger.kernel.org
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Sun, 13 Dec 2026 15:25:51 -0500
Message-ID: <20261213202551.3974476-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213173918.1574091-1-sashal@kernel.org>
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com> <20261213173918.1574091-1-sashal@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 13, 2026 at 12:39:17PM -0500, Sasha Levin wrote:
> 88af039582e5 ("Merge branch 'devel' into for-next") resolves the
> conflict between this and 42d8300b7057 ("pinctrl: sunxi: allow a
> per-controller IRQ register base") in sunxi_irq_base_reg() like this:

One more thing in that merge: allwinner,sun55i-a523-pinctrl.yaml still
has the conflict markers in it. Under input-debounce:

	    $ref: /schemas/types.yaml#/definitions/uint32-array
	<<<<<<< HEAD
	    minItems: 2
	    maxItems: 10
	=======
	    minItems: 1
	    maxItems: 11
	>>>>>>> devel

and in the a523/a733 block under allOf:

	        interrupts:
	<<<<<<< HEAD
	          minItems: 10
	          maxItems: 10
	=======
	          minItems: 11
	          maxItems: 11
	        input-debounce:
	          minItems: 2
	>>>>>>> devel

The file no longer parses, which is the dt_binding_check error in the
kernel test robot report on for-next [1]. It is not a false positive.

The merge made "interrupts" at the top of the file 1 to 10, so I'd
expect the same for input-debounce:

	    minItems: 1
	    maxItems: 10

and for the second one:

	        interrupts:
	          minItems: 10
	          maxItems: 10
	        input-debounce:
	          minItems: 2

With those two the file parses again and is the devel version plus the
three 11 -> 10 changes from f66cf5452334 ("dt-bindings: pinctrl:
sun55i-a523: one interrupt per implemented bank"). I don't have dtschema
here, so I have not run dt_binding_check on it.

[1] https://lore.kernel.org/all/20261213010400.SwAflD9U-lkp@intel.com/

-- 
Thanks,
Sasha
