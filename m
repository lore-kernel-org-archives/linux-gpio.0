Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006541;
	b=AYXICPzTuBwzSIgcLWudKfrCLg+A67u24+4PwKNzrbh11Xld8kcuyOW/tEo2nZUIqgEB
	 rTROYTh0uCy5WXHVNn/AvI5JMQupmGXrdTLq/87psbRmd1u17Mr1SpDA9iNIWt0UofD1p
	 3iGhC1ouQZ4WZvq7Mdw0bpm8L21TYkBIb982n9pb4+osCUXZjFswr9+F8Ovg4ad6aXYu+
	 d/RjtX9Wy8/csSYbrlQt9p/pdt5zQBdW8rJJTj7tRCWpqg02kQgyXrR4Ys+kzSAse7XIf
	 jzrA8Dur7z2VdIACJ2WisrHln5SxbrGhhiNZ5T78Oq/QOhsPcEIn3uxL5wQ/Z+XsI2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0VVqI1GjE+Xk8mijhJRv0CwV5Yf04JeJ9IbO1/qRR9c=;
	b=uqnilTQ3mPkQAOtgcD0eK9o5tSmjKbiXwok8FOIBxgFeMko1WBMuiMdhJp5eW4QeXTmt
	 gc4ApTuf4llJkgx9kTxUtr1AvBiFIXN/2MYbVwZWM4j/JHJHpsa1shFIcEf8djTCFtN1F
	 bcB7arzJcnXm9EukDr+lE/QX8FU/vct8UdhajFjGySxgfaX3CI3g+GfNFbe5EU2eOyc3n
	 sSUTYTfPnqo2GwaNqYZE1MFyBa2Rp2T15QxppWnZ7mQM4T9fvCGHWvvV/OhO9vHuyUQK3
	 h4OxDnT6HqaAkTBAxHhy5whETHsulWgZ+apnQLlBkSF+3nM3h4eoFunCn/4i5leFtZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C39GP+0t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16FD606A681;
	Fri, 11 Dec 2026 16:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C39GP+0t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B8171F01563;
	Fri, 11 Dec 2026 16:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006541;
	bh=0VVqI1GjE+Xk8mijhJRv0CwV5Yf04JeJ9IbO1/qRR9c=;
	h=From:To:Cc:Subject:Date;
	b=C39GP+0tmSidIF/ptX51Cp22oVHs5/DT9259XsGv9/SEbzqFd/s63cQs6m+/t1f34
	 yk3xorzOhbEe9wGyNrGtjMGh7unfdSQj+uo2NdQLRKncnV05BMe4TPXYTv3RV3+huS
	 zr+Uk3x7lt8ZtX3LSTvTIkUrgcQ+v1M/zR3Gi4CsiapEmg4VjCfE7Cx+6/R6cTdGUs
	 6SAePQYvH18Olk65NWNvhdltwg4E19+s3oNezIrqKbzPb6y699nwcRzUG3aAVhpq1H
	 rm+/wGAxloyEl0qW8c1Zm4bo9QEHR0rVyR2J5utWa8NiKBmKacMHm3owJ+KK6xsAbV
	 ErGQudpr/QL6Q==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 0/4] pinctrl: berlin: add Synaptics SL2610 support
Date: Sat, 12 Dec 2026 00:08:32 +0800
Message-ID: <20261211160837.9052-1-jszhang@kernel.org>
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

since v1:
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
 drivers/pinctrl/berlin/berlin.c         | 301 ++++++++--
 drivers/pinctrl/berlin/berlin.h         |  18 +
 drivers/pinctrl/berlin/pinctrl-as370.c  |   1 +
 drivers/pinctrl/berlin/pinctrl-sl2610.c | 765 ++++++++++++++++++++++++
 10 files changed, 1043 insertions(+), 67 deletions(-)
 create mode 100644 drivers/pinctrl/berlin/pinctrl-sl2610.c

-- 
2.55.0

