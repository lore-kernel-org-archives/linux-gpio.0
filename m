Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262747;
	b=ezTNvzFXuBb/2jt60cwKHZbNW2GqV73p+8M7LtBICLxHzMZIgN3jSd/SAv8ImPQ+BZUC
	 v7yqeGXA/VupQKntyzxEe0zE1s8YRGpyB49NLG9VeYf5c3TPj9T5XhCO6szEb7QLcvGXO
	 5QfrmiEKyfHDs+sTj/xNWf8HTskT0cBjFo4rFdxCus8cYrIgAsLu7LRlgg0spOJU1emd+
	 7MH6hhavkzKxdMehan8w8BRJAnvAeIIdt/n9lEjVwaYBWZ17tNawRKKzJSAQfZSxsjKkF
	 nDdyEe9dQD8PcvAuoFFwoar/dFP01QViTWTk20f7ruDQUVgBh6EtDxkJYDfNCQrfoIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262747;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZB20kD8b6vU4joPeGwiplHTR5h5f7QwLrtYkfbX9ULg=;
	b=zhpn/KMopdVoTkn+ndkYA88Fwb39Jx19jPU22UQAihV7D3KUnOodW6K8GKXGjUcT78x4
	 a+Bxknfv1BuOObqY+/+n+gVdNWAfY5Xy0Fev4uzHsybIjBUYebnnaesIsVd3+qPXyrKom
	 iqDHvJseuFGeEpZNXQk7Km05ZvcPZ4smIi6pbt2PcXcMY71FqtEesvhcaJxpy+tfsn8qa
	 TJtLP8DOMIFlG8sa6Sa9jxwXHaRcOkDut0lodL7TaJI4P/DdbGnjTLTa2Pg84DP9cP4uN
	 7eUHAxqopDe2KGWEOYANrQpOXcVszIQnPoHN3Z1ENR8Q+7eZAkR8Z2SB4DTULqovBJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpsh2Mji;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7C4606A33F;
	Mon, 14 Dec 2026 15:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpsh2Mji
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 973061F01568;
	Mon, 14 Dec 2026 15:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262746;
	bh=ZB20kD8b6vU4joPeGwiplHTR5h5f7QwLrtYkfbX9ULg=;
	h=From:To:Cc:Subject:Date;
	b=cpsh2MjikzR0lL820BMli80u8KZl3nVSFr7vB8fwxgHRrIUiQIFJ8faEmhOYJKonN
	 9yn1st0cET+ARi4daBJoU8doC1ABDfbnP3qiQdk84DRkdM0d/ZvpFGbeImp00P8p+F
	 TICwVyS6n9sHrToFCt56Gq8CCI1vBrJEpk/wDkJGlm/OtrsvHHBwNM0tjwUw1LrGOG
	 44BTnxUcv851jPl6jL8OpExynhB8MK3TsdAbytrLR5qOOlpj97VtYdTmLVWrn5gG6L
	 OVGC5ND9mnzdFJ7tJrFO+lQnSB2UEfdplossUmD10buorXGxB+ecexplr9ahzrYdOq
	 C/a6OnTLxEgPA==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>
Subject: [PATCH v3 0/4] pinctrl: berlin: add Synaptics SL2610 support
Date: Mon, 14 Dec 2026 23:18:34 +0800
Message-ID: <20261214151840.16672-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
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

This series adds Synaptics SL2610 pinctrl support. It is a subset of
the thread "arm64: add Synaptics SL2610 SoCs and RDK boards".

since v2:
 - add comments to describe DS/IE/PE/PD/PU/SPU/PS/SL/ST meaning
 - convert the 8 bit form to the 10 bit
 - Rebased onto pinctrl/for-next (which includes "pinctrl: berlin: use
   u16 instead of u8 for the offset")

since v1:
 - remove "pinctrl: berlin: use u16 instead of u8 for the offset" since
   it's merged now.
 - remove link_consumers patch
 - add suppress_bind_attrs patch to address the unbind issue per Linus
   Walleij suggestion
 - fix sashiko issues of v1
 - check 'enabled' before updating *configs
 - address David's comments about PIN_CONFIG_DRIVE_STRENGTH_UA
   implementation.
 - swap drive_strengths_ua and num_drive_strengths to reduce padding

Since the v4 of the above thread:
 - split as Linus Walleij suggested
 - address sashiko reported issues which are related with pinctrl


Jisheng Zhang (4):
  pinctrl: berlin: enable module build support
  pinctrl: berlin: add optional pinconf support
  pinctrl: berlin: suppress sysfs bind and unbind
  pinctrl: berlin: add Synaptics SL2610 pin controller support

 drivers/pinctrl/berlin/Kconfig          |  18 +-
 drivers/pinctrl/berlin/Makefile         |   3 +-
 drivers/pinctrl/berlin/berlin-bg2.c     |   1 +
 drivers/pinctrl/berlin/berlin-bg2cd.c   |   1 +
 drivers/pinctrl/berlin/berlin-bg2q.c    |   1 +
 drivers/pinctrl/berlin/berlin-bg4ct.c   |   1 +
 drivers/pinctrl/berlin/berlin.c         | 303 ++++++++--
 drivers/pinctrl/berlin/berlin.h         |  18 +
 drivers/pinctrl/berlin/pinctrl-as370.c  |   1 +
 drivers/pinctrl/berlin/pinctrl-sl2610.c | 765 ++++++++++++++++++++++++
 10 files changed, 1045 insertions(+), 67 deletions(-)
 create mode 100644 drivers/pinctrl/berlin/pinctrl-sl2610.c

base-commit: a0987aa7885d85c73e85e509507f029d971af1c1
-- 
2.55.0

