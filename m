Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280730;
	b=z9xpGuyyybZ6PfXmnuT18OP/LEw3B3ENHc2hcgbAmTGkQp40RZcNnLzPa2lGWIMgRkqV
	 sfEIt+SQr27313y1U/qq784rZCJVxpB3pzBBr6eOLZbcdwh8MgDlG8Djmco0oGLn3ODuB
	 6OBh4GsxcBT/skawTL5Nle8ChZU4FTSx+cTb5TjPOJ9RC0ERYt+kTmuoBIWd2HQjuW6cU
	 nW71M7uIivM9r19cb+oRYVCAtDGOg3pB5XMcsYEsxzTgTHyJdZ+jTIKWEvuY+tjg8WLoK
	 QMWS6iYUteFGftSmD4hA6rRylBFp7uVAqA0DU+VSQMToNezKde+6i/zTsZON9WmmfiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280730;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=FfwDEugXmYeu3x208eRonVBG/grErtUfBTE/W9fVJZI=;
	b=r7Flb4FKVAabdQudkUt3hHubGu3g6x3TcDWg3NGT2YLYuzrDobBRFawP0Gml+SDrZuoW
	 OXSGkQg7WBmO2twrQ9e2ZhYzQ6KTbyMGHKPxDQoesiPwFqDPnRZHoQKrhVNkmIFQ2Ms1P
	 zREIdctBeQuCCEqtvoIMJKcPTY3otHweof8IO1X2I+IGH8Kgoh37sclzEy4l8DItcMUXg
	 U8NNAqTo7F4r9LOMx4V897DrIMKaYQi5bGmnL7t1fO7dJEXZsQo1l/ZcQHfjy5viNZeFW
	 xVzZM8n6RjW9QpppzTPpMK9mQen7k/9lW0Kmf10debtQIL9XF2qP+ItPGryPtaQ4hVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP23kkJ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB86F606A334
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP23kkJ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6C11F00936;
	Mon, 14 Dec 2026 20:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280730;
	bh=FfwDEugXmYeu3x208eRonVBG/grErtUfBTE/W9fVJZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HP23kkJ8lmV7Jd4pTkl8ISDryKrOeZJd0tLpBdvAcqyxWHsnnaO7L9RsSWeTvrZUa
	 WF9ca99fZ5uZq52ye4U/mXcbSu1K+KtVqfimzLe8p6w4JtZVB8mPgFMPEFmgOdmpVr
	 DuWmv5bvnE8+8Ty8cfjtf2AQe6rf/tonsUQPRV9Jgt9advzXJbOTXIyaBpM6cBlacD
	 q9/uICAoe+XAaRrLV5nMEfRsvPP+2HVH0WnhD9hqL04Zxs98sYrUZOLDDhrgjaFk4S
	 S3USomzBFRNTeIIS9Eb1wT50wn43GQHKvhHYtBWqM9bInyzyFfa3naM9BstG3x05bI
	 P5nYnavR9rXRQ==
From: William Breathitt Gray <wbg@kernel.org>
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Lee Jones <lee@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 10/14] gpio: pcie-idio-24: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 15:38:44 -0500
Message-ID: <20261214203845.368539-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214093925.367529-11-mwalle@kernel.org>
References: <20261214093925.367529-11-mwalle@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=392; i=wbg@kernel.org; h=from:subject; bh=vfqa/1GSf9SvwO4OAOIJP98J8fwSpu8BUM1vwzIR03U=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNkKwcfEC1wDOq93+1wIzNwYFdEg2sBe4cMXc76bOaRO4 zvHg6KOUhYGMS4GWTFFll7zs3cfXFLV+PFi/jaYOaxMIEMYuDgFYCLzaxkZvu2azdxVL9K1sHqZ SrfqSqMDvQqT9Z5vnhNnwDn5+5/w9Qz/DN2XdZQ9UNfiZNndWtU4r0jpO1tFmtjFb9P2PzR7wDa dFwA=
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 10:39:18AM +0100, Michael Walle wrote:
> Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
> regmap-irq domain. Use the _nolock() variant to keep the current
> behavior.
> 
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Acked-by: William Breathitt Gray <wbg@kernel.org>
