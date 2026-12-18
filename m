Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582887;
	b=q9ukw9773ZNDO1EP01JirPRMsRI8lJhiDmHK1r/XZg8qN95xV7Tk+PYW/Vx/r2UTFQjw
	 lUkXXW678dzC5rd56jVTq+dAN3PcYUjfVNOIs10obx0aMHkV63+i4EdZK4ixOWntNGYxM
	 ajpNfoHrVDurg+mKdarlalg2gAa3m+l7yrH+UkCPf3Bcg8zSeTkw0nmhisPhy9Utxm0vd
	 c/11OJN3lISG+oDAWgqOL7NgPMW65WUaWxXAfN/rJAKDYk+R9bIujYEwZpFvK4oQJs41q
	 gey7U4n2PpyYEKU5SAju+ufw7BcwRKxMsy3BbAf5beKsXG8nLAUtt4LOxGp+Cq+nnUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hf1hSqMFEX1GVxT/Z6WeG0j9urfP1RKO13voEIOV5ZE=;
	b=fqzd8FPpbBVElDrJzE3siAvjjJCdYZdZuIOm2kgg4BZDX7NnYWJAsusxi7zVgHvsJrVP
	 TCTZTLYCRAXqBj1uGXz/9nEk/8p85TqWGxNBerQXoltsxqQDMLCV4hR9mlARP69C4eVrr
	 Pm3ntJNESzYidmx/K1dwEaqFxv7x0ksix+H0KDyr90VCH+svYrZ0xk3oKFek0uY23Ne17
	 fVq1ngQ0DGDqHavs/gEhwZ+agyY+cT+0+rp4HjWeHIKD/ITvqvEfH+yvB/NEST3OxToYL
	 77ZfBWHwWfBETT08VB8nRjTxDYg/HHlO4glDBXoI/xFRWrBBI/1MSWA9WUiMpYLI+Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lu79fxdn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dqbhHbpA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F1E606A32D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 08:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F1E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lu79fxdn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dqbhHbpA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PrY03124948
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 08:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=hf1hSqMFEX1GVxT/Z6WeG0j9urfP1RKO13v
	oEIOV5ZE=; b=Lu79fxdnTtyitaAQjdcgxNHCWLKIisJEobi8yd2TCU2doxUicoc
	G+Q8KpO3Ca1ZKeVxpXuaJ7xFsat6CfdhIWRRDAm1uGrqmKYNPXSAg1rZz8uggtcN
	GK2TKN4SLQ4iHRontvpHXQIPQqpUHNFHqeMpVB/xrDxgV1WSTLmTMlhulsXAmdXD
	ZQ1pTHqJ2oA+W5C8cF2UkBl0LKjLaFyotpZMtjb2M2Kr9ISPe9Iqpqeu1pFc8Xlp
	60n+AuJno0IzI7f/w2FNbGMCmXUe4Cz4XGvd+HJI76oykNiIJ7DVvVbVu2LCLK3q
	qOWYLeDBMbZcnBMstOwCX6WmgU73BV/AwqA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8gmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 08:34:46 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so495226185a.1
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 00:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582885; x=1798187685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hf1hSqMFEX1GVxT/Z6WeG0j9urfP1RKO13voEIOV5ZE=;
        b=dqbhHbpAlL1oelaCVk4ud+byP3KNxqSPobNSVcTzzp5FsndTmwo8wk3uo5x09Tfw3b
         k6n+OwE/x6ETFnRxk27BXEbXaBXTv6g+RS9cA3bsRwDydubWuW2IBMX4mQKibZN+ASKo
         pmFoYPOyYEIx+L5mfyELpRELP7aagHLrxGjR7QEbiO7891TYytKvVEYDp2Tw2GkZ5im0
         zNCB/K7jaLvYL1b34+Vg4YWxn+nPL4u4OxwYlg9mYPxM8uq1GQ5QUVDeQKaBvnMMysNz
         o88iEi6ct7P4kx+OOwpFSCwz27qcAlygrYi/XeyCnRokAYejCsOlgcYsG4qVAnDizK/T
         Y+Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582885; x=1798187685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hf1hSqMFEX1GVxT/Z6WeG0j9urfP1RKO13voEIOV5ZE=;
        b=gdmE5A5aczTcIpkj4DnaZU5dRKyGqCZcHih75FeT4KU5rxiBN2jgqe+oYlQK4WkFio
         10fw+ky1QIyr0pEm+srCfIyjR5vdfy8Cb01D+zPc+y9BZy0oqukhe/QcZBaei7UPQcB0
         O/UgU2sUXukAdIunxLUW3S5vLK5DN7tzx4qIK7EsmZ/JENzvtakyopud0CWJ/L4oDdU+
         cIdoVDpcRr0PudjNceXPKkguiZ17TQmNeo/vLAIasRpPYR3QT+nFpAKykwtMxO1S//Zq
         RzKtxBZx+0/tt8w3KoXwp471SKLFWvRcCG1E+YlfjpM0EA2NMuyS2299EkFX2h/dG5xm
         WfJQ==
X-Forwarded-Encrypted: i=1; AL+hErEQfgk+jaQecQobXiC4LRdR3yBDILE8gqIxlDzKgUfMtdBgDdYbtlyuVqKCQW30S/kIf6NFv4Y8hJAA@vger.kernel.org
X-Gm-Message-State: AB4q+uHaU5g0PVskUjMtegJeEo0Z+f9AX9PzRVHsHVsDXlTTgFMEQgMb
	vmrjwUFBGMSOX6CCGL/nodM6n11ffyicXFrm6f9UMeC6sRufcXhvvfp7R3Wm5xj4luedWCo5LSy
	pfWJoBbjk8K/Ilg7kwlpQMtUsHUgDq9IiRa7xU33Sntinhlder4z9Q9LN8tEd0O2x
X-Gm-Gg: AZFdTZf5C6lYpeO1yXisnSTdJq73Tdi0fzo1P+Gr03apIMf9CVosGaPBboLFYBt4caY
	WKtptXRfTerV4a+O43fLg3mIpm10PHg/OTTi7X8FzdTRPSm4MDwLCTKkgLoQbF+sqAjWujhyxHR
	nsLjeaYEmc0DtcyMoGiLplTRhTWOUNpjslA4+CcRkXmAfuVz/qqx7Oy6M9fi4soFF81QnY43fw8
	XT/IQxjribrQqgr3zbeLWBRcPGTPRf0LGulv342vfuMBWjmlvjXmV7Yj9FEcvw4vWFOAKlockYE
	3/aukW472UPwcOsETeQfk1qazWf+iu9/pPGNr3zxy8RBwYNcSUE+CnXYx5XUeGJVmDpAd2rK6+E
	YYzNMIcJWCnZWTLe9g5VgqcOaJYiOlfWttU+JVaxv09XsCJTcDjk+f16gJ/lkRbJ6WPzXWyHPF/
	nlgdI3mujFe/scfc+Qmwx6iY20ZxoJuXjSCbZrdnlxoMvxd8TaTTPwUwjNQ8nUuG2SRFeYipxk
X-Received: by 2002:a05:620a:25cd:b0:93f:5519:5e87 with SMTP id af79cd13be357-94f0f706fc5mr892119685a.4.1797582884941;
        Fri, 18 Dec 2026 00:34:44 -0800 (PST)
X-Received: by 2002:a05:620a:25cd:b0:93f:5519:5e87 with SMTP id af79cd13be357-94f0f706fc5mr892117185a.4.1797582884475;
        Fri, 18 Dec 2026 00:34:44 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm344886475e9.2.2026.12.18.00.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:34:43 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] gpio fixes for v7.4
Date: Fri, 18 Dec 2026 09:34:40 +0100
Message-ID: <20261218083440.51792-1-bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX/jxbxvHPeQjC
 cixNIcg8h4qP00fUoNYRhj46ISTa854h9SRBsgT6gyyoxwqYA/DcEpT/cbYzWmRzBQkpqQ+0fJP
 LluIOGxTWi07CEgtr1TYYg+hbf6CX3hr5XJm0iWkrwkAJ5qeEef9RQpsk46zVupVKN3lLgVEhhP
 7j2SaPEXcBw9NmHkCHzFFwnJ7BREm/rN0R5wUujKlaE3TXAJ8qUDKNo6V01h5HCzfrarJrignf8
 vZUgoCi+LuRYupA/1SfTJ+mP9EM5SlI3IDUsL/6BFaSmn0m3MDvgOyJoVAqHXlf5HmRRhybaoo/
 R0CBD3VC0g0l3DMVg/UWAejBtwZxpXehs7m1mhV6vS8WcYGw10KosLNRaNyI1n40uo6jeCSisBo
 Bbw7bLSx65pbEaDwifDZGKzMohuqSnUNI6tqkA1MjWkMhzD6BgmjIvZXHxhv7ZBKAOkzYyOvA6+
 ocziRrSkkRoSwV6MI9g==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24f026 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=tUe2eojutgEqasu2EEcA:9
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: oipMO16ou-Ik25jGYuJfAsL0LfaFUBvK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX0MkHBW0BwyZC
 hfG5p6eKmXqUM00W1fdXx78syfZVdY2Sq5lsDpWXDQ9fbWWnuBpFgNrpDhgz+zUgk/9AI+bBAE0
 YYanTGxua98mq2TflbV1R2+STjz6lu0=
X-Proofpoint-GUID: oipMO16ou-Ik25jGYuJfAsL0LfaFUBvK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

Linus,

Please pull the final set of GPIO fixes for this release.

Thanks,
Bartosz

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git gpio-fixes-for-v7.4

for you to fetch changes up to 27791b886049fc664dc2cb1cd517807f0895450b:

  gpio: uniphier: Use raw spinlock for register updates (2026-12-16 12:08:33 +0100)

----------------------------------------------------------------
gpio fixes for v7.4

- fix memory leaks in gpio-nomadik and gpio-rockchip
- use raw spinlock in gpio-uniphier
- fix heap-buffer-overflow bugs in gpio-grgpio
- fix a use-after-free in gpio ACPI code
- fix logic bugs in gpio-pcie-idio-24
- don't WARN() on missing .get_direction() for users external to GPIOLIB
- don't let -ENOTSUPP (in-kernel error code) be leaked to user-space
- use DMA-safe buffer for USB DMA instead of stack memory in gpio-mpsse
- limit the GPIO chip ID range to the max device minor reserved by
  GPIOLIB
- avoid undersized array bitmap in set value fastpath
- fix interrupt and .get_state() logic bugs in gpio-mvebu
- fix an out-of-bounds read bug in gpio-davinci

----------------------------------------------------------------
Bartosz Golaszewski (3):
      gpiolib: don't let -ENOTSUPP from GPIO drivers leak to user-space
      Revert "gpiolib: remove redundant callback check"
      gpio: pcie-idio-24: mark FET outputs and isolated inputs as fixed-direction

ChunYuZhiQiang (1):
      gpio: bound the gpiochip ID allocation

Guo Zihao (2):
      gpio: grgpio: compare the irqmap size with the number of entries used
      gpio: grgpio: reject irqmap values outside the uirqs array

Lee Jones (6):
      gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
      gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
      gpio: rockchip: Unregister gpiochip on pin-range lookup errors
      gpiolib: Avoid undersized array bitmap in set fastpath
      gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
      gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition

Rosen Penev (2):
      gpio: mvebu: report the PWM polarity in .get_state()
      gpio: mvebu: restore line configuration in the noirq phase

ShanShanZhang (1):
      gpio: uniphier: Use raw spinlock for register updates

Ziheng Wei (1):
      gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()

 drivers/gpio/gpio-davinci.c      |  6 ++-
 drivers/gpio/gpio-grgpio.c       | 21 +++++-----
 drivers/gpio/gpio-mpsse.c        | 12 +++---
 drivers/gpio/gpio-mvebu.c        | 85 +++++++++++++++++++++++++++-------------
 drivers/gpio/gpio-nomadik.c      |  2 +-
 drivers/gpio/gpio-pcie-idio-24.c | 12 +++++-
 drivers/gpio/gpio-rockchip.c     | 12 ++++--
 drivers/gpio/gpio-uniphier.c     |  9 ++---
 drivers/gpio/gpiolib-acpi-core.c | 15 +++++--
 drivers/gpio/gpiolib.c           | 77 ++++++++++++++++++++++++------------
 drivers/gpio/gpiolib.h           |  2 +
 11 files changed, 171 insertions(+), 82 deletions(-)
