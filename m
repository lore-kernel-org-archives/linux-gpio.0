Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923615;
	b=bI8q7+VzKqJLYzuFM062MTEgLi7/aTkF0LzNIisJq/cfb6tDBFrzVqDEawTE1ihZZnP4
	 Qa6RAWxDd9wH9YdmJfHcl/xkp+eiVs0mY9BbNc9b+q3DxGUujjuZFtowiKzpjcc8oR8hz
	 z6dmRNa/srSoNJI6LsQLJ6IhEVl3Ja6GrpkEFn7fqO8Sk1V4F979CNdG+HnvMms97d6rP
	 dvEbfg4jloXP0knxBRdusgO4WUNv6fns7qn7TivBnIdPGOtPNAD1TOm8K8OYq1rzhwpRy
	 gQJOvXNiZudETe0pbVOlMjk5w86rTI3Eul095wT5dkkIn1FEf2swtTkCRk5iKznPKBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WlXyZ7Mon6sDVmHU1JQxDu33xkhaUeov87/RW3QzuNM=;
	b=NwXCMzxyrNZnubU2U2ZzDEBDn0LAi3+Hi0n6XY6H/Okotc+G/bH/+Sq3swCtQiBD0d2z
	 buHZkEBW4oZAZlDlWsjKprUfhiCsDk9pAgQfSkcYlSg98+4OAq4PKtIX9jH4vdyyRNDdP
	 Z8Ovgzimeo7hojuyuNdSr67QESpm6NSzWD/qNv6myOGhz/b9JQxTMgIiz+F2Hb48f+pPw
	 caJ0z/Vzy7oztXH1YjuTloc7ZztV4R8wyb9QrMfO1B4Lj+6tzF6saWE9lTHVqSq8uRL1M
	 PQjNJEGt7GoMW9V0Rv+Hcw7fya88RXPj+gkwPQwHXgOeBOEa1FrGvd7m4HjxU2ikXpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSZcjOoL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAAD606A31A;
	Thu, 10 Dec 2026 17:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSZcjOoL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226001F00936;
	Thu, 10 Dec 2026 17:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923614;
	bh=WlXyZ7Mon6sDVmHU1JQxDu33xkhaUeov87/RW3QzuNM=;
	h=From:To:Cc:Subject:Date;
	b=oSZcjOoLwUd9OhfykSsBG/QwHIJ/9DnavJ/ZhIySS2KI4TEsgRTLe4k4ZMkenfZ84
	 OGM4JT2MCWOeQK7IG1zE5rs27GUKQ0choFx35AV86DIn6qs2KEYs5N5jiLsevqYKmt
	 VcXXCreSZYlIqtmlxlMo0RHsFbuuKN/gXYXtcyNd39m/BY1tDxRyABNpuIZTSke/Hx
	 SGr0QGap77uUPxi50RkfYSnruWWX+QWX79g4D6cgT8/pXDWdYREniz2a5RUt21iIol
	 PCF+dBbsZlFzhbW6YLhqLdDregILUPpeiMjDr6TvzsXOQC/fhpf1kvRQtF4Sv07bVr
	 JrxuRBF4b6GXQ==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 0/5] pinctrl: berlin: add Synaptics SL2610 support
Date: Fri, 11 Dec 2026 01:06:21 +0800
Message-ID: <20261210170630.7887-1-jszhang@kernel.org>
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

Since the v4 of the above thread:
 - split as Linus Walleij suggested
 - address sashiko reported issues which are related with pinctrl

Jisheng Zhang (5):
  pinctrl: berlin: use u16 instead of u8 for the offset
  pinctrl: berlin: enable module build support
  pinctrl: berlin: add optional pinconf support
  pinctrl: berlin: link consumers to their controller
  pinctrl: berlin: add Synaptics SL2610 pin controller support

 drivers/pinctrl/berlin/Kconfig          |  17 +-
 drivers/pinctrl/berlin/Makefile         |   3 +-
 drivers/pinctrl/berlin/berlin.c         | 298 ++++++++--
 drivers/pinctrl/berlin/berlin.h         |  20 +-
 drivers/pinctrl/berlin/pinctrl-sl2610.c | 758 ++++++++++++++++++++++++
 5 files changed, 1028 insertions(+), 68 deletions(-)
 create mode 100644 drivers/pinctrl/berlin/pinctrl-sl2610.c

-- 
2.55.0

