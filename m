Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654594;
	b=SY+FmMpyZqFa7VIO1W8ap5FZSz7PN6VfvOEcQnMMRXxnowJDnqmGMAvDERzkXlMFY63d
	 JmMz4Fb/hH+ES/IQgZC6VglH+f5bROuB7sTZVzbADc+zzO0ggyluvMskgpSLtMHuOBwhj
	 v5gaWw2mf52ArfqZz8mo1yYlDB2X9IGxMGdM6i8mUZLkNTcU8rkKTAb5j1VHUtxjm5tnw
	 sOQqoT3USAoTV+Oo7TLYpeJQ0Z9JOIpIoUfPaly+U3w+Cj5pnv+rGjgP8oHhGl+VGq0P8
	 RV3iVRaxaIq6vAKElmqv+pmcPOe9PJUZqBbk45i4EXv5REyg0NWLK2boGObAFZieoKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654594;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b2He3Vsdwk0I1aAn/IllB2cd8t5l+R6NxBVoh4LhG0E=;
	b=ytKi4YndCyBg8KzoAybZKwV4j1uN1k7T/cThQpHyStFta0xgteqUsxDyx41/DXlWYtmq
	 Gd0SOFcnSn1x/cAuOuETZDMcEIkBuzfIrmG1hB2tb0bIHRdOseDJrFdpRqkBzKB71p1is
	 I8y1vyLLvR2EQM2wTIkN1gMgf19XIIz74PjTKsu4cFYXArCHauQ3ZySh3+nmfE/gWeykz
	 Tb2J0lhHtuANsCq1HiSavgSWjT2K9aIL93Z7B1hRVwh6r8k64mM5AXW7dUU00LT4rUQDq
	 ilnOwvDbAd8pN7gdOkpwxBkOmZGE9djsnycqSVJ4iF/RiRT0/8u4UKSpmvCVRi0VsTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b="h/cTk2Xu";
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=ICeDjhOJ;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9ECA606A683;
	Wed, 30 Dec 2026 18:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9ECA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=h/cTk2Xu;
	dkim=pass (2048-bit key, unprotected) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=ICeDjhOJ
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654587; bh=b2He3Vsdwk0I1aAn/IllB2c
	d8t5l+R6NxBVoh4LhG0E=; b=h/cTk2Xuw/JoshlFt4tagsbUuga8SIbx4O9IHk+PSTSBRQiGdz
	NpZhqHKJwFxnUPiL4GhfYO1SXzMOBCbwYpDA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654587; bh=b2He3Vsdwk0I1aAn/IllB2c
	d8t5l+R6NxBVoh4LhG0E=; b=ICeDjhOJfz1Srt2APo3dtF3/IouNUGf2jKwP7q0e7lZcXdUNp3
	uE+dnrQ8VFp2WswGeNe5ojbH3szUn5tdhWLcLwz4da68L5/wEEgL7681N3iANxxTGFVi1TfjpQn
	3CtD/GgAPfVocMRLMjuf21KL3+TKnVODhDj7eXXsMj3pAjfSyydlo4o94BrdnqlrYPh2gEh4RG0
	wyI+8+j+bDmPLnbJe2eJJDyz/KYjSO8tsuTF/menOIuD3+5C68xSIz3Pz0L6qJd+HhvoQpAPU75
	ammsS7U6dR4HPrHKqvYkJwnUxrvapUcNVLOiKOfOYi8SyR/SyMrm2kgPSag330w/L6g==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 0/7] regulator: Fix double put of enable GPIOs, and two adp5055 fixes
Date: Thu, 31 Dec 2026 03:16:04 +0900
Message-ID: <20261230181612.669-1-raum.jeong@ucgroup.io>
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

Four drivers get an enable GPIO with a devm_ function and hand it to the
regulator core in config.ena_gpiod. The core takes over the descriptor
and puts it when the regulator is unregistered, and devres then puts it
a second time. This is the problem fixed for max20086 in commit
a88cef7e29dc ("regulator: max20086: Fix double put of the enable GPIO")
in regulator/for-7.5.

Patches 1, 5, 6 and 7 fix it in adp5055, tps65185, bd9576 and bd71815.
Each was reproduced on User Mode Linux with KASAN and an emulated
device on a fake I2C adapter: use-after-free reports after a few
unbind/bind cycles before the patch, none after it. None was tested on
hardware.

Patches 3 and 4 are two more small adp5055 fixes found while reading the
driver. Patch 2 prepares for patch 3.

Changes in v2, all from the review of v1:
- 1/7: no code change. fwnode_gpiod_get_index() has no consumer device,
  and in v7.4 that fails for a line shared under CONFIG_GPIO_SHARED. It
  works in this tree, since commit 23cfadf96e14 ("gpio: shared: convert
  to using software nodes for GPIO shared proxy lookup"). Tested with
  two outputs on one enable line. Details are under the patch.
- 2/7: new. The outputs are registered from two constant sets of
  descriptors instead of a static array that probe writes to, so that
  3/7 does not let one device change the enable delay table of another.
- 3/7: rebased on 2/7, no other change.
- 4/7: no change.
- 5/7, 6/7, 7/7: no new callers of devm_gpiod_unhinge(), which is
  deprecated. The GPIO is requested without devm, at the same point of
  probe as before, and held with __free(gpiod_put) until it is handed
  to the regulator core. regulator_register() puts config->ena_gpiod on
  all of its error paths, so the drivers only have to cover what comes
  before that call.
- More test cases on User Mode Linux: probe failing before the
  regulator with the GPIO is registered, that registration failing, and
  the GPIO left out of the devicetree.

v1: https://lore.kernel.org/all/20261230153818.1779-1-raum.jeong@ucgroup.io/

Bongjin Jeong (7):
  regulator: adp5055: Fix double put of the enable GPIOs
  regulator: adp5055: Use constant regulator descriptors
  regulator: adp5055: Read adi,tset-us before the outputs are registered
  regulator: adp5055: Return -EINVAL for a bad dvs-limit-lower value
  regulator: tps65185: Fix double put of the vcom-ctrl GPIO
  regulator: bd9576: Fix double put of the VOUT1 enable GPIO
  regulator: bd71815: Fix double put of the LDO4 enable GPIO

 drivers/regulator/adp5055-regulator.c | 75 ++++++++++++++++-----------
 drivers/regulator/bd71815-regulator.c | 32 ++++++++----
 drivers/regulator/bd9576-regulator.c  | 24 +++++----
 drivers/regulator/tps65185.c          | 17 +++---
 4 files changed, 91 insertions(+), 57 deletions(-)

-- 
2.43.0

