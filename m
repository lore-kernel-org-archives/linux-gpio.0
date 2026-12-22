Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959242;
	b=z80RASuYbRgKAq4nZrgMQscx3iWsZ7igbGi9oiGxm7OPdX6SB+i7Pc7KC014HDphdHQs
	 GA7oAtl72jtP4EpEPhEBlFFcLE3ahiHOkHw2qrnWCAovQ+X7SaSBH4T5YwWnd9d3A9dJz
	 bnu8H8eQJ62czrz0H/X0iHV1Iu9eftg+3YfrqeE5n/aiaqxXyY3v0aC2/+wcH2H4F1MQj
	 UiZeMr4QALgh+GEFxxp6azmUWiF49ddyjocAkWhw1EopeIJHgRROHQ+32+U7OkvaW18BH
	 ivUouD1T9X0Yx8wwWkF6oTZDyzri/7513ly1ZkfqpR082NZIO/ocv99tnW/CKIn64FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959242;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=nQwLqmtQ4dTgkUuXpaVe9m2p4t2lJfRtuKlNsgFFu/s=;
	b=QhEvybKogwBr2z4X/oBfhshKGjMUCw/6o0wV2TbE9EWX21UW0/dncPL4j38xGvrqCUSV
	 wTn+sxGFsxrf58A4IGGFQJZQeVh6pDUvIZEavlQDEEN601dy6uA1S6KMerQszozrdx9VA
	 CoP3aAoRwanuu83QMfxbAkzFHq/wqG2H2gz/FGfWsPWFTJHUHsSrEyvKi3606NpZGcn1J
	 DyGBfu00ulDexiiSE4MI0RUswXygeBAdsYX34jM/CUzUOYZGgRQuRh2lPpx7X+snfaArv
	 CUbNZmNx7fPLLPxSaDCzW0GlIzJwWthSocf56vNB4MoHfP7bgy1K6C5EWyDyD6TKZ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="JWXu2i/+";
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9669606A339
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 17:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9669606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JWXu2i/+
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261222170718euoutp021b7c9f57dc5540872de93c6e34d1c538~zomanRG5P0481004810euoutp02h
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 17:07:18 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261222170718euoutp021b7c9f57dc5540872de93c6e34d1c538~zomanRG5P0481004810euoutp02h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797959238;
	bh=nQwLqmtQ4dTgkUuXpaVe9m2p4t2lJfRtuKlNsgFFu/s=;
	h=From:To:Cc:Subject:Date:References:From;
	b=JWXu2i/+BbLqxE5ac8qwg9UhCPuQrZS8KKH+niBNI+PnhgU9hmVoH7T2mdS/E4Mwh
	 3QB1hsV2r1HSt7TvCRFDisyOUSBDYE5XJycCTq3iNJKbtTdWpGYczNxVf4NpHfQzJD
	 ZBHvz/m5D9mMnAtMBTWTjdlq9Pws/xVYwTVr6D90=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261222170717eucas1p1bba52a5a888199fa1008c769cf08ae7e~zomZ3NWZ12005820058eucas1p1K;
	Tue, 22 Dec 2026 17:07:17 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261222170716eusmtip20d9d9555d24bf3dc58db7a46a41d918e~zomZLdsoN0397503975eusmtip2W;
	Tue, 22 Dec 2026 17:07:16 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Srinivas Kandagatla
	<srini@kernel.org>, Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Liam Girdwood <lgirdwood@gmail.com>, Mark
	Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai
	<tiwai@suse.com>, Bartosz Golaszewski <brgl@kernel.org>, Bjorn Andersson
	<andersson@kernel.org>, Linus Walleij <linusw@kernel.org>
Subject: [PATCH v1 0/4] ASoC: qcom: Handle restarting the audio DSP
Date: Tue, 22 Dec 2026 18:07:06 +0100
Message-ID: <cover.1797612032.git.m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261222170717eucas1p1bba52a5a888199fa1008c769cf08ae7e
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261222170717eucas1p1bba52a5a888199fa1008c769cf08ae7e
X-EPHeader: CA
X-CMS-RootMailID: 20261222170717eucas1p1bba52a5a888199fa1008c769cf08ae7e
References: <CGME20261222170717eucas1p1bba52a5a888199fa1008c769cf08ae7e@eucas1p1.samsung.com>

Hi,

On the Arduino UnoQ (QRB2210/QCM2290) the audio DSP is sometimes not
functional after the first start and the userspace restarts it through
the remoteproc sysfs interface. If this happens after the LPASS macros
(va, tx, rx), the LPI pin controller and the soundwire controllers have
probed, the audio stack breaks. The q6afe clock controller is a child of
the APR service device, so it is destroyed together with it and the
consumers keep using clocks of a removed provider:

  clk_unregister: unregistering prepared clock: LPASS_CLK_ID_TX_CORE_NPL_MCLK
  WARNING: drivers/clk/clk.c:1269 at clk_core_disable+0x318/0x320
  LPASS_CLK_ID_TX_CORE_NPL_MCLK already disabled
  WARNING: drivers/clk/clk.c:4598 at clk_nodrv_disable_unprepare+0x4/0xc
  qcom-sm6115-lpass-lpi-pinctrl a7c0000.pinctrl: __pm_clk_enable: failed to enable clk ..., error -6

The sound card is not created afterwards and a few devices stay in
deferred probe.

fw_devlink does not help here. The DT nodes between the remoteproc and
the clock controller (glink-edge, apr, service@4) are not devices, so
the consumers get a link to the remoteproc device, which is never
unbound when the DSP is stopped. Patches 3 and 4 add device links from
the pin controller and the macros to the platform devices providing their
clocks, so the driver core unbinds them (and everything depending on
them) before the clock controller goes away. The links to the removed
device are deleted with it, so patch 2 attaches drivers to the unbound
devices once the new clock controller is registered. Patch 1 fixes a
problem found on the way: the soundwire controllers could not be probed
again after being unbound, because the driver requested the irq with
IRQF_TRIGGER_RISING, while DT describes it as level high (as all the
Qualcomm DTs and the binding do). The forced type was kept after the irq
was freed, so of_irq_get() failed with a type mismatch on the next
probe. Patch 1 simply honours the type from DT. It is independent of the
rest and can be applied separately.

All patches were tested on the Arduino UnoQ: 10 consecutive boots with
"aplay -l" (8 of them went through the DSP restart) always showed the
sound card and no clock warnings, deferred devices or probe failures
were left after the restart. The first, still broken DSP start prints a
number of "AFE failed to vote" and "__pm_clk_enable ... error -22"
messages before the restart; they are expected and are not changed by
this series.

Patch 1 was additionally tested with audio playback on the RB5 (SM8250) and
the Rubik Pi 3 (QCS6490). I don't know why the driver requested a rising
edge originally, so a comment from someone who does is welcome.

Based on next-20261217.

LLM assisted with the analysis of the mentioned issues as well as it
helped to develop this code and the description of this patchset.

Best regards
Marek Szyprowski, PhD
Samsung R&D Institute Poland


Patch summary:

Marek Szyprowski (4):
  soundwire: qcom: Honour the irq trigger type from DT
  ASoC: qcom: q6dsp: Re-probe clock consumers after registering the
    controller
  pinctrl: qcom: lpass-lpi: Link to the clock providers
  ASoC: codecs: lpass-macro: Link to the clock providers

 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c  | 34 +++++++++++++++
 drivers/soundwire/qcom.c                  |  1 -
 sound/soc/codecs/lpass-macro-common.c     | 40 ++++++++++++++++++
 sound/soc/codecs/lpass-macro-common.h     |  3 ++
 sound/soc/codecs/lpass-rx-macro.c         |  2 +
 sound/soc/codecs/lpass-tx-macro.c         |  2 +
 sound/soc/codecs/lpass-va-macro.c         |  2 +
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 51 ++++++++++++++++++++++-
 8 files changed, 133 insertions(+), 2 deletions(-)

-- 
2.43.0

