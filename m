Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714143;
	b=l8crCHy4MvS4Nt4ChMQ92hg/j7tst6f6IFxTMDT48NALBT9ZgKM+Uwv1qN2sPKIiOgeE
	 h6QzPxfnFO8YgCIAOPPcOACP3x2BtJ2mJOY3JZ9G6q5xDaOk9m/Tjf+E1sTcHg4vvLlrG
	 MGU/2n2JM0xg+FeiYZVi8BIdszEQATVP6qYTe14Lm5sLfR9WKNcpeVFzc1tLABCaygn0A
	 ZSpNoNITn1+juaYWHZTMjyk15UQ2OwoTzvChOTwLmJozj/6F9rk8MneqKTqNpoESbrSD1
	 tk+7dPVvOCQfhKBYr5OL18o9jZtYy+YHCeIrFwnY9i1CeEcez8cJyzIL3JiWAw8KyUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714143;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Rg0nhHNU1jtUAWQPYbQvAtwaH0Y/yAJbKRyU20qXJyI=;
	b=QsCmEdgHgMyJeMRNS522NI0oF3fpO0QMFc+hw7aY7w1D2Pvk0t8/OlCSzzZpKkb1/E2c
	 2ZmTyshXOAktNzZ0OGS5lDVNYp/An8m5y+YLd9xlsnOTs/PuLUSVVbZ8vT4K/5gwmqJnl
	 oNIbpS2s57fiFctY7adg7lzszmgmvHCrpZ55RRta6gLqYS4e0HoIhrYUsu5ra41n1s8wE
	 Gu+s5AYZnTwF8XK7i2iqTr/Cz4HjFIBzMedzKaKAet5no9W3X9sNjHsP4NSRIzNq3QcNJ
	 iVaRuLrpOKVs4rO++CLuLoFJuN0D+yeGAT0anXGHIvIZuDU9xl07fvQQPmh/ELRCRuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="D/GPXb4B";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADD2606A31D;
	Tue,  8 Dec 2026 07:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ADD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D/GPXb4B
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CCC021A19BC;
	Tue,  8 Dec 2026 07:15:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9EC9660259;
	Tue,  8 Dec 2026 07:15:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AC7FD11EA090A;
	Tue, 08 Dec 2026 08:15:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796714138; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Rg0nhHNU1jtUAWQPYbQvAtwaH0Y/yAJbKRyU20qXJyI=;
	b=D/GPXb4B+ieCQqyKSzlJ8K8Za54hQ4Djp2l4UU/A2OhwRO1sJKYwD2wdaieBf7UeRvqUxE
	zEnq+CJ8Y1HIFbtJYIiOmYCcViE8glpmfSazYxc23I/NAbGhd3s+YaHQMlaIKnbvyiKiMk
	t2N3pgRfVYIHSDv2/5Hs9c+5IxcmPPPWAbxhL9uNWv9WEG+vfAH9w4xkKEQVbb8gAydOjo
	NygauUVa5BHno86UnS4vKcJJ6x+dCoX7w4H7aRBiARLG7rleFwIJ5o5jafUS7xpKlpuz9c
	y+uXmwidC/WWoWv3rlwLD3fFybbHBaAHee13gfS1lMUa5Hd6pcCm/D+an5yGcw==
Date: Tue, 8 Dec 2026 08:15:27 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Support Opensource <support.opensource@diasemi.com>, Linus Walleij
 <linusw@kernel.org>, Charles Keepax <ckeepax@opensource.cirrus.com>, Andy
 Shevchenko <andriy.shevchenko@linux.intel.com>, Laxman Dewangan
 <ldewangan@nvidia.com>, Richard Fitzgerald <rf@opensource.cirrus.com>, Lee
 Jones <lee@kernel.org>, Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner
 <heiko@sntech.de>, Christophe Leroy <chleroy@kernel.org>, David Rhodes
 <david.rhodes@cirrus.com>, Mathieu Dubois-Briand
 <mathieu.dubois-briand@bootlin.com>, Nikita Shubin
 <nikita.shubin@maquefel.me>, Bartosz Golaszewski <brgl@kernel.org>, Haotian
 Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org,
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 09/12] pinctrl: pef2256: Fix firmware node reference
 count underflow
Message-ID: <20261208081527.17e65e30@bootlin.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-9-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
	<20261204-pinctrl-fwnode-fix-v1-9-8589cbd35fb2@gmail.com>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Dmitry,

On Fri, 04 Dec 2026 22:38:37 -0800
Dmitry Torokhov <dmitry.torokhov@gmail.com> wrote:

> pef2256_pinctrl_probe() attaches the parent MFD device's firmware node
> to the child platform device using device_set_node() without taking a
> reference. On teardown, platform_device_release() calls
> device_remove_software_node() and fwnode_handle_put(), underflowing the
> parent's reference count and prematurely tearing down a parent software
> node.
> 
> Drop device_set_node() and pass the parent device's firmware node
> directly via pinctrl_desc.fwnode instead of mutating the registered
> platform device during probe.
> 
> Fixes: 37c646dc515a ("pinctrl: Add support for the Lantic PEF2256 pinmux")
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---
>  drivers/pinctrl/pinctrl-pef2256.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pinctrl/pinctrl-pef2256.c b/drivers/pinctrl/pinctrl-pef2256.c
> index 70101e3757db..53e64b85dfaf 100644

Reviewed-by: Herve Codina <herve.codina@bootlin.com>

Best regards,
Hervé
