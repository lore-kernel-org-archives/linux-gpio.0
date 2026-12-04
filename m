Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356473;
	b=qo31vYl2igdXpuE1LVjfcxK6ubT3OCB5vIpa3wkUcnQR43wrqYbYa1Y9u8P+E1k1awCi
	 9C4xb9RbVzp80nYlyNssM84j973XO9O25nRP3LhBkxhCovPuF870nDC58eufi7CuA1mjo
	 LAbWu51Sw6XC+lEgljwMJgXIWP00ZcphT24E0nskU5t+tTjjuV7E68iG0SauLqOOtXMvg
	 WE8a4LvRw7vDQtQPQlSajQAbKioLcdlxo6mUqjh6d8lKTULwKqx7r4IaWzailFt665YqP
	 MIzwToQliILrqmlKnNk8EML3P+ZAxMbAqlJyck2FVEezVTb1TZx5JkP87mceMuJbn3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356473;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=4SgN7Klf9haW3j1qKwnkpnlCIedH735PCBHxdhFOP1A=;
	b=hkpnltNvCWqlvrbIIDuIRK2VCkxeA7Zxj199YstolBU5XwnsG2zKz+5wzkVzCTjL8nei
	 gxoGri4gshOW7AQeHlW+fLLtWbLaI2Jp5zLPhTI6kWLNpVHU8j/60uOZnO6re52FePoIs
	 YoRdEmhFXzGnW5kl+2ATPY0Enr6Nkd1odg9qpdBQiqgrHVI2ZdX2CwKsEe+oVCb/ErcB2
	 tFlJyR6GXS6NQR8Ivy/FKIF93NTojL6TxhIvV4FnwNZ6Gtg3OOSFWgQwY/nCQC9N7jVR9
	 lM7fLmqZu8mTam25YIXzKfNKJVPuC/i3++/tOZaixll/R2hqC9qMhSjtlHGa8CZYcnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PEJKMMbg;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFD3606A322;
	Fri,  4 Dec 2026 03:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFD3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PEJKMMbg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4S
	gN7Klf9haW3j1qKwnkpnlCIedH735PCBHxdhFOP1A=; b=PEJKMMbgzH6F65y2ID
	b4Ir+YhOZrCLRqXrpycE5gPaTuQwHnF/QINO2L6wnz+WK6UGSEy5i0MEvIwOdXam
	grw5E+tQUtMuYfPwDYMUMVtwVPskeItNFTb8yvE6QUTaQqdoXu1fEOmNa5Qjrpuf
	eE+orh/n4OZxATPnzUD90pqwE=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgBHxi9FORJrGPCiJw--.8808S2;
	Fri, 04 Dec 2026 11:53:42 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Maxime Ripard <mripard@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 10/12] pinctrl: sunxi: Serialise per-bank regulator request and free
Date: Fri,  4 Dec 2026 11:53:27 +0800
Message-ID: <20261204035327.482831-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9d72e998077256a13f53fa28658a7bc7f6afa84b.1796203691.git.lee@kernel.org>
References: <9d72e998077256a13f53fa28658a7bc7f6afa84b.1796203691.git.lee@kernel.org>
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
X-CM-TRANSID:PigvCgBHxi9FORJrGPCiJw--.8808S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw1UGw13tw4rXrykAr18Zrb_yoW8GrW8pF
	4YgrWjyr4ktr9agan7Cw1SqryFgw43Aan8CrykCryfGFnIgFsavw1Y9r1YqFyfGFWkGryF
	vrWqq3Z5ZF1DZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uov3nUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7ge+8msSOUf4wwAA3Z

Hi Lee,

On Wed, Dec 02, 2026 at 09:30:04AM +0000, Lee Jones wrote:
> The pinmux core invokes pmxops->request() and pmxops->free() without
> holding a controller-wide lock.  When two pins in the same 32-pin bank
> are requested or freed concurrently, sunxi_pmx_request() and
> sunxi_pmx_free() race on s_reg->regulator and s_reg->refcount, which can
> result in duplicate regulator_get()/regulator_enable() calls or
> addition-on-zero refcount warnings.
>
> Serialise per-bank regulator acquisition and release in
> sunxi_pmx_request() and sunxi_pmx_free() with a mutex.

The race is real and serialising the two callbacks looks right to me.

One note on merge order: there is an in-flight patch making the per-bank
supply optional:

  https://lore.kernel.org/linux-gpio/20261117231807.264348-1-hsyysy@163.com/

With that patch sunxi_pmx_request() can return without taking a reference
when vcc-pX-supply is absent, so sunxi_pmx_free() must not call
refcount_dec_and_test() for such a bank, or the refcount underflows.  That
check has to sit inside reg_lock, after the guard, so it cannot race with
a concurrent acquisition:

	guard(mutex)(&pctl->reg_lock);
	if (!s_reg->regulator)
		return 0;

If this series lands first, I'll rebase the optional-supply patch on top
of pinctrl/for-next and keep that ordering.

Thanks,
Yang

