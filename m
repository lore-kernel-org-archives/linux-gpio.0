Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428656;
	b=4LV7GTPtq9LZ2k6f85ThIQmnhAX0sXdLuSpzGODOnT9OiX1fblyZU3CWqdBVXSNb0olD
	 gfgUugAQI0D9sCAtcg+6I+ab2r7uEh6oeLrxSkyZamQ/q9T8HeENS/bJtqqtEqlmJ60XF
	 9ogMdPRkPHi5tqEGKAoJ2PhZytlLYYNLMkMBdl9lqGjebN1+OgbHm3G/uUeXqHiAzW5AP
	 /t0wrwPU3BQFsLePS4ExnD4+8DZXGWiA/TIxkgRy/uoHNUz2iIddbkz/WwcGeJG2HxCd6
	 YIDkVEqi7kuqEv+gPOmVZSFh7gjpy7PK4LE0kScorm8jy9GGF6Dw4qD1O4m8I4ahBfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428656;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kzAT8Lw2+qNrfuuSEc6ycNunZp013bL39wL5VDo38qg=;
	b=jqB20OZhnyuTKuC8THUECWHD04ZvyruA16WKk55rHQ3GTrqVAD2t9LoLAcFxekveFdYQ
	 p3HNmB94t1TM2U16vMTUYJDoWEOFEqCuGNKfXJFXBk0J8C15tZsxYUY78A81JoIKg4xcI
	 NKpT/7Vbe2eIyd3wqtHILoMtuFDDETCAUa/Wt0cdJ/ur6DmZbExcZpGIP01mM5iOtaTUD
	 IMoXhnHLvOQcfR4Cm+x/w8x9+VoAoNtM0xHMB+mWIpDAQekfPxT59LI2Ekmp6uOUhuckz
	 VeiFvoNv/+Dzs+uch8ezAAKScYlT7TMLDuQ05N9aE4o/9O4WxDd61LGvxPKDeBudG3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cqnLrr/e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06905606A324;
	Wed, 16 Dec 2026 13:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqnLrr/e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25DF21F01567;
	Wed, 16 Dec 2026 13:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428655;
	bh=kzAT8Lw2+qNrfuuSEc6ycNunZp013bL39wL5VDo38qg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cqnLrr/eZXKn+AqN4UrT+3Z+9j7nDP/Mk+Av7Lj9sB/Qk7n1bK2ypPyZ3jCs090fF
	 KfvRK9B2tXkpYRcBKCAYlLV/31+if2mf7vqr0h9X98epZjZYUmKXaa1cjM5iDyOyHC
	 GwgTjC2qxxoA8VULTrx7syJ/Pcg4AR6Whbs09+7mu7gFmA/uo0nAFqQwkDPtKnf1uy
	 70tLL2Z34bcBqgCICfXSeu0l2ASvXLoz93L8R1Mbedi1vCCh+9bhGdQdZYBEncpYJi
	 33jDX8DseV6ngqlIrGWCrfIQY9peIVk9bJjPsMFIU/OjoTM1P0xltlQd9GRogikkfA
	 WzTZ+enn34PkA==
Date: Wed, 16 Dec 2026 21:23:47 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>
Subject: Re: [PATCH v3 0/4] pinctrl: berlin: add Synaptics SL2610 support
Message-ID: <ayKQ4_BYzHVHcYsF@xhacker>
References: <20261214151840.16672-1-jszhang@kernel.org>
 <CAD++jLknPjSHuXF4k9kL3pewe1OGCT+DqzuY54j_a+-gR4+P-w@mail.gmail.com>
 <ayE5H-CRIfVhO5EL@xhacker>
 <CAD++jLkiXifE6hu+CBZPY09YazVJaJ7fnJxWB9jp3z4jJxSr=Q@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jLkiXifE6hu+CBZPY09YazVJaJ7fnJxWB9jp3z4jJxSr=Q@mail.gmail.com>

On Wed, Dec 16, 2026 at 10:08:26AM +0100, Linus Walleij wrote:
> Hi Jisheng,
> 
> On Tue, Dec 15, 2026 at 2:17 PM Jisheng Zhang <jszhang@kernel.org> wrote:
> 
> > Ref:
> > [1] https://lore.kernel.org/linux-arm-kernel/20261204140732.31223-6-jszhang@kernel.org/
> 
> Thanks I see now.
> 
> > > 2. Can you show me an example of a device tree using this
> > > pin control stuff?
> >
> > Here are they.
> >
> >     syscon@e5025000 {
> >         compatible = "syna,sl2610-mcu-syscon", "syscon";
> >         reg = <0xe5025000 0x1000>;
> >         #clock-cells = <1>;
> >         #reset-cells = <1>;
> >         clocks = <&osc>;
> >
> >         i2c0-pmux {
> >             function = "tw0";
> >             groups = "SM_GPIO12", "SM_GPIO13";
> >         };
> >     };
> >
> >     syscon@f7e10000 {
> >         compatible = "syna,sl2610-soc-syscon", "syscon";
> >         reg = <0xf7e10000 0x10000>;
> >         #clock-cells = <1>;
> >         #reset-cells = <1>;
> >         clocks = <&osc>;
> >
> >         i2c2-pmux {
> >             function = "tw2";
> >             groups = "GPIO23", "GPIO24";
> >             bias-pull-up;
> >         };
> 
> I see this is part of the bindings in [1].
> 
> Since this structure depends on the bindings I need the DT maintainers
> to ACK that binding before I can merge the pin control driver.
> 

Due to MFD_CELL_NAME() usage, the pin control driver doesn't rely on 
any dt-binding ABI, even the compatible string isn't relied on at all.
The pinctrl driver probes via. the exported MFD_CELL_NAME.

Anyway, I would add DT maintainers to V4 to see whether
we still have chance to let the pinctrl drivers in 7.4-rc1.

Thanks
