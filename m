Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912916;
	b=ULnWCWpC7/86kq1syzmZxW+yYRIxv7K+26JGoJBb6oI2mdP5m4BZpcvipiCH6U4bEwLY
	 d/GA+xJQdzjoWZ6ha+v4S5AreDU3xznRbzNWYy6BzzmEvDokkE3dXgeqQxUVtHphZFkKF
	 +6a6NhALDEnkB0WJvFE8RVVIp1Qr292s5EtTM4+sKwYoYR3pOCCMngC53fGL1lgj03CIc
	 k5kHE5Sx/4Jo6Qq0czxCcM0k/uV4VE76BKza88R9djEXZStWQKFp3ReXyxYfa+sYyOICb
	 T/z195n+ftB+v0+9Wzt5I9q3BSr6adnWV1SiJO4o/31vvrnrUkPhJyoejJ+RqlnxwQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912916;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=tJN/htR5sHcEkkb8nvywciemi7D79IuyQh3JKIMOZ4o=;
	b=pWzShr01a1+UGBbIQzg16wteXK+ztlVmLq5UMJTcaNCp13QOCyDjx5Y8Fu+/lEfsuFCv
	 /3WofcT0W25x9zC795NtCMuZLWSrzxAR7mttws90TCXltskZ+E7Kmbm4RgmXCh/PafOZ+
	 nFIyEIRLndUApsIWsx/rvFIV1IXtNA0rNoDE8vB2oV4aj3fojFuasCKrUEuOK4e5KZKp6
	 aa3fovTGYcyvQALwWoAorMbQ7m0VJQnhKM9ENHqPF73M4SNA4vPMaVgalQ7PuGMW+ypc/
	 2TLAEykyA3k0JG1r38dZs/Ng7tMxV8uP6jFyDSkujXpZLQPAMCsP+md/WZW2tAdMnaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OtEo6WaB;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B95606A682;
	Thu, 10 Dec 2026 14:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B95606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OtEo6WaB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=tJ
	N/htR5sHcEkkb8nvywciemi7D79IuyQh3JKIMOZ4o=; b=OtEo6WaB2Gr8nR9VId
	qZExb6GfP7FGcThKNe5dveZpVxXgwGyE/wWCHPJ9D8ZCGfYoNNoa5LFETBspf39w
	zajV2P6t0xXCSwx2ybv4zOxf4bDqEDY2+fx5ZuoPH1umJQvHlIBlcHurgYqAPcqF
	yixQd/ouQwJqCOvrnCPk70/dI=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3V3HYthpr18b5Nw--.19848S2;
	Thu, 10 Dec 2026 22:27:37 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Andre Przywara <andre.przywara@arm.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] pinctrl: sunxi: request the per-bank supply optionally
Date: Thu, 10 Dec 2026 22:26:57 +0800
Message-ID: <20261210142657.1084409-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fe139625-2482-49d4-870a-71ae80ad491d@arm.com>
References: <fe139625-2482-49d4-870a-71ae80ad491d@arm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3V3HYthpr18b5Nw--.19848S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJFy5Kr45GrW3trWrCw1kuFg_yoW5tFykpF
	ZIgrnakr1kAFWxJanYkw43ta4ruwn7JFW8AryFgrW5Cr45WF1xGr4DKr15uF97Gw1kJw1j
	yrW5Wa4fJFs0v3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRwmRUUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hlFeWsattlAhwAA3S

Hi Andre,

thanks for the review, and no worries about the delay.

On Thu, Dec 10, 2026 at 02:54:47PM +0100, Andre Przywara wrote:
> And this in intended: every pin group should have its supply specified. 
> Missing this was apparently not too critical in previous SoCs, but in 
> newer SoC we hit issues with the voltage withstand mode being programmed 
> incorrectly, leading to broken functionality. For instance on A523 
> boards having the supply for PortC or not makes the difference between 
> the eMMC working or not, same with some board's Ethernet.
>
> So I don't think it's a good idea to just drop the warning: yes, we get 
> warnings, but this gives an incentive to people to provide the right 
> supply regulator.

Agreed, I underweighted that when sending v4.

One clarification: the patch does not change the IO-bias behaviour.  With
regulator_get() and no supply the core hands out a dummy regulator, and
sunxi_pinctrl_set_io_bias_cfg() already bails out when
regulator_get_voltage() returns 0 ("Might be dummy regulator with no
voltage set").  So a missing supply never programmed the voltage
withstand mode; v4 only removed the warning.  On A523 that does hide a
real board bug, which is your point.

> PortL is indeed the only problematic one: since that typically drives 
> the PMIC, and the PMIC provides the voltage, this provides a circular 
> dependency. We have this in the comments of most DTs.

Right.  I tested this on an RG35XX-SP (H700, 7.3.1):

- vcc-pl-supply = <&reg_cldo3> (the PMIC's 3.3V vcc-io rail): the board
  does not boot; it deadlocks exactly as the comments in the H6/A64 DTs
  describe.
- a dummy fixed 3.3V regulator: boots fine, the warning is gone, and
  regulator_summary shows 7022000.pinctrl-vcc-pl as a consumer.

So your dummy-regulator suggestion works on this hardware.  Note that the
H616/H700 R_PIO has no io_bias_cfg_variant at all, so there the supply is
only used to enable the rail, not to program a voltage.

> So if this somewhat unavoidable message bothers you, can't you simply 
> provide a dummy fixed regulator with the right voltage, to silence that 
> message? And document the reason with a comment in the DT? Should we 
> indeed do this for all boards' DTs?

I see two workable options:

1. Drop v4 and add a fixed vcc-pl regulator to the H616/H700 DTs (SoC
   dtsi or per board), as you suggest.  This keeps the warning everywhere
   else, at the cost of a dummy regulator in DT.
2. Keep the driver change, but only use the optional lookup for
   controllers without io_bias_cfg_variant (H616/H700 R_PIO), and keep
   regulator_get() for the rest, so A523/A64 etc. keep the warning.  This
   needs no DT changes and cannot deadlock.

I am fine with either; which would you and Linus prefer?

> P.S. I just test-booted my OrangePi Zero3 with vcc-pl-supply pointing to 
> ALDO1, and it worked without complaints, actually, though I don't 
> understand why. Have you tried supplying a vcc-pl-supply from the PMIC? 
> Does it really fail probing both the pinctrl and PMIC then, effectively 
> breaking the system?

Our June attempt on RG35XX used ALDO1 (also a PMIC rail) and failed with
pinctrl "Error applying setting" followed by MMC probe failures.  That
ALDO1 node is marked "1.8v - unused" and has no voltage constraints, so
part of that may have been the missing constraints, but ALDO1 is also
behind the same PMIC/I2C dependency.  Your Zero3 result suggests the
ordering can work there; on H700 the CLDO3 test above deadlocks.

Thanks,
Yang

