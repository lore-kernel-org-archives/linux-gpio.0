Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270866;
	b=IwlU37+sUgc1QtoI8VGJKReSYbneKlmqnrczUA363l1pv2ki+kiWGerrC0CvSOvtfw2Q
	 ChTULMBw3wLF8X4Udz9k4RM+nQXglucOAx/AEZYdHL1QvnX+vVEJXSqAaNhDf3LA6JPYo
	 nw7ZKyWiJ9P22e7RH+n5vLUlwlBloFgSBIroIn7O5HjuSkEzQTdxzxfr18WEVXKfvM2+o
	 1zUnlbG0EvffV0e//pouASvN3aNSsRKSnEPUvoEVH+C4q5Z20r3Xi5bpCeTvZHWHwSWax
	 CmpZLWxn8Og6kOLlFGLGRnRehfk/CgDEeYza/SJOCH2FxWNUpzK0q8DPJh1hF2o3Xdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270866;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=e9TbCUDHWPO4qjnsRrOn9oaPtQvRbrAe8J2fVFS2q70=;
	b=khfCJMiSL8+wH/OQi07KQ3uilYQR7vyac6snA4ap/fy7bmkSwpcBMyZHygbtNiJSW2Dd
	 AplgCwK0t36jYMfhlL+SnTMa+O6YNG9LRi6cLVk/Uev9E1MoVrg5HAgK/8fWh6p8i/GDN
	 +HyLOBlzHDXTE353+VxKpYXjoP3NSeQ7Wxryo/gFMPC3VEeu7zerHP7FZ8HYb6hNAUipL
	 fOdcC158NgRUNlajZ74wFgTl5j85wNsSYou/yZx30jUWjwjvTAl4ihO7WHCo+ur4miWTa
	 dnf7Buz3nI9+rIjHOw4yn39zWzV/r9KO/BlmvV0U8ccRHd+jOubr/n563zVHH5vh5lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=J7ZOLcWH;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E992606A32D;
	Thu,  3 Dec 2026 04:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E992606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=J7ZOLcWH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=e9
	TbCUDHWPO4qjnsRrOn9oaPtQvRbrAe8J2fVFS2q70=; b=J7ZOLcWHxG1a8mpisy
	f0p049yR79EEZ64uk6+VhsC+YzxOmjsEOc/+v2Ugep2XDkO/v8NApHRexA8bRd/4
	UU6+mRlm6tZiD19WcQv1l36IriLjcCVGqGEQ9L3GrRj0J2IBfiFZz3kee/VNx2i9
	rNVkAZFy80y4oAyWkJgilAMbc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDnB5346hBrTg+BJg--.43149S2;
	Thu, 03 Dec 2026 12:07:21 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: linusw@kernel.org
Cc: Pengpeng Hou <hppiscas@163.com>,
	oe-kbuild-all@lists.linux.dev,
	andrea.porta@suse.com,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] pinctrl: rp1: select GPIO IRQ and MMIO regmap support
Date: Thu,  3 Dec 2026 12:07:18 +0800
Message-ID: <20261203040718.74320-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201052231.klYZZ3QS-lkp@intel.com>
References: <20261130125741.77341-1-hppiscas@163.com> <20261201052231.klYZZ3QS-lkp@intel.com>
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
X-CM-TRANSID:PygvCgDnB5346hBrTg+BJg--.43149S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfU5UDJUUUUU
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RnXoGsQ6vmDYQAA3J

Hi Linus, Andrea,

Please don't apply v1. Selecting GPIOLIB from PINCTRL_RP1 closes a
dependency loop through MISC_RP1, OF_IRQ, IRQ_DOMAIN and GPIO_MVEBU;
0-day reported it at configuration time, before the driver is built.

The MMIO regmap requirement doesn't by itself justify selecting the
GPIO subsystem. I'll keep the two requirements separate and won't
send a replacement until the GPIO dependency works with the reported
configuration.

Thanks,
Pengpeng

