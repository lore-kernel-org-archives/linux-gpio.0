Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655553;
	b=LkbEwh0b7N1g7pS/Mr2eqtq+dkD7uUfODPyYp8Lmt3xKxVO+royXuWsWAkZbBKqAo5SF
	 d1Ruic3sU2HP7Jk56iUKnGR4rahNt5RrNiYalt3EQmnLJESJjuW2GMNNU5jbtCBee2v7w
	 ug62n/Zr7Wn2f0a6kJTC+ii34aRqxToD+tfct88LIV1eKt+yCFLaU+l2lf2UgqWhVTHtK
	 4NDoyIK0M9glO9OZXFHsAbrfzAbUqFEWVlYofTYOsRYTtErr3c6sH8dzAkmxcmETx4HlK
	 /4AYnqjvlwmsx6jzfDBRI75X22oik4qs/Yjz1qK3fxokvfdaQ6Hkcq6/M/qMISCVWbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655553;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pG6HWiVM1OBl1FW1VwD+Hcd66qygRBxck77+jRK4GWQ=;
	b=oEQ4okphHzCh14Jj+H3Re0MSZUG0XPpB+A+xni1UichsXy6jf8zzjHZHnIiOkLb0+8Ni
	 NZaeMAnnX+vwEr9BwnSyUPchjKcDb3hoWhtM9Wb8Sg4MPoEdCqgmyZeeww4unfqCAd13B
	 cAHZPaXCbjqb0W2/7VDCNyp+0JFD8b853IbXEuIVLF5phmKdMEhEhV1kDQgt1lhapKmpm
	 sCFBrdw0Yal8gr6MgIfcsQTOMV8NZ4w//8p/uK0EUa0AtiQcB3x3e+4sQEJnObvRhtIAi
	 7lyNswJtN3NaA1vCXuQgAJ9dwdw1h+X+q98ExiEva4Tq815ID2QY19TwWBFRN4BcXxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZB35bElt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847EA606A33C;
	Mon,  7 Dec 2026 14:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZB35bElt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E7321F00936;
	Mon,  7 Dec 2026 14:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655553;
	bh=pG6HWiVM1OBl1FW1VwD+Hcd66qygRBxck77+jRK4GWQ=;
	h=From:To:Cc:Subject:Date;
	b=ZB35bEltD5/vDvvXKXESUzfo7oYw9TDSCBlEdVT6OrP3SqCinYkrB0ipGLlYOCNM5
	 D8J2W9N+aVD6DvkN3QGgibwzE6QudnaW4TxNXfT4ylq0qmtUflifSQhsG3eEQx1yZo
	 MIv9adhsbw/tXAgmMCxoTqJhR6YJWeXF+pigFLXPD+6CMTRCZ92wkg/WffhhSVMspC
	 jlNlI+llk8ClQRrdLgbLmN8oUVDXQAh42tY1zV/uvpT/P2s32bqO23GseCaEQVhA8F
	 RYTZ5rxp0HusXO++O3X2Kh7AWf2cMsPhOx7rw0/3MpZ/3WMFLSg+dqNYFXGzqpKfap
	 pEUPFdS1MvjiQ==
From: Geert Uytterhoeven <geert@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [GIT PULL] pinctrl: renesas: Updates for v7.5 (take two)
Date: Mon,  7 Dec 2026 15:59:09 +0100
Message-ID: <cover.1796654955.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

	Hi Linus,

The following changes since commit b2a4ca3e3d4af9a3a1e02acdc934b3702ff8ffde:

  pinctrl: renesas: rza1: Put fwnode after parsing gpio-ranges (2026-11-16 09:39:17 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git tags/renesas-pinctrl-for-v7.5-tag2

for you to fetch changes up to 370881a01b26ab5939f3e328d21953c5f4cb0a5c:

  pinctrl: renesas: rzn1: Use devm_clk_get_enabled() in rzn1_pinctrl_probe() (2026-11-30 10:00:38 +0100)

----------------------------------------------------------------
pinctrl: renesas: Updates for v7.5 (take two)

  - Miscellaneous fixes and improvements.

Thanks for pulling!

----------------------------------------------------------------
Artem Novak (1):
      pinctrl: renesas: rza1: Fix typo in driver description

Markus Elfring (1):
      pinctrl: renesas: rzn1: Use devm_clk_get_enabled() in rzn1_pinctrl_probe()

 drivers/pinctrl/renesas/pinctrl-rza1.c |  2 +-
 drivers/pinctrl/renesas/pinctrl-rzn1.c | 32 +++++++-------------------------
 2 files changed, 8 insertions(+), 26 deletions(-)

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds
