Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999029;
	b=ObtChfDaTsGA4PszdRVAQgiLl5fR+CKsRFd35LlHK0mI2oX5PRHpxieYW6t9Ayeogak6
	 cU4Llfb7ANVdRYSjiG7hTYmBm6TytYD0gsczJackfXjnuyzZCYG86EIuhNEx56pG18Z/G
	 GJOlSlxovB4MupgIW0VqBgFytCEafNY579MjhJH+qnY8+jPOrqhIwixTAHd5GOkf7AYm7
	 R4ArsrLl5UQb+ZqyOv0BnfVFVGKHocbAjdt3nfxkGLk6OGV+eKTByaVx5dC36nIwTCOZl
	 otkiR7wEKS4QonjlQ2qFhUuh8zqHX+7nPlm3dR+qAu7hmCCn2Qh8F+RKW1vHnNo4Q5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999029;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=Wqpqvoiua2DKdfaQqeLtmpKx8caYTPZmgNgxL+E9yEo=;
	b=RfAqC6xHdnAeBz9rfS01HSYWT/rX73zqE8GCulzlN6hefswQLukuD6KhMQlkfQ9HF7Jm
	 RyKJ6MkGjx6f7EzecqcdRv290WyjxZaehvC7exVWNh2ELoF/fPiJ6tjJ87QsY7OFBDaZl
	 NFKSmMIIrqWODfBjoKOOFCo9xXNm4n5ky8w8FIS4dI968TZIctpdNjKzNRYUPFTxRDWhn
	 eDjSswX7J7ppp7C6AvDmU2CNDw/eEkfyL9u4D8RMadlo3rw/g7/xG7bjsYKb/H1uqBLW0
	 4KUp0u4IhKnsUe2MJeuqwDWPEs/NQskvfpc1jyL9GeGuf+x6iVU6p2nV4p4fGMZa0gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qCbyd+ZL;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5B9606A31C;
	Mon, 30 Nov 2026 00:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5B9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qCbyd+ZL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Wq
	pqvoiua2DKdfaQqeLtmpKx8caYTPZmgNgxL+E9yEo=; b=qCbyd+ZLy2qDWotqhj
	1IkhRoaugUIcM03Avkiur/Jy/8TdA1K/wbauMSAFVKqDOe1/ybm64SES1Cfc5WOu
	dHPypPp++pLrN3P05HUYUDHudJwxoC6N7/r9a7YEMPi7c30zNrWcEOd/X1//LNq/
	Jx3X0PK55sqZ+qVlYu1u5R+rE=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3t+gMxQxrEcbCKw--.30875S2;
	Mon, 30 Nov 2026 08:36:29 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Linus Walleij <linusw@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] pinctrl: sunxi: request the per-bank supply optionally
Date: Mon, 30 Nov 2026 08:35:41 +0800
Message-ID: <20261130003541.2938773-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
References: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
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
X-CM-TRANSID:_____wD3t+gMxQxrEcbCKw--.30875S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw4kGF1UXFW5Wr4DZr4fZrb_yoW8ZF18pr
	ZxJ3ZxGr97AFyxWw4kuw1xt34F9r18Jw13Cr95Jr45Gw1fGF1ayr4Syw15Ca4xAwn7Jr4q
	9ryqya4xCFn8ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRwXocUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Q1ShmsMxQ2IpAAA33

Hi Linus,

thanks for the review.

> > +	/*
> > +	 * Use the OF-only lookup: regulator_get_optional() also falls back to
> > +	 * a global regulator-name lookup and could bind a same-named
> > +	 * regulator that is not the supply of this bank.
> > +	 */
>
> Is that a real problem or a theoretical one?

It is a real code path, and the concrete failure is a refcount imbalance
rather than just picking the wrong rail.

regulator_dev_lookup() falls back to regulator_lookup_by_name() only when
the DT lookup fails, i.e. exactly when vcc-pX-supply is absent.  With
regulator_get_optional() "this bank has no supply" is not a permanent
answer: if a regulator named "vcc-pX" is registered later (deferred probe
of a provider, module load), pin requests made before that point return
early, while later ones acquire the regulator and start the bank refcount
at 1.  sunxi_pmx_free() then disables the rail when the last counted pin
is freed, although the pins requested earlier are still active.

With the OF-only lookup an absent supply property stays absent, so the
refcount is consistent for the lifetime of the bank.
of_regulator_get_optional() was added by Chen-Yu in 5441b6975adc
("regulator: Add of_regulator_get_optional() for pure DT regulator
lookup") and is already used by i2c-core-of-prober, mtk-pm-domains and
tcpm.

One caveat I found while checking: a few DTS files name a regulator
"vcc-pX" without wiring it as vcc-pX-supply on the pinctrl node.  On
sun7i-a20-olimex-som204-evb.dts for example &reg_ldo4 is named "vcc-pg",
the &pio node has no vcc-pg-supply, and UART3 (Bluetooth) uses PG pins,
so today that rail is enabled through the name match.  With the OF-only
lookup it would not be.  I see that as a DT description gap, but if you
would rather keep the existing behaviour, a v5 can use
regulator_get_optional() (with the absent result remembered, so the
refcount problem above cannot happen).

Mark, are you happy with the OF-only lookup here?

Thanks,
Yang

