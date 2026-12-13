Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183561;
	b=GKlgr0bdyd5+ygtPHmxUBj3puPrF3Wx7BVZI7yBVpE8nbOhztJY4BY9CG5AApG5RM/DN
	 iQ/UwppttR3JKTVkXdTmygNQmWEfVjLjIKzUhQRvrpYa+fh9riA7lMzmzG5fDsfqXdUux
	 bOjEqnVyD/3+zk1dyrGQ6pfOXhO6TDy2IkZBhtR99LfUNZYpAHI9GBhOsU/dTbIrBTXMb
	 NY+NNxQi7+pUsQvnZObg9yI/HKdBSIRQzkFJSKEUe+pkP3ejhvw2VEwOg860kdyjabsYP
	 pggKDyTGtA0yIy6n0qC16rPsT9VrZApGG7DVcgss4OLILSUCZb8M1MghWsYHRGUOynw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yho7YDFGIcsO4eMbB6nUHN/844PinyvA5WTyIjnNfDU=;
	b=dAwFk3/PjOcOFlAohKu1Wr1MEZnQdVBe+yEGQeiZihjMHN14dVsrUosmyPx+E1ztXyZv
	 g2d5KA5kcQZ5YZ8sRITZpjVGWlSSL+hrvOXN7Mj+nCTVcm1BAEiVaGgmB9b92gZjbsFuP
	 ntLXQCLOteqVn5FS4CkB9wRPAtVGQ3/7h8YTvPnyLCzncBfdha09RRG/HZSwbobICcZ21
	 DQDmdQgsmuDPzNsYkbh5vN49s5w1JJmm05xiyJZfpoMonwxnuXmX020c994CrIXbL1+kS
	 dtoRczDTmYXAKIxUxXpHf7nEgp3S1S96fczhg6/wsaMuQruM7PiGEp2PfZ7EnnYiLzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgQt9hGv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F96606A31D;
	Sun, 13 Dec 2026 17:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgQt9hGv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 195131F00936;
	Sun, 13 Dec 2026 17:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183561;
	bh=Yho7YDFGIcsO4eMbB6nUHN/844PinyvA5WTyIjnNfDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QgQt9hGvuf1ogUiwsJGCRSq973knG53+v56lvKAfbQIZIdi9m7h4v0dJuqpk8pt9d
	 HHFEWUjVvm1ZRazfOkZ7rKpcSeUEr24z+u8vZKxy4FeSbdQ1PbSF/r/12jM2XvCuGo
	 3y5gdlSrz3t0OkSNUnvLOZRP1P7z14SkythUPM2nFhX1mrKToGluOI59QNKrK2/g6U
	 0W18RE5hWuMOCwBgKJHPalCL1ZyIEaFwyOvsxVpdgPsEnGoy7JcjZtAakEXhQi0fyV
	 9k7ml8NNzWRehaJelYmMv51NhtEMlGrZdUYJllHwPghlekNmADREOJgQ1gIQ/nPIzW
	 JtIJDPYTcBPZg==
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
Date: Sun, 13 Dec 2026 12:39:17 -0500
Message-ID: <20261213173918.1574091-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 02:03:45PM +0100, Linus Walleij wrote:
> This v5 version applied for fixes!

88af039582e5 ("Merge branch 'devel' into for-next") resolves the
conflict between this and 42d8300b7057 ("pinctrl: sunxi: allow a
per-controller IRQ register base") in sunxi_irq_base_reg() like this:

	return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
		IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;

That adds IRQ_REGS_OFFSET twice, so on everything but the A733 layout
the IRQ registers end up 0x200 too high. It should be:

	return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
	       hw_bank * IRQ_MEM_SIZE;

R_PIO on the H3, H5 and A64 has a 0x400 mapping at 0x1f02c00, so there
the write that masks the IRQs in the probe lands on the next page.
sun8i-h3-orangepi-pc in qemu with earlycon:

  sun8i-h3-pinctrl 1c20800.pinctrl: initialized sunXi PIO driver
  Unable to handle kernel paging request at virtual address f09ae010 when write
  PC is at sunxi_pinctrl_init_with_flags+0xba8/0xbe4

With the second form it probes both controllers and gets as far as
mounting root.

On real boards this is before the serial console is up. KernelCI has
sun50i-a64-pine64-plus and sun50i-h5-libretech-all-h3-cc booting a tree
that merges your for-next, and since Saturday both print nothing after
"Starting kernel ...":

https://files.kernelci.org/baseline-arm64-broonie-6b1de39d1849c4b872093cf9/log.txt.gz
https://files.kernelci.org/baseline-arm64-broonie-6b1de3a61849c4b872093d00/log.txt.gz

next-20261211 still has the older for-next, so linux-next gets this on
Monday.

-- 
Thanks,
Sasha
